set -e

# Download a Procursus bootstrap, skipping the transfer when a complete copy is
# already sitting next to this script. apt.procurs.us is slow enough that a
# re-run otherwise re-pulls ~20 MiB per archive for nothing.
download() {
	local url="$1"
	local output="$2"

	if [ -s "$output" ] && tar --use-compress-program="zstd -d" -tf "$output" >/dev/null 2>&1; then
		echo "${output} already present, skipping"
		return
	fi

	curl -L --retry 3 --retry-delay 5 -C - "$url" --output "$output"
}

download https://apt.procurs.us/bootstraps/1800/bootstrap-iphoneos-arm64.tar.zst bootstrap_1800.tar.zst
download https://apt.procurs.us/bootstraps/1900/bootstrap-iphoneos-arm64.tar.zst bootstrap_1900.tar.zst
