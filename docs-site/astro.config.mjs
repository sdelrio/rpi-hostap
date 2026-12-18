import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import starlightLinksValidator from 'starlight-links-validator';

const SITE_URL = 'https://sdelrio.github.io';
const BASE_PATH = '/rpi-hostap';

export default defineConfig({
  site: SITE_URL,
  base: BASE_PATH,
  integrations: [
    starlight({
      title: 'rpi-hostap',
      description: 'Lightweight Docker container that turns a Raspberry Pi into a wireless Access Point with DHCP server.',
      pagination: false, // disables nex/prev links globally
      favicon: '/favicon.svg',
      logo: {
        src: './src/assets/logo.svg',
        alt: 'rpi-hostap logo',
        replacesTitle: true,
      },
      editLink: {
        baseUrl: 'https://github.com/sdelrio/rpi-hostap/edit/master/',
      },
      social: [
        { icon: 'github', label: 'GitHub', href: 'https://github.com/sdelrio/rpi-hostap' },
      ],
      customCss: [
        './src/styles/custom.css',
      ],
      components: {
        ThemeProvider: './src/components/ThemeProvider.astro',
        Header: './src/components/Header.astro',
        Footer: './src/components/Footer.astro',
      },
      head: [
        {
          tag: 'link',
          attrs: { rel: 'preconnect', href: 'https://fonts.googleapis.com' },
        },
        {
          tag: 'link',
          attrs: { rel: 'preconnect', href: 'https://fonts.gstatic.com', crossorigin: true },
        },
        {
          tag: 'link',
          attrs: {
            rel: 'stylesheet',
            href: 'https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap',
          },
        },
      ],
      plugins: [
        // docs/*.md is dual-purpose: it is browsed on GitHub (where relative
        // links are correct) and copied into this site by scripts/copy-content.sh.
        // Validating those relative links as errors does not work for both
        // targets, so only site-absolute /base/... links are validated here.
        starlightLinksValidator({
          errorOnRelativeLinks: false,
        }),
      ],
      sidebar: [
        {
          label: 'Home',
          items: [
            { label: 'Home', link: '/home' },
            { label: 'Readme', link: '/readme' },
            { label: 'Index', link: '/' },
          ],
        },
        {
          label: 'Configuration',
          items: [
            { label: 'Quickstart', link: '/readme#quick-start' },
            { label: 'Configuration', link: '/readme#configuration' },
          ],
        },
        {
          label: 'Advanced Configuration',
          items: [
            { label: 'Overview', link: '/configuration' },
            { label: 'HT/VHT Tuning', link: '/configuration#htvht-80211nac-tuning' },
            { label: 'HE (802.11ax) Tuning', link: '/configuration#he-80211ax-tuning' },
            { label: 'Transmit Power', link: '/configuration#transmit-power-optional' },
            { label: 'MAC Filtering', link: '/configuration#mac-address-filtering-optional' },
            { label: 'Secret-File Inputs', link: '/configuration#secret-file-inputs-optional' },
            { label: 'WPA3 / SAE', link: '/configuration#wpa3-sae' },
            { label: 'PMF (802.11w)', link: '/configuration#pmf-80211w' },
            { label: 'Regional Channels', link: '/configuration#regional-channel-validation' },
            { label: 'Driver Override', link: '/configuration#driver-override' },
            { label: 'Extra hostapd Options', link: '/configuration#extra-hostapd-options' },
          ],
        },
        {
          label: 'Networking',
          items: [
            { label: 'Overview', link: '/networking' },
            { label: 'NAT / IP Forwarding', link: '/networking#nat--ip-forwarding' },
            { label: 'IPv6 Support', link: '/networking#ipv6-support-optional' },
            { label: 'Outgoing Interfaces', link: '/networking#outgoing-interfaces' },
          ],
        },
        { label: 'Validation', link: '/validation' },
        { label: 'Operations', link: '/operations' },
        { label: 'Health Check', link: '/healthcheck' },
        { label: 'Troubleshooting', link: '/troubleshooting' },
        {
          label: 'Tools',
          items: [
            { label: 'Configuration Assistant', link: '/configuration-assistant' },
          ],
        },
        {
          label: 'Reference',
          items: [
            { label: 'Specification', link: '/spec' },
            { label: 'Changelog', link: '/changelog' },
            { label: 'CI / E2E Tests', link: '/ci' },
          ],
        },
      ],
    }),
  ],
});
