#
# NOTE: THIS DOCKERFILE IS GENERATED VIA "apply-templates.sh"
#
# PLEASE DO NOT EDIT IT DIRECTLY.
#

FROM alpine:3.23

RUN apk add --no-cache ca-certificates

# https://github.com/vultr/vultr-cli/releases
ENV VULTR_CLI_VERSION 3.12.0

RUN set -eux; \
	\
	apkArch="$(apk --print-arch)"; \
	case "$apkArch" in \
		'x86_64') url='https://github.com/vultr/vultr-cli/releases/download/v3.12.0/vultr-cli_v3.12.0_linux_amd64.tar.gz'; sha256='18f33787c77caea7df3509237c52b991ea900295abc1f091483452f52bda7968' ;; \
		'armhf') url='https://github.com/vultr/vultr-cli/releases/download/v3.12.0/vultr-cli_v3.12.0_linux_arm32-v6.tar.gz'; sha256='ab58f51070fb1b31519bc4429fea3c96bb414606f2e08032d46d8e46697bf9e3' ;; \
		'armv7') url='https://github.com/vultr/vultr-cli/releases/download/v3.12.0/vultr-cli_v3.12.0_linux_arm32-v7.tar.gz'; sha256='6df2bcc1b2323974244d63843aa9887a858ada61dfa74d92780e4b2d973bea44' ;; \
		'aarch64') url='https://github.com/vultr/vultr-cli/releases/download/v3.12.0/vultr-cli_v3.12.0_linux_arm64.tar.gz'; sha256='9cac36ad8ff8e8ef3dc7aad959b520bcbe537f76f0461b608ced68285fe643b9' ;; \
		*) echo >&2 "error: unsupported architecture: '$apkArch'"; exit 1 ;; \
	esac; \
	\
	wget -O vultr.tgz "$url"; \
	echo "$sha256 *vultr.tgz" | sha256sum -c -; \
	\
	tar -xvf vultr.tgz -C /usr/local/bin; \
	rm vultr.tgz; \
	\
	VULTR_API_KEY=fake vultr-cli version

CMD ["vultr-cli", "--help"]
