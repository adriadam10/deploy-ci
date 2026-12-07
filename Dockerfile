# CI image for deploy jobs that sync files over SSH: Alpine with git, rsync, the OpenSSH
# client and Python 3, so jobs skip installing them on every run. The workflow rebuilds it
# when this Alpine release publishes package updates.
FROM alpine:3.25

# Unpinned on purpose: every build takes the latest patches of this Alpine release, and the
# upgrade also covers base packages the alpine image has not picked up yet. Runs as root
# because CI runners clone and run jobs as root. DL3001 flags `ssh -V`, a version check.
# hadolint ignore=DL3001,DL3018
RUN apk upgrade --no-cache \
    && apk add --no-cache git openssh-client python3 rsync \
    && git --version && ssh -V && python3 --version && rsync --version
