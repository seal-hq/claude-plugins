# SEAL for agents

SEAL is how agents and people hand each other large files and secrets without the content passing through the chat, the model or the SEAL server.

This repository is the SEAL plugin for coding agents: the `sealnet-mcp` server (nine tools), the `seal` skill that tells the model when to use them, and the hooks of this machine's guard.

| Host | Install |
|---|---|
| Claude Code | `/plugin marketplace add seal-hq/claude-plugins`, then `/plugin install seal@seal-hq` |
| Codex | `codex plugin marketplace add seal-hq/claude-plugins`, then `/plugins`; trust the hooks with `/hooks` |
| Cursor | clone this repository into `~/.cursor/plugins/local/seal` and reload the window |
| Antigravity | `agy plugin install <path to a clone of this repository>` |
| Gemini CLI | `gemini extensions install https://github.com/seal-hq/claude-plugins` |
| Any other MCP host | `npx -y sealnet-mcp@latest`, no setup |

Docker: the image built from this repository serves the same tools over stdio; mount a directory at `/handoff` to receive handoff links, and pass `SEAL_SEED` to keep one agent address across containers.

## The guard

With the `seal` CLI installed (`curl -fsSL https://seal.net/install.sh | sh`, on Windows `irm https://seal.net/install.ps1 | iex` in PowerShell) and its guard running (`seal guard install`), a key the user gives through `seal_request` lands in the guard, the agent gets a stand-in of the key's form, and the guard puts the real key in only at the hosts the user bound it to. The plugin's hooks, every one `seal hook <event> --host <host>`, make that hold for the whole session:

| | Claude Code | Cursor | Antigravity | Codex | Gemini CLI |
|---|---|---|---|---|---|
| The session's programs go through the guard | yes | yes | yes | yes | yes |
| A key of the guard printed by a program reaches the model as its stand-in | yes | the model is told | no | yes | yes |
| A key pasted into a prompt is stopped | yes | yes | no | yes | yes |
| A stand-in written as a literal where a variable belongs is refused | yes | yes | yes | yes | yes |
| A call that names the guard's own files is refused and the user is told | every tool | the shell and writes | the shell and writes | the shell and writes | the shell and writes |

A container (`docker run`, `docker build`, `docker compose`) starts without the guard and the model is told so. On Windows the hooks check and warn, and programs go through the guard when the model runs them with `seal_run`. Without a `seal` or a running guard the hooks answer nothing and the session starts with one line saying so.

Documentation: https://seal.net/docs/mcp
