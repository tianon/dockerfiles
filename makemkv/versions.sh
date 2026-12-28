#!/usr/bin/env bash
set -Eeuo pipefail

[ -e versions.json ]

{
	version="$(
		curl -fsSL 'https://makemkv.com/download/' \
			| grep -oE 'makemkv-sha-[0-9.]+.txt' \
			| sed -r 's!^makemkv-sha-|[.]txt$!!g'
	)"
	[ -n "$version" ]
} || {
	url="$(
		curl -fsSL 'https://forum.makemkv.com/forum/viewtopic.php?f=3&t=224' \
			| grep -oE 'href="https?://[^"]+/makemkv-bin-[^"]+.tar.gz"' \
			| cut -d'"' -f2
	)"
	[ -n "$url" ]
	version="$(basename "$url" | sed -r 's!^makemkv-bin-|[.]tar[.]gz$!!g')"
	[ -n "$version" ]
}
export version

echo >&2 "makemkv: $version"

# the download page can name a version whose files are not there, so make sure of everything the Dockerfile downloads
for file in "makemkv-sha-$version.txt" "makemkv-oss-$version.tar.gz" "makemkv-bin-$version.tar.gz"; do
	url="https://www.makemkv.com/download/$file"
	# (a "HEAD" request, which "curl" retries when the failure is transient and "wget --spider" does not)
	if ! curl -fsSLI --retry 5 -o /dev/null "$url"; then
		echo >&2 "error: makemkv $version: failed to check $url"
		exit 1
	fi
done

jq -nS '{ version: env.version }' > versions.json
