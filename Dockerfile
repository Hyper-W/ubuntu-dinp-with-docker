FROM ubuntu:latest

RUN apt-get update && apt-get install -y --no-install-recommends iptables fuse-overlayfs podman ca-certificates curl gnupg lsb-release \
    && mkdir -p /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" >> /etc/apt/sources.list.d/docker.list \
    && apt-get update && apt-get install -y --no-install-recommends docker-ce-cli docker-compose-plugin docker-buildx-plugin \
    && apt-get remove -y --purge --autoremove curl gnupg lsb-release \
    && apt-get clean && rm -rf /var/lib/apt/lists/

ENV PATH=$PATH:/usr/libexec/docker/cli-plugins/

ENTRYPOINT [ "podman", "system", "service", "--time=0", "unix:///var/run/docker.sock" ]