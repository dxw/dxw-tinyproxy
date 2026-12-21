FROM ubuntu:resolute@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

# renovate: suite=resolute depName=tinyproxy-bin
ARG TINYPROXY_VERSION="1.11.3-1"

RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
    tinyproxy-bin="${TINYPROXY_VERSION}" \
    wget \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

COPY ./default.tinyproxy.conf /etc/
COPY ./docker-entrypoint.sh /
RUN chmod +x /docker-entrypoint.sh

EXPOSE 8888
ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["tinyproxy", "-d", "-c", "/etc/tinyproxy.conf"]
