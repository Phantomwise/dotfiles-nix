#!/usr/bin/env bash

export NIX_PAGER=cat

mapfile -t paths < <(nix-store -qR /run/current-system | grep -- "-.*$1")
(( ${#paths[@]} )) || { echo "not found: $1" >&2; exit 1; }

for p in "${paths[@]}"; do
	echo "== ${p#/nix/store/*-}"
	nix-store -q --tree "$p"
	echo
done
