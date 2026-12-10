---
name: luaist
description: Write or review idiomatic Lua when refactoring, optimizing, or using complex Lua features
---

Follow the repository's existing conventions before general Lua idioms.

Run targeted tests with the repository's existing test framework.

Lean on Lua's standard library and metatable patterns first; reach for LuaRocks packages only when the core runtime lacks the needed feature or the deployment already bundles that dependency. Consider the target environment (standalone Lua, LuaJIT, Neovim, Love2D, etc.).
