#!/bin/bash
# Same locale key as the host, so an image tree and the host hit each other's
# ccache entries.
#
# ccache hashes LANG, LC_ALL, LC_CTYPE and LC_MESSAGES into every key. xstage
# starts the chroot with LC_ALL=C.UTF-8 and portage splits that into each
# LC_* variable, so an image build carries LC_CTYPE=C.UTF-8. A host build has
# only LANG (pl_PL.UTF-8) and portage's LC_MESSAGES; LC_CTYPE is unset there.
# One variable apart = every key differs: the trees that bind the host's
# cache never shared an object with it (measured 2026-12-15 on amdkdehard,
# qtwebengine 6.11.3: 0 hits; the same compile replayed without LC_CTYPE hit
# the host's entry).
#
# Opt-in per cache directory: the hook acts only when ${CCACHE_DIR}/host-locale
# exists (create it in a cache that is shared with the host; the private
# caches of intelhard and corehard stay as they are and keep their entries).
# LC_CTYPE is dropped only when it is C.UTF-8 and the LANG locale is generated
# in this root with the same charset, so the build then runs under the locale
# the host uses and nothing falls back to "C".
# Never in the depend phase: portage sources the ebuild for metadata there and the
# `locale` call ends that phase with exit 1, which masks every ebuild without a
# metadata cache entry as "corruption" (meteorjson::stuff in nvidiahard, 2026-12-22).
CcacheLocale() {
	[[ ${EBUILD_PHASE-} != depend ]] || return 0
	[[ -n ${CCACHE_DIR-} && -e ${CCACHE_DIR}/host-locale ]] || return 0
	[[ ${LC_CTYPE-} == C.UTF-8 && -z ${LC_ALL-} && -n ${LANG-} ]] || return 0
	[[ ${LANG} != C.UTF-8 ]] || return 0
	[[ $(LC_ALL=${LANG} locale charmap 2>/dev/null) == UTF-8 ]] || return 0
	unset LC_CTYPE
}

BashrcdPhase all CcacheLocale
