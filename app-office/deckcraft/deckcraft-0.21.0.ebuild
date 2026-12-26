# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	accesskit@0.25.2
	accesskit_atspi_common@0.21.0
	accesskit_consumer@0.39.3
	accesskit_ios@0.2.1
	accesskit_macos@0.27.3
	accesskit_unix@0.24.0
	accesskit_windows@0.35.1
	accesskit_winit@0.34.1
	adler2@2.0.1
	ahash@0.8.12
	aho-corasick@1.1.5
	aligned-vec@0.6.4
	aligned@0.4.3
	alloc-no-stdlib@3.0.0
	alloc-stdlib@0.3.0
	allocator-api2@0.2.21
	alsa-sys@0.4.0
	alsa@0.11.0
	ambient-authority@0.0.2
	android-activity@0.6.1
	android-properties@0.2.2
	android_system_properties@0.1.6
	annotate-snippets@0.11.5
	anstyle@1.0.14
	anyhow@1.0.104
	arbitrary@1.5.0
	arboard@3.7.0
	arg_enum_proc_macro@0.3.4
	arrayref@0.3.9
	arrayvec@0.7.8
	as-raw-xcb-connection@1.0.1
	as-slice@0.2.1
	ash@0.38.0+1.3.281
	async-broadcast@0.7.2
	async-channel@2.5.0
	async-executor@1.14.0
	async-io@2.6.0
	async-lock@3.4.2
	async-process@2.5.0
	async-recursion@1.2.0
	async-signal@0.2.14
	async-task@4.7.1
	async-trait@0.1.92
	atomic-waker@1.1.2
	atspi-common@0.13.0
	atspi-proxies@0.13.0
	atspi@0.29.0
	autocfg@1.5.1
	av-scenechange@0.14.1
	av1-grain@0.2.5
	aws-lc-rs@1.19.0
	aws-lc-sys@0.47.0
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bindgen@0.72.1
	bit-set@0.10.0
	bit-vec@0.9.1
	bitflags@1.3.2
	bitflags@2.13.2
	bitstream-io@4.10.0
	block-buffer@0.10.4
	block2@0.5.1
	block2@0.6.2
	blocking@1.7.0
	brotli-decompressor@6.4.1
	brotli@9.1.3
	built@0.8.1
	bumpalo@3.20.3
	bytemuck@1.25.2
	bytemuck_derive@1.12.1
	byteorder-lite@0.1.0
	byteorder@1.5.1
	bytes@1.12.1
	calendrical_calculations@0.2.4
	calloop-wayland-source@0.3.0
	calloop-wayland-source@0.4.1
	calloop@0.13.0
	calloop@0.14.5
	cap-primitives@4.0.3
	cast@0.3.0
	cc@1.6.0
	cexpr@0.6.0
	cfg-expr@0.20.11
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	cgl@0.3.2
	chacha20@0.10.2
	chrono@0.4.45
	clang-sys@1.9.1
	clipboard-win@5.4.1
	cmake@0.1.58
	cmpv2@0.2.0
	cms@0.2.3
	cobs@0.3.0
	codespan-reporting@0.13.1
	color@0.3.3
	color_quant@1.1.0
	colored@2.2.0
	combine@4.6.8
	concurrent-queue@2.5.0
	const-oid@0.9.6
	cookie-factory@0.3.3
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-foundation@0.9.4
	core-graphics-types@0.1.3
	core-graphics@0.23.2
	core_detect@1.0.0
	core_maths@0.1.1
	coreaudio-rs@0.14.2
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crc32fast@1.5.2
	crmf@0.2.0
	crossbeam-channel@0.5.17
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crunchy@0.2.4
	crypto-common@0.1.7
	cursor-icon@1.2.0
	curve25519-dalek-derive@0.1.1
	curve25519-dalek@4.1.3
	dasp_sample@0.11.0
	data-url@0.3.2
	der@0.7.10
	der_derive@0.7.3
	deranged@0.5.9
	derive_arbitrary@1.5.0
	dify@0.8.0
	digest@0.10.7
	dirs-sys@0.5.0
	dirs@7.0.0
	dispatch2@0.3.1
	dispatch@0.2.0
	displaydoc@0.2.7
	dlib@0.5.3
	document-features@0.2.12
	downcast-rs@1.2.1
	dpi@0.1.2
	drm-ffi@0.9.1
	drm-fourcc@2.2.0
	drm-sys@0.8.1
	drm@0.14.1
	drm@0.15.0
	dunce@1.0.5
	ed25519-dalek@2.2.0
	ed25519@2.2.3
	either@1.19.0
	embedded-io@0.4.0
	embedded-io@0.6.1
	encoding_rs@0.8.42
	endi@1.1.1
	enum-primitive-derive@0.3.0
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	equator-macro@0.4.2
	equator@0.4.2
	equivalent@1.0.2
	errno@0.3.14
	error-code@3.4.0
	euclid@0.22.14
	event-listener-strategy@0.5.4
	event-listener@5.4.2
	extended@0.1.0
	fastrand@2.5.0
	fax@0.2.7
	fdeflate@0.3.7
	fearless_simd@0.4.1
	fiat-crypto@0.2.9
	filetime@0.2.29
	find-msvc-tools@0.1.14
	fixed_decimal@0.7.3
	fixedbitset@0.5.7
	flagset@0.4.7
	flate2@1.1.10
	float-cmp@0.9.0
	fmt-derive-proc@0.1.2
	fmt-derive@0.1.2
	fmv-macos-events@0.1.0
	fnv@1.0.7
	foldhash@0.1.5
	foldhash@0.2.0
	font-types@0.11.3
	font-types@0.12.6
	fontique@0.11.1
	foreign-types-macros@0.2.4
	foreign-types-shared@0.3.1
	foreign-types@0.5.0
	form_urlencoded@1.2.2
	fs-set-times@0.20.3
	fs_extra@1.3.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-lite@2.6.1
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	gbm-sys@0.4.0
	gbm@0.18.0
	generic-array@0.14.7
	gethostname@1.1.0
	getopts@0.2.24
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.3
	gif@0.14.2
	gl@0.14.0
	gl_generator@0.14.0
	glifo@0.3.0
	glob@0.3.4
	glow@0.17.0
	glutin-winit@0.5.0
	glutin@0.32.3
	glutin_egl_sys@0.7.1
	glutin_glx_sys@0.6.1
	glutin_wgl_sys@0.6.1
	gpu-allocator@0.28.0
	guillotiere@0.7.0
	h2@0.4.21
	half@2.7.1
	harfrust@0.12.0
	harfrust@0.13.3
	hashbrown@0.15.5
	hashbrown@0.16.1
	hashbrown@0.17.1
	hayro-ccitt@0.4.0
	hayro-jbig2@0.3.1
	hayro-jpeg2000@0.3.5
	hayro-syntax@0.7.2
	heck@0.5.0
	hermit-abi@0.5.3
	hex@0.4.3
	hmac@0.12.1
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.5.0
	httparse@1.10.1
	hyper-rustls@0.27.10
	hyper-util@0.1.21
	hyper@1.13.0
	hypher@0.1.8
	i_float@5.0.0
	i_key_sort@0.12.0
	i_overlay@9.1.0
	i_shape@5.0.0
	i_tree@0.20.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_calendar@2.3.0
	icu_collator@2.3.1
	icu_collections@2.3.0
	icu_datetime@2.3.0
	icu_decimal@2.3.0
	icu_locale_core@2.3.0
	icu_locale_fallback@2.3.0
	icu_locale_fallback_data@2.3.0
	icu_normalizer@2.3.0
	icu_normalizer_data@2.3.0
	icu_pattern@0.5.0
	icu_plurals@2.3.0
	icu_properties@2.3.0
	icu_properties_data@2.3.0
	icu_provider@2.3.1
	icu_provider_adapters@2.3.0
	icu_provider_blob@2.3.0
	icu_time@2.3.0
	idna@1.1.0
	idna_adapter@1.2.2
	image-webp@0.2.4
	image@0.25.10
	imagesize@0.14.0
	imagesize@0.15.0
	indexmap@2.14.2
	interpolate_name@0.2.4
	inventory@0.3.25
	io-extras@0.19.0
	io-lifetimes@2.0.4
	io-lifetimes@3.0.1
	ipnet@2.12.3
	is-docker@0.2.0
	is-wsl@0.4.0
	itertools@0.13.0
	itertools@0.14.0
	itertools@0.15.0
	itoa@1.0.18
	jni-macros@0.22.4
	jni-sys-macros@0.4.1
	jni-sys@0.3.1
	jni-sys@0.4.1
	jni@0.22.4
	jobserver@0.1.35
	js-sys@0.3.106
	keyboard-types@0.8.3
	khronos-egl@6.0.0
	khronos_api@3.1.0
	kittest@0.5.0
	kurbo@0.13.1
	lazy_static@1.5.1
	libc@0.2.190
	libfuzzer-sys@0.4.13
	libloading@0.8.9
	libm@0.2.16
	libredox@0.1.25
	libspa-sys@0.10.1
	libspa@0.10.1
	libwayshot-xcap@0.3.3
	linebender_resource_handle@0.1.1
	linesweeper@0.5.0
	linux-raw-sys@0.12.1
	linux-raw-sys@0.4.15
	linux-raw-sys@0.9.4
	litemap@0.8.3
	litrs@1.0.0
	lock_api@0.4.14
	log@0.4.34
	lru-slab@0.1.3
	mach2@0.6.0
	maybe-owned@0.3.4
	maybe-rayon@0.1.1
	md-5@0.10.6
	memchr@2.8.3
	memmap2@0.9.11
	memoffset@0.9.1
	memory-stats@1.2.0
	mime@0.3.18
	minicov@0.3.8
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	moxcms@0.8.1
	muda@0.21.2
	multiversion_no_op@1.0.0
	naga-types@30.0.1
	naga@30.0.1
	ndk-context@0.1.1
	ndk-sys@0.6.0+11769913
	ndk@0.9.0
	new_debug_unreachable@1.0.6
	nix@0.31.3
	no_std_io2@0.9.4
	nohash-hasher@0.2.0
	nom@7.1.3
	nom@8.0.0
	noop_proc_macro@0.3.0
	nu-ansi-term@0.50.3
	num-bigint@0.4.8
	num-conv@0.2.2
	num-derive@0.4.2
	num-integer@0.1.47
	num-rational@0.4.2
	num-traits@0.2.19
	num_enum@0.7.6
	num_enum_derive@0.7.6
	objc-sys@0.3.5
	objc2-app-kit@0.2.2
	objc2-app-kit@0.3.2
	objc2-audio-toolbox@0.3.2
	objc2-av-foundation@0.3.2
	objc2-avf-audio@0.3.2
	objc2-cloud-kit@0.2.2
	objc2-cloud-kit@0.3.2
	objc2-contacts@0.2.2
	objc2-core-audio-types@0.3.2
	objc2-core-audio@0.3.2
	objc2-core-data@0.2.2
	objc2-core-data@0.3.2
	objc2-core-foundation@0.3.2
	objc2-core-graphics@0.3.2
	objc2-core-image@0.2.2
	objc2-core-image@0.3.2
	objc2-core-location@0.2.2
	objc2-core-media@0.3.2
	objc2-core-text@0.3.2
	objc2-core-video@0.3.2
	objc2-encode@4.1.0
	objc2-foundation@0.2.2
	objc2-foundation@0.3.2
	objc2-image-io@0.3.2
	objc2-io-surface@0.3.2
	objc2-link-presentation@0.2.2
	objc2-media-toolbox@0.3.2
	objc2-metal@0.2.2
	objc2-metal@0.3.2
	objc2-quartz-core@0.2.2
	objc2-quartz-core@0.3.2
	objc2-symbols@0.2.2
	objc2-ui-kit@0.2.2
	objc2-ui-kit@0.3.2
	objc2-uniform-type-identifiers@0.2.2
	objc2-user-notifications@0.2.2
	objc2@0.5.3
	objc2@0.6.5
	once_cell@1.21.4
	oorandom@11.1.5
	open@5.4.4
	openssl-probe@0.2.1
	option-ext@0.2.0
	orbclient@0.3.55
	ordered-channel@1.2.0
	ordered-float@5.5.0
	ordered-stream@0.2.0
	os_pipe@1.2.3
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	parlance@0.1.1
	paste@1.0.15
	pastey@0.1.1
	pdf-writer@0.15.0
	pem-rfc7468@0.7.0
	pem@3.0.6
	peniko@0.6.1
	percent-encoding@2.3.2
	petgraph@0.8.3
	phf@0.14.0
	phf_generator@0.14.0
	phf_macros@0.14.0
	phf_shared@0.14.0
	pico-args@0.5.0
	pin-project-internal@1.1.13
	pin-project-lite@0.2.17
	pin-project@1.1.13
	piper@0.2.5
	pipewire-sys@0.10.1
	pipewire@0.10.1
	pkcs8@0.10.2
	pkg-config@0.3.34
	plain@0.2.3
	plist@1.10.3
	png@0.17.16
	png@0.18.1
	polling@3.11.0
	pollster@0.4.0
	pollster@1.0.1
	polycool@0.4.0
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	postcard@1.1.3
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppv-lite86@0.2.21
	presser@0.3.1
	proc-macro-crate@3.5.0
	proc-macro-error-attr@1.0.4
	proc-macro-error@1.0.4
	proc-macro2@1.0.107
	profiling-procmacros@1.0.18
	profiling@1.0.18
	pulseaudio@0.3.2
	pxfm@0.1.30
	quick-error@2.0.1
	quick-xml@0.41.0
	quick-xml@0.42.0
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.4
	rand@0.9.5
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.6.4
	rand_core@0.9.5
	rand_pcg@0.10.3
	range-alloc@0.1.5
	rav1e@0.8.1
	raw-window-handle@0.6.2
	raw-window-metal@1.1.0
	rayon-core@1.13.0
	rayon@1.12.0
	read-fonts@0.39.2
	read-fonts@0.41.0
	read-fonts@0.43.3
	read-fonts@0.44.0
	redox_syscall@0.4.1
	redox_syscall@0.5.18
	redox_syscall@0.9.4
	redox_users@0.5.3
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	renderdoc-sys@1.1.0
	reqwest@0.13.5
	resvg@0.48.1
	rfd@0.17.2
	rgb@0.8.53
	ring@0.17.14
	roxmltree@0.21.2
	rustc-hash@1.1.0
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rustix-linux-procfs@0.1.1
	rustix@0.38.44
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pki-types@1.15.1
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.16
	rustls@0.23.46
	rustversion@1.0.23
	rustybuzz@0.20.1
	ruzstd@0.9.1
	ryu-js@1.0.4
	ryu@1.0.23
	same-file@1.0.6
	schannel@0.1.30
	scoped-tls@1.0.1
	scopeguard@1.2.0
	security-framework-sys@2.17.0
	security-framework@3.7.0
	self_cell@1.3.0
	semver@1.0.28
	send_wrapper@0.6.0
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	serde_json_canonicalizer@0.3.2
	serde_repr@0.1.21
	serde_spanned@1.1.3
	serde_urlencoded@0.7.1
	sha1@0.10.7
	sha2@0.10.9
	shlex@1.3.0
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signature@2.2.0
	sigstore-bundle@0.6.6
	sigstore-crypto@0.6.6
	sigstore-merkle@0.6.6
	sigstore-rekor@0.6.6
	sigstore-trust-root@0.6.6
	sigstore-tsa@0.6.6
	sigstore-types@0.6.6
	sigstore-verify@0.6.6
	simd-adler32@0.3.10
	simd_cesu8@1.2.0
	simd_helpers@0.1.0
	simdutf8@0.1.5
	simplecss@0.2.2
	siphasher@1.0.4
	skrifa@0.42.1
	skrifa@0.44.0
	skrifa@0.47.0
	slab@0.4.12
	slotmap@1.1.1
	smallvec@1.16.2
	smithay-client-toolkit@0.19.2
	smithay-client-toolkit@0.20.0
	smithay-clipboard@0.7.3
	smol_str@0.2.2
	socket2@0.6.5
	spirv@0.4.0+sdk-1.4.341.0
	spki@0.7.3
	stable_deref_trait@1.2.1
	static_assertions@1.1.0
	strict-num@0.1.1
	strum@0.28.0
	strum_macros@0.28.0
	subsetter@0.2.6
	subtle@2.6.1
	svgtypes@0.16.2
	symphonia-bundle-flac@0.5.5
	symphonia-bundle-mp3@0.5.5
	symphonia-codec-aac@0.5.5
	symphonia-codec-adpcm@0.5.5
	symphonia-codec-alac@0.5.5
	symphonia-codec-pcm@0.5.5
	symphonia-codec-vorbis@0.5.5
	symphonia-core@0.5.5
	symphonia-format-caf@0.5.5
	symphonia-format-isomp4@0.5.5
	symphonia-format-mkv@0.5.5
	symphonia-format-ogg@0.5.5
	symphonia-format-riff@0.5.5
	symphonia-metadata@0.5.5
	symphonia-utils-xiph@0.5.5
	symphonia@0.5.5
	syn@1.0.109
	syn@2.0.119
	syn@3.0.6
	sync_wrapper@1.0.2
	synstructure@0.14.0
	sys-locale@0.3.2
	system-configuration-sys@0.6.0
	system-configuration@0.7.0
	system-deps@7.0.8
	tar@0.4.46
	target-lexicon@0.13.5
	tempfile@3.27.0
	termcolor@1.4.1
	thiserror-impl@1.0.69
	thiserror-impl@2.0.21
	thiserror@1.0.69
	thiserror@2.0.21
	thread_local@1.1.10
	tiff@0.11.3
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tiny-skia-path@0.12.0
	tiny-skia@0.12.0
	tinystr@0.8.4
	tinyvec@1.13.3
	tls_codec@0.4.2
	tls_codec_derive@0.4.2
	tokio-rustls@0.26.6
	tokio-util@0.7.20
	tokio@1.53.2
	toml@1.1.8+spec-1.1.0
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.15+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	tree_magic_mini@3.2.2
	try-lock@0.2.5
	ttf-parser@0.25.1
	type-map@0.5.1
	typed-path@0.13.0
	typeid@1.0.3
	typenum@1.20.1
	uds_windows@1.2.1
	unicode-bidi-mirroring@0.4.0
	unicode-bidi@0.3.18
	unicode-ccc@0.4.0
	unicode-general-category@1.1.0
	unicode-ident@1.0.26
	unicode-linebreak@0.1.5
	unicode-properties@0.1.4
	unicode-script@0.5.8
	unicode-segmentation@1.13.3
	unicode-width@0.2.2
	untrusted@0.7.1
	untrusted@0.9.0
	ureq-proto@0.6.5
	ureq@3.5.0
	url@2.5.8
	usvg@0.48.1
	utf16_iter@1.0.5
	utf8-zero@0.8.1
	utf8_iter@1.0.4
	uuid@1.27.0
	v_frame@0.3.9
	vello_common@0.2.0
	vello_cpu@0.2.0
	verifysign@1.0.1
	version-compare@0.2.1
	version_check@0.9.5
	walkdir@2.5.0
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-futures@0.4.79
	wasm-bindgen-macro-support@0.2.129
	wasm-bindgen-macro@0.2.129
	wasm-bindgen-shared@0.2.129
	wasm-bindgen-test-macro@0.3.79
	wasm-bindgen-test-shared@0.2.129
	wasm-bindgen-test@0.3.79
	wasm-bindgen@0.2.129
	wayland-backend@0.3.17
	wayland-client@0.31.15
	wayland-csd-frame@0.3.0
	wayland-cursor@0.31.14
	wayland-protocols-experimental@20250721.0.1
	wayland-protocols-misc@0.3.12
	wayland-protocols-plasma@0.3.12
	wayland-protocols-wlr@0.3.12
	wayland-protocols@0.32.13
	wayland-scanner@0.31.11
	wayland-server@0.31.14
	wayland-sys@0.31.11
	web-sys@0.3.106
	web-time@1.1.0
	webbrowser@1.2.4
	webpki-root-certs@1.0.11
	webpki-roots@1.0.12
	weezl@0.1.12
	wgpu-core-deps-apple@30.0.1
	wgpu-core-deps-emscripten@30.0.1
	wgpu-core-deps-wasm@30.0.1
	wgpu-core-deps-windows-linux-android@30.0.1
	wgpu-core@30.0.1
	wgpu-hal@30.0.1
	wgpu-naga-bridge@30.0.1
	wgpu-types@30.0.1
	wgpu@30.0.1
	widestring@1.2.1
	winapi-util@0.1.11
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-numerics@0.3.1
	windows-registry@0.6.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.52.0
	windows-sys@0.59.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows-threading@0.2.1
	windows@0.62.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@1.0.4
	winreg@0.55.0
	winresource@0.1.34
	winsafe@0.0.29
	winx@0.36.4
	wit-bindgen@0.57.1
	wl-clipboard-rs@0.9.4
	write-fonts@0.48.1
	write16@1.0.0
	writeable@0.6.4
	wuff@0.2.10
	x11-dl@2.21.0
	x11rb-protocol@0.13.2
	x11rb@0.13.2
	x509-cert@0.2.5
	x509-tsp@0.1.0
	xattr@1.7.0
	xcap@0.9.8
	xcb@1.7.1
	xcursor@0.3.11
	xkbcommon-dl@0.4.2
	xkeysym@0.2.1
	xml-rs@0.8.29
	xml@1.4.0
	xmp-writer@0.3.3
	y4m@0.8.0
	yeslogic-fontconfig-sys@6.0.2
	yoke-derive@0.8.4
	yoke@0.8.3
	zbus-lockstep-macros@0.5.2
	zbus-lockstep@0.5.2
	zbus@5.19.0
	zbus_macros@5.19.0
	zbus_names@4.3.4
	zbus_xml@5.2.1
	zcheapstr@1.1.0
	zerocopy-derive@0.8.61
	zerocopy@0.8.61
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.1
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.6
	zerovec@0.11.8
	zip@3.0.0
	zip@9.1.0
	zlib-rs@0.6.8
	zmij@1.0.23
	zopfli@0.8.3
	zune-core@0.5.3
	zune-jpeg@0.5.15
	zvariant@5.15.0
	zvariant_derive@5.15.0
	zvariant_utils@4.2.0
"

declare -A GIT_CRATES=(
	[cpal]='https://github.com/storytold/cpal;ec472292dccc9969d9dfe407adc605b5e61f1e04;cpal-%commit%'
	[craft]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/craft'
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/behavior'
	[craft-browse]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/browse'
	[craft-cfb]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/codepage'
	[craft-color-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/color-ui'
	[craft-control]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/control'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/control-protocol'
	[craft-deckcraft-format]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/deckcraft-format'
	[craft-dialogs]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/dialogs'
	[craft-docpath]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/docpath'
	[craft-draw]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/draw'
	[craft-drawingml]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/drawingml'
	[craft-flags]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-catalog'
	[craft-font-manager]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-manager'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-os-windows'
	[craft-font-store]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-store'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/fonts-build'
	[craft-gpu]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/gpu'
	[craft-host]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/i18n'
	[craft-imaging]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/imaging'
	[craft-keymap]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/keymap'
	[craft-layers]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/layers'
	[craft-mcp-server]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/mcp-server'
	[craft-media]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/media'
	[craft-menu]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/menu'
	[craft-metafile]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/metafile'
	[craft-mime]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/mime'
	[craft-nightly]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/nightly'
	[craft-opc]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/opc'
	[craft-pages]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pages'
	[craft-pdf]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/platform'
	[craft-pptx]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pptx'
	[craft-print]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/print'
	[craft-quit]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/quit'
	[craft-review]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/review'
	[craft-rtf]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/rtf'
	[craft-settings]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/settings'
	[craft-svg]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/svg'
	[craft-table]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/table'
	[craft-text]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/text'
	[craft-theme]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme'
	[craft-theme-editor]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme-editor'
	[craft-theme-store]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme-store'
	[craft-time]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/tracked'
	[craft-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-widgets'
	[craft-update]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/update'
	[craft-video]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/video'
	[craft-web-api]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/web-api'
	[craft-web-host]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/web-host'
	[craft-win32]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;64e7afd4d1483512385012c340ecaaaf0f3beb7f;winprint.rs-%commit%/crates/gdi'
	[craft-xml]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/zip'
	[ecolor]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/eframe'
	[egui]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui'
	[egui-wgpu]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui-winit'
	[egui_demo_lib]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_demo_lib'
	[egui_extras]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_glow'
	[egui_inspection]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_inspection'
	[egui_kittest]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_kittest'
	[egui_system_font_provider]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_system_font_provider'
	[emath]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/epaint_default_fonts'
	[krilla]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/vendor/krilla'
	[vectorcraft-geom]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/geom'
	[vectorcraft-pathops]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/pathops'
	[winit]='https://github.com/storytold/winit;0dfcec0eb62fda5904137a63a6dd0c3d83295f45;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;8ae097ef941b432b0e7671b1ec3a506800e65e57;winprint.rs-%commit%'
)

RUST_MIN_VER="1.95.0"
CRAFT_FONTS_COMMIT="37827adc41fd165f9a9234ac40f94dbad353aa69"
CRAFT_I18N_COMMIT="e388c15f1b3a5f0c4b6a8f7a9f1a2024f7aca832"

inherit artcraft desktop xdg

DESCRIPTION="Open-source native presentation app (PowerPoint alternative)"
HOMEPAGE="https://getartcraft.com/apps/deckcraft https://github.com/storytold/deckcraft"
SRC_URI="
	!binary? (
		https://github.com/storytold/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
		https://github.com/storytold/craft-fonts/archive/${CRAFT_FONTS_COMMIT}.tar.gz
			-> craft-fonts-${CRAFT_FONTS_COMMIT}.gh.tar.gz
		https://github.com/storytold/craft-i18n/archive/${CRAFT_I18N_COMMIT}.tar.gz
			-> craft-i18n-${CRAFT_I18N_COMMIT}.gh.tar.gz
		${CARGO_CRATE_URIS}
	)
	binary? (
		amd64? ( https://github.com/storytold/${PN}/releases/download/v${PV}/${P}-linux-x86_64.deb )
		arm64? ( https://github.com/storytold/${PN}/releases/download/v${PV}/${P}-linux-aarch64.deb )
		riscv? ( https://github.com/storytold/${PN}/releases/download/v${PV}/${P}-linux-riscv64.deb )
	)
"

LICENSE="|| ( Apache-2.0 MIT )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD BSD-2 Boost-1.0 CDLA-Permissive-2.0 ISC MIT MPL-2.0 OFL-1.1 UoI-NCSA
	UbuntuFontLicense-1.0 Unicode-3.0 ZLIB
"
LICENSE+=" Apache-2.0-with-LLVM-exceptions"
# ICC profiles embedded by the PDF writer.
LICENSE+=" CC0-1.0"

SLOT="0"
KEYWORDS="~amd64 ~arm64 ~riscv"

RDEPEND="
	dev-libs/wayland
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/vulkan-loader
	sys-apps/xdg-desktop-portal
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	x11-misc/xdg-utils
"
DEPEND="
	!binary? (
		${RDEPEND}
	)
"
BDEPEND="
	!binary? (
		dev-build/cmake
		virtual/pkgconfig
	)
"

DOCS=(
	README.md
	ATTRIBUTION.md
)

QA_FLAGS_IGNORED="usr/bin/${PN} usr/bin/${PN}-cli"

src_prepare() {
	default
	if use binary; then
		sed -i -e 's/^Keywords=presentation;/Keywords=/' \
			"usr/share/applications/ai.storyteller.${PN}.desktop" || die
		return
	fi

	sed -i -e 's/^Keywords=presentation;/Keywords=/' \
		"packaging/linux/ai.storyteller.${PN}.desktop" || die

	# Several Git revisions contain crates with identical names and versions.
	# Keep their lockfile identities with per-revision directory sources.
	local crate crate_uri commit crate_dir source_dir vendor_dir manifest
	local -A sources=()
	for crate in "${!GIT_CRATES[@]}"; do
		sed -i "/^${crate} = /d" "${ECARGO_HOME}/config.toml" || die
		IFS=';' read -r crate_uri commit crate_dir <<< "${GIT_CRATES[${crate}]}"
		crate_dir="${crate_dir//%commit%/${commit}}"
		source_dir="${WORKDIR}/${crate_dir%%/*}"
		crate_dir="${WORKDIR}/${crate_dir}"
		vendor_dir="${WORKDIR}/git-${commit}-vendor"
		mkdir -p "${vendor_dir}" || die
		manifest="${crate_dir}/Cargo.toml"
		# Directory sources must still find the original workspace for inheritance.
		if [[ ${crate_dir} != ${source_dir} ]] &&
			grep -Eq '(\.workspace[[:space:]]*=|workspace[[:space:]]*=[[:space:]]*true)' "${manifest}"; then
			sed -i "/^\[package\]/a workspace = \"${source_dir}\"" "${manifest}" || die
		fi
		printf '%s\n' '{"files":{},"package":null}' \
			> "${crate_dir}/.cargo-checksum.json" || die
		ln -s "${crate_dir}" "${vendor_dir}/${crate_dir##*/}" || die

		[[ ${sources[${commit}]} ]] && continue
		sources[${commit}]=1
		cat >> "${ECARGO_HOME}/config.toml" <<-EOF || die
			[source.git-${commit}]
			git = "${crate_uri}"
			rev = "${commit}"
			replace-with = "git-${commit}-vendor"

			[source.git-${commit}-vendor]
			directory = "${vendor_dir}"
		EOF
	done
}

src_configure() {
	use binary && return

	export CRAFT_FONTS_DIR="${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}"
	export CRAFT_FONTS_REQUIRED=1
	export CRAFT_I18N_DIR="${WORKDIR}/craft-i18n-${CRAFT_I18N_COMMIT}"
	export CRAFT_I18N_REQUIRED=1

	artcraft_src_configure --locked
}

src_compile() {
	use binary && return

	cargo_src_compile --package ${PN} --package ${PN}-cli
}

src_install() {
	if use binary; then
		artcraft_install_binary
		return
	fi

	dobin "$(cargo_target_dir)/${PN}" "$(cargo_target_dir)/${PN}-cli"

	domenu "packaging/linux/ai.storyteller.${PN}.desktop"

	insinto /usr/share/mime/packages
	newins "packaging/linux/ai.storyteller.${PN}.mime.xml" "ai.storyteller.${PN}.xml"

	sed -e "s/@VERSION@/${PV}/g" -e 's/@DATE@/2026-12-26/g' \
		"packaging/linux/ai.storyteller.${PN}.metainfo.xml.in" > "${T}/ai.storyteller.${PN}.metainfo.xml" || die
	insinto /usr/share/metainfo
	doins "${T}/ai.storyteller.${PN}.metainfo.xml"

	insinto /usr/share/icons
	doins -r assets/app-icon/hicolor

	einstalldocs
	newdoc "${WORKDIR}/craft-i18n-${CRAFT_I18N_COMMIT}/ATTRIBUTION.md" craft-i18n-ATTRIBUTION.md
	newdoc "${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}/ATTRIBUTION.md" craft-fonts-ATTRIBUTION.md
	local license license_dir
	while IFS= read -r -d '' license; do
		license_dir=${license%/*}
		docinto "licenses/${license_dir#${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}/}"
		dodoc "${license}"
	done < <(find "${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}/fonts" -type f -name OFL.txt -print0)
}
