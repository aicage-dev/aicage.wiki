# Host networking

Use Docker run arguments like `--network` and `-p` to control networking, see
[Docker run pass-through arguments](Docker-Args.md#docker-run-pass-through-arguments).

## Proxy env forwarding

When set on the host, `aicage` forwards these proxy environment variables to local image builds and runtime:
`HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY`, and `NO_PROXY`.

## Examples

- Publish port: `-p 3000:3000`
- Use a named Docker network: `--network my-net`
- Use host network: `--network host`

### Notes

- `--network host` behavior depends on your Docker environment and OS.
- If host networking is not available or not desired, use bridge networking with explicit ports.
