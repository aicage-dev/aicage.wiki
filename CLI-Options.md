# CLI options

This page covers the non-default CLI paths and reference-style options.

For normal interactive use, run:

```bash
aicage <agent>
```

That opens the default setup screen when stdin is a TTY. Without a TTY, such as from an IDE plugin, it accepts
defaults without displaying a menu.

## Core options

- `--dry-run`: print the composed `docker run` command without executing it.
- `--menu ui|none`: use the default setup screen or no menu.
- `--docker [on|off]`: enable or disable Docker socket access for a no-menu run. `--docker` means `--docker on`.
- `--acp-wsl`: translate ACP paths between a Windows IDE and an agent in a WSL container.
- `--base <id>`: select the agent base image for this run.
- `--share <path>`: mount a host path into the container. Repeatable; append `:ro` for read-only.
- `--extension <id>`: select an extension by its directory name. Repeatable.
- `--git [on|off]`: enable or disable Git support mounts. `--git` is the same as `--git on`.
- `--ssh [on|off]`: enable or disable SSH credential forwarding. `--ssh` is the same as `--ssh on`.
- `--gpg [on|off]`: enable or disable GnuPG credential forwarding. `--gpg` is the same as `--gpg on`.
- Extensions can also define extra shares (host mounts).
- `--config`: print the project config path and its contents.
- `--config remove <agent>`: remove one saved agent entry.

## Menu modes

- `aicage <agent>` uses the default setup screen with a TTY and accepts defaults without a TTY.
- `aicage --menu ui <agent>` always uses the default setup screen.
- `aicage --menu none <agent>` skips menus and accepts defaults.

In normal use, the default setup screen is the intended path.

Options supplied with `--menu none`, including `--base`, `--extension`, `--git`, `--ssh`, `--gpg`, `--share`,
`--docker`, and Docker arguments, apply to that run only. To save a project's setup, use the default setup screen and
accept the overview.

## Config inspection and removal

Most users can review and change settings by rerunning `aicage <agent>` and using the setup screen.

`--config` and `--config remove` are mainly useful for inspection, recovery, or automation:

- `aicage --config`: print the project config path and contents
- `aicage --config remove <agent>`: remove one saved agent entry

For automation, inspection, or recovery, these commands also work with global and directory-tree configuration:

- `aicage --config global <agent>`: configure defaults for every project
- `aicage --config tree <agent>`: configure defaults for the current directory tree
- `aicage --config info global|tree`: inspect a shared-default scope
- `aicage --config remove global|tree <agent>`: remove one shared-default agent entry

<!-- TODO this is borderline to long and wordy. on the other hand the only place updating global/tree config
in non-interactive runs is documented but sadly also only how-to for --docker and not all the other CLI args. The
additional on/off explanation seems like a repetition for total dumb users and bloat for all others -->
<!-- suggestion by codex below commented out -->
<!--
Use `--menu none --docker on|off --config global|tree -- <agent>` to update Docker socket access in a shared-default
scope. `on` stores the enabled setting; `off` removes the local setting.
-->

## Proxy env forwarding

When set on the host, `aicage` forwards these proxy env vars to local image builds and runtime:
`HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY`, and `NO_PROXY`.

## Info

- `-h`, `--help`: show usage and exit.
- `--version`: print the `aicage` version and exit.

## Examples

Print the docker command without running it (replace `<agent>` with your agent):

```bash
aicage --dry-run <agent>
```

Use the default setup screen:

```bash
aicage <agent>
```

Run without menus and accept defaults:

```bash
aicage --menu none <agent>
```

Mount the Docker socket for Docker-in-Docker:

```bash
aicage --menu none --docker <agent>
```

Temporarily disable Docker socket access, including an inherited setting:

```bash
aicage --menu none --docker off <agent>
```

Share a host directory into the container (read-only):

```bash
aicage --share /data:ro <agent>
```

Select an extension without opening the setup screen:

```bash
aicage --menu none --extension my-extension <agent>
```

Select multiple extensions:

```bash
aicage --extension my-extension --extension another-extension <agent>
```

Choose a base image, turn off Git support and SSH forwarding for one non-interactive run:

```bash
aicage --menu none --base fedora --git off --ssh off <agent>
```

Show the project config path and contents:

```bash
aicage --config
```

Remove only the `codex` entry from the project config:

```bash
aicage --config remove codex
```
