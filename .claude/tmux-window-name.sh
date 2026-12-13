#!/usr/bin/env bash
[[ -n $TMUX_PANE ]] || exit 0

title=$(tmux display -p -t "$TMUX_PANE" '#{pane_title}')
title=${title#"${title%%[[:alnum:]]*}"}
[[ -n $title && $title != "$(hostname)" ]] || exit 0
[[ $title != "$(tmux show -wqv -t "$TMUX_PANE" @claude_title)" ]] || exit 0
tmux set -w -t "$TMUX_PANE" @claude_title "$title"

cd "$HOME" || exit 0
name=$(env -u TMUX_PANE -u TMUX claude -p --model haiku --tools "" --strict-mcp-config --no-session-persistence --disable-slash-commands \
    --system-prompt "You name tmux windows. Reply with exactly one lowercase word, at most 12 characters, no punctuation." \
    "Session title: $title" | tr -cd '[:alnum:]' | head -c 12)
[[ -n $name ]] && tmux rename-window -t "$TMUX_PANE" "$name"
