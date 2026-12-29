# syntax=docker/dockerfile:1

# Tested with docker.io/quiq/webauthn_proxy:0.8
FROM docker.io/quiq/webauthn_proxy:latest

USER root

RUN <<'EOF' /bin/sh -e
    apk add --no-cache tini bash coreutils

    install -dvm755 /opt/webauthn-proxy
EOF

COPY --chown=root:nobody --chmod=644 static/* /opt/static/

COPY --chown=root:root --chmod=755 *.sh /opt/webauthn-proxy/

USER nobody

ENTRYPOINT ["/sbin/tini", "--", \
    "/bin/bash", "/opt/webauthn-proxy/entrypoint.sh"]
