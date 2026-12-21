# dxw docker container for tinyproxy

Our clients sometimes want an egress proxy to control where outgoing http
connections are going.
This container will be run as a daemon service in ECS and will allow the filter
list to be configured from parameter store.

## Configuration

The entrypoint reads two environment variables. Both may contain `\n` escapes,
which are expanded to newlines.

- `TINYPROXY_FILTER_LIST`: the hosts the proxy may reach, one regular
  expression per line, written to `/etc/tinyproxy_filter`. Without it the
  filter list is empty and, because `FilterDefaultDeny` is on, every request
  is refused.
- `TINYPROXY_CONFIG`: a complete tinyproxy configuration replacing
  `default.tinyproxy.conf`.

tinyproxy starts as root to bind its port and then runs as `nobody`.

## Tests

`script/test` builds the image and checks, against a local upstream on a
private Docker network, that the proxy starts with and without a filter list,
lets allowed hosts through over HTTP and CONNECT, refuses the rest, and starts
without configuration warnings. CI runs it on every pull request.

## Updates

Renovate opens pull requests when:

- the `ubuntu` base image digest changes, which brings in Ubuntu's rebuilt
  packages, and
- Ubuntu publishes a new `tinyproxy-bin` package to the release, `-updates` or
  `-security` pocket. The version is pinned in the `Dockerfile` next to a
  `# renovate:` comment that a custom manager in `renovate.json` reads.

When the Ubuntu release in `FROM` changes, change the `suite=` in that comment
and the suites in the `renovate.json` registry URLs to match.
