#
# NOTE: THIS DOCKERFILE IS GENERATED VIA "apply-templates.sh"
#
# PLEASE DO NOT EDIT IT DIRECTLY.
#

FROM alpine:3.23

RUN apk add --no-cache bash ca-certificates

WORKDIR /opt/prometheus
ENV PATH /opt/prometheus:$PATH

# https://github.com/prometheus/prometheus/releases
ENV PROMETHEUS_VERSION 3.17.0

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
	filename="prometheus-${PROMETHEUS_VERSION}.linux-${promArch}.tar.gz"; \
	case "$filename" in \
		'prometheus-3.17.0.linux-386.tar.gz') sha256='623cdf65c441a05f264796adbfa379fa6a70da75569c085976ef87381512aabf' ;; \
		'prometheus-3.17.0.linux-amd64.tar.gz') sha256='9a73a05033c76ccec9dba2285eabdd897d347186908fa79417356f915fdb9427' ;; \
		'prometheus-3.17.0.linux-arm64.tar.gz') sha256='149efa3659ecb9b656f49ed1c3f6527e5d069730a0f7f54e072afa8f2377ae04' ;; \
		'prometheus-3.17.0.linux-armv5.tar.gz') sha256='0262bd17f31de2b36034ad0b257653ccdca8fd2314ae34925a7500b778c58c3a' ;; \
		'prometheus-3.17.0.linux-armv6.tar.gz') sha256='9716c67355f6529aca84d110fa9c47e97657bc5901d5826fe77457fa709add87' ;; \
		'prometheus-3.17.0.linux-armv7.tar.gz') sha256='36b49e63dd656bd6fb0490983f2ee5a6944a1e52abcf35e405a8cd6271bbe121' ;; \
		'prometheus-3.17.0.linux-mips.tar.gz') sha256='7552293854b755586b893663b662a0dc49543223a0d65dd5daec0626d5e7b0e5' ;; \
		'prometheus-3.17.0.linux-mips64.tar.gz') sha256='46bf2483bcd1904d3f9fd90afe9ce279759a88b193620c3ff4c15071a8cf4145' ;; \
		'prometheus-3.17.0.linux-mips64le.tar.gz') sha256='3e7bf05095688f5ea95573641ca70abcd9f3882ee9a8007830bc8d48afb823e0' ;; \
		'prometheus-3.17.0.linux-mipsle.tar.gz') sha256='bbd4d400311903a482dc2f3b9db990ca12ab92d0d0c7429edb5cfc2a9c654521' ;; \
		'prometheus-3.17.0.linux-ppc64.tar.gz') sha256='3dac8b46833d03bee4c2fd4e23b506c7c26e72afc4ba0272d8c7d820cc4da066' ;; \
		'prometheus-3.17.0.linux-ppc64le.tar.gz') sha256='06cc8c69ce4aabd5616cab1f62fe1c5966331b664bc980e80596d6093f4ec8ed' ;; \
		'prometheus-3.17.0.linux-riscv64.tar.gz') sha256='a19004dc4ee9c22f5df3a530fcbc57caadc46f6e1273ee54cc4887e207a52aad' ;; \
		'prometheus-3.17.0.linux-s390x.tar.gz') sha256='793e17b679b34555a0cec2d89124c783fa71622c28a98e04e107f318e31535e9' ;; \
		*) echo >&2 "error: unknown file: $filename"; exit 1 ;; \
	esac; \
	wget -O /tmp/prom.tar.gz "https://github.com/prometheus/prometheus/releases/download/v${PROMETHEUS_VERSION}/$filename"; \
	echo "$sha256 */tmp/prom.tar.gz" | sha256sum -c -; \
	\
	tar \
		--extract \
		--file /tmp/prom.tar.gz \
		--strip-components 1 \
		--verbose \
	; \
	rm /tmp/prom.tar.gz; \
	\
	prometheus --version

VOLUME /opt/prometheus/data
EXPOSE 9090

COPY docker-entrypoint.sh /usr/local/bin/
ENTRYPOINT ["docker-entrypoint.sh"]
CMD []
