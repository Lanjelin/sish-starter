#!/bin/sh
set -eu

cert_name="${DNSROBOCERT_CERTIFICATE_NAME:?DNSROBOCERT_CERTIFICATE_NAME is required}"
source_dir="/etc/letsencrypt/live/${cert_name}"
target_dir="/ssl"

mkdir -p "${target_dir}"

# Write through temp files first so sish never sees a half-written cert.
tmp_crt="${target_dir}/${cert_name}.crt.tmp"
tmp_key="${target_dir}/${cert_name}.key.tmp"

install -m 0644 "${source_dir}/fullchain.pem" "${tmp_crt}"
install -m 0600 "${source_dir}/privkey.pem" "${tmp_key}"

mv -f "${tmp_crt}" "${target_dir}/${cert_name}.crt"
mv -f "${tmp_key}" "${target_dir}/${cert_name}.key"
