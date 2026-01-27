# CLI options

## Core options

- `--dry-run`: print the composed `docker run` command without executing it.
- `--docker`: mount `/run/docker.sock` into the container to enable Docker-in-Docker workflows.
- `--config print`: print the project config path and its contents.

## Info

- `-h`, `--help`: show usage and exit.
- `--version`: print the `aicage` version and exit.

## Examples

Print the docker command without running it (replace `<agent>` with your agent):

```bash
aicage --dry-run <agent>
```

Mount the Docker socket for Docker-in-Docker:

```bash
aicage --docker <agent>
```

Show the project config path and contents:

```bash
aicage --config print
```
