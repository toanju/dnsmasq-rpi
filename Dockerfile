FROM docker.io/alpine:3.25.1@sha256:d9cf96350ec9866cddd85dd2e5aabdde338cd3171de5cac73f2d3f02f3eb21e6

# renovate: datasource=repology depName=alpine_3_25/curl versioning=loose
ARG CURL_VERSION="8.24.0-r0"
# renovate: datasource=repology depName=alpine_3_25/dnsmasq versioning=loose
ARG DNSMASQ_VERSION="2.93-r0"

RUN apk -U add --no-cache \
  curl="${CURL_VERSION}" \
  dnsmasq="${DNSMASQ_VERSION}"
VOLUME /var/lib/tftpboot
EXPOSE 53 67 69
ENTRYPOINT ["/usr/sbin/dnsmasq"]
