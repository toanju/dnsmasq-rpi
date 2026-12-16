FROM docker.io/alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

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
