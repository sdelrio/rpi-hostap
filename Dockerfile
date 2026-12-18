FROM alpine:3.25.0

LABEL maintainer="Sergio R. <sdelrio@users.noreply.github.com>"

# Upgrade first so base-image libraries pick up security fixes published
# after the alpine point release was tagged. libssl3/libcrypto3 are pinned
# explicitly because hostapd links them at runtime; without pins apk would
# upgrade them as unversioned deps, making builds non-reproducible. These
# exact pins drift whenever the Alpine branch rebuilds openssl, so
# `make apk-pins-check` (also run in CI) fails when they no longer match the
# branch index.
RUN apk upgrade --no-cache && \
    apk add --no-cache \
    bash=5.3.9-r2 \
    libssl3=3.5.10-r0 \
    libcrypto3=3.5.10-r0 \
    hostapd=2.12.1-r0 \
    iw=6.17-r0 \
    iptables=1.8.13-r0 \
    dnsmasq=2.93-r0 \
    multirun=1.1.3-r0

# Placed after the apk layer so per-release version bumps do not
# invalidate the package-install cache.
ARG VERSION=dev
ENV WLANSTART_VERSION=${VERSION}

ENV HEALTHCHECK_START_PERIOD=15

COPY wlanstart.sh /bin/wlanstart.sh
COPY healthcheck.sh /bin/healthcheck.sh
COPY clients.sh /bin/clients.sh
COPY lib/ /bin/lib/
RUN chmod +x /bin/healthcheck.sh /bin/clients.sh

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/bin/healthcheck.sh"]

ENTRYPOINT [ "/bin/wlanstart.sh" ]
