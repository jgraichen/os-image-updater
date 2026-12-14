# Build release image
FROM alpine:latest@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

RUN apk add --no-cache bash ca-certificates

RUN adduser \
    --disabled-password \
    --gecos "" \
    --home "/nonexistent" \
    --shell "/sbin/nologin" \
    --no-create-home \
    --uid "1000" \
    agent

COPY os-image-updater /usr/bin/os-image-updater

USER agent:agent
CMD ["/usr/bin/os-image-updater"]
