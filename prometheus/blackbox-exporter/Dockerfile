#
# NOTE: THIS DOCKERFILE IS GENERATED VIA "apply-templates.sh"
#
# PLEASE DO NOT EDIT IT DIRECTLY.
#

FROM alpine:3.23

RUN apk add --no-cache ca-certificates

WORKDIR /opt/blackbox-exporter
ENV PATH /opt/blackbox-exporter:$PATH

# https://github.com/prometheus/blackbox_exporter/releases
ENV BLACKBOX_EXPORTER_VERSION 0.30.0

RUN set -ex; \
	\
	apkArch="$(apk --print-arch)"; \
	case "$apkArch" in \
		aarch64) promArch='arm64'   ;; \
		armhf)   promArch='armv6'   ;; \
		armv7)   promArch='armv7'   ;; \
		ppc64le) promArch='ppc64le' ;; \
		riscv64) promArch='riscv64' ;; \
		s390x)   promArch='s390x'   ;; \
		x86)     promArch='386'     ;; \
		x86_64)  promArch='amd64'   ;; \
		*) echo >&2 "error: unsupported arch: $apkArch"; exit 1 ;; \
	esac; \
	\
	filename="blackbox_exporter-${BLACKBOX_EXPORTER_VERSION}.linux-$promArch.tar.gz"; \
	case "$filename" in \
		'blackbox_exporter-0.30.0.linux-386.tar.gz') sha256='b7d6c3b8ca97efdabaa7f2c2700cb1af8e3269bc648ab34c96f391344a2a9652' ;; \
		'blackbox_exporter-0.30.0.linux-amd64.tar.gz') sha256='91a606bba48670aa51ec451180758c9ceaf64beacfc4fc7b717b74a25338845c' ;; \
		'blackbox_exporter-0.30.0.linux-arm64.tar.gz') sha256='ce1ded666c258996aa6370aa30425206d1bac49ee8da9d3b93f80f21a60b2311' ;; \
		'blackbox_exporter-0.30.0.linux-armv5.tar.gz') sha256='f68366f6eb8651e671449feab43e654b75cbf33be3e41e77d48d19d3902d251b' ;; \
		'blackbox_exporter-0.30.0.linux-armv6.tar.gz') sha256='77c0ec7e216f33dfe30b3fb5235d031ca3719b84b6499d438538fd9a2791fb4b' ;; \
		'blackbox_exporter-0.30.0.linux-armv7.tar.gz') sha256='0393bfae8003111ac956f6f0453b38073602ef55ce804dff9f7d4877ddfe85ce' ;; \
		'blackbox_exporter-0.30.0.linux-mips.tar.gz') sha256='d0f5d8c253bbd71cb8b08fe684863cedca00e9bb2fdd26dbcf8b7b375cc9b370' ;; \
		'blackbox_exporter-0.30.0.linux-mips64.tar.gz') sha256='7ff273c33d5dafe55e1cf4f4bd6f4dde3863aa1db01359138a6f01bf21e2ad9e' ;; \
		'blackbox_exporter-0.30.0.linux-mips64le.tar.gz') sha256='40cfff1b5814a444cf9331d0fcc03bc37cf59687bf52596c09ac01441a94846a' ;; \
		'blackbox_exporter-0.30.0.linux-mipsle.tar.gz') sha256='d834b606f2f66cf1a8098104a29e3952499ccbe36ce8aa550fd2c145c1458fee' ;; \
		'blackbox_exporter-0.30.0.linux-ppc64.tar.gz') sha256='64f02699966bdedb357ef186b3ffe20d3a5b5c475e2b14ce8f0b24799f298373' ;; \
		'blackbox_exporter-0.30.0.linux-ppc64le.tar.gz') sha256='f489bbea71c5439f7f3322d3160224a96abb3e87effc47654acd67cef16c6a50' ;; \
		'blackbox_exporter-0.30.0.linux-riscv64.tar.gz') sha256='bd8079281fc153d160e00b1706de865ada329638b3928f3f2947ccbdfe8a9c00' ;; \
		'blackbox_exporter-0.30.0.linux-s390x.tar.gz') sha256='7456d06f96b2e28826dc7a37c90f56ea5e7431f639b7c1d765668fa3278d78b9' ;; \
		*) echo >&2 "error: unknown file: $filename"; exit 1 ;; \
	esac; \
	wget -O /tmp/blackbox-exporter.tar.gz "https://github.com/prometheus/blackbox_exporter/releases/download/v${BLACKBOX_EXPORTER_VERSION}/$filename"; \
	echo "$sha256 */tmp/blackbox-exporter.tar.gz" | sha256sum -c -; \
	\
	tar \
		--extract \
		--file /tmp/blackbox-exporter.tar.gz \
		--strip-components 1 \
		--verbose \
	; \
	rm /tmp/blackbox-exporter.tar.gz; \
	\
	blackbox_exporter --version

VOLUME /opt/blackbox-exporter/data

EXPOSE 9115
CMD ["blackbox_exporter"]
