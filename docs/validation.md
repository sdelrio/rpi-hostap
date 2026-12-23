# Validation

## Dry-Run Validation (`--validate`)

`wlanstart.sh --validate` (aliases: `-t`, `--test`) checks the configuration without touching the system:

```bash
docker run --rm \
  -e INTERFACE=wlan0 -e SSID=myap -e WPA_PASSPHRASE=supersecret -e COUNTRY_CODE=US \
  sdelrio/rpi-hostap:latest --validate
```

It applies the same environment defaults as a normal start, runs the shared validator list (interface presence, channel/regulatory, IPv4 addresses, passphrase, SSID, MAC filter, TX power, WPA/PMF, `MAX_STATIONS`, DHCP range) and, on success, prints the generated `hostapd.conf` and `dnsmasq.conf` to stdout. It performs no system mutations: no interface changes, sysctls, iptables rules or daemons.

On invalid configuration it exits non-zero and lists all validation errors (not just the first). This is covered in CI by the bats suite (`tests/validate_mode.bats`).

Dry-run validation is also the recommended first step when [troubleshooting a container that exits immediately](troubleshooting.md#container-exits-immediately).

## Runtime State Audit (`--check`)

`wlanstart.sh --check` (alias: `-c`) is a read-only audit of the live system against the resolved configuration. It reports each item individually as `[OK]` or `[FAIL]` and exits non-zero listing failures:

- iptables `POSTROUTING MASQUERADE` rule for `${SUBNET}/${DHCP_PREFIX}` (per `OUTGOINGS` interface when set)
- iptables `FORWARD` rules for `${INTERFACE}`
- ip6tables `FORWARD` rules (when `IPV6=1`)
- sysctls `ip_forward`/`ip_dynaddr` = 1
- `${AP_ADDR}/${DHCP_PREFIX}` assigned to `${INTERFACE}` with link UP

It never mutates state: only rule existence checks (`iptables -C`), sysctl reads and `ip addr/link show` queries are performed.

```bash
docker exec rpi-hostap /bin/wlanstart.sh --check
```

See also: [dry-run validation](#dry-run-validation---validate) for checking the configuration itself before startup.

## Version (`--version`)

`wlanstart.sh --version` (alias `-V`) prints the container version from `WLANSTART_VERSION` (set at build time from the release tag). Outside the image it falls back to the release manifest via `scripts/get-version.sh` when `jq` is available, or prints `unknown`.

```bash
docker run --rm sdelrio/rpi-hostap:latest --version
```

See also: [regional channel validation](configuration.md#regional-channel-validation) (checked by the channel/regulatory validator), [MAC filtering](configuration.md#mac-address-filtering-optional) (file presence validated at start) and the [HT/VHT tuning notes](configuration.md#htvht-80211nac-tuning) for values passed through unvalidated.

---

_Last updated: 2026-12-18_
