# CLI options

## Info

- `-h`, `--help`: show usage and exit.
- `--version`: print the `aicage` version and exit.

## Configuration inspection and removal

- `aicage --config`: print the project config path and contents
- `aicage --config remove <agent>`: remove one saved agent entry

### Global and directory-tree configuration

- `aicage --config global <agent>`: configure defaults for every project
- `aicage --config tree <agent>`: configure defaults for the current directory tree
- `aicage --config info global|tree`: inspect a shared-default scope
- `aicage --config remove global|tree <agent>`: remove one shared-default agent entry

## Debugging

- `--dry-run`: print the composed `docker run` command without executing it.
- `--menu ui|none`: force interactive configuration or a non-interactive run.

## Non-interactive run options

These options apply only to the current, non-interactive run and are not saved.

- `--acp-wsl`: translate ACP paths between a Windows IDE and an agent in a WSL container.
- `--base <id>`: select the agent base image for this run.
- `--docker [on|off]`: enable or disable Docker socket access. `--docker` means `--docker on`.
- `--extension <id>`: select an extension by its directory name. Repeatable.
- `--git [on|off]`: enable or disable Git support mounts. `--git` is the same as `--git on`.
- `--gpg [on|off]`: enable or disable GnuPG credential forwarding. `--gpg` is the same as `--gpg on`.
- `--project <path>`: select the project directory. Alternatively, set the `AICAGE_PROJECT` environment variable.
- `--share <path>`: mount a host path into the container. Repeatable; append `:ro` for read-only.
- `--ssh [on|off]`: enable or disable SSH credential forwarding. `--ssh` is the same as `--ssh on`.

### Docker run arguments as CLI arguments to Aicage

Any arguments between `aicage` and the agent are treated as argument to `docker run`. You must separate them from the
agent with `--`. Aicage does not validate these arguments; they are forwarded verbatim to `docker run`.

```bash
aicage [aicage options] <docker-args> -- <agent> [<agent-args>]
```

### Interactive vs. non-interactive runs (IDE plugins, scripts)

Running Aicage without TTY from IDE plugins or scripts are non-interactive runs, `--menu none` forces non-interactive
behavior.

For non-interactive runs CLI options such as `--base`, `--extension`, `--git`, `--ssh`, `--gpg`, `--share`,
and `--docker` apply only to that run; they are not saved. Interactive runs ignore these CLI arguments.

Docker-run CLI arguments can be used for non-interactive runs only too. They are appended to saved Docker arguments.  
Example: `aicage --env FOO=bar -- claude` sets the environment variable `FOO` as Docker CLI argument.

This lets IDE plugins and other automated callers supply what they need without changing your configuration.

### Examples for non-interactive runs

| Saved configuration      | CLI arguments     | Effective run configuration | Explanation                         |
|--------------------------|-------------------|-----------------------------|-------------------------------------|
| -                        | `--docker`        | Docker enabled.             |                                     |
| Docker enabled           |                   | Docker enabled.             |                                     |
| SSH enabled              | `--ssh off`       | SSH disabled.               | CLI args override saved config      |
| SSH enabled, GPG enabled | `--gpg off`       | SSH enabled, GPG disabled.  | SSH is not overridden, GPG is       |
| `--env FOO=bar`          | `--env BAR=foo`   | Both env-vars FOO and BAR   | Docker run args are additive        |
| Bind-mount path `/foo`   | `--share /bar:ro` | Path `/bar` shared readonly | Bind-mount share args are overriden |

Complex examples:

Choose a base image, turn off Git and SSH support,  for one non-interactive run:

```bash
aicage --base fedora --git off --ssh off <agent>
```

Select multiple extensions:

```bash
aicage --extension my-extension --extension another-extension <agent>
```
