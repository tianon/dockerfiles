#
# NOTE: THIS DOCKERFILE IS GENERATED VIA "apply-templates.sh"
#
# PLEASE DO NOT EDIT IT DIRECTLY.
#

FROM debian:trixie-slim

# runtime deps
RUN set -eux; \
	apt-get update; \
	apt-get install -y --no-install-recommends \
		ca-certificates \
		wget \
	; \
	apt-get dist-clean

# https://github.com/docker/docker/tree/HEAD/hack/dind
ENV DIND_COMMIT 8d9e3502aba39127e4d12196dae16d306f76993d
# https://github.com/docker/docker/commit/8d9e3502aba39127e4d12196dae16d306f76993d -- 2025-03-26T12:11:44.000Z (@1742991104)
RUN set -eux; \
	wget -O /usr/local/bin/dind "https://github.com/docker/docker/raw/${DIND_COMMIT}/hack/dind"; \
	sh -n /usr/local/bin/dind; \
	chmod +x /usr/local/bin/dind

# https://github.com/opencontainers/runc/releases
ENV RUNC_VERSION 1.6.1
RUN set -eux; \
	dpkgArch="$(dpkg --print-architecture)"; \
	case "$dpkgArch" in \
		'amd64') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.amd64'; sha256='6365b6142b042ad76e8bee7e9d2e55713f6ff67e7a764590257fc70b1a63fac8' ;; \
		'i386') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.386'; sha256='6fe276dcfb4941960678b8115c3e072a59dd31e3142ccb371cc90acda73cbe6e' ;; \
		'arm64') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.arm64'; sha256='ee5749fa3e7478e8579c4c74db8d83f1a3636ce89f9527a83b573b468ab6eca5' ;; \
		'armhf') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.armhf'; sha256='0d422babc8d36911f6378fb9cefb4252ad3b47ea35970068e8221b415218bf67' ;; \
		'ppc64el') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.ppc64le'; sha256='d4a34f598642377d2f146535d65314d2bfabe14e911c791e6d8357d4ae6f1f84' ;; \
		'riscv64') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.riscv64'; sha256='35e5d4b1537332c90a4598e5c562f80cfaed7a7a50d8436e314ccc94b84420ca' ;; \
		's390x') url='https://github.com/opencontainers/runc/releases/download/v1.6.1/runc.s390x'; sha256='901a4bcb6d12108075a2186ed5a5fa3bd3257bb92ed4fafa515ea435db65f839' ;; \
		*) echo >&2 "error: unsupported architecture: '$dpkgArch'"; exit 1 ;; \
	esac; \
# TODO $url.asc (see https://github.com/opencontainers/runc/releases)
	wget -O /usr/local/bin/runc "$url" --progress=dot:giga; \
	echo "$sha256 */usr/local/bin/runc" | sha256sum --strict --check -; \
	chmod +x /usr/local/bin/runc; \
	runc --version

# https://github.com/containerd/containerd/releases
ENV CONTAINERD_VERSION 2.4.3
RUN set -eux; \
	dpkgArch="$(dpkg --print-architecture)"; \
	case "$dpkgArch" in \
		'amd64') url='https://github.com/containerd/containerd/releases/download/v2.4.3/containerd-2.4.3-linux-amd64.tar.gz'; sha256='6dd3ba14eaf09019fc38e75a37943f1465d042044587919e3423214775c46f3c' ;; \
		'arm64') url='https://github.com/containerd/containerd/releases/download/v2.4.3/containerd-2.4.3-linux-arm64.tar.gz'; sha256='31c76b73c798aab4917ffd8664df0b97e9f378ad217b1edde81cc3bff1bcf19b' ;; \
		'ppc64el') url='https://github.com/containerd/containerd/releases/download/v2.4.3/containerd-2.4.3-linux-ppc64le.tar.gz'; sha256='1b5e82f10afda28a27dd72e9e6ec0706f85ac4128067179ae5ddf62b001f3e26' ;; \
		'riscv64') url='https://github.com/containerd/containerd/releases/download/v2.4.3/containerd-2.4.3-linux-riscv64.tar.gz'; sha256='e7cb547d8164095c4709bcd856e9e1aad824de7e2b29f0b9fce877d8edc34f3d' ;; \
		's390x') url='https://github.com/containerd/containerd/releases/download/v2.4.3/containerd-2.4.3-linux-s390x.tar.gz'; sha256='96292dff1540d659553960076c10b9f3bd1aa550cf96641280c5ee3c98156bdd' ;; \
		*) echo >&2 "error: unsupported architecture: '$dpkgArch'"; exit 1 ;; \
	esac; \
	wget -O containerd.tar.gz "$url" --progress=dot:giga; \
	echo "$sha256 *containerd.tar.gz" | sha256sum --strict --check -; \
	tar -xvf containerd.tar.gz -C /usr/local/; \
	rm containerd.tar.gz; \
	containerd --version

RUN set -eux; \
	mkdir -p /run/containerd /var/lib/containerd; \
	chmod 1777 /run/containerd /var/lib/containerd

VOLUME /var/lib/containerd

# add an entrypoint that does clever things if the container is run as non-root (cannot run containers, but content/image stores should work fine)
COPY docker-entrypoint.sh /usr/local/bin/
ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["containerd"]

# the entrypoint will try to automatically determine intent based on uid/gid (and include the "dind" wrapper automatically)
# if it does not, use "docker run ... dind containerd" if you want to run real containers (with "--privileged")
