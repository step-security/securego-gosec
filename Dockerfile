FROM ghcr.io/securego/gosec:2.30.0@sha256:7bcf1edbab3e80d8006a28d53e7031a9c9775be8eec30679e4adc1f51d272121

RUN apk add --no-cache jq curl \
    git=2.54.1-r0 \
    git-init-template=2.54.1-r0 \
    libcrypto3=3.5.10-r0 \
    libssl3=3.5.10-r0 \
    libexpat=2.11.0-r0 \
    openssh=10.3_p1-r2 \
    openssh-client-common=10.3_p1-r2 \
    openssh-client-default=10.3_p1-r2 \
    openssh-keygen=10.3_p1-r2 \
    openssh-server=10.3_p1-r2 \
    openssh-server-common=10.3_p1-r2 \
    openssh-sftp-server=10.3_p1-r2

COPY entrypoint.sh /bin/entrypoint.sh
RUN chmod +x /bin/entrypoint.sh

ENTRYPOINT ["/bin/entrypoint.sh"]
