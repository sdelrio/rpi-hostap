# Changelog

## [1.1.0](https://github.com/sdelrio/rpi-hostap/compare/v1.0.0...v1.1.0) (2026-12-23)


### ✨ Features

* **check:** add JSON output to --check ([#488](https://github.com/sdelrio/rpi-hostap/issues/488)) ([#495](https://github.com/sdelrio/rpi-hostap/issues/495)) ([9506149](https://github.com/sdelrio/rpi-hostap/commit/95061496a8203aa0ee708b3118afb3acab5eed15))


### 🩹 Fixes

* **ci:** authenticate bats-action GitHub API requests ([#480](https://github.com/sdelrio/rpi-hostap/issues/480)) ([6e36907](https://github.com/sdelrio/rpi-hostap/commit/6e36907bc3170cbd6fc6e16ee2d3bb3682185bf3))
* **ci:** auto-refresh apk pins and bump alpine to 3.25.0 ([#475](https://github.com/sdelrio/rpi-hostap/issues/475)) ([33e0c16](https://github.com/sdelrio/rpi-hostap/commit/33e0c16aaa71bb134262980ceffdb0ce4b90a4fb))
* **ci:** build docs content in CI and allow relative links ([#469](https://github.com/sdelrio/rpi-hostap/issues/469)) ([966a6f2](https://github.com/sdelrio/rpi-hostap/commit/966a6f2c00f7b3a5515f2ee0b3b7b9c69b0cc90c))
* **ci:** detect stale apk pins and bump openssl ([#468](https://github.com/sdelrio/rpi-hostap/issues/468)) ([b1ec236](https://github.com/sdelrio/rpi-hostap/commit/b1ec2366d0205adc76e961d3a4643720eb68d7f9))
* **ci:** drop unsupported cooldown keys for actions and docker ([94a0690](https://github.com/sdelrio/rpi-hostap/commit/94a0690410f1b1c46e8c3a5a302037631f5610d8))
* **config:** validate and normalize boolean feature flags ([#486](https://github.com/sdelrio/rpi-hostap/issues/486)) ([#493](https://github.com/sdelrio/rpi-hostap/issues/493)) ([0edf3d8](https://github.com/sdelrio/rpi-hostap/commit/0edf3d8768841b5ed843e32ebdd262f1cbd67aa3))
* **dhcp:** preserve DHCP_PREFIX in parent shell ([#483](https://github.com/sdelrio/rpi-hostap/issues/483)) ([#490](https://github.com/sdelrio/rpi-hostap/issues/490)) ([e17215f](https://github.com/sdelrio/rpi-hostap/commit/e17215f58f91678c0d415eb18330f377f40a37be))
* **startup:** run cleanup on post-mutation startup failures ([#482](https://github.com/sdelrio/rpi-hostap/issues/482)) ([#489](https://github.com/sdelrio/rpi-hostap/issues/489)) ([515ccd2](https://github.com/sdelrio/rpi-hostap/commit/515ccd2e3a17ad522a6c18cd5cf8bdbcb6b57626))
* **teardown:** skip teardown for setup that never started ([#484](https://github.com/sdelrio/rpi-hostap/issues/484)) ([#491](https://github.com/sdelrio/rpi-hostap/issues/491)) ([4a4e470](https://github.com/sdelrio/rpi-hostap/commit/4a4e470ecb0940d5f802e784989683e2fd3cf294))


### ♻️ Code Refactoring

* **validation:** unify startup and --validate validators ([#485](https://github.com/sdelrio/rpi-hostap/issues/485)) ([#492](https://github.com/sdelrio/rpi-hostap/issues/492)) ([b02cc46](https://github.com/sdelrio/rpi-hostap/commit/b02cc464bd87f6570613f6b753e3d266f8b5ebaf))

## [1.1.0](https://github.com/sdelrio/rpi-hostap/compare/v1.0.0...v1.1.0) (2026-09-07)


### ✨ Features

* 802.11ax (HE) support via HE_ENABLED/HE_CAPAB ([#296](https://github.com/sdelrio/rpi-hostap/issues/296)) ([e095da1](https://github.com/sdelrio/rpi-hostap/commit/e095da1c7738ad0e8f19b8fe1438a9c5d1f18bac))
* add --version flag to wlanstart.sh ([#178](https://github.com/sdelrio/rpi-hostap/issues/178)) ([33984f1](https://github.com/sdelrio/rpi-hostap/commit/33984f1c3779c5cf74d93287bcf7c9557e6cd880))
* add AP_ISOLATION env var to isolate wireless clients ([#56](https://github.com/sdelrio/rpi-hostap/issues/56)) ([201ede0](https://github.com/sdelrio/rpi-hostap/commit/201ede07082a489bd71f94682cc8bb0830a383e0))
* add DHCP_RANGE env var for explicit control ([#40](https://github.com/sdelrio/rpi-hostap/issues/40)) ([#47](https://github.com/sdelrio/rpi-hostap/issues/47)) ([6738670](https://github.com/sdelrio/rpi-hostap/commit/6738670cf3cbaf736020f37b5d5ab97046fb5b9c))
* add HEALTHCHECK to Dockerfile ([#36](https://github.com/sdelrio/rpi-hostap/issues/36)) ([#60](https://github.com/sdelrio/rpi-hostap/issues/60)) ([a1296c4](https://github.com/sdelrio/rpi-hostap/commit/a1296c4a7b32d8c596ee9829d8164521293d90ce))
* add HIDE_SSID env var to suppress SSID broadcast ([#55](https://github.com/sdelrio/rpi-hostap/issues/55)) ([0c4b424](https://github.com/sdelrio/rpi-hostap/commit/0c4b4245b01d185c87bb8bd165e137c4b55ca8d2)), closes [#32](https://github.com/sdelrio/rpi-hostap/issues/32)
* add leveled logging library ([#181](https://github.com/sdelrio/rpi-hostap/issues/181)) ([474efd2](https://github.com/sdelrio/rpi-hostap/commit/474efd205a9f86e781cd79f0279ee395f7360bdd))
* add MAX_STATIONS env var to limit connected clients ([#54](https://github.com/sdelrio/rpi-hostap/issues/54)) ([691970d](https://github.com/sdelrio/rpi-hostap/commit/691970d158e05ff0b0ac3a1dc5008ab186c151b8))
* **assistant:** add band & country selection ([#413](https://github.com/sdelrio/rpi-hostap/issues/413)) ([#427](https://github.com/sdelrio/rpi-hostap/issues/427)) ([6c23f78](https://github.com/sdelrio/rpi-hostap/commit/6c23f7801b8a38c41c2f54e125e9693e8b326955))
* **assistant:** add dynamic channel selector ([#414](https://github.com/sdelrio/rpi-hostap/issues/414)) ([#428](https://github.com/sdelrio/rpi-hostap/issues/428)) ([53fee34](https://github.com/sdelrio/rpi-hostap/commit/53fee341f2bf8f9c1f95cf8cfcfdaa8fc9399d36))
* **assistant:** docker run output generator ([10f6648](https://github.com/sdelrio/rpi-hostap/commit/10f6648da49b0b6a867cc1cfab2bdcd4e8935479)), closes [#420](https://github.com/sdelrio/rpi-hostap/issues/420)
* **bootstrap:** add circular dependency detection ([#350](https://github.com/sdelrio/rpi-hostap/issues/350)) ([f18b825](https://github.com/sdelrio/rpi-hostap/commit/f18b825e83bf507aeca3870648bc9ec9dddb0414))
* **channel:** support CHANNEL=acs automatic channel selection ([#203](https://github.com/sdelrio/rpi-hostap/issues/203)) ([4105bcf](https://github.com/sdelrio/rpi-hostap/commit/4105bcf6fd35e240e57aed10361bb4be3572c8e5))
* **channel:** validate 5GHz channels for hw_mode=a with DFS warning ([#89](https://github.com/sdelrio/rpi-hostap/issues/89)) ([#99](https://github.com/sdelrio/rpi-hostap/issues/99)) ([a91d928](https://github.com/sdelrio/rpi-hostap/commit/a91d928e99887e9b4407cd0ea82bee0af3abdd40))
* clients.sh leases subcommand showing dnsmasq DHCP leases ([#297](https://github.com/sdelrio/rpi-hostap/issues/297)) ([a07fb21](https://github.com/sdelrio/rpi-hostap/commit/a07fb21df7836f77a628de04aa97c55051496bbf))
* **clients:** add --json machine-readable station output ([#202](https://github.com/sdelrio/rpi-hostap/issues/202)) ([9258831](https://github.com/sdelrio/rpi-hostap/commit/9258831acb94bff5ec0d40f35b188db67502cb67)), closes [#198](https://github.com/sdelrio/rpi-hostap/issues/198)
* **clients:** add deauth subcommand ([#166](https://github.com/sdelrio/rpi-hostap/issues/166)) ([#180](https://github.com/sdelrio/rpi-hostap/issues/180)) ([1b4cb29](https://github.com/sdelrio/rpi-hostap/commit/1b4cb2980a2db9792494da2d5d963e03d082967d))
* **clients:** clear error when control interface disabled ([#161](https://github.com/sdelrio/rpi-hostap/issues/161)) ([#169](https://github.com/sdelrio/rpi-hostap/issues/169)) ([737838b](https://github.com/sdelrio/rpi-hostap/commit/737838b3967c8780d43d8d2d78ca23b6fe002c86))
* **clients:** opt-in ctrl_interface and clients.sh for listing connected stations ([#134](https://github.com/sdelrio/rpi-hostap/issues/134)) ([925eec9](https://github.com/sdelrio/rpi-hostap/commit/925eec92b616707046b7c99a1f6febba3d2ef309))
* **clients:** station count command and optional min-stations healthcheck ([#247](https://github.com/sdelrio/rpi-hostap/issues/247)) ([29257e4](https://github.com/sdelrio/rpi-hostap/commit/29257e4cf029e1ac5aae3a0fd5742b1e350dbbac)), closes [#234](https://github.com/sdelrio/rpi-hostap/issues/234)
* **config-assistant:** add advanced options section ([643f4da](https://github.com/sdelrio/rpi-hostap/commit/643f4da5a4ab80d6a1be06ee994de5e5a17a1aad))
* **config-assistant:** add advanced options section ([#432](https://github.com/sdelrio/rpi-hostap/issues/432)) ([97f6f4e](https://github.com/sdelrio/rpi-hostap/commit/97f6f4ee08291a1b1d516787e6dce818195fdca0))
* **dhcp:** validate AP_ADDR lies inside SUBNET/mask ([#211](https://github.com/sdelrio/rpi-hostap/issues/211)) ([1bcb6a8](https://github.com/sdelrio/rpi-hostap/commit/1bcb6a83371d5677247e71553c020ad06bcd385e)), closes [#189](https://github.com/sdelrio/rpi-hostap/issues/189)
* **dhcp:** validate DHCP range order, subnet bounds and AP overlap ([#210](https://github.com/sdelrio/rpi-hostap/issues/210)) ([df14903](https://github.com/sdelrio/rpi-hostap/commit/df14903dfbd1522a468723bebb45f5f1da3065fb)), closes [#190](https://github.com/sdelrio/rpi-hostap/issues/190)
* **docs-site:** add custom favicon for branding ([#383](https://github.com/sdelrio/rpi-hostap/issues/383)) ([#398](https://github.com/sdelrio/rpi-hostap/issues/398)) ([30cd6c1](https://github.com/sdelrio/rpi-hostap/commit/30cd6c163f4ca84d50e1b2e0d83c2469a0bb2578))
* **docs-site:** add form validation and reset to defaults ([#421](https://github.com/sdelrio/rpi-hostap/issues/421)) ([#447](https://github.com/sdelrio/rpi-hostap/issues/447)) ([b2cd345](https://github.com/sdelrio/rpi-hostap/commit/b2cd34505794e11b845d64090e54dc59a66e0f85))
* **docs-site:** add network settings section to configuration assistant ([b9b069e](https://github.com/sdelrio/rpi-hostap/commit/b9b069e83cadd323139001aec66fff627da38339))
* **docs-site:** add radio capabilities section to configuration assistant ([3a45a0f](https://github.com/sdelrio/rpi-hostap/commit/3a45a0fdf672288336111bb96f78d343e1f9ad42))
* **docs-site:** add security settings to configuration assistant ([06c16b9](https://github.com/sdelrio/rpi-hostap/commit/06c16b904ecb236c7e9ce897bb6d94546563c087))
* **docs-site:** add site logo to header ([#384](https://github.com/sdelrio/rpi-hostap/issues/384)) ([#396](https://github.com/sdelrio/rpi-hostap/issues/396)) ([c0da5cd](https://github.com/sdelrio/rpi-hostap/commit/c0da5cd32cacda48bedafb414969f528afb2829b))
* **docs-site:** configure logo to replace site title text ([#401](https://github.com/sdelrio/rpi-hostap/issues/401)) ([#402](https://github.com/sdelrio/rpi-hostap/issues/402)) ([ea196b7](https://github.com/sdelrio/rpi-hostap/commit/ea196b7faa3d221ea4c32b8611c916b99d42929d))
* **docs-site:** improve logo visibility and readability ([#399](https://github.com/sdelrio/rpi-hostap/issues/399)) ([d613f55](https://github.com/sdelrio/rpi-hostap/commit/d613f55d879e648277c556d96f59a56431c592dc))
* **docs-site:** override Footer with light RPi-style footer ([#395](https://github.com/sdelrio/rpi-hostap/issues/395)) ([c7fd1fb](https://github.com/sdelrio/rpi-hostap/commit/c7fd1fbec7a70de6722e4321d57780c2daf561a2))
* **docs-site:** override Header with RPi-style navigation ([#393](https://github.com/sdelrio/rpi-hostap/issues/393)) ([d420bbc](https://github.com/sdelrio/rpi-hostap/commit/d420bbc61807eb544f72fcaeda1d327401a5fa94))
* **docs-site:** restyle code blocks for cleaner light appearance ([#382](https://github.com/sdelrio/rpi-hostap/issues/382)) ([#405](https://github.com/sdelrio/rpi-hostap/issues/405)) ([48c27c8](https://github.com/sdelrio/rpi-hostap/commit/48c27c8d36df8ab79c0876d64911f301930afd49))
* **docs-site:** style nav links like Raspberry Pi site ([#394](https://github.com/sdelrio/rpi-hostap/issues/394)) ([148bd6a](https://github.com/sdelrio/rpi-hostap/commit/148bd6aa04d80ea774be55e46892d59ed03dc9bf))
* **docs:** add CardGrid with Starlight components ([#446](https://github.com/sdelrio/rpi-hostap/issues/446)) ([fb1a7cb](https://github.com/sdelrio/rpi-hostap/commit/fb1a7cbe4f2847cd8557ee20fd3f1f38fbd06f9e))
* **docs:** add configuration assistant page ([#412](https://github.com/sdelrio/rpi-hostap/issues/412)) ([#426](https://github.com/sdelrio/rpi-hostap/issues/426)) ([0a76b95](https://github.com/sdelrio/rpi-hostap/commit/0a76b9503959a0ab603ce0bb8038062ede73437f))
* **docs:** add docs-check smoke test for site build ([#355](https://github.com/sdelrio/rpi-hostap/issues/355)) ([03d92fc](https://github.com/sdelrio/rpi-hostap/commit/03d92fc86c5a3601e436f8d560881d13e84bbf79))
* **docs:** add env file output generator to configuration assistant ([98ad34c](https://github.com/sdelrio/rpi-hostap/commit/98ad34c3b9c6f033086410ab47b5e012843b47de))
* **docs:** add link checking for markdown files ([#356](https://github.com/sdelrio/rpi-hostap/issues/356)) ([e3e2792](https://github.com/sdelrio/rpi-hostap/commit/e3e27924f89b75c7455032bfc520ca34fea9000c))
* **docs:** disable pagination links globally ([#404](https://github.com/sdelrio/rpi-hostap/issues/404)) ([f144ecd](https://github.com/sdelrio/rpi-hostap/commit/f144ecd4852ac3d0cef3e2b5136007cf96665f53))
* **docs:** increase navigation bar height ([#372](https://github.com/sdelrio/rpi-hostap/issues/372)) ([#391](https://github.com/sdelrio/rpi-hostap/issues/391)) ([8169cc9](https://github.com/sdelrio/rpi-hostap/commit/8169cc9dee53034de5c773074623170673a1095d))
* **docs:** update sidebar to clean white style ([#373](https://github.com/sdelrio/rpi-hostap/issues/373)) ([#392](https://github.com/sdelrio/rpi-hostap/issues/392)) ([5c38691](https://github.com/sdelrio/rpi-hostap/commit/5c386911ec23cd536eac76880b7fb40610ae531b))
* **docs:** widen content area for desktop ([#371](https://github.com/sdelrio/rpi-hostap/issues/371)) ([#390](https://github.com/sdelrio/rpi-hostap/issues/390)) ([fa30b05](https://github.com/sdelrio/rpi-hostap/commit/fa30b05a48fee0ffeabcc5454959407c51fafcb3))
* **entrypoint:** add --validate dry-run mode with CI env matrix ([#135](https://github.com/sdelrio/rpi-hostap/issues/135)) ([6afcec1](https://github.com/sdelrio/rpi-hostap/commit/6afcec1510f85859b7181351f07a90febd437d5c))
* fail healthcheck when HEALTHCHECK_MIN_STATIONS set but control interface missing ([#283](https://github.com/sdelrio/rpi-hostap/issues/283)) ([#300](https://github.com/sdelrio/rpi-hostap/issues/300)) ([fc0ddc0](https://github.com/sdelrio/rpi-hostap/commit/fc0ddc0d205253e17b630b1e25b78aefb00ab24f))
* **healthcheck:** add opt-in deep AP beacon check via hostapd_cli ([#123](https://github.com/sdelrio/rpi-hostap/issues/123)) ([#136](https://github.com/sdelrio/rpi-hostap/issues/136)) ([f4877b9](https://github.com/sdelrio/rpi-hostap/commit/f4877b9d6e4a5380112d93077ed5fac84d71a486))
* **healthcheck:** verify AP IP assigned to interface ([#105](https://github.com/sdelrio/rpi-hostap/issues/105)) ([66d241d](https://github.com/sdelrio/rpi-hostap/commit/66d241dd01a26439af0fdbbc36edc78f9bc9114a)), closes [#91](https://github.com/sdelrio/rpi-hostap/issues/91)
* **hostapd:** HOSTAPD_EXTRA_OPTS passthrough for extra config lines ([#204](https://github.com/sdelrio/rpi-hostap/issues/204)) ([5759ed6](https://github.com/sdelrio/rpi-hostap/commit/5759ed60e0c20bb6c253ffd578f9e7831b79935e))
* **logging:** retain timestamped failure logs with rotation ([#199](https://github.com/sdelrio/rpi-hostap/issues/199)) ([#200](https://github.com/sdelrio/rpi-hostap/issues/200)) ([9ac178a](https://github.com/sdelrio/rpi-hostap/commit/9ac178a240b8ce5eea9209d44310bbb844e167bc))
* **logging:** tag daemon output and report failing service on multirun exit ([#119](https://github.com/sdelrio/rpi-hostap/issues/119)) ([#133](https://github.com/sdelrio/rpi-hostap/issues/133)) ([72d19ca](https://github.com/sdelrio/rpi-hostap/commit/72d19ca69402adccbc0e70b9bb6b4415f7b847d1))
* MAC address filtering (allowlist/denylist) ([#103](https://github.com/sdelrio/rpi-hostap/issues/103)) ([4da0787](https://github.com/sdelrio/rpi-hostap/commit/4da07879bad3890e775ba8736ce01a03a19a612f)), closes [#93](https://github.com/sdelrio/rpi-hostap/issues/93)
* modernize stack - alpine 3.24, dnsmasq, GitHub Actions, release-please ([77b5fd6](https://github.com/sdelrio/rpi-hostap/commit/77b5fd65b9c5a51140b651a37e222d96586af6ae))
* modernize stack - alpine 3.24, dnsmasq, GitHub Actions, release-please ([40c96e4](https://github.com/sdelrio/rpi-hostap/commit/40c96e42191b8ec0179365d5957fe314cff1fbce))
* **nat:** validate OUTGOINGS interfaces exist before applying rules ([#227](https://github.com/sdelrio/rpi-hostap/issues/227)) ([#253](https://github.com/sdelrio/rpi-hostap/issues/253)) ([c8c57aa](https://github.com/sdelrio/rpi-hostap/commit/c8c57aa2f304c067dd06a84fa9abca05c2bc0fa2))
* **npm:** add supply chain attack hardening to .npmrc ([#358](https://github.com/sdelrio/rpi-hostap/issues/358)) ([13f99b6](https://github.com/sdelrio/rpi-hostap/commit/13f99b6bfb69afc977d22803916f38c38dc9ad85))
* optional IPv6 support (RA/DHCPv6 via dnsmasq) ([#102](https://github.com/sdelrio/rpi-hostap/issues/102)) ([c8667ab](https://github.com/sdelrio/rpi-hostap/commit/c8667abd0ef4c788e43d91fcdab0d4e3d2ee02fc)), closes [#94](https://github.com/sdelrio/rpi-hostap/issues/94)
* **pages:** add GitHub Actions workflow for Pages deployment ([#343](https://github.com/sdelrio/rpi-hostap/issues/343)) ([4ea2a3f](https://github.com/sdelrio/rpi-hostap/commit/4ea2a3fd965e0d01b77f860b5ea3198a0d2133c8))
* **pages:** prebuild script to copy markdown into content collections ([#342](https://github.com/sdelrio/rpi-hostap/issues/342)) ([6ac4865](https://github.com/sdelrio/rpi-hostap/commit/6ac4865b2cf46cd0ca8e72d5d6eb5d84c03a8445))
* **pages:** scaffold Astro Starlight project in docs-site/ ([#341](https://github.com/sdelrio/rpi-hostap/issues/341)) ([0ac7bd8](https://github.com/sdelrio/rpi-hostap/commit/0ac7bd858c0992530757f07bcd84a4b5f46ac235)), closes [#336](https://github.com/sdelrio/rpi-hostap/issues/336)
* **radio:** add TX_POWER env var for transmit power control ([#236](https://github.com/sdelrio/rpi-hostap/issues/236)) ([#246](https://github.com/sdelrio/rpi-hostap/issues/246)) ([f5c0422](https://github.com/sdelrio/rpi-hostap/commit/f5c04223c8bc41dc6ca11e5e9445f8e0c4e3cfec))
* region-aware channel validation with COUNTRY_CODE (default EU) ([#68](https://github.com/sdelrio/rpi-hostap/issues/68)) ([df5cee6](https://github.com/sdelrio/rpi-hostap/commit/df5cee660a5f9299fe72a9915246584c8ff566db))
* reject unknown HW_MODE in validate mode ([#163](https://github.com/sdelrio/rpi-hostap/issues/163)) ([#176](https://github.com/sdelrio/rpi-hostap/issues/176)) ([2866361](https://github.com/sdelrio/rpi-hostap/commit/2866361d433a05ba504e123187615452301c9552))
* retain daemon failure log on non-zero exit ([#175](https://github.com/sdelrio/rpi-hostap/issues/175)) ([122fdd6](https://github.com/sdelrio/rpi-hostap/commit/122fdd65e87d5e3315acd4203ec278ed6e45249d))
* **secrets:** add SSID_FILE and WPA_PASSPHRASE_FILE inputs ([#232](https://github.com/sdelrio/rpi-hostap/issues/232)) ([#248](https://github.com/sdelrio/rpi-hostap/issues/248)) ([d670759](https://github.com/sdelrio/rpi-hostap/commit/d670759b8844855890922d28d72e18ab1f21901e))
* support configurable subnet mask ([#165](https://github.com/sdelrio/rpi-hostap/issues/165)) ([#179](https://github.com/sdelrio/rpi-hostap/issues/179)) ([e9dfea0](https://github.com/sdelrio/rpi-hostap/commit/e9dfea0997ed9faf92210594805e451e10b37f48))
* **tests:** end-to-end system test with mac80211_hwsim ([#108](https://github.com/sdelrio/rpi-hostap/issues/108)) ([7830f5e](https://github.com/sdelrio/rpi-hostap/commit/7830f5e00ac7e2c27ebf9dee8aa971e4b2328f9e))
* **theme-1-core:** add Roboto font from Google Fonts ([#388](https://github.com/sdelrio/rpi-hostap/issues/388)) ([513d0f9](https://github.com/sdelrio/rpi-hostap/commit/513d0f9996a96720a6627fcf987f9e92d7b640f9)), closes [#369](https://github.com/sdelrio/rpi-hostap/issues/369)
* **theme-1-core:** set light mode as default theme ([#386](https://github.com/sdelrio/rpi-hostap/issues/386)) ([611efb7](https://github.com/sdelrio/rpi-hostap/commit/611efb705c8059877bb328232f3c535c1132e0f6)), closes [#367](https://github.com/sdelrio/rpi-hostap/issues/367)
* **theme-1-core:** update accent color to Raspberry Pi red ([#385](https://github.com/sdelrio/rpi-hostap/issues/385)) ([ad91abe](https://github.com/sdelrio/rpi-hostap/commit/ad91abe392ee328a8fd0f67f635f2d4edcb0f1ef)), closes [#366](https://github.com/sdelrio/rpi-hostap/issues/366)
* **theme-1-core:** update body text color to match RPi style ([#389](https://github.com/sdelrio/rpi-hostap/issues/389)) ([1488f1e](https://github.com/sdelrio/rpi-hostap/commit/1488f1e8934e069ca0939f189a6e4fb7db8cc9c4)), closes [#370](https://github.com/sdelrio/rpi-hostap/issues/370)
* **theme-1-core:** update grayscale palette to warmer tones ([#387](https://github.com/sdelrio/rpi-hostap/issues/387)) ([79c4e46](https://github.com/sdelrio/rpi-hostap/commit/79c4e4622fc7ff5442e5afed347a7e2d34bbda79)), closes [#368](https://github.com/sdelrio/rpi-hostap/issues/368)
* **theme-4-polish:** add consistent border-radius across components ([#381](https://github.com/sdelrio/rpi-hostap/issues/381)) ([#407](https://github.com/sdelrio/rpi-hostap/issues/407)) ([5a814c7](https://github.com/sdelrio/rpi-hostap/commit/5a814c72ccc7056b00494901de18b15af8d4d185))
* **theme-4-polish:** add hero section to homepage ([#377](https://github.com/sdelrio/rpi-hostap/issues/377)) ([#406](https://github.com/sdelrio/rpi-hostap/issues/406)) ([eb7db5b](https://github.com/sdelrio/rpi-hostap/commit/eb7db5b9abaf8c99a7c2c8548ffd8f536103babf))
* **theme-4-polish:** add reusable Card component for content links ([#378](https://github.com/sdelrio/rpi-hostap/issues/378)) ([#408](https://github.com/sdelrio/rpi-hostap/issues/408)) ([8202581](https://github.com/sdelrio/rpi-hostap/commit/82025817a8a167da5c649a1a6db30f7c98044fcd))
* **theme-4-polish:** restyle admonitions to match RPi muted palette ([#379](https://github.com/sdelrio/rpi-hostap/issues/379)) ([#409](https://github.com/sdelrio/rpi-hostap/issues/409)) ([949b0eb](https://github.com/sdelrio/rpi-hostap/commit/949b0ebf7eeb755ba435f285241bcb47187d2595))
* **theme-4-polish:** update box shadows to softer diffused values ([#380](https://github.com/sdelrio/rpi-hostap/issues/380)) ([#410](https://github.com/sdelrio/rpi-hostap/issues/410)) ([487d603](https://github.com/sdelrio/rpi-hostap/commit/487d603c420d5da74d097f33fdc59ac873a717c5))
* use multirun to manage hostapd/dnsmasq processes ([#106](https://github.com/sdelrio/rpi-hostap/issues/106)) ([3204bd6](https://github.com/sdelrio/rpi-hostap/commit/3204bd6fdfbc80393783af4e3711d954cc78118a))
* validate CHANNEL against HW_MODE ([#38](https://github.com/sdelrio/rpi-hostap/issues/38)) ([#58](https://github.com/sdelrio/rpi-hostap/issues/58)) ([ed21c27](https://github.com/sdelrio/rpi-hostap/commit/ed21c27573bcc65b1ea93b11eebfa785df3ced34))
* wlanstart.sh --check runtime state audit ([#288](https://github.com/sdelrio/rpi-hostap/issues/288)) ([#294](https://github.com/sdelrio/rpi-hostap/issues/294)) ([c2ea720](https://github.com/sdelrio/rpi-hostap/commit/c2ea72074fed4efcd98c63635ca263a2b224329f))
* **wpa:** add PMF (802.11w) toggle env var ([#235](https://github.com/sdelrio/rpi-hostap/issues/235)) ([#272](https://github.com/sdelrio/rpi-hostap/issues/272)) ([a891db1](https://github.com/sdelrio/rpi-hostap/commit/a891db1f3433e006521133ba9937f7256bbc7acc))
* **wpa:** add WPA3/SAE support via WPA_VERSION env var ([#74](https://github.com/sdelrio/rpi-hostap/issues/74)) ([15f1ab8](https://github.com/sdelrio/rpi-hostap/commit/15f1ab8568300d7e05d0f919c827f9ccd302566b))


### 🩹 Fixes

* add exit-on-error for dnsmasq and hostapd startup ([#49](https://github.com/sdelrio/rpi-hostap/issues/49)) ([00f8405](https://github.com/sdelrio/rpi-hostap/commit/00f84054143243c2e86571859772f823de5bde97)), closes [#30](https://github.com/sdelrio/rpi-hostap/issues/30)
* always regenerate /etc/hostapd.conf so env var changes apply ([#62](https://github.com/sdelrio/rpi-hostap/issues/62)) ([#67](https://github.com/sdelrio/rpi-hostap/issues/67)) ([ca571fc](https://github.com/sdelrio/rpi-hostap/commit/ca571fc937c85bc9b5fb951e6438e7e5968d2e01))
* **atomic:** clean up temp files on failure via trap ([#323](https://github.com/sdelrio/rpi-hostap/issues/323)) ([da2507d](https://github.com/sdelrio/rpi-hostap/commit/da2507de1065a86d4004be8dcccc7ee712132155))
* change release-please type from docker to simple ([6f9ac70](https://github.com/sdelrio/rpi-hostap/commit/6f9ac70ab48c0bcb4a38e1e739f91dd974202dc6))
* **channel:** allow channel 14 only for JP + hw_mode=b ([#207](https://github.com/sdelrio/rpi-hostap/issues/207)) ([714bdab](https://github.com/sdelrio/rpi-hostap/commit/714bdabc23df6dc6020dd77d53a9cfcca0330da9)), closes [#193](https://github.com/sdelrio/rpi-hostap/issues/193)
* **channel:** normalize COUNTRY_CODE / HW_MODE case before validation ([#222](https://github.com/sdelrio/rpi-hostap/issues/222)) ([#258](https://github.com/sdelrio/rpi-hostap/issues/258)) ([7095777](https://github.com/sdelrio/rpi-hostap/commit/7095777267e117c677ae17adbd53652ded398a6c))
* **channel:** validate 5 GHz channels against COUNTRY_CODE ([#221](https://github.com/sdelrio/rpi-hostap/issues/221)) ([#259](https://github.com/sdelrio/rpi-hostap/issues/259)) ([ed2ad8f](https://github.com/sdelrio/rpi-hostap/commit/ed2ad8f7410abac4620a42816c9a542265104410))
* check nat_apply_rules/ipv6_apply_rules exit status ([#279](https://github.com/sdelrio/rpi-hostap/issues/279)) ([#304](https://github.com/sdelrio/rpi-hostap/issues/304)) ([f3ff8d7](https://github.com/sdelrio/rpi-hostap/commit/f3ff8d7798fd838f3f5ec736a3d4e6ab899ce6cc))
* **ci:** add prebuild step and scope deploy permissions ([#364](https://github.com/sdelrio/rpi-hostap/issues/364)) ([3778cc7](https://github.com/sdelrio/rpi-hostap/commit/3778cc7f3c21bcf1b20923048a6a7d051240b3cf)), closes [#360](https://github.com/sdelrio/rpi-hostap/issues/360)
* clients.sh reports error when hostapd_cli fails ([#281](https://github.com/sdelrio/rpi-hostap/issues/281)) ([#302](https://github.com/sdelrio/rpi-hostap/issues/302)) ([d6e9ee1](https://github.com/sdelrio/rpi-hostap/commit/d6e9ee13a741eaac19e87faea415bd40f0c78e0b))
* **commands:** close issues after merge in loop-issues command ([#411](https://github.com/sdelrio/rpi-hostap/issues/411)) ([6ce06ce](https://github.com/sdelrio/rpi-hostap/commit/6ce06cebeffd82ddd7be128d3d9e16365fd57936))
* **config:** require HW_MODE=a when VHT_ENABLED is set ([#209](https://github.com/sdelrio/rpi-hostap/issues/209)) ([2e70381](https://github.com/sdelrio/rpi-hostap/commit/2e70381a12b380b67fa6a1eb542d01fbb6f8335c)), closes [#191](https://github.com/sdelrio/rpi-hostap/issues/191)
* **core:** replace external commands with pure bash ([#325](https://github.com/sdelrio/rpi-hostap/issues/325)) ([f6562ab](https://github.com/sdelrio/rpi-hostap/commit/f6562ab928c8d9ae36b496bedd3ab8c04f0bc752))
* correct 'Througput' typo in wlanstart.sh comments ([#66](https://github.com/sdelrio/rpi-hostap/issues/66)) ([8d2c81f](https://github.com/sdelrio/rpi-hostap/commit/8d2c81f3a152b3b8e20f97d245d210465eea1e75))
* COUNTRY_CODE set-but-empty skips regulatory default warning ([#301](https://github.com/sdelrio/rpi-hostap/issues/301)) ([09f66b1](https://github.com/sdelrio/rpi-hostap/commit/09f66b139726232059779acfdd80b982af7af01f))
* deep healthcheck now honors CTRL_IFACE_DIR ([#280](https://github.com/sdelrio/rpi-hostap/issues/280)) ([#303](https://github.com/sdelrio/rpi-hostap/issues/303)) ([9cd5d1f](https://github.com/sdelrio/rpi-hostap/commit/9cd5d1f24c87c6b7d5036a4c0b7035524535965c))
* **dhcp:** add bind-dynamic to avoid host DHCP conflicts ([#223](https://github.com/sdelrio/rpi-hostap/issues/223)) ([#257](https://github.com/sdelrio/rpi-hostap/issues/257)) ([1f557d5](https://github.com/sdelrio/rpi-hostap/commit/1f557d55b5dde52499c1260306d8b909371fce91))
* **dhcp:** declare local variables in explicit DHCP_RANGE path ([#326](https://github.com/sdelrio/rpi-hostap/issues/326)) ([cc9123e](https://github.com/sdelrio/rpi-hostap/commit/cc9123e2a692dcb3f47271d0455fc2cdb9e23505))
* **dhcp:** validate DHCP_RANGE fields and SUBNET instead of comma-count only ([#113](https://github.com/sdelrio/rpi-hostap/issues/113)) ([#128](https://github.com/sdelrio/rpi-hostap/issues/128)) ([d032fa7](https://github.com/sdelrio/rpi-hostap/commit/d032fa7509e8f945f1d987e81ee9147b803ee126))
* **docker:** pin libssl3/libcrypto3 in apk install ([#271](https://github.com/sdelrio/rpi-hostap/issues/271)) ([#273](https://github.com/sdelrio/rpi-hostap/issues/273)) ([5b7e943](https://github.com/sdelrio/rpi-hostap/commit/5b7e943e7e06fe9a4abba106ae923f8e43dea08a))
* **docs-site:** ensure home.mdx and configuration-assistant.mdx are preserved during prebuild ([#441](https://github.com/sdelrio/rpi-hostap/issues/441)) ([7a38b81](https://github.com/sdelrio/rpi-hostap/commit/7a38b816f6fcfc7a59d55c0554709a35d8ab7d0d))
* **docs-site:** flatten multiline input/button tags for MDX compatibility ([7e44684](https://github.com/sdelrio/rpi-hostap/commit/7e446845e063329813086855a30b813a48e697bf))
* **docs-site:** generate README.mdx with hero and CardGrid in copy-content.sh ([#425](https://github.com/sdelrio/rpi-hostap/issues/425)) ([73b601f](https://github.com/sdelrio/rpi-hostap/commit/73b601f14a18d0047762677e8e5174a79dd1e678))
* **docs-site:** use x-bind/x-on syntax for MDX compatibility ([545c608](https://github.com/sdelrio/rpi-hostap/commit/545c6080524948f3ede82a76b6dc5742013c03ef))
* **docs:** add is:inline to Alpine.js script tags ([#436](https://github.com/sdelrio/rpi-hostap/issues/436)) ([b38c954](https://github.com/sdelrio/rpi-hostap/commit/b38c9541b292ebd08f946f664ffe4f671d300aa8))
* **docs:** correct script path for config-assistant.js ([3435a49](https://github.com/sdelrio/rpi-hostap/commit/3435a4997645947e698a25038b1bafd1ca362214))
* **docs:** guard against duplicate starlight-menu-button registration ([#442](https://github.com/sdelrio/rpi-hostap/issues/442)) ([4e65060](https://github.com/sdelrio/rpi-hostap/commit/4e650606957239512b8a5cc4844a4eed5685e923))
* **docs:** load config-assistant.js before Alpine.js to ensure function is defined ([47aab41](https://github.com/sdelrio/rpi-hostap/commit/47aab41c0ae61b68f317b20f0dd76d500dded4e2))
* **docs:** place config form labels and inputs on same line ([#444](https://github.com/sdelrio/rpi-hostap/issues/444)) ([bf680c5](https://github.com/sdelrio/rpi-hostap/commit/bf680c5e8d297f96ebee80daa520898ea643f5ef))
* **docs:** remove duplicate heading in configuration-assistant.mdx ([#440](https://github.com/sdelrio/rpi-hostap/issues/440)) ([4e1b4e6](https://github.com/sdelrio/rpi-hostap/commit/4e1b4e6ae27b53c5c54c05c6d24bcc404a172cde))
* **docs:** use correct base path for config-assistant.js and ensure correct load order ([#435](https://github.com/sdelrio/rpi-hostap/issues/435)) ([a632c34](https://github.com/sdelrio/rpi-hostap/commit/a632c348449862eb07f43c5d77ab8d13cbff8eb4))
* **entrypoint:** handle signals received before multirun starts ([#125](https://github.com/sdelrio/rpi-hostap/issues/125)) ([ba15dea](https://github.com/sdelrio/rpi-hostap/commit/ba15deaa2f5de26337be58f60781f92bf2f1e9c3))
* **entrypoint:** validate AP_ADDR/SUBNET and abort on IP setup failure ([#114](https://github.com/sdelrio/rpi-hostap/issues/114)) ([#127](https://github.com/sdelrio/rpi-hostap/issues/127)) ([532d34e](https://github.com/sdelrio/rpi-hostap/commit/532d34e159a89a076e9469f6fcaf37fab3928aa6))
* flush interface address and bring link down in cleanup() ([#88](https://github.com/sdelrio/rpi-hostap/issues/88)) ([#100](https://github.com/sdelrio/rpi-hostap/issues/100)) ([d74fbd7](https://github.com/sdelrio/rpi-hostap/commit/d74fbd750bcfef0cebdcec1238746c8622a84d3a))
* generate configs atomically via temp file ([#173](https://github.com/sdelrio/rpi-hostap/issues/173)) ([8f707f7](https://github.com/sdelrio/rpi-hostap/commit/8f707f745154b166374fbb792078f0dd6a3781ba))
* handle missing/non-numeric sysctl in nat setup ([#174](https://github.com/sdelrio/rpi-hostap/issues/174)) ([74ab1c2](https://github.com/sdelrio/rpi-hostap/commit/74ab1c25210920e5e036f232290fea218c4748ad))
* healthcheck passes forever when started-time file is missing ([#261](https://github.com/sdelrio/rpi-hostap/issues/261)) ([9fad925](https://github.com/sdelrio/rpi-hostap/commit/9fad925c27b93a38c4bc7d8b2c9ede9ef07fd47a))
* **healthcheck:** anchor IP match and require interface state UP ([#112](https://github.com/sdelrio/rpi-hostap/issues/112)) ([#129](https://github.com/sdelrio/rpi-hostap/issues/129)) ([c63012b](https://github.com/sdelrio/rpi-hostap/commit/c63012b63d6517c8764cda10f27e791652e3df2a))
* **healthcheck:** explicit error when HEALTHCHECK_DEEP lacks INTERFACE ([#215](https://github.com/sdelrio/rpi-hostap/issues/215)) ([1b4733f](https://github.com/sdelrio/rpi-hostap/commit/1b4733f72b6cfef2b5d587eec3625d022a8e8ee0))
* **healthcheck:** guard HEALTHCHECK_START_PERIOD against non-numeric values ([#208](https://github.com/sdelrio/rpi-hostap/issues/208)) ([8b8b199](https://github.com/sdelrio/rpi-hostap/commit/8b8b19931da48ed18ffc23f7c112e9910cad0c4a)), closes [#192](https://github.com/sdelrio/rpi-hostap/issues/192)
* **healthcheck:** measure grace period from container start time, not host uptime ([#111](https://github.com/sdelrio/rpi-hostap/issues/111)) ([#130](https://github.com/sdelrio/rpi-hostap/issues/130)) ([56f0d33](https://github.com/sdelrio/rpi-hostap/commit/56f0d33f7948a805275cdc6bda98f1fd55e81177))
* **interface:** teardown removes only configured AP_ADDR, not all addresses ([#188](https://github.com/sdelrio/rpi-hostap/issues/188)) ([#212](https://github.com/sdelrio/rpi-hostap/issues/212)) ([636e76e](https://github.com/sdelrio/rpi-hostap/commit/636e76e000a308f6ab78fab28c4150cefcdb713b))
* **ipv6:** handle sysctl failure in enable_ipv6_forwarding gracefully ([#225](https://github.com/sdelrio/rpi-hostap/issues/225)) ([#255](https://github.com/sdelrio/rpi-hostap/issues/255)) ([9202fdf](https://github.com/sdelrio/rpi-hostap/commit/9202fdf24eedf03d4fcd298de6abe4b4feba6c02))
* MAC_FILTER=2 denylist emits macaddr_acl=0 ([#278](https://github.com/sdelrio/rpi-hostap/issues/278)) ([#305](https://github.com/sdelrio/rpi-hostap/issues/305)) ([837904d](https://github.com/sdelrio/rpi-hostap/commit/837904dfca27143ca00e0b41b0e2e851f3a0344c))
* **mac_filter:** make disabled path a silent no-op returning success ([#116](https://github.com/sdelrio/rpi-hostap/issues/116)) ([#131](https://github.com/sdelrio/rpi-hostap/issues/131)) ([ccf01a5](https://github.com/sdelrio/rpi-hostap/commit/ccf01a527748936828c03144b1334c37b4042cc4))
* make ipv6 rule functions self-contained ([#159](https://github.com/sdelrio/rpi-hostap/issues/159)) ([#171](https://github.com/sdelrio/rpi-hostap/issues/171)) ([e95da21](https://github.com/sdelrio/rpi-hostap/commit/e95da2109efcee3a9b00fa25af7cbcd18c829cb6))
* **pages:** add docs-site artifacts to .gitignore ([#348](https://github.com/sdelrio/rpi-hostap/issues/348)) ([001cece](https://github.com/sdelrio/rpi-hostap/commit/001cece51daedec3df8b681f8bea9d306afdcce8))
* **pages:** add frontmatter to copied docs for Starlight schema ([#346](https://github.com/sdelrio/rpi-hostap/issues/346)) ([0f6e66f](https://github.com/sdelrio/rpi-hostap/commit/0f6e66f21b2364d315a4cb492ace34a4dcb79761))
* **pages:** strip markdown heading to prevent duplicated page titles ([#352](https://github.com/sdelrio/rpi-hostap/issues/352)) ([2685110](https://github.com/sdelrio/rpi-hostap/commit/268511012395fb678680bdfa24e0c46f21aa2951))
* **passphrase:** compute length after locale pin ([#327](https://github.com/sdelrio/rpi-hostap/issues/327)) ([4c0fa2e](https://github.com/sdelrio/rpi-hostap/commit/4c0fa2ef88fb00fc5df19693540a84720c28b5df))
* quote remaining expansions and use arrays for OUTGOINGS parsing ([#72](https://github.com/sdelrio/rpi-hostap/issues/72)) ([07d4d7d](https://github.com/sdelrio/rpi-hostap/commit/07d4d7d90d55f8ecd7cbb758ed49b9a520f05265))
* replace deprecated ifconfig with ip commands on Linux ([#51](https://github.com/sdelrio/rpi-hostap/issues/51)) ([585dc4e](https://github.com/sdelrio/rpi-hostap/commit/585dc4ee258ac56c8d765fafabf967384ecd3640)), closes [#28](https://github.com/sdelrio/rpi-hostap/issues/28)
* **security:** prevent config injection via WPA_PASSPHRASE/PRI_DNS/SEC_DNS ([#216](https://github.com/sdelrio/rpi-hostap/issues/216)) ([91b08d1](https://github.com/sdelrio/rpi-hostap/commit/91b08d1f9635ae4418fcc0d2b6e651fddcbb034a)), closes [#184](https://github.com/sdelrio/rpi-hostap/issues/184)
* **signals:** defer teardown until multirun children have exited ([#217](https://github.com/sdelrio/rpi-hostap/issues/217)) ([bb1b032](https://github.com/sdelrio/rpi-hostap/commit/bb1b0323fdfd6ba23e997106ba54c594f0d6ed1c)), closes [#183](https://github.com/sdelrio/rpi-hostap/issues/183)
* **stations:** make invalid MAX_STATIONS fatal at validation ([#213](https://github.com/sdelrio/rpi-hostap/issues/213)) ([991271a](https://github.com/sdelrio/rpi-hostap/commit/991271a7dac0bac096d256c67b10de71529430cb)), closes [#187](https://github.com/sdelrio/rpi-hostap/issues/187)
* sync Dockerfile VERSION with release-please manifest ([#70](https://github.com/sdelrio/rpi-hostap/issues/70)) ([6c50cda](https://github.com/sdelrio/rpi-hostap/commit/6c50cdab2f7b84f76830dbc751badd0e8063e710))
* upgrade alpine packages at image build to clear CVE-2026-14456 ([#267](https://github.com/sdelrio/rpi-hostap/issues/267)) ([55939d6](https://github.com/sdelrio/rpi-hostap/commit/55939d62b5cb91ca25323867237238cd16ef88e7))
* use DOCKERHUB_USER secret name ([a497462](https://github.com/sdelrio/rpi-hostap/commit/a497462c7b8e2817c178099b16f13b429e6cf84a))
* use iptables probe for privileged-mode check ([#228](https://github.com/sdelrio/rpi-hostap/issues/228)) ([#252](https://github.com/sdelrio/rpi-hostap/issues/252)) ([6521fbc](https://github.com/sdelrio/rpi-hostap/commit/6521fbc0eae350648167aefc3040cb15ab60267e))
* validate SSID before writing hostapd.conf ([#170](https://github.com/sdelrio/rpi-hostap/issues/170)) ([a4fdafb](https://github.com/sdelrio/rpi-hostap/commit/a4fdafbff898d880932a1edc9287d499c752a7a0))
* validate WPA_PASSPHRASE length (8-63 chars) before starting daemons ([#97](https://github.com/sdelrio/rpi-hostap/issues/97)) ([6bd6c01](https://github.com/sdelrio/rpi-hostap/commit/6bd6c01ceec34809635be275576e406206924d06)), closes [#90](https://github.com/sdelrio/rpi-hostap/issues/90)
* **wlanstart:** add bats tests for graceful shutdown cleanup ([50c6043](https://github.com/sdelrio/rpi-hostap/commit/50c60432541d353aaec33a406a35f3b63a0a87d8))
* **wlanstart:** add graceful shutdown with proper daemon cleanup ([bfbed79](https://github.com/sdelrio/rpi-hostap/commit/bfbed79ccccecdf0d2a3f45cc7393e1259554708)), closes [#37](https://github.com/sdelrio/rpi-hostap/issues/37)
* **wpa:** emit ieee80211w PMF for WPA3-SAE and mixed mode ([#220](https://github.com/sdelrio/rpi-hostap/issues/220)) ([#260](https://github.com/sdelrio/rpi-hostap/issues/260)) ([f29d1cc](https://github.com/sdelrio/rpi-hostap/commit/f29d1ccf9d361f831a6e488b5103136c130b4058))


### ♻️ Code Refactoring

* **channel:** emit informational warnings at most once per run ([#231](https://github.com/sdelrio/rpi-hostap/issues/231)) ([#249](https://github.com/sdelrio/rpi-hostap/issues/249)) ([1d9bd7a](https://github.com/sdelrio/rpi-hostap/commit/1d9bd7ac9648bbb2c27250d5117977ec9434bb9d))
* declarative module loading via lib/bootstrap.sh ([#269](https://github.com/sdelrio/rpi-hostap/issues/269)) ([0a16e33](https://github.com/sdelrio/rpi-hostap/commit/0a16e33e5338c0fbbcffc0e7596b4d6a5c0d5c0b)), closes [#239](https://github.com/sdelrio/rpi-hostap/issues/239)
* deduplicate env plumbing in clients.sh and healthcheck.sh ([#243](https://github.com/sdelrio/rpi-hostap/issues/243)) ([#262](https://github.com/sdelrio/rpi-hostap/issues/262)) ([417d2db](https://github.com/sdelrio/rpi-hostap/commit/417d2db02d61d4f2353c078e502eb514d3dd3a89))
* **dhcp:** compute DHCP range once per startup ([#224](https://github.com/sdelrio/rpi-hostap/issues/224)) ([#256](https://github.com/sdelrio/rpi-hostap/issues/256)) ([a8c5f11](https://github.com/sdelrio/rpi-hostap/commit/a8c5f116cdd4dd3a869c42c782748f256470ea94))
* enforce &lt;module&gt;_&lt;verb&gt; naming convention across lib/ ([#264](https://github.com/sdelrio/rpi-hostap/issues/264)) ([f2aff80](https://github.com/sdelrio/rpi-hostap/commit/f2aff803aae54e8323fc8f5f3c779a88c79ac7cb))
* **entrypoint:** extract NAT/interface logic into lib/nat.sh and lib/interface.sh ([#132](https://github.com/sdelrio/rpi-hostap/issues/132)) ([c2c996b](https://github.com/sdelrio/rpi-hostap/commit/c2c996bd00f385b71c734f7c34cb592d9147b943))
* **env:** centralize environment defaults into lib/env.sh ([#237](https://github.com/sdelrio/rpi-hostap/issues/237)) ([#244](https://github.com/sdelrio/rpi-hostap/issues/244)) ([f928f04](https://github.com/sdelrio/rpi-hostap/commit/f928f0486c9f79a43ca406e3f4990e37f844ca06))
* extract AP_ISOLATION logic to shared lib ([#82](https://github.com/sdelrio/rpi-hostap/issues/82)) ([0d824f0](https://github.com/sdelrio/rpi-hostap/commit/0d824f042424f50774663571671abf2e404f42f7))
* extract channel validation to shared lib/channel.sh ([#86](https://github.com/sdelrio/rpi-hostap/issues/86)) ([ab13c0b](https://github.com/sdelrio/rpi-hostap/commit/ab13c0bb5ccd154a8735ef355c1ec8ee7e227f90))
* extract config emission from wlanstart.sh into lib/core modules ([#270](https://github.com/sdelrio/rpi-hostap/issues/270)) ([1b4cee4](https://github.com/sdelrio/rpi-hostap/commit/1b4cee4df73440031b6f215b668e374a8111eace))
* extract default-credential warnings to shared lib/warnings.sh ([#80](https://github.com/sdelrio/rpi-hostap/issues/80)) ([#81](https://github.com/sdelrio/rpi-hostap/issues/81)) ([7b9cad7](https://github.com/sdelrio/rpi-hostap/commit/7b9cad75fbc612325f5ffcc9ae3452559a9d239e))
* extract DHCP_RANGE logic to shared lib/dhcp.sh (fixes [#76](https://github.com/sdelrio/rpi-hostap/issues/76)) ([#85](https://github.com/sdelrio/rpi-hostap/issues/85)) ([508e4a8](https://github.com/sdelrio/rpi-hostap/commit/508e4a8546d703bcd0893e4edafed233e9ca91da))
* extract HIDE_SSID logic to shared lib/ssid_hidden.sh ([#83](https://github.com/sdelrio/rpi-hostap/issues/83)) ([ea2e373](https://github.com/sdelrio/rpi-hostap/commit/ea2e3737b2b6eb084cd35980cbf883ec990e33de)), closes [#78](https://github.com/sdelrio/rpi-hostap/issues/78)
* extract MAX_STATIONS logic to shared lib/stations.sh ([#77](https://github.com/sdelrio/rpi-hostap/issues/77)) ([#84](https://github.com/sdelrio/rpi-hostap/issues/84)) ([ba76302](https://github.com/sdelrio/rpi-hostap/commit/ba76302dab8ce07576f72621b0b37086e9e69369))
* **healthcheck:** add set -euo pipefail strict mode ([#154](https://github.com/sdelrio/rpi-hostap/issues/154)) ([2a6bcbc](https://github.com/sdelrio/rpi-hostap/commit/2a6bcbcafee729ae0f158639ea2cf4fba1a40391)), closes [#151](https://github.com/sdelrio/rpi-hostap/issues/151)
* **lib:** add missing shellcheck source/shell directives ([#155](https://github.com/sdelrio/rpi-hostap/issues/155)) ([dc47633](https://github.com/sdelrio/rpi-hostap/commit/dc4763334538544e2b2fc4fcccd5a30dadd7b28a)), closes [#152](https://github.com/sdelrio/rpi-hostap/issues/152)
* module-prefix private globals in lib/core/channel.sh ([#285](https://github.com/sdelrio/rpi-hostap/issues/285)) ([#298](https://github.com/sdelrio/rpi-hostap/issues/298)) ([6a927f0](https://github.com/sdelrio/rpi-hostap/commit/6a927f0343d665b55655e0ced8242d0d227b7a6d))
* phase-based lifecycle with registered setup/teardown hooks ([#265](https://github.com/sdelrio/rpi-hostap/issues/265)) ([a780aa4](https://github.com/sdelrio/rpi-hostap/commit/a780aa4863fc9524cbac20293b0caaf490f2d118))
* **radio:** remove unreachable empty-string case branch ([#335](https://github.com/sdelrio/rpi-hostap/issues/335)) ([91c7227](https://github.com/sdelrio/rpi-hostap/commit/91c72273fc83bdc778dd6b6f821fa4e94e78d329)), closes [#313](https://github.com/sdelrio/rpi-hostap/issues/313)
* replace 'true ${VAR:=x}' idiom with ': "${VAR:=x}"' ([#73](https://github.com/sdelrio/rpi-hostap/issues/73)) ([36ae37f](https://github.com/sdelrio/rpi-hostap/commit/36ae37f167fd0bc2178c67513c454cfa154e9e09))
* **scripts:** apply shellcheck style-level cleanups ([#156](https://github.com/sdelrio/rpi-hostap/issues/156)) ([447f27a](https://github.com/sdelrio/rpi-hostap/commit/447f27aa14a1eb3076f8117c0081537ea7ac9e47)), closes [#153](https://github.com/sdelrio/rpi-hostap/issues/153)
* **scripts:** invoke get-version.sh with bash consistently ([#205](https://github.com/sdelrio/rpi-hostap/issues/205)) ([2e6158c](https://github.com/sdelrio/rpi-hostap/commit/2e6158c376f568189992c3a6ebdac91f3b02c82c)), closes [#195](https://github.com/sdelrio/rpi-hostap/issues/195)
* split lib/ into core/ (pure) and sys/ (effectful) layers ([#268](https://github.com/sdelrio/rpi-hostap/issues/268)) ([04b8ae8](https://github.com/sdelrio/rpi-hostap/commit/04b8ae8a8331720ac28cd588d83dbecdb192eb10)), closes [#240](https://github.com/sdelrio/rpi-hostap/issues/240)

## [1.0.0](https://github.com/sdelrio/rpi-hostap/compare/v0.42.0...v1.0.0) (2026-09-07)


### ✨ Features

* **docs-site:** documentation published in GitHub Pages including a tool to generate `docker run` commands


## [0.42.0](https://github.com/sdelrio/rpi-hostap/compare/v0.41.1...v0.42.0) (2026-09-07)


### ✨ Features

* **assistant:** add band & country selection ([#413](https://github.com/sdelrio/rpi-hostap/issues/413)) ([#427](https://github.com/sdelrio/rpi-hostap/issues/427)) ([6c23f78](https://github.com/sdelrio/rpi-hostap/commit/6c23f7801b8a38c41c2f54e125e9693e8b326955))
* **assistant:** add dynamic channel selector ([#414](https://github.com/sdelrio/rpi-hostap/issues/414)) ([#428](https://github.com/sdelrio/rpi-hostap/issues/428)) ([53fee34](https://github.com/sdelrio/rpi-hostap/commit/53fee341f2bf8f9c1f95cf8cfcfdaa8fc9399d36))
* **assistant:** docker run output generator ([10f6648](https://github.com/sdelrio/rpi-hostap/commit/10f6648da49b0b6a867cc1cfab2bdcd4e8935479)), closes [#420](https://github.com/sdelrio/rpi-hostap/issues/420)
* **bootstrap:** add circular dependency detection ([#350](https://github.com/sdelrio/rpi-hostap/issues/350)) ([f18b825](https://github.com/sdelrio/rpi-hostap/commit/f18b825e83bf507aeca3870648bc9ec9dddb0414))
* **config-assistant:** add advanced options section ([643f4da](https://github.com/sdelrio/rpi-hostap/commit/643f4da5a4ab80d6a1be06ee994de5e5a17a1aad))
* **config-assistant:** add advanced options section ([#432](https://github.com/sdelrio/rpi-hostap/issues/432)) ([97f6f4e](https://github.com/sdelrio/rpi-hostap/commit/97f6f4ee08291a1b1d516787e6dce818195fdca0))
* **docs-site:** add custom favicon for branding ([#383](https://github.com/sdelrio/rpi-hostap/issues/383)) ([#398](https://github.com/sdelrio/rpi-hostap/issues/398)) ([30cd6c1](https://github.com/sdelrio/rpi-hostap/commit/30cd6c163f4ca84d50e1b2e0d83c2469a0bb2578))
* **docs-site:** add form validation and reset to defaults ([#421](https://github.com/sdelrio/rpi-hostap/issues/421)) ([#447](https://github.com/sdelrio/rpi-hostap/issues/447)) ([b2cd345](https://github.com/sdelrio/rpi-hostap/commit/b2cd34505794e11b845d64090e54dc59a66e0f85))
* **docs-site:** add network settings section to configuration assistant ([b9b069e](https://github.com/sdelrio/rpi-hostap/commit/b9b069e83cadd323139001aec66fff627da38339))
* **docs-site:** add radio capabilities section to configuration assistant ([3a45a0f](https://github.com/sdelrio/rpi-hostap/commit/3a45a0fdf672288336111bb96f78d343e1f9ad42))
* **docs-site:** add security settings to configuration assistant ([06c16b9](https://github.com/sdelrio/rpi-hostap/commit/06c16b904ecb236c7e9ce897bb6d94546563c087))
* **docs-site:** add site logo to header ([#384](https://github.com/sdelrio/rpi-hostap/issues/384)) ([#396](https://github.com/sdelrio/rpi-hostap/issues/396)) ([c0da5cd](https://github.com/sdelrio/rpi-hostap/commit/c0da5cd32cacda48bedafb414969f528afb2829b))
* **docs-site:** configure logo to replace site title text ([#401](https://github.com/sdelrio/rpi-hostap/issues/401)) ([#402](https://github.com/sdelrio/rpi-hostap/issues/402)) ([ea196b7](https://github.com/sdelrio/rpi-hostap/commit/ea196b7faa3d221ea4c32b8611c916b99d42929d))
* **docs-site:** improve logo visibility and readability ([#399](https://github.com/sdelrio/rpi-hostap/issues/399)) ([d613f55](https://github.com/sdelrio/rpi-hostap/commit/d613f55d879e648277c556d96f59a56431c592dc))
* **docs-site:** override Footer with light RPi-style footer ([#395](https://github.com/sdelrio/rpi-hostap/issues/395)) ([c7fd1fb](https://github.com/sdelrio/rpi-hostap/commit/c7fd1fbec7a70de6722e4321d57780c2daf561a2))
* **docs-site:** override Header with RPi-style navigation ([#393](https://github.com/sdelrio/rpi-hostap/issues/393)) ([d420bbc](https://github.com/sdelrio/rpi-hostap/commit/d420bbc61807eb544f72fcaeda1d327401a5fa94))
* **docs-site:** restyle code blocks for cleaner light appearance ([#382](https://github.com/sdelrio/rpi-hostap/issues/382)) ([#405](https://github.com/sdelrio/rpi-hostap/issues/405)) ([48c27c8](https://github.com/sdelrio/rpi-hostap/commit/48c27c8d36df8ab79c0876d64911f301930afd49))
* **docs-site:** style nav links like Raspberry Pi site ([#394](https://github.com/sdelrio/rpi-hostap/issues/394)) ([148bd6a](https://github.com/sdelrio/rpi-hostap/commit/148bd6aa04d80ea774be55e46892d59ed03dc9bf))
* **docs:** add CardGrid with Starlight components ([#446](https://github.com/sdelrio/rpi-hostap/issues/446)) ([fb1a7cb](https://github.com/sdelrio/rpi-hostap/commit/fb1a7cbe4f2847cd8557ee20fd3f1f38fbd06f9e))
* **docs:** add configuration assistant page ([#412](https://github.com/sdelrio/rpi-hostap/issues/412)) ([#426](https://github.com/sdelrio/rpi-hostap/issues/426)) ([0a76b95](https://github.com/sdelrio/rpi-hostap/commit/0a76b9503959a0ab603ce0bb8038062ede73437f))
* **docs:** add docs-check smoke test for site build ([#355](https://github.com/sdelrio/rpi-hostap/issues/355)) ([03d92fc](https://github.com/sdelrio/rpi-hostap/commit/03d92fc86c5a3601e436f8d560881d13e84bbf79))
* **docs:** add env file output generator to configuration assistant ([98ad34c](https://github.com/sdelrio/rpi-hostap/commit/98ad34c3b9c6f033086410ab47b5e012843b47de))
* **docs:** add link checking for markdown files ([#356](https://github.com/sdelrio/rpi-hostap/issues/356)) ([e3e2792](https://github.com/sdelrio/rpi-hostap/commit/e3e27924f89b75c7455032bfc520ca34fea9000c))
* **docs:** disable pagination links globally ([#404](https://github.com/sdelrio/rpi-hostap/issues/404)) ([f144ecd](https://github.com/sdelrio/rpi-hostap/commit/f144ecd4852ac3d0cef3e2b5136007cf96665f53))
* **docs:** increase navigation bar height ([#372](https://github.com/sdelrio/rpi-hostap/issues/372)) ([#391](https://github.com/sdelrio/rpi-hostap/issues/391)) ([8169cc9](https://github.com/sdelrio/rpi-hostap/commit/8169cc9dee53034de5c773074623170673a1095d))
* **docs:** update sidebar to clean white style ([#373](https://github.com/sdelrio/rpi-hostap/issues/373)) ([#392](https://github.com/sdelrio/rpi-hostap/issues/392)) ([5c38691](https://github.com/sdelrio/rpi-hostap/commit/5c386911ec23cd536eac76880b7fb40610ae531b))
* **docs:** widen content area for desktop ([#371](https://github.com/sdelrio/rpi-hostap/issues/371)) ([#390](https://github.com/sdelrio/rpi-hostap/issues/390)) ([fa30b05](https://github.com/sdelrio/rpi-hostap/commit/fa30b05a48fee0ffeabcc5454959407c51fafcb3))
* **npm:** add supply chain attack hardening to .npmrc ([#358](https://github.com/sdelrio/rpi-hostap/issues/358)) ([13f99b6](https://github.com/sdelrio/rpi-hostap/commit/13f99b6bfb69afc977d22803916f38c38dc9ad85))
* **pages:** add GitHub Actions workflow for Pages deployment ([#343](https://github.com/sdelrio/rpi-hostap/issues/343)) ([4ea2a3f](https://github.com/sdelrio/rpi-hostap/commit/4ea2a3fd965e0d01b77f860b5ea3198a0d2133c8))
* **pages:** prebuild script to copy markdown into content collections ([#342](https://github.com/sdelrio/rpi-hostap/issues/342)) ([6ac4865](https://github.com/sdelrio/rpi-hostap/commit/6ac4865b2cf46cd0ca8e72d5d6eb5d84c03a8445))
* **pages:** scaffold Astro Starlight project in docs-site/ ([#341](https://github.com/sdelrio/rpi-hostap/issues/341)) ([0ac7bd8](https://github.com/sdelrio/rpi-hostap/commit/0ac7bd858c0992530757f07bcd84a4b5f46ac235)), closes [#336](https://github.com/sdelrio/rpi-hostap/issues/336)
* **theme-1-core:** add Roboto font from Google Fonts ([#388](https://github.com/sdelrio/rpi-hostap/issues/388)) ([513d0f9](https://github.com/sdelrio/rpi-hostap/commit/513d0f9996a96720a6627fcf987f9e92d7b640f9)), closes [#369](https://github.com/sdelrio/rpi-hostap/issues/369)
* **theme-1-core:** set light mode as default theme ([#386](https://github.com/sdelrio/rpi-hostap/issues/386)) ([611efb7](https://github.com/sdelrio/rpi-hostap/commit/611efb705c8059877bb328232f3c535c1132e0f6)), closes [#367](https://github.com/sdelrio/rpi-hostap/issues/367)
* **theme-1-core:** update accent color to Raspberry Pi red ([#385](https://github.com/sdelrio/rpi-hostap/issues/385)) ([ad91abe](https://github.com/sdelrio/rpi-hostap/commit/ad91abe392ee328a8fd0f67f635f2d4edcb0f1ef)), closes [#366](https://github.com/sdelrio/rpi-hostap/issues/366)
* **theme-1-core:** update body text color to match RPi style ([#389](https://github.com/sdelrio/rpi-hostap/issues/389)) ([1488f1e](https://github.com/sdelrio/rpi-hostap/commit/1488f1e8934e069ca0939f189a6e4fb7db8cc9c4)), closes [#370](https://github.com/sdelrio/rpi-hostap/issues/370)
* **theme-1-core:** update grayscale palette to warmer tones ([#387](https://github.com/sdelrio/rpi-hostap/issues/387)) ([79c4e46](https://github.com/sdelrio/rpi-hostap/commit/79c4e4622fc7ff5442e5afed347a7e2d34bbda79)), closes [#368](https://github.com/sdelrio/rpi-hostap/issues/368)
* **theme-4-polish:** add consistent border-radius across components ([#381](https://github.com/sdelrio/rpi-hostap/issues/381)) ([#407](https://github.com/sdelrio/rpi-hostap/issues/407)) ([5a814c7](https://github.com/sdelrio/rpi-hostap/commit/5a814c72ccc7056b00494901de18b15af8d4d185))
* **theme-4-polish:** add hero section to homepage ([#377](https://github.com/sdelrio/rpi-hostap/issues/377)) ([#406](https://github.com/sdelrio/rpi-hostap/issues/406)) ([eb7db5b](https://github.com/sdelrio/rpi-hostap/commit/eb7db5b9abaf8c99a7c2c8548ffd8f536103babf))
* **theme-4-polish:** add reusable Card component for content links ([#378](https://github.com/sdelrio/rpi-hostap/issues/378)) ([#408](https://github.com/sdelrio/rpi-hostap/issues/408)) ([8202581](https://github.com/sdelrio/rpi-hostap/commit/82025817a8a167da5c649a1a6db30f7c98044fcd))
* **theme-4-polish:** restyle admonitions to match RPi muted palette ([#379](https://github.com/sdelrio/rpi-hostap/issues/379)) ([#409](https://github.com/sdelrio/rpi-hostap/issues/409)) ([949b0eb](https://github.com/sdelrio/rpi-hostap/commit/949b0ebf7eeb755ba435f285241bcb47187d2595))
* **theme-4-polish:** update box shadows to softer diffused values ([#380](https://github.com/sdelrio/rpi-hostap/issues/380)) ([#410](https://github.com/sdelrio/rpi-hostap/issues/410)) ([487d603](https://github.com/sdelrio/rpi-hostap/commit/487d603c420d5da74d097f33fdc59ac873a717c5))


### 🩹 Fixes

* **ci:** add prebuild step and scope deploy permissions ([#364](https://github.com/sdelrio/rpi-hostap/issues/364)) ([3778cc7](https://github.com/sdelrio/rpi-hostap/commit/3778cc7f3c21bcf1b20923048a6a7d051240b3cf)), closes [#360](https://github.com/sdelrio/rpi-hostap/issues/360)
* **commands:** close issues after merge in loop-issues command ([#411](https://github.com/sdelrio/rpi-hostap/issues/411)) ([6ce06ce](https://github.com/sdelrio/rpi-hostap/commit/6ce06cebeffd82ddd7be128d3d9e16365fd57936))
* **docs-site:** ensure home.mdx and configuration-assistant.mdx are preserved during prebuild ([#441](https://github.com/sdelrio/rpi-hostap/issues/441)) ([7a38b81](https://github.com/sdelrio/rpi-hostap/commit/7a38b816f6fcfc7a59d55c0554709a35d8ab7d0d))
* **docs-site:** flatten multiline input/button tags for MDX compatibility ([7e44684](https://github.com/sdelrio/rpi-hostap/commit/7e446845e063329813086855a30b813a48e697bf))
* **docs-site:** generate README.mdx with hero and CardGrid in copy-content.sh ([#425](https://github.com/sdelrio/rpi-hostap/issues/425)) ([73b601f](https://github.com/sdelrio/rpi-hostap/commit/73b601f14a18d0047762677e8e5174a79dd1e678))
* **docs-site:** use x-bind/x-on syntax for MDX compatibility ([545c608](https://github.com/sdelrio/rpi-hostap/commit/545c6080524948f3ede82a76b6dc5742013c03ef))
* **docs:** add is:inline to Alpine.js script tags ([#436](https://github.com/sdelrio/rpi-hostap/issues/436)) ([b38c954](https://github.com/sdelrio/rpi-hostap/commit/b38c9541b292ebd08f946f664ffe4f671d300aa8))
* **docs:** correct script path for config-assistant.js ([3435a49](https://github.com/sdelrio/rpi-hostap/commit/3435a4997645947e698a25038b1bafd1ca362214))
* **docs:** guard against duplicate starlight-menu-button registration ([#442](https://github.com/sdelrio/rpi-hostap/issues/442)) ([4e65060](https://github.com/sdelrio/rpi-hostap/commit/4e650606957239512b8a5cc4844a4eed5685e923))
* **docs:** load config-assistant.js before Alpine.js to ensure function is defined ([47aab41](https://github.com/sdelrio/rpi-hostap/commit/47aab41c0ae61b68f317b20f0dd76d500dded4e2))
* **docs:** place config form labels and inputs on same line ([#444](https://github.com/sdelrio/rpi-hostap/issues/444)) ([bf680c5](https://github.com/sdelrio/rpi-hostap/commit/bf680c5e8d297f96ebee80daa520898ea643f5ef))
* **docs:** remove duplicate heading in configuration-assistant.mdx ([#440](https://github.com/sdelrio/rpi-hostap/issues/440)) ([4e1b4e6](https://github.com/sdelrio/rpi-hostap/commit/4e1b4e6ae27b53c5c54c05c6d24bcc404a172cde))
* **docs:** use correct base path for config-assistant.js and ensure correct load order ([#435](https://github.com/sdelrio/rpi-hostap/issues/435)) ([a632c34](https://github.com/sdelrio/rpi-hostap/commit/a632c348449862eb07f43c5d77ab8d13cbff8eb4))
* **pages:** add docs-site artifacts to .gitignore ([#348](https://github.com/sdelrio/rpi-hostap/issues/348)) ([001cece](https://github.com/sdelrio/rpi-hostap/commit/001cece51daedec3df8b681f8bea9d306afdcce8))
* **pages:** add frontmatter to copied docs for Starlight schema ([#346](https://github.com/sdelrio/rpi-hostap/issues/346)) ([0f6e66f](https://github.com/sdelrio/rpi-hostap/commit/0f6e66f21b2364d315a4cb492ace34a4dcb79761))
* **pages:** strip markdown heading to prevent duplicated page titles ([#352](https://github.com/sdelrio/rpi-hostap/issues/352)) ([2685110](https://github.com/sdelrio/rpi-hostap/commit/268511012395fb678680bdfa24e0c46f21aa2951))

## [0.41.1](https://github.com/sdelrio/rpi-hostap/compare/v0.41.0...v0.41.1) (2026-09-04)


### 🩹 Fixes

* **atomic:** clean up temp files on failure via trap ([#323](https://github.com/sdelrio/rpi-hostap/issues/323)) ([da2507d](https://github.com/sdelrio/rpi-hostap/commit/da2507de1065a86d4004be8dcccc7ee712132155))
* **core:** replace external commands with pure bash ([#325](https://github.com/sdelrio/rpi-hostap/issues/325)) ([f6562ab](https://github.com/sdelrio/rpi-hostap/commit/f6562ab928c8d9ae36b496bedd3ab8c04f0bc752))
* **dhcp:** declare local variables in explicit DHCP_RANGE path ([#326](https://github.com/sdelrio/rpi-hostap/issues/326)) ([cc9123e](https://github.com/sdelrio/rpi-hostap/commit/cc9123e2a692dcb3f47271d0455fc2cdb9e23505))
* **passphrase:** compute length after locale pin ([#327](https://github.com/sdelrio/rpi-hostap/issues/327)) ([4c0fa2e](https://github.com/sdelrio/rpi-hostap/commit/4c0fa2ef88fb00fc5df19693540a84720c28b5df))


### ♻️ Code Refactoring

* **radio:** remove unreachable empty-string case branch ([#335](https://github.com/sdelrio/rpi-hostap/issues/335)) ([91c7227](https://github.com/sdelrio/rpi-hostap/commit/91c72273fc83bdc778dd6b6f821fa4e94e78d329)), closes [#313](https://github.com/sdelrio/rpi-hostap/issues/313)

## [0.41.0](https://github.com/sdelrio/rpi-hostap/compare/v0.40.0...v0.41.0) (2026-08-26)


### ✨ Features

* 802.11ax (HE) support via HE_ENABLED/HE_CAPAB ([#296](https://github.com/sdelrio/rpi-hostap/issues/296)) ([e095da1](https://github.com/sdelrio/rpi-hostap/commit/e095da1c7738ad0e8f19b8fe1438a9c5d1f18bac))
* clients.sh leases subcommand showing dnsmasq DHCP leases ([#297](https://github.com/sdelrio/rpi-hostap/issues/297)) ([a07fb21](https://github.com/sdelrio/rpi-hostap/commit/a07fb21df7836f77a628de04aa97c55051496bbf))
* fail healthcheck when HEALTHCHECK_MIN_STATIONS set but control interface missing ([#283](https://github.com/sdelrio/rpi-hostap/issues/283)) ([#300](https://github.com/sdelrio/rpi-hostap/issues/300)) ([fc0ddc0](https://github.com/sdelrio/rpi-hostap/commit/fc0ddc0d205253e17b630b1e25b78aefb00ab24f))
* wlanstart.sh --check runtime state audit ([#288](https://github.com/sdelrio/rpi-hostap/issues/288)) ([#294](https://github.com/sdelrio/rpi-hostap/issues/294)) ([c2ea720](https://github.com/sdelrio/rpi-hostap/commit/c2ea72074fed4efcd98c63635ca263a2b224329f))


### 🩹 Fixes

* check nat_apply_rules/ipv6_apply_rules exit status ([#279](https://github.com/sdelrio/rpi-hostap/issues/279)) ([#304](https://github.com/sdelrio/rpi-hostap/issues/304)) ([f3ff8d7](https://github.com/sdelrio/rpi-hostap/commit/f3ff8d7798fd838f3f5ec736a3d4e6ab899ce6cc))
* clients.sh reports error when hostapd_cli fails ([#281](https://github.com/sdelrio/rpi-hostap/issues/281)) ([#302](https://github.com/sdelrio/rpi-hostap/issues/302)) ([d6e9ee1](https://github.com/sdelrio/rpi-hostap/commit/d6e9ee13a741eaac19e87faea415bd40f0c78e0b))
* COUNTRY_CODE set-but-empty skips regulatory default warning ([#301](https://github.com/sdelrio/rpi-hostap/issues/301)) ([09f66b1](https://github.com/sdelrio/rpi-hostap/commit/09f66b139726232059779acfdd80b982af7af01f))
* deep healthcheck now honors CTRL_IFACE_DIR ([#280](https://github.com/sdelrio/rpi-hostap/issues/280)) ([#303](https://github.com/sdelrio/rpi-hostap/issues/303)) ([9cd5d1f](https://github.com/sdelrio/rpi-hostap/commit/9cd5d1f24c87c6b7d5036a4c0b7035524535965c))
* MAC_FILTER=2 denylist emits macaddr_acl=0 ([#278](https://github.com/sdelrio/rpi-hostap/issues/278)) ([#305](https://github.com/sdelrio/rpi-hostap/issues/305)) ([837904d](https://github.com/sdelrio/rpi-hostap/commit/837904dfca27143ca00e0b41b0e2e851f3a0344c))


### ♻️ Code Refactoring

* module-prefix private globals in lib/core/channel.sh ([#285](https://github.com/sdelrio/rpi-hostap/issues/285)) ([#298](https://github.com/sdelrio/rpi-hostap/issues/298)) ([6a927f0](https://github.com/sdelrio/rpi-hostap/commit/6a927f0343d665b55655e0ced8242d0d227b7a6d))

## [0.40.0](https://github.com/sdelrio/rpi-hostap/compare/v0.39.0...v0.40.0) (2026-08-26)


### ✨ Features

* **wpa:** add PMF (802.11w) toggle env var ([#235](https://github.com/sdelrio/rpi-hostap/issues/235)) ([#272](https://github.com/sdelrio/rpi-hostap/issues/272)) ([a891db1](https://github.com/sdelrio/rpi-hostap/commit/a891db1f3433e006521133ba9937f7256bbc7acc))


### 🩹 Fixes

* **docker:** pin libssl3/libcrypto3 in apk install ([#271](https://github.com/sdelrio/rpi-hostap/issues/271)) ([#273](https://github.com/sdelrio/rpi-hostap/issues/273)) ([5b7e943](https://github.com/sdelrio/rpi-hostap/commit/5b7e943e7e06fe9a4abba106ae923f8e43dea08a))
* upgrade alpine packages at image build to clear CVE-2026-14456 ([#267](https://github.com/sdelrio/rpi-hostap/issues/267)) ([55939d6](https://github.com/sdelrio/rpi-hostap/commit/55939d62b5cb91ca25323867237238cd16ef88e7))


### ♻️ Code Refactoring

* declarative module loading via lib/bootstrap.sh ([#269](https://github.com/sdelrio/rpi-hostap/issues/269)) ([0a16e33](https://github.com/sdelrio/rpi-hostap/commit/0a16e33e5338c0fbbcffc0e7596b4d6a5c0d5c0b)), closes [#239](https://github.com/sdelrio/rpi-hostap/issues/239)
* deduplicate env plumbing in clients.sh and healthcheck.sh ([#243](https://github.com/sdelrio/rpi-hostap/issues/243)) ([#262](https://github.com/sdelrio/rpi-hostap/issues/262)) ([417d2db](https://github.com/sdelrio/rpi-hostap/commit/417d2db02d61d4f2353c078e502eb514d3dd3a89))
* enforce &lt;module&gt;_&lt;verb&gt; naming convention across lib/ ([#264](https://github.com/sdelrio/rpi-hostap/issues/264)) ([f2aff80](https://github.com/sdelrio/rpi-hostap/commit/f2aff803aae54e8323fc8f5f3c779a88c79ac7cb))
* extract config emission from wlanstart.sh into lib/core modules ([#270](https://github.com/sdelrio/rpi-hostap/issues/270)) ([1b4cee4](https://github.com/sdelrio/rpi-hostap/commit/1b4cee4df73440031b6f215b668e374a8111eace))
* phase-based lifecycle with registered setup/teardown hooks ([#265](https://github.com/sdelrio/rpi-hostap/issues/265)) ([a780aa4](https://github.com/sdelrio/rpi-hostap/commit/a780aa4863fc9524cbac20293b0caaf490f2d118))
* split lib/ into core/ (pure) and sys/ (effectful) layers ([#268](https://github.com/sdelrio/rpi-hostap/issues/268)) ([04b8ae8](https://github.com/sdelrio/rpi-hostap/commit/04b8ae8a8331720ac28cd588d83dbecdb192eb10)), closes [#240](https://github.com/sdelrio/rpi-hostap/issues/240)

## [0.39.0](https://github.com/sdelrio/rpi-hostap/compare/v0.38.0...v0.39.0) (2026-08-26)


### ✨ Features

* **clients:** station count command and optional min-stations healthcheck ([#247](https://github.com/sdelrio/rpi-hostap/issues/247)) ([29257e4](https://github.com/sdelrio/rpi-hostap/commit/29257e4cf029e1ac5aae3a0fd5742b1e350dbbac)), closes [#234](https://github.com/sdelrio/rpi-hostap/issues/234)
* **nat:** validate OUTGOINGS interfaces exist before applying rules ([#227](https://github.com/sdelrio/rpi-hostap/issues/227)) ([#253](https://github.com/sdelrio/rpi-hostap/issues/253)) ([c8c57aa](https://github.com/sdelrio/rpi-hostap/commit/c8c57aa2f304c067dd06a84fa9abca05c2bc0fa2))
* **radio:** add TX_POWER env var for transmit power control ([#236](https://github.com/sdelrio/rpi-hostap/issues/236)) ([#246](https://github.com/sdelrio/rpi-hostap/issues/246)) ([f5c0422](https://github.com/sdelrio/rpi-hostap/commit/f5c04223c8bc41dc6ca11e5e9445f8e0c4e3cfec))
* **secrets:** add SSID_FILE and WPA_PASSPHRASE_FILE inputs ([#232](https://github.com/sdelrio/rpi-hostap/issues/232)) ([#248](https://github.com/sdelrio/rpi-hostap/issues/248)) ([d670759](https://github.com/sdelrio/rpi-hostap/commit/d670759b8844855890922d28d72e18ab1f21901e))


### 🩹 Fixes

* **channel:** normalize COUNTRY_CODE / HW_MODE case before validation ([#222](https://github.com/sdelrio/rpi-hostap/issues/222)) ([#258](https://github.com/sdelrio/rpi-hostap/issues/258)) ([7095777](https://github.com/sdelrio/rpi-hostap/commit/7095777267e117c677ae17adbd53652ded398a6c))
* **channel:** validate 5 GHz channels against COUNTRY_CODE ([#221](https://github.com/sdelrio/rpi-hostap/issues/221)) ([#259](https://github.com/sdelrio/rpi-hostap/issues/259)) ([ed2ad8f](https://github.com/sdelrio/rpi-hostap/commit/ed2ad8f7410abac4620a42816c9a542265104410))
* **dhcp:** add bind-dynamic to avoid host DHCP conflicts ([#223](https://github.com/sdelrio/rpi-hostap/issues/223)) ([#257](https://github.com/sdelrio/rpi-hostap/issues/257)) ([1f557d5](https://github.com/sdelrio/rpi-hostap/commit/1f557d55b5dde52499c1260306d8b909371fce91))
* healthcheck passes forever when started-time file is missing ([#261](https://github.com/sdelrio/rpi-hostap/issues/261)) ([9fad925](https://github.com/sdelrio/rpi-hostap/commit/9fad925c27b93a38c4bc7d8b2c9ede9ef07fd47a))
* **ipv6:** handle sysctl failure in enable_ipv6_forwarding gracefully ([#225](https://github.com/sdelrio/rpi-hostap/issues/225)) ([#255](https://github.com/sdelrio/rpi-hostap/issues/255)) ([9202fdf](https://github.com/sdelrio/rpi-hostap/commit/9202fdf24eedf03d4fcd298de6abe4b4feba6c02))
* use iptables probe for privileged-mode check ([#228](https://github.com/sdelrio/rpi-hostap/issues/228)) ([#252](https://github.com/sdelrio/rpi-hostap/issues/252)) ([6521fbc](https://github.com/sdelrio/rpi-hostap/commit/6521fbc0eae350648167aefc3040cb15ab60267e))
* **wpa:** emit ieee80211w PMF for WPA3-SAE and mixed mode ([#220](https://github.com/sdelrio/rpi-hostap/issues/220)) ([#260](https://github.com/sdelrio/rpi-hostap/issues/260)) ([f29d1cc](https://github.com/sdelrio/rpi-hostap/commit/f29d1ccf9d361f831a6e488b5103136c130b4058))


### ♻️ Code Refactoring

* **channel:** emit informational warnings at most once per run ([#231](https://github.com/sdelrio/rpi-hostap/issues/231)) ([#249](https://github.com/sdelrio/rpi-hostap/issues/249)) ([1d9bd7a](https://github.com/sdelrio/rpi-hostap/commit/1d9bd7ac9648bbb2c27250d5117977ec9434bb9d))
* **dhcp:** compute DHCP range once per startup ([#224](https://github.com/sdelrio/rpi-hostap/issues/224)) ([#256](https://github.com/sdelrio/rpi-hostap/issues/256)) ([a8c5f11](https://github.com/sdelrio/rpi-hostap/commit/a8c5f116cdd4dd3a869c42c782748f256470ea94))
* **env:** centralize environment defaults into lib/env.sh ([#237](https://github.com/sdelrio/rpi-hostap/issues/237)) ([#244](https://github.com/sdelrio/rpi-hostap/issues/244)) ([f928f04](https://github.com/sdelrio/rpi-hostap/commit/f928f0486c9f79a43ca406e3f4990e37f844ca06))

## [0.38.0](https://github.com/sdelrio/rpi-hostap/compare/v0.37.0...v0.38.0) (2026-08-25)


### ✨ Features

* **channel:** support CHANNEL=acs automatic channel selection ([#203](https://github.com/sdelrio/rpi-hostap/issues/203)) ([4105bcf](https://github.com/sdelrio/rpi-hostap/commit/4105bcf6fd35e240e57aed10361bb4be3572c8e5))
* **clients:** add --json machine-readable station output ([#202](https://github.com/sdelrio/rpi-hostap/issues/202)) ([9258831](https://github.com/sdelrio/rpi-hostap/commit/9258831acb94bff5ec0d40f35b188db67502cb67)), closes [#198](https://github.com/sdelrio/rpi-hostap/issues/198)
* **dhcp:** validate AP_ADDR lies inside SUBNET/mask ([#211](https://github.com/sdelrio/rpi-hostap/issues/211)) ([1bcb6a8](https://github.com/sdelrio/rpi-hostap/commit/1bcb6a83371d5677247e71553c020ad06bcd385e)), closes [#189](https://github.com/sdelrio/rpi-hostap/issues/189)
* **dhcp:** validate DHCP range order, subnet bounds and AP overlap ([#210](https://github.com/sdelrio/rpi-hostap/issues/210)) ([df14903](https://github.com/sdelrio/rpi-hostap/commit/df14903dfbd1522a468723bebb45f5f1da3065fb)), closes [#190](https://github.com/sdelrio/rpi-hostap/issues/190)
* **hostapd:** HOSTAPD_EXTRA_OPTS passthrough for extra config lines ([#204](https://github.com/sdelrio/rpi-hostap/issues/204)) ([5759ed6](https://github.com/sdelrio/rpi-hostap/commit/5759ed60e0c20bb6c253ffd578f9e7831b79935e))
* **logging:** retain timestamped failure logs with rotation ([#199](https://github.com/sdelrio/rpi-hostap/issues/199)) ([#200](https://github.com/sdelrio/rpi-hostap/issues/200)) ([9ac178a](https://github.com/sdelrio/rpi-hostap/commit/9ac178a240b8ce5eea9209d44310bbb844e167bc))


### 🩹 Fixes

* **channel:** allow channel 14 only for JP + hw_mode=b ([#207](https://github.com/sdelrio/rpi-hostap/issues/207)) ([714bdab](https://github.com/sdelrio/rpi-hostap/commit/714bdabc23df6dc6020dd77d53a9cfcca0330da9)), closes [#193](https://github.com/sdelrio/rpi-hostap/issues/193)
* **config:** require HW_MODE=a when VHT_ENABLED is set ([#209](https://github.com/sdelrio/rpi-hostap/issues/209)) ([2e70381](https://github.com/sdelrio/rpi-hostap/commit/2e70381a12b380b67fa6a1eb542d01fbb6f8335c)), closes [#191](https://github.com/sdelrio/rpi-hostap/issues/191)
* **healthcheck:** explicit error when HEALTHCHECK_DEEP lacks INTERFACE ([#215](https://github.com/sdelrio/rpi-hostap/issues/215)) ([1b4733f](https://github.com/sdelrio/rpi-hostap/commit/1b4733f72b6cfef2b5d587eec3625d022a8e8ee0))
* **healthcheck:** guard HEALTHCHECK_START_PERIOD against non-numeric values ([#208](https://github.com/sdelrio/rpi-hostap/issues/208)) ([8b8b199](https://github.com/sdelrio/rpi-hostap/commit/8b8b19931da48ed18ffc23f7c112e9910cad0c4a)), closes [#192](https://github.com/sdelrio/rpi-hostap/issues/192)
* **interface:** teardown removes only configured AP_ADDR, not all addresses ([#188](https://github.com/sdelrio/rpi-hostap/issues/188)) ([#212](https://github.com/sdelrio/rpi-hostap/issues/212)) ([636e76e](https://github.com/sdelrio/rpi-hostap/commit/636e76e000a308f6ab78fab28c4150cefcdb713b))
* **security:** prevent config injection via WPA_PASSPHRASE/PRI_DNS/SEC_DNS ([#216](https://github.com/sdelrio/rpi-hostap/issues/216)) ([91b08d1](https://github.com/sdelrio/rpi-hostap/commit/91b08d1f9635ae4418fcc0d2b6e651fddcbb034a)), closes [#184](https://github.com/sdelrio/rpi-hostap/issues/184)
* **signals:** defer teardown until multirun children have exited ([#217](https://github.com/sdelrio/rpi-hostap/issues/217)) ([bb1b032](https://github.com/sdelrio/rpi-hostap/commit/bb1b0323fdfd6ba23e997106ba54c594f0d6ed1c)), closes [#183](https://github.com/sdelrio/rpi-hostap/issues/183)
* **stations:** make invalid MAX_STATIONS fatal at validation ([#213](https://github.com/sdelrio/rpi-hostap/issues/213)) ([991271a](https://github.com/sdelrio/rpi-hostap/commit/991271a7dac0bac096d256c67b10de71529430cb)), closes [#187](https://github.com/sdelrio/rpi-hostap/issues/187)


### ♻️ Code Refactoring

* **scripts:** invoke get-version.sh with bash consistently ([#205](https://github.com/sdelrio/rpi-hostap/issues/205)) ([2e6158c](https://github.com/sdelrio/rpi-hostap/commit/2e6158c376f568189992c3a6ebdac91f3b02c82c)), closes [#195](https://github.com/sdelrio/rpi-hostap/issues/195)

## [0.37.0](https://github.com/sdelrio/rpi-hostap/compare/v0.36.0...v0.37.0) (2026-08-25)


### ✨ Features

* add --version flag to wlanstart.sh ([#178](https://github.com/sdelrio/rpi-hostap/issues/178)) ([33984f1](https://github.com/sdelrio/rpi-hostap/commit/33984f1c3779c5cf74d93287bcf7c9557e6cd880))
* add leveled logging library ([#181](https://github.com/sdelrio/rpi-hostap/issues/181)) ([474efd2](https://github.com/sdelrio/rpi-hostap/commit/474efd205a9f86e781cd79f0279ee395f7360bdd))
* **clients:** add deauth subcommand ([#166](https://github.com/sdelrio/rpi-hostap/issues/166)) ([#180](https://github.com/sdelrio/rpi-hostap/issues/180)) ([1b4cb29](https://github.com/sdelrio/rpi-hostap/commit/1b4cb2980a2db9792494da2d5d963e03d082967d))
* reject unknown HW_MODE in validate mode ([#163](https://github.com/sdelrio/rpi-hostap/issues/163)) ([#176](https://github.com/sdelrio/rpi-hostap/issues/176)) ([2866361](https://github.com/sdelrio/rpi-hostap/commit/2866361d433a05ba504e123187615452301c9552))
* retain daemon failure log on non-zero exit ([#175](https://github.com/sdelrio/rpi-hostap/issues/175)) ([122fdd6](https://github.com/sdelrio/rpi-hostap/commit/122fdd65e87d5e3315acd4203ec278ed6e45249d))
* support configurable subnet mask ([#165](https://github.com/sdelrio/rpi-hostap/issues/165)) ([#179](https://github.com/sdelrio/rpi-hostap/issues/179)) ([e9dfea0](https://github.com/sdelrio/rpi-hostap/commit/e9dfea0997ed9faf92210594805e451e10b37f48))


### 🩹 Fixes

* generate configs atomically via temp file ([#173](https://github.com/sdelrio/rpi-hostap/issues/173)) ([8f707f7](https://github.com/sdelrio/rpi-hostap/commit/8f707f745154b166374fbb792078f0dd6a3781ba))
* handle missing/non-numeric sysctl in nat setup ([#174](https://github.com/sdelrio/rpi-hostap/issues/174)) ([74ab1c2](https://github.com/sdelrio/rpi-hostap/commit/74ab1c25210920e5e036f232290fea218c4748ad))
* make ipv6 rule functions self-contained ([#159](https://github.com/sdelrio/rpi-hostap/issues/159)) ([#171](https://github.com/sdelrio/rpi-hostap/issues/171)) ([e95da21](https://github.com/sdelrio/rpi-hostap/commit/e95da2109efcee3a9b00fa25af7cbcd18c829cb6))

## [0.36.0](https://github.com/sdelrio/rpi-hostap/compare/v0.35.0...v0.36.0) (2026-08-25)


### ✨ Features

* **clients:** clear error when control interface disabled ([#161](https://github.com/sdelrio/rpi-hostap/issues/161)) ([#169](https://github.com/sdelrio/rpi-hostap/issues/169)) ([737838b](https://github.com/sdelrio/rpi-hostap/commit/737838b3967c8780d43d8d2d78ca23b6fe002c86))
* **clients:** opt-in ctrl_interface and clients.sh for listing connected stations ([#134](https://github.com/sdelrio/rpi-hostap/issues/134)) ([925eec9](https://github.com/sdelrio/rpi-hostap/commit/925eec92b616707046b7c99a1f6febba3d2ef309))
* **entrypoint:** add --validate dry-run mode with CI env matrix ([#135](https://github.com/sdelrio/rpi-hostap/issues/135)) ([6afcec1](https://github.com/sdelrio/rpi-hostap/commit/6afcec1510f85859b7181351f07a90febd437d5c))
* **healthcheck:** add opt-in deep AP beacon check via hostapd_cli ([#123](https://github.com/sdelrio/rpi-hostap/issues/123)) ([#136](https://github.com/sdelrio/rpi-hostap/issues/136)) ([f4877b9](https://github.com/sdelrio/rpi-hostap/commit/f4877b9d6e4a5380112d93077ed5fac84d71a486))
* **logging:** tag daemon output and report failing service on multirun exit ([#119](https://github.com/sdelrio/rpi-hostap/issues/119)) ([#133](https://github.com/sdelrio/rpi-hostap/issues/133)) ([72d19ca](https://github.com/sdelrio/rpi-hostap/commit/72d19ca69402adccbc0e70b9bb6b4415f7b847d1))


### 🩹 Fixes

* **dhcp:** validate DHCP_RANGE fields and SUBNET instead of comma-count only ([#113](https://github.com/sdelrio/rpi-hostap/issues/113)) ([#128](https://github.com/sdelrio/rpi-hostap/issues/128)) ([d032fa7](https://github.com/sdelrio/rpi-hostap/commit/d032fa7509e8f945f1d987e81ee9147b803ee126))
* **entrypoint:** handle signals received before multirun starts ([#125](https://github.com/sdelrio/rpi-hostap/issues/125)) ([ba15dea](https://github.com/sdelrio/rpi-hostap/commit/ba15deaa2f5de26337be58f60781f92bf2f1e9c3))
* **entrypoint:** validate AP_ADDR/SUBNET and abort on IP setup failure ([#114](https://github.com/sdelrio/rpi-hostap/issues/114)) ([#127](https://github.com/sdelrio/rpi-hostap/issues/127)) ([532d34e](https://github.com/sdelrio/rpi-hostap/commit/532d34e159a89a076e9469f6fcaf37fab3928aa6))
* **healthcheck:** anchor IP match and require interface state UP ([#112](https://github.com/sdelrio/rpi-hostap/issues/112)) ([#129](https://github.com/sdelrio/rpi-hostap/issues/129)) ([c63012b](https://github.com/sdelrio/rpi-hostap/commit/c63012b63d6517c8764cda10f27e791652e3df2a))
* **healthcheck:** measure grace period from container start time, not host uptime ([#111](https://github.com/sdelrio/rpi-hostap/issues/111)) ([#130](https://github.com/sdelrio/rpi-hostap/issues/130)) ([56f0d33](https://github.com/sdelrio/rpi-hostap/commit/56f0d33f7948a805275cdc6bda98f1fd55e81177))
* **mac_filter:** make disabled path a silent no-op returning success ([#116](https://github.com/sdelrio/rpi-hostap/issues/116)) ([#131](https://github.com/sdelrio/rpi-hostap/issues/131)) ([ccf01a5](https://github.com/sdelrio/rpi-hostap/commit/ccf01a527748936828c03144b1334c37b4042cc4))
* validate SSID before writing hostapd.conf ([#170](https://github.com/sdelrio/rpi-hostap/issues/170)) ([a4fdafb](https://github.com/sdelrio/rpi-hostap/commit/a4fdafbff898d880932a1edc9287d499c752a7a0))


### ♻️ Code Refactoring

* **entrypoint:** extract NAT/interface logic into lib/nat.sh and lib/interface.sh ([#132](https://github.com/sdelrio/rpi-hostap/issues/132)) ([c2c996b](https://github.com/sdelrio/rpi-hostap/commit/c2c996bd00f385b71c734f7c34cb592d9147b943))
* **healthcheck:** add set -euo pipefail strict mode ([#154](https://github.com/sdelrio/rpi-hostap/issues/154)) ([2a6bcbc](https://github.com/sdelrio/rpi-hostap/commit/2a6bcbcafee729ae0f158639ea2cf4fba1a40391)), closes [#151](https://github.com/sdelrio/rpi-hostap/issues/151)
* **lib:** add missing shellcheck source/shell directives ([#155](https://github.com/sdelrio/rpi-hostap/issues/155)) ([dc47633](https://github.com/sdelrio/rpi-hostap/commit/dc4763334538544e2b2fc4fcccd5a30dadd7b28a)), closes [#152](https://github.com/sdelrio/rpi-hostap/issues/152)
* **scripts:** apply shellcheck style-level cleanups ([#156](https://github.com/sdelrio/rpi-hostap/issues/156)) ([447f27a](https://github.com/sdelrio/rpi-hostap/commit/447f27aa14a1eb3076f8117c0081537ea7ac9e47)), closes [#153](https://github.com/sdelrio/rpi-hostap/issues/153)

## [0.35.0](https://github.com/sdelrio/rpi-hostap/compare/v0.34.0...v0.35.0) (2026-08-24)


### ✨ Features

* **channel:** validate 5GHz channels for hw_mode=a with DFS warning ([#89](https://github.com/sdelrio/rpi-hostap/issues/89)) ([#99](https://github.com/sdelrio/rpi-hostap/issues/99)) ([a91d928](https://github.com/sdelrio/rpi-hostap/commit/a91d928e99887e9b4407cd0ea82bee0af3abdd40))
* **healthcheck:** verify AP IP assigned to interface ([#105](https://github.com/sdelrio/rpi-hostap/issues/105)) ([66d241d](https://github.com/sdelrio/rpi-hostap/commit/66d241dd01a26439af0fdbbc36edc78f9bc9114a)), closes [#91](https://github.com/sdelrio/rpi-hostap/issues/91)
* MAC address filtering (allowlist/denylist) ([#103](https://github.com/sdelrio/rpi-hostap/issues/103)) ([4da0787](https://github.com/sdelrio/rpi-hostap/commit/4da07879bad3890e775ba8736ce01a03a19a612f)), closes [#93](https://github.com/sdelrio/rpi-hostap/issues/93)
* optional IPv6 support (RA/DHCPv6 via dnsmasq) ([#102](https://github.com/sdelrio/rpi-hostap/issues/102)) ([c8667ab](https://github.com/sdelrio/rpi-hostap/commit/c8667abd0ef4c788e43d91fcdab0d4e3d2ee02fc)), closes [#94](https://github.com/sdelrio/rpi-hostap/issues/94)
* **tests:** end-to-end system test with mac80211_hwsim ([#108](https://github.com/sdelrio/rpi-hostap/issues/108)) ([7830f5e](https://github.com/sdelrio/rpi-hostap/commit/7830f5e00ac7e2c27ebf9dee8aa971e4b2328f9e))
* use multirun to manage hostapd/dnsmasq processes ([#106](https://github.com/sdelrio/rpi-hostap/issues/106)) ([3204bd6](https://github.com/sdelrio/rpi-hostap/commit/3204bd6fdfbc80393783af4e3711d954cc78118a))


### 🩹 Fixes

* flush interface address and bring link down in cleanup() ([#88](https://github.com/sdelrio/rpi-hostap/issues/88)) ([#100](https://github.com/sdelrio/rpi-hostap/issues/100)) ([d74fbd7](https://github.com/sdelrio/rpi-hostap/commit/d74fbd750bcfef0cebdcec1238746c8622a84d3a))
* validate WPA_PASSPHRASE length (8-63 chars) before starting daemons ([#97](https://github.com/sdelrio/rpi-hostap/issues/97)) ([6bd6c01](https://github.com/sdelrio/rpi-hostap/commit/6bd6c01ceec34809635be275576e406206924d06)), closes [#90](https://github.com/sdelrio/rpi-hostap/issues/90)

## [0.34.0](https://github.com/sdelrio/rpi-hostap/compare/v0.33.0...v0.34.0) (2026-08-22)


### ✨ Features

* add AP_ISOLATION env var to isolate wireless clients ([#56](https://github.com/sdelrio/rpi-hostap/issues/56)) ([201ede0](https://github.com/sdelrio/rpi-hostap/commit/201ede07082a489bd71f94682cc8bb0830a383e0))
* add HEALTHCHECK to Dockerfile ([#36](https://github.com/sdelrio/rpi-hostap/issues/36)) ([#60](https://github.com/sdelrio/rpi-hostap/issues/60)) ([a1296c4](https://github.com/sdelrio/rpi-hostap/commit/a1296c4a7b32d8c596ee9829d8164521293d90ce))
* add HIDE_SSID env var to suppress SSID broadcast ([#55](https://github.com/sdelrio/rpi-hostap/issues/55)) ([0c4b424](https://github.com/sdelrio/rpi-hostap/commit/0c4b4245b01d185c87bb8bd165e137c4b55ca8d2)), closes [#32](https://github.com/sdelrio/rpi-hostap/issues/32)
* add MAX_STATIONS env var to limit connected clients ([#54](https://github.com/sdelrio/rpi-hostap/issues/54)) ([691970d](https://github.com/sdelrio/rpi-hostap/commit/691970d158e05ff0b0ac3a1dc5008ab186c151b8))
* region-aware channel validation with COUNTRY_CODE (default EU) ([#68](https://github.com/sdelrio/rpi-hostap/issues/68)) ([df5cee6](https://github.com/sdelrio/rpi-hostap/commit/df5cee660a5f9299fe72a9915246584c8ff566db))
* validate CHANNEL against HW_MODE ([#38](https://github.com/sdelrio/rpi-hostap/issues/38)) ([#58](https://github.com/sdelrio/rpi-hostap/issues/58)) ([ed21c27](https://github.com/sdelrio/rpi-hostap/commit/ed21c27573bcc65b1ea93b11eebfa785df3ced34))
* **wpa:** add WPA3/SAE support via WPA_VERSION env var ([#74](https://github.com/sdelrio/rpi-hostap/issues/74)) ([15f1ab8](https://github.com/sdelrio/rpi-hostap/commit/15f1ab8568300d7e05d0f919c827f9ccd302566b))


### 🩹 Fixes

* always regenerate /etc/hostapd.conf so env var changes apply ([#62](https://github.com/sdelrio/rpi-hostap/issues/62)) ([#67](https://github.com/sdelrio/rpi-hostap/issues/67)) ([ca571fc](https://github.com/sdelrio/rpi-hostap/commit/ca571fc937c85bc9b5fb951e6438e7e5968d2e01))
* correct 'Througput' typo in wlanstart.sh comments ([#66](https://github.com/sdelrio/rpi-hostap/issues/66)) ([8d2c81f](https://github.com/sdelrio/rpi-hostap/commit/8d2c81f3a152b3b8e20f97d245d210465eea1e75))
* quote remaining expansions and use arrays for OUTGOINGS parsing ([#72](https://github.com/sdelrio/rpi-hostap/issues/72)) ([07d4d7d](https://github.com/sdelrio/rpi-hostap/commit/07d4d7d90d55f8ecd7cbb758ed49b9a520f05265))
* replace deprecated ifconfig with ip commands on Linux ([#51](https://github.com/sdelrio/rpi-hostap/issues/51)) ([585dc4e](https://github.com/sdelrio/rpi-hostap/commit/585dc4ee258ac56c8d765fafabf967384ecd3640)), closes [#28](https://github.com/sdelrio/rpi-hostap/issues/28)
* sync Dockerfile VERSION with release-please manifest ([#70](https://github.com/sdelrio/rpi-hostap/issues/70)) ([6c50cda](https://github.com/sdelrio/rpi-hostap/commit/6c50cdab2f7b84f76830dbc751badd0e8063e710))
* **wlanstart:** add bats tests for graceful shutdown cleanup ([50c6043](https://github.com/sdelrio/rpi-hostap/commit/50c60432541d353aaec33a406a35f3b63a0a87d8))
* **wlanstart:** add graceful shutdown with proper daemon cleanup ([bfbed79](https://github.com/sdelrio/rpi-hostap/commit/bfbed79ccccecdf0d2a3f45cc7393e1259554708)), closes [#37](https://github.com/sdelrio/rpi-hostap/issues/37)


### ♻️ Code Refactoring

* extract AP_ISOLATION logic to shared lib ([#82](https://github.com/sdelrio/rpi-hostap/issues/82)) ([0d824f0](https://github.com/sdelrio/rpi-hostap/commit/0d824f042424f50774663571671abf2e404f42f7))
* extract channel validation to shared lib/channel.sh ([#86](https://github.com/sdelrio/rpi-hostap/issues/86)) ([ab13c0b](https://github.com/sdelrio/rpi-hostap/commit/ab13c0bb5ccd154a8735ef355c1ec8ee7e227f90))
* extract default-credential warnings to shared lib/warnings.sh ([#80](https://github.com/sdelrio/rpi-hostap/issues/80)) ([#81](https://github.com/sdelrio/rpi-hostap/issues/81)) ([7b9cad7](https://github.com/sdelrio/rpi-hostap/commit/7b9cad75fbc612325f5ffcc9ae3452559a9d239e))
* extract DHCP_RANGE logic to shared lib/dhcp.sh (fixes [#76](https://github.com/sdelrio/rpi-hostap/issues/76)) ([#85](https://github.com/sdelrio/rpi-hostap/issues/85)) ([508e4a8](https://github.com/sdelrio/rpi-hostap/commit/508e4a8546d703bcd0893e4edafed233e9ca91da))
* extract HIDE_SSID logic to shared lib/ssid_hidden.sh ([#83](https://github.com/sdelrio/rpi-hostap/issues/83)) ([ea2e373](https://github.com/sdelrio/rpi-hostap/commit/ea2e3737b2b6eb084cd35980cbf883ec990e33de)), closes [#78](https://github.com/sdelrio/rpi-hostap/issues/78)
* extract MAX_STATIONS logic to shared lib/stations.sh ([#77](https://github.com/sdelrio/rpi-hostap/issues/77)) ([#84](https://github.com/sdelrio/rpi-hostap/issues/84)) ([ba76302](https://github.com/sdelrio/rpi-hostap/commit/ba76302dab8ce07576f72621b0b37086e9e69369))
* replace 'true ${VAR:=x}' idiom with ': "${VAR:=x}"' ([#73](https://github.com/sdelrio/rpi-hostap/issues/73)) ([36ae37f](https://github.com/sdelrio/rpi-hostap/commit/36ae37f167fd0bc2178c67513c454cfa154e9e09))

## [0.33.0](https://github.com/sdelrio/rpi-hostap/compare/v0.32.0...v0.33.0) (2026-08-21)


### Features

* add DHCP_RANGE env var for explicit control ([#40](https://github.com/sdelrio/rpi-hostap/issues/40)) ([#47](https://github.com/sdelrio/rpi-hostap/issues/47)) ([6738670](https://github.com/sdelrio/rpi-hostap/commit/6738670cf3cbaf736020f37b5d5ab97046fb5b9c))


### Bug Fixes

* add exit-on-error for dnsmasq and hostapd startup ([#49](https://github.com/sdelrio/rpi-hostap/issues/49)) ([00f8405](https://github.com/sdelrio/rpi-hostap/commit/00f84054143243c2e86571859772f823de5bde97)), closes [#30](https://github.com/sdelrio/rpi-hostap/issues/30)
* use DOCKERHUB_USER secret name ([a497462](https://github.com/sdelrio/rpi-hostap/commit/a497462c7b8e2817c178099b16f13b429e6cf84a))

## [0.32.0](https://github.com/sdelrio/rpi-hostap/compare/v0.31.0...v0.32.0) (2026-08-09)


### Features

* modernize stack - alpine 3.24, dnsmasq, GitHub Actions, release-please ([77b5fd6](https://github.com/sdelrio/rpi-hostap/commit/77b5fd65b9c5a51140b651a37e222d96586af6ae))
* modernize stack - alpine 3.24, dnsmasq, GitHub Actions, release-please ([40c96e4](https://github.com/sdelrio/rpi-hostap/commit/40c96e42191b8ec0179365d5957fe314cff1fbce))


### Bug Fixes

* change release-please type from docker to simple ([6f9ac70](https://github.com/sdelrio/rpi-hostap/commit/6f9ac70ab48c0bcb4a38e1e739f91dd974202dc6))
