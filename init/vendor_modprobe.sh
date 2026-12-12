#! /vendor/bin/sh
#=============================================================================
# Copyright (c) 2019-2022 Qualcomm Technologies, Inc.
# All Rights Reserved.
# Confidential and Proprietary - Qualcomm Technologies, Inc.
#=============================================================================

VENDOR_DIR="/vendor/lib/modules"
VENDOR_DLKM_DIR="/vendor_dlkm/lib/modules"

MODPROBE="/vendor/bin/modprobe"

# vendor modules partition could be /vendor/lib/modules or /vendor_dlkm/lib/modules
POSSIBLE_DIRS="${VENDOR_DLKM_DIR} ${VENDOR_DIR}"
audio_arch=`getprop ro.boot.audio`

for dir in ${POSSIBLE_DIRS} ;
do
	if [ ! -e ${dir}/modules.load ]; then
		continue
	fi

	if [ "$audio_arch" == "audioreach" ]; then
		if [ -e ${dir}/modules.audio.ar.blocklist ]; then
			audio_blocklist_expr="$(sed -n -e 's/blocklist \(.*\)/\1/p' ${dir}/modules.audio.ar.blocklist | sed -e 's/-/_/g' -e 's/^/-e /')"
		fi
	else
		if [ -e ${dir}/modules.audio.legacy.blocklist ]; then
			audio_blocklist_expr="$(sed -n -e 's/blocklist \(.*\)/\1/p' ${dir}/modules.audio.legacy.blocklist | sed -e 's/-/_/g' -e 's/^/-e /')"
		fi
	fi

	# Use pattern if block list is empty so that all modules pass through grep below
	if [ "X${audio_blocklist_expr}" = "X" ]; then
		audio_blocklist_expr="-e %"
	fi

	if [ -e ${dir}/modules.blocklist ]; then
		blocklist_expr="$(sed -n -e 's/blocklist \(.*\)/\1/p' ${dir}/modules.blocklist | sed -e 's/-/_/g' -e 's/^/-e /')"
	fi

	# Use pattern if block list is empty so that all modules pass through grep below
	if [ "X${blocklist_expr}" = "X" ]; then
		blocklist_expr="-e %"
	fi

	# Filter out modules in blocklist - we would see unnecessary errors otherwise
	load_modules=$(sed = ${dir}/modules.load | sed 'N;s/\n/\t/' | sort -uk2 | sort -nk1 | cut -f2- | grep -w -v ${blocklist_expr} | grep -w -v ${audio_blocklist_expr})
	set -- ${load_modules}
	[ "$#" -gt 0 ] || continue
	if ! "${MODPROBE}" -b -s -d "${dir}" -a "$1" > /dev/null; then
		echo "Cannot load $1 from ${dir}" >&2
		continue
	fi
	shift

	# Keep one probe per module without losing completed jobs in the shell.
	printf '%s\n' "$@" | xargs -r -P 0 -n 1 "${MODPROBE}" -b -d "${dir}" -a >/dev/null || {
		echo "Failed to load vendor modules from ${dir}" >&2
		exit 1
	}

	setprop vendor.all.modules.ready 1
	exit $?
done

echo "No usable vendor module list in ${POSSIBLE_DIRS}" >&2
exit 1
