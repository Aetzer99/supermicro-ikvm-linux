# Supermicro-iKVM 1.0.0

[Deutsch](README.de.md) · [English guide (PDF)](docs/Supermicro-iKVM_1.0.0_Guide_EN.pdf) · [Deutsche Anleitung (PDF)](docs/Supermicro-iKVM_1.0.0_Anleitung_DE.pdf)

Launch the Java IPMI console of an older Supermicro server from an Ubuntu desktop. The package registers a handler for JNLP files and keeps its Java runtime under `/opt/supermicro-ikvm/`. The server's management controller (BMC) supplies the viewer and native libraries. This independent project has no vendor endorsement.

> **Release pending review.** Distribution rights for an IcedTea-Web class and the source of eleven Rhino classes remain unresolved. See [third-party notices](NOTICES.md) and [source coverage](SOURCES.md). The licence for the integration covers only the author's own work.

## Supported systems

Ubuntu **24.04** and **26.04** on **amd64** only. Use a graphical session with X11 or Wayland, Firefox ESR or Firefox Snap and a trusted BMC with Java console support. System Java can remain installed. Tests on both Ubuntu VMs used the earlier 0.1.0 package. Version 1.0.0 was confirmed on two physical computers. The full VM matrix was not repeated for 1.0.0.

## Verify and install

Use the prebuilt DEB on your desktop. Keep the two package files together. Keep the matching `Supermicro-iKVM-1.0.0-Licenses.tar.gz` and `Supermicro-iKVM-1.0.0-Sources.tar.gz` with the release. GitHub's automatic repository snapshots omit the separate source bundle.

```sh
sha256sum -c supermicro-ikvm_1.0.0_amd64.deb.sha256
```

Expected SHA256 is `6707015147eb2be841f678762371a5beda4ebf15a3f45069ba4c29a135345c2b`. Stop on any mismatch. A matching checksum alone does not authenticate the publisher. After a successful check, review the dependencies proposed by APT.

```sh
sudo apt install ./supermicro-ikvm_1.0.0_amd64.deb
```

1. Sign in to the BMC over a trusted management network or VPN. Request the **Java** console under Remote Control.
2. Open the fresh JNLP file with **Supermicro iKVM**. Firefox Snap may display **System Handler**. If Firefox saves the file, check `about:downloads` and the Applications settings.
3. Check the source, certificate and publisher before granting access. JNLP files and logs can contain session credentials. Keep them private.

## Components and limits

| Component | Role |
|---|---|
| Eclipse Temurin HotSpot JRE 11.0.33.1+1 | Private runtime. System Java updates do not update it. |
| IcedTea-Web 1.8.8 | Java Web Start, NetX, NanoXML and Rust launchers built with Rust 1.34.1 |
| Rhino 1.6R7 and TagSoup 1.2.1 | Proxy auto-configuration scripts and tolerant parsing |
| Launcher and desktop entry | Pass a local JNLP file to javaws without editing Firefox profiles |

The private runtime offers no security sandbox. Runtime updates require a new package. Missing BMC libraries cannot be supplied by this integration. X9 firmware 3.52 and A1SRM-2558F firmware 3.45 worked on the tested hardware. X9 3.64 and 3.66 lacked accessible Linux 64-bit resources. A signature problem also occurred with 3.64. The A1SRM-2558F test with 4.00 failed for Java and HTML5. These observations do not establish compatibility across models. If repeated full-screen changes fail in the ATEN viewer, disable **Auto Resize Window** and toggle with **F3**.

## Removal and optional packaging

Close all consoles before running `sudo apt purge supermicro-ikvm`. Firefox preferences and the user's `supermicro-ikvm` directories under `~/.config`, `~/.cache` and `~/.local/share` remain. Keep the shared `~/.java` directory.

[build.sh](build.sh) is optional. Run `bash build.sh` as a regular user in a separate clean checkout with Bash, dpkg, dpkg-deb, coreutils, awk, wget, tar, gzip, unzip and trusted CA certificates. It checks three downloads using pinned SHA256 values, recreates `build/supermicro-ikvm/` and writes the DEB and its checksum to `packages/`. It does not install the package. Local builds can differ from the original release. See [source notes](SOURCES.md).

## Licensing

Copyright (c) 2026 Wolfgang Probst. Original scripts and desktop integration use the [MIT License](LICENSE). Original documentation and both guides use [CC BY 4.0](LICENSE-DOCS). Developed using ChatGPT and OpenAI Codex. Third-party components retain their own [copyright and licence notices](NOTICES.md). Keep the accompanying notices with the software and documentation.

### Rhino · DToA


    The author of this software is David M. Gay.

    Copyright (c) 1991, 2000, 2001 by Lucent Technologies.

    Permission to use, copy, modify, and distribute this software for any
    purpose without fee is hereby granted, provided that this entire notice
    is included in all copies of any software which is or includes a copy
    or modification of this software and in all copies of the supporting
    documentation for such software.

    THIS SOFTWARE IS BEING PROVIDED "AS IS", WITHOUT ANY EXPRESS OR IMPLIED
    WARRANTY.  IN PARTICULAR, NEITHER THE AUTHOR NOR LUCENT MAKES ANY
    REPRESENTATION OR WARRANTY OF ANY KIND CONCERNING THE MERCHANTABILITY
    OF THIS SOFTWARE OR ITS FITNESS FOR ANY PARTICULAR PURPOSE.
