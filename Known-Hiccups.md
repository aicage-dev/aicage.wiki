# Known hiccups

These are known first-use issues that can look like hard failures but are usually one-time setup friction.

## Authentication methods that require host browser automation

`aicage` runs agents inside a container. Authentication methods that try to open a browser directly from the
container often do not work on the host machine.

Use authentication options that give you a URL and code to open manually on the host. In Codex CLI, choose
`Sign in with Device Code` instead of browser-driven login from inside the container.

This is typically a one-time setup per agent.

## Goose keyring storage

Goose must be configured on the host with file-based secret storage:

```bash
GOOSE_DISABLE_KEYRING=1 goose configure
```

If Goose was configured without this, the key is in the host keyring and `aicage` cannot use it.

## Protected SSH or GnuPG key is unavailable

When aicage starts without an interactive terminal—such as from an IDE plugin—it cannot prompt to unlock a protected
SSH or GnuPG key. It may start without that identity; so operations that need it will fail.

Run `aicage <agent>` from an interactive terminal and complete the passphrase prompt, then retry. See
[SSH and GnuPG](SSH-and-GnuPG) for setup details.

## Claude first run with empty `~/.claude.json`

If no Claude config exists on the host yet, `~/.claude.json` may be created as an empty file on first run. Claude
then reports a JSON parse error.

Fix:

1. Choose `Reset with default configuration` in Claude's prompt.
2. Continue setup.

After this reset, future runs should start normally.

## Windows host + Linux container line-ending diffs

When using Linux containers on Windows, Git can show unexpected diffs if line-ending conversion is not configured on
the host.

Set this on the Windows host:

```bash
git config --global core.autocrlf true
```

This prevents many CRLF/LF mismatch diffs in shared workspaces.

## tmux clipboard with terminal OSC 52

Some agents, including OpenCode, write clipboard content through OSC 52 escape sequences. In tmux this may need
explicit clipboard support enabled first.

Add this to `~/.tmux.conf`:

```text
set -s set-clipboard on
set -as terminal-features ',*:clipboard'
```

Restart tmux after updating the config.

## Windows Git Bash clipboard with terminal OSC 52

If OSC 52 clipboard writes do not work in Git Bash on Windows, add this to `~/.minttyrc`:

```text
AllowSetSelection=yes
```

Restart Git Bash after updating the config.

## macOS with native Docker

`aicage` has CI coverage for macOS startup paths, but it is not regularly tested on real macOS user machines.

If you use native Docker on macOS and `aicage` does not start cleanly, please open an issue and include debug output.
Treat this as best-effort support for now.
