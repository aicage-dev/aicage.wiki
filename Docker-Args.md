# Docker run pass-through arguments

`aicage` lets you pass extra `docker run` options straight to Docker. This is useful for things like
extra env vars, port publishing, or attaching to a specific Docker network.

## In the setup screen

Open `Docker Args` in the setup screen when the container needs runtime flags that `aicage` itself
does not model directly.

![Docker args](https://raw.githubusercontent.com/aicage/aicage/main/assets/screenshots/textual/Screenshot_docker_args.svg)

Typical examples:

- add environment variables such as `-e FOO=bar`
- publish ports such as `-p 3000:3000`
- attach to a network such as `--network my-net`

The values entered there are saved with the rest of the project config when you accept the
overview.

## Examples of Docker run pass-through arguments

See the [docker container run](https://docs.docker.com/reference/cli/docker/container/run/) documentation for all options.

<!-- pyml disable line-length,no-inline-html -->
<!-- markdownlint-disable line-length -->
| Option                                                                                        | Example                        |
|-----------------------------------------------------------------------------------------------|--------------------------------|
| [Set environment variable](https://docs.docker.com/reference/cli/docker/container/run/#env)   | `--env MYVAR=foo`              |
| [Publish or expose port](https://docs.docker.com/reference/cli/docker/container/run/#publish) | `-p 3000:3000`                 |
| [Connect to a network](https://docs.docker.com/reference/cli/docker/container/run/#network)   | `--network my-net`             |
| Use host network                                                                              | `--network host`               |
| [Mount Docker volume](https://docs.docker.com/reference/cli/docker/container/run/#volume)     | `-v my_vol:/path/in/container` |
| Mount host path     | Use [Aicage bind mounts](Home.md#bind-mounts) |
<!-- markdownlint-enable line-length -->
<!-- pyml enable line-length,no-inline-html -->

Prefer Aicage bind-mounts over raw Docker mount args (`-v`/`--mount`) for host path sharing. Aicage bind-mounts are
more convenient and Aicage can apply its host/container path handling consistently.

## CLI syntax

Fon non-interactive scripted runs arguments to `docker run` can be passed as CLI arguments to Aicage. These CLI
arguments are per run and not saved.

See [Docker run arguments as CLI arguments to Aicage](CLI-Options.md#docker-run-arguments-as-cli-arguments-to-aicage)
for details.

Example (`--menu none` forces non-interactive behavior):

```bash
aicage --menu none -e FOO=bar -- <agent>
```
