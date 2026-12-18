const ENV_DEFAULTS = {
  SSID: 'raspberry',
  WPA_PASSPHRASE: 'passw0rd',
  WPA_VERSION: '2',
  HW_MODE: 'g',
  CHANNEL: '11',
  SUBNET: '192.168.254.0',
  AP_ADDR: '192.168.254.1',
  PRI_DNS: '8.8.8.8',
  SEC_DNS: '8.8.4.4',
  DHCP_LEASE: '12h',
}

const COMPONENT_DEFAULTS = {
  hwMode: 'g',
  countryCode: 'EU',
  channel: '11',
  wpaVersion: '2',
  wpaPassphrase: 'passw0rd',
  showPassphrase: false,
  pmfAuto: true,
  pmf: '0',
  subnet: '192.168.254.0',
  apAddr: '192.168.254.1',
  dhcpRangeAuto: true,
  dhcpRangeStart: '192.168.254.100',
  dhcpRangeEnd: '192.168.254.200',
  dhcpRangeMask: '255.255.255.0',
  dhcpLease: '12h',
  priDns: '8.8.8.8',
  secDns: '8.8.4.4',
  outgoings: '',
  ipv6: false,
  ssid: 'raspberry',
  ssidFile: '',
  wpaPassphraseFile: '',
  hideSsid: false,
  maxStations: '0',
  apIsolation: false,
  macFilter: '0',
  macAclFile: '',
  txPower: '',
  interface: 'wlan0',
  driver: '',
  htEnabled: false,
  htCapab: '',
  vhtEnabled: false,
  vhtCapab: '',
  heEnabled: false,
  heCapab: '',
  showAllVars: false,
  copied: false,
  containerName: 'rpi-hostap',
  copiedDocker: false,
}

const channels2G = {
  US: [1,2,3,4,5,6,7,8,9,10,11],
  CA: [1,2,3,4,5,6,7,8,9,10,11],
  MX: [1,2,3,4,5,6,7,8,9,10,11],
  JP: [1,2,3,4,5,6,7,8,9,10,11,12,13,14],
  AU: [1,2,3,4,5,6,7,8,9,10,11,12,13],
  EU: [1,2,3,4,5,6,7,8,9,10,11,12,13],
}
// Channel rules mirror lib/core/channel.sh: 36-48 always allowed, DFS 52-144
// allowed with a warning, 149-165 only for US/CA/MX/JP.
const channels5G = {
  US: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144,149,153,157,161,165],
  CA: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144,149,153,157,161,165],
  MX: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144,149,153,157,161,165],
  JP: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144,149,153,157,161,165],
  AU: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144],
  EU: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144],
}
const dfsChannels = new Set([52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144])

const _countryGroup = {
  US: 'US', CA: 'CA', MX: 'MX', JP: 'JP', AU: 'AU',
  GB: 'EU', DE: 'EU', FR: 'EU', IT: 'EU', ES: 'EU', NL: 'EU', BE: 'EU',
  AT: 'EU', PT: 'EU', IE: 'EU', FI: 'EU', SE: 'EU', DK: 'EU', NO: 'EU',
  PL: 'EU', CZ: 'EU', RO: 'EU', HU: 'EU', BG: 'EU', HR: 'EU', SK: 'EU',
  SI: 'EU', LT: 'EU', LV: 'EU', EE: 'EU', CY: 'EU', LU: 'EU', MT: 'EU',
  GR: 'EU', CH: 'EU',
}

function configAssistant() {
  return {
    ...COMPONENT_DEFAULTS,

    _buildAllVars() {
      const v = {}
      if (this.ssidFile) v.SSID_FILE = this.ssidFile
      else v.SSID = this.ssid
      if (this.wpaPassphraseFile) v.WPA_PASSPHRASE_FILE = this.wpaPassphraseFile
      else v.WPA_PASSPHRASE = this.wpaPassphrase
      Object.assign(v, {
        WPA_VERSION: this.wpaVersion,
        HW_MODE: this.hwMode,
        CHANNEL: this.channel === 'acs' ? 'acs' : this.channel,
        SUBNET: this.subnet,
        AP_ADDR: this.apAddr,
        PRI_DNS: this.priDns,
        SEC_DNS: this.secDns,
        INTERFACE: this.interface,
      })
      if (this.countryCode) v.COUNTRY_CODE = this.countryCode

      // PMF is omitted when auto-derived; the container derives it from WPA_VERSION.
      if (!this.pmfAuto) v.PMF = this.pmf

      if (this.dhcpRangeAuto) {
        v.DHCP_LEASE = this.dhcpLease
      } else {
        v.DHCP_RANGE = `${this.dhcpRangeStart},${this.dhcpRangeEnd},${this.dhcpRangeMask},${this.dhcpLease}`
      }

      if (this.outgoings) v.OUTGOINGS = this.outgoings
      if (this.hideSsid) v.HIDE_SSID = '1'
      if (this.apIsolation) v.AP_ISOLATION = '1'
      if (this.maxStations && this.maxStations !== '0') v.MAX_STATIONS = this.maxStations
      if (this.macFilter !== '0') {
        v.MAC_FILTER = this.macFilter
        v.MAC_ACL_FILE = this.macAclFile
      }
      if (this.txPower) v.TX_POWER = this.txPower
      if (this.driver) v.DRIVER = this.driver
      if (this.htEnabled) {
        v.HT_ENABLED = '1'
        if (this.htCapab) v.HT_CAPAB = this.htCapab
      }
      if (this.vhtEnabled) {
        v.VHT_ENABLED = '1'
        if (this.vhtCapab) v.VHT_CAPAB = this.vhtCapab
      }
      if (this.heEnabled) {
        v.HE_ENABLED = '1'
        if (this.heCapab) v.HE_CAPAB = this.heCapab
      }
      if (this.ipv6) v.IPV6 = '1'

      return v
    },

    get envFileOutput() {
      const allVars = this._buildAllVars()

      const vars = this.showAllVars
        ? Object.entries(allVars)
        : Object.entries(allVars).filter(([k, v]) => ENV_DEFAULTS[k] !== v)

      if (vars.length === 0 && !this.showAllVars) return '# No non-default values'

      return vars.map(([k, v]) => `${k}=${v}`).join('\n')
    },

    get availableChannels() {
      const code = (this.countryCode || '').toUpperCase()
      const group = _countryGroup[code] || 'EU'
      const list = this.hwMode === 'a' ? channels5G : channels2G
      const channels = list[group] || []
      if (this.hwMode === 'a') return channels
      // Channel 14 is only allowed in Japan with hw_mode=b (802.11b).
      return channels.filter(ch => ch !== 14 || (group === 'JP' && this.hwMode === 'b'))
    },

    get subnetPrefix() {
      const parts = this.subnet.split('.')
      parts.length = 3
      return parts.join('.')
    },

    init() {
      this._syncChannelState()
      this.$watch('hwMode', (mode) => {
        this._syncChannelState()
        if (mode !== 'a') {
          this.vhtEnabled = false
          this.vhtCapab = ''
          this.heEnabled = false
          this.heCapab = ''
        }
      })
      this.$watch('countryCode', () => this._syncChannelState())
      this.$watch('wpaVersion', () => { if (this.pmfAuto) this._derivePmf() })
      this.$watch('pmfAuto', (on) => { if (on) this._derivePmf() })
      this.$watch('subnet', () => {
        if (this.dhcpRangeAuto) this._syncDhcpRange()
      })
      this.$watch('dhcpRangeAuto', (on) => { if (on) this._syncDhcpRange() })
    },

    _syncChannelState() {
      this._syncChannel()
      this._populateChannelOptions()
    },

    _populateChannelOptions() {
      const select = document.getElementById('channel')
      if (!select) return
      select.innerHTML = ''
      const acs = document.createElement('option')
      acs.value = 'acs'
      acs.textContent = 'Auto (ACS)'
      select.appendChild(acs)
      for (const ch of this.availableChannels) {
        const opt = document.createElement('option')
        opt.value = String(ch)
        opt.textContent = dfsChannels.has(ch) ? `${ch} (DFS)` : String(ch)
        select.appendChild(opt)
      }
      const current = this.channel === 'acs' ? 'acs' : String(this.channel)
      select.value = current
      if (select.value !== current) {
        this.channel = 'acs'
        select.value = 'acs'
      }
    },

    _syncDhcpRange() {
      const prefix = this.subnetPrefix
      this.dhcpRangeStart = prefix + '.100'
      this.dhcpRangeEnd = prefix + '.200'
    },

    _syncChannel() {
      if (this.channel === 'acs') return
      if (!this.availableChannels.includes(parseInt(this.channel, 10))) {
        this.channel = this.availableChannels.length ? String(this.availableChannels[0]) : 'acs'
      }
    },

    _derivePmf() {
      const map = { '2': '0', '3': '2', mixed: '1' }
      this.pmf = map[this.wpaVersion] || '0'
    },

    get dockerRunCommand() {
      const allVars = this._buildAllVars()

      const nonDefault = Object.entries(allVars).filter(([k, v]) => ENV_DEFAULTS[k] !== v)

      const envFlags = nonDefault.map(([k, v]) => `-e ${k}="${v}"`).join(' \\\n  ')

      let cmd = `docker run -d \\\n  --privileged \\\n  --net host \\\n  --name "${this.containerName}" \\`

      if (envFlags) {
        cmd += `\n  ${envFlags} \\`
      }

      cmd += `\n  ghcr.io/sdelrio/rpi-hostap`

      return cmd
    },

    generateCommand() {
      return this.dockerRunCommand
    },

    copyToClipboard() {
      const output = this.envFileOutput
      navigator.clipboard.writeText(output).then(() => {
        this.copied = true
        setTimeout(() => { this.copied = false }, 2000)
      })
    },

    copyDockerCommand() {
      navigator.clipboard.writeText(this.dockerRunCommand).then(() => {
        this.copiedDocker = true
        setTimeout(() => { this.copiedDocker = false }, 2000)
      })
    },

    toggleShowAll() {
      this.showAllVars = !this.showAllVars
    },

    _validateIpv4(value, label) {
      const ipPattern = /^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$/
      const match = value.match(ipPattern)
      if (!match) return `${label} must be a valid IPv4 address (e.g. 192.168.254.0)`
      const octets = match.slice(1)
      if (octets.some(o => (o.length > 1 && o.startsWith('0')) || Number(o) > 255)) {
        return `${label} must be a valid IPv4 address (octets 0-255, no leading zeros)`
      }
      return null
    },

    _ipToInt(ip) {
      return ip.split('.').reduce((acc, o) => ((acc << 8) + Number(o)) >>> 0, 0)
    },

    _maskInfo(mask) {
      const err = this._validateIpv4(mask, 'Subnet mask')
      if (err) return { error: err }
      const maskInt = this._ipToInt(mask)
      let prefix = 0
      for (let bit = 31; bit >= 0; bit--) {
        if (((maskInt >>> bit) & 1) === 1) prefix++
        else break
      }
      const expected = prefix === 0 ? 0 : prefix === 32 ? 0xFFFFFFFF : ((0xFFFFFFFF << (32 - prefix)) >>> 0)
      if ((maskInt >>> 0) !== expected) return { error: `Subnet mask '${mask}' is not contiguous` }
      return { prefix, maskInt }
    },

    _effectiveMask() {
      return this.dhcpRangeAuto ? '255.255.255.0' : this.dhcpRangeMask
    },

    validateSsid() {
      if (this.ssidFile) return null
      const bytes = new TextEncoder().encode(this.ssid).length
      if (bytes < 1 || bytes > 32) return 'SSID must be 1-32 bytes'
      if (/\n|\r/.test(this.ssid)) return 'SSID cannot contain newlines'
      if (/[#=]/.test(this.ssid)) return 'SSID cannot contain # or ='
      if (/^\s|\s$/.test(this.ssid)) return 'SSID cannot have leading/trailing whitespace'
      return null
    },

    validatePassphrase() {
      if (this.wpaPassphraseFile) return null
      const bytes = new TextEncoder().encode(this.wpaPassphrase).length
      if (bytes < 8) return 'Passphrase must be at least 8 bytes'
      if (bytes > 63) return 'Passphrase must be 63 bytes or fewer'
      if (/[\x00-\x1f\x7f]/.test(this.wpaPassphrase)) return 'Passphrase cannot contain control characters'
      return null
    },

    validateSubnet() {
      if (!this.subnet) return 'Subnet is required'
      const err = this._validateIpv4(this.subnet, 'Subnet')
      if (err) return err
      const mask = this._effectiveMask()
      const maskInfo = this._maskInfo(mask)
      if (maskInfo.error) return null
      if (((this._ipToInt(this.subnet) & maskInfo.maskInt) >>> 0) !== this._ipToInt(this.subnet)) {
        return `Subnet must be a network address for mask ${mask} (host bits must be 0)`
      }
      return null
    },

    validateApAddr() {
      if (!this.apAddr) return 'AP address is required'
      const err = this._validateIpv4(this.apAddr, 'AP address')
      if (err) return err
      const maskInfo = this._maskInfo(this._effectiveMask())
      if (maskInfo.error || this._validateIpv4(this.subnet, 'Subnet') !== null) return null
      const subnetInt = this._ipToInt(this.subnet)
      const apInt = this._ipToInt(this.apAddr)
      if (((apInt & maskInfo.maskInt) >>> 0) !== ((subnetInt & maskInfo.maskInt) >>> 0)) {
        return `AP address must be inside subnet ${this.subnet}/${maskInfo.prefix}`
      }
      if (this.dhcpRangeAuto) {
        const autoStart = `${this.subnetPrefix}.100`
        const autoEnd = `${this.subnetPrefix}.200`
        if (apInt >= this._ipToInt(autoStart) && apInt <= this._ipToInt(autoEnd)) {
          return `AP address must not be inside the default DHCP range (${autoStart}-${autoEnd})`
        }
      }
      return null
    },

    validateDhcpRangeMask() {
      if (this.dhcpRangeAuto) return null
      return this._maskInfo(this.dhcpRangeMask).error || null
    },

    validateDhcpRange() {
      if (this.dhcpRangeAuto) return null
      const startErr = this._validateIpv4(this.dhcpRangeStart, 'DHCP range start')
      if (startErr) return startErr
      const endErr = this._validateIpv4(this.dhcpRangeEnd, 'DHCP range end')
      if (endErr) return endErr
      const startInt = this._ipToInt(this.dhcpRangeStart)
      const endInt = this._ipToInt(this.dhcpRangeEnd)
      if (startInt > endInt) return 'DHCP range start must not exceed end'
      const maskInfo = this._maskInfo(this.dhcpRangeMask)
      if (maskInfo.error || this._validateIpv4(this.subnet, 'Subnet') !== null) return null
      const subnetInt = this._ipToInt(this.subnet)
      for (const [name, addr, value] of [
        ['start', this.dhcpRangeStart, startInt],
        ['end', this.dhcpRangeEnd, endInt],
      ]) {
        if (((value & maskInfo.maskInt) >>> 0) !== ((subnetInt & maskInfo.maskInt) >>> 0)) {
          return `DHCP range ${name} '${addr}' is outside subnet ${this.subnet}/${maskInfo.prefix}`
        }
      }
      if (this._validateIpv4(this.apAddr, 'AP address') === null) {
        const apInt = this._ipToInt(this.apAddr)
        if (apInt >= startInt && apInt <= endInt) {
          return `DHCP range must not contain AP_ADDR '${this.apAddr}'`
        }
      }
      return null
    },

    validateDhcpLease() {
      if (!/^[0-9]+[hms]?$/.test(this.dhcpLease)) {
        return 'DHCP lease must be an integer optionally followed by h/m/s (e.g. 12h)'
      }
      return null
    },

    validatePmf() {
      if (this.pmfAuto) return null
      if (!['0', '1', '2'].includes(this.pmf)) {
        return 'PMF must be 0 (disabled), 1 (optional) or 2 (required)'
      }
      if (this.wpaVersion === '3' && this.pmf === '0') {
        return 'PMF=0 is incompatible with WPA_VERSION=3 (WPA3-SAE requires PMF)'
      }
      return null
    },

    validateChannel() {
      if (this.channel === 'acs') return null
      const ch = parseInt(this.channel, 10)
      if (!this.availableChannels.includes(ch)) {
        const code = (this.countryCode || 'EU').toUpperCase()
        const band = this.hwMode === 'a' ? '5GHz' : '2.4GHz'
        const channel14Hint = ch === 14 && code === 'JP' && this.hwMode !== 'b'
          ? ' (channel 14 requires hw_mode=b)'
          : ''
        return `Channel ${this.channel} is not available for ${code} on ${band}${channel14Hint}`
      }
      return null
    },

    validateMaxStations() {
      if (!/^[0-9]+$/.test(this.maxStations)) return 'Max stations must be a non-negative integer'
      return null
    },

    validateOutgoings() {
      if (!this.outgoings) return null
      const parts = this.outgoings.split(',')
      if (parts.some(p => !p || /\s/.test(p))) {
        return 'Outgoing interfaces must be comma-separated names without spaces (e.g. eth0,wwan0)'
      }
      return null
    },

    validateInterface() {
      if (!this.interface) return 'Interface is required'
      return null
    },

    validateMacFilter() {
      if (this.macFilter !== '0' && !this.macAclFile) {
        return 'MAC_FILTER requires MAC ACL file path'
      }
      return null
    },

    validateTxPower() {
      if (!this.txPower) return null
      if (this.txPower === 'auto') return null
      if (!/^[0-9]+$/.test(this.txPower)) return 'TX power must be an integer in dBm or "auto"'
      return null
    },

    get validationErrors() {
      const errors = {}
      const ssidErr = this.validateSsid()
      if (ssidErr) errors.ssid = ssidErr
      const passErr = this.validatePassphrase()
      if (passErr) errors.passphrase = passErr
      const pmfErr = this.validatePmf()
      if (pmfErr) errors.pmf = pmfErr
      const subnetErr = this.validateSubnet()
      if (subnetErr) errors.subnet = subnetErr
      const apErr = this.validateApAddr()
      if (apErr) errors.apAddr = apErr
      const rangeMaskErr = this.validateDhcpRangeMask()
      if (rangeMaskErr) errors.dhcpRangeMask = rangeMaskErr
      const rangeErr = this.validateDhcpRange()
      if (rangeErr) errors.dhcpRange = rangeErr
      const leaseErr = this.validateDhcpLease()
      if (leaseErr) errors.dhcpLease = leaseErr
      const channelErr = this.validateChannel()
      if (channelErr) errors.channel = channelErr
      const maxErr = this.validateMaxStations()
      if (maxErr) errors.maxStations = maxErr
      const ifaceErr = this.validateInterface()
      if (ifaceErr) errors.interface = ifaceErr
      const outgoingsErr = this.validateOutgoings()
      if (outgoingsErr) errors.outgoings = outgoingsErr
      const macFilterErr = this.validateMacFilter()
      if (macFilterErr) errors.macAclFile = macFilterErr
      const txErr = this.validateTxPower()
      if (txErr) errors.txPower = txErr
      return errors
    },

    get isValid() {
      return Object.keys(this.validationErrors).length === 0
    },

    resetToDefaults() {
      if (!confirm('Reset all settings to defaults?')) return
      Object.assign(this, COMPONENT_DEFAULTS)
      this._syncChannelState()
    }
  }
}
