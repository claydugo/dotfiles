#!/usr/bin/env bash
printf '{}\n'
[[ -n ${TMUX_PANE:-} ]] || exit 0
command -v tmux >/dev/null 2>&1 || exit 0
command -v jq >/dev/null 2>&1 || exit 0

{
    IFS= read -r event_name
    IFS= read -r conversation_id
    IFS= read -r root_conversation_id
    IFS= read -r invocation_number
    IFS= read -r termination_reason
} < <(
    jq -r '
        (.hookEventName // ""),
        (.conversationId // ""),
        (.rootConversationId // .conversationId // ""),
        (.invocationNum // -1 | tostring),
        (.terminationReason // "")
    ' 2>/dev/null
)

[[ $conversation_id == "$root_conversation_id" ]] || exit 0

case "$event_name" in
    PreInvocation)
        [[ $invocation_number == "0" ]] || exit 0
        state="working"
        ;;
    PreToolUse)
        state="blocked"
        ;;
    PostToolUse)
        state="working"
        ;;
    Stop)
        if [[ $termination_reason == "USER_CANCELED" ]]; then
            state=""
        else
            state="done"
        fi
        ;;
    *)
        exit 0
        ;;
esac

if [[ -n $state ]]; then
    tmux set -p -t "$TMUX_PANE" @claude_pane_state "$state" 2>/dev/null || exit 0
else
    tmux set -pu -t "$TMUX_PANE" @claude_pane_state 2>/dev/null || exit 0
fi

window_state=""
while IFS= read -r pane_state; do
    case "$pane_state" in
        blocked)
            window_state="blocked"
            break
            ;;
        working)
            window_state="working"
            ;;
        done)
            [[ -z $window_state ]] && window_state="done"
            ;;
    esac
done < <(tmux list-panes -t "$TMUX_PANE" -F '#{@claude_pane_state}' 2>/dev/null)

if [[ -n $window_state ]]; then
    tmux set -w -t "$TMUX_PANE" @claude_state "$window_state" 2>/dev/null || true
else
    tmux set -wu -t "$TMUX_PANE" @claude_state 2>/dev/null || true
fi
