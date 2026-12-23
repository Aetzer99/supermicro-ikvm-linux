# Supermicro-iKVM 1.0.0 · Source coverage / Quellumfang

**Incomplete source correspondence.** The exact historical source input for eleven Rhino TreeTable classes has not been established. The IcedTea-Web source includes a file explicitly marked with an unknown licence. Neither the binary nor the source bundle has been cleared for distribution.

**Quellzuordnung unvollständig.** Der genaue historische Quellstand für elf TreeTable-Klassen in Rhino ist nicht belegt. Eine IcedTea-Web-Datei nennt ausdrücklich eine unbekannte Lizenz. Die Weitergabe von Paket und Quellarchiv ist ungeklärt. Die spätere BSD-Fassung ist kein Nachweis für die ausgelieferten Klassen. Hinweise und Lizenztexte gehören zur jeweiligen Ausgabe.

## Using the materials

The matching assets are `Supermicro-iKVM-1.0.0-Sources.tar.gz` and `Supermicro-iKVM-1.0.0-Licenses.tar.gz`. Verify all release files together with `sha256sum -c SHA256SUMS`. After extraction, each archive has a separate `SHA256SUMS` to check inside its own directory. `LINKS` lists relative symlinks. The source bundle includes [the accompanying notices](NOTICES.md), the licence tree and a table of upstream URLs and SHA256 values in `UPSTREAM.tsv`. An entry describing an external input does not imply the corresponding binary is in the archive.

**Prüfung auf Deutsch.** Alle Anhänge in einem Verzeichnis mit `sha256sum -c SHA256SUMS` prüfen. Danach beide Archive getrennt entpacken und den Befehl jeweils im entpackten Hauptordner wiederholen. `LINKS` erfasst die relativen Verknüpfungen. `UPSTREAM.tsv` im Quellenpaket nennt Herkunft und Prüfsummen einschließlich extern benötigter Eingaben.

## Package layout and build inputs

- [build.sh](build.sh) packages original upstream binaries. It downloads the pinned Temurin JRE, IcedTea-Web Linux image and IcedTea-Web source tarball into `downloads/` unless already cached. It verifies all three before extraction. It takes AUTHORS, COPYING and LICENSE from the source tarball. The tarball digest is a project pin. Do not silently replace it if the hosting service changes the archive.
- `Paket/` contains the exact shipped launcher, desktop file, README and control file. The launcher in the DEB has eight additional blank lines compared with the script template. A previous local build reported a different Installed-Size. The script calculates it from disk usage. Byte-identical reproduction is unconfirmed.
- The package installs Temurin below `/opt/supermicro-ikvm/jre` and IcedTea-Web below `/opt/supermicro-ikvm/icedtea/icedtea-web-image`. The desktop entry passes one local file to `/usr/bin/supermicro-ikvm`. The wrapper sets JAVA_HOME, ITW_HOME and private XDG paths, then starts javaws. The BMC separately supplies the application and matching Linux native code. These are outside this source package.
- Only Ubuntu 24.04 and 26.04 on amd64 are supported. Independent ports would need matching JRE, native launcher and BMC libraries, verified downloads, adapted dependency names and desktop association tests. Changing the architecture field alone cannot provide compatible machine code.

## Third-party source map

Paths are relative to the extracted source bundle. Original headers, licences, build files and included patches are retained. The materials do not include a complete historical build host, external toolchains or a guarantee of an offline build.

| Component | Source and build route |
|---|---|
| Temurin JRE 11.0.33.1+1 | `Quellen/OpenJDK11U-jdk-sources_11.0.33.1_1.tar.gz` contains [the Adoptium JDK tree](https://github.com/adoptium/jdk11u/commit/ab460710eb4cebed219ed1db3a2df94ca2f8163b), including vendor changes. Use `Quellen/temurin-build-8d9fd6fa96e5066571a13823b07c2934e5958d8b.tar.gz` and the JRE JSON and SBOM in `Quellen/` for the effective configuration. No separate vendor patch needs reapplying. |
| JDK tools and data | The original environment used boot JDK 10.0.2+13 and GCC 7.5.0. See makejdk-any-platform.sh, sbin/prepareWorkspace.sh, sbin/build.sh and the JDK make tree. The build archive includes security/certdata.txt. ALSA 1.1.6 headers and public_suffix_list.dat are in `Quellen/`. FreeType and Mozilla ECC sources are in the JDK tree. |
| IcedTea-Web 1.8.8 | `downloads/icedtea-web-1.8.8-source.tar.gz` corresponds to [5da0379](https://github.com/AdoptOpenJDK/IcedTea-Web/commit/5da03793de7d4bb4bc902ec467c05f228d925dee). The Linux job in .github/workflows/build.yml specifies OpenJDK 8, Rust 1.34.1, autogen.sh, configure, make and linux-bin-dist. It bundles dependencies and disables the native browser plug-in. NetX and the launcher sources are included. |
| Rust | `Quellen/rustc-1.34.1-src.tar.gz` includes the standard library and vendored sources including libc 0.2.46, compiler_builtins 0.1.5, rustc-demangle 0.1.10 and backtrace-sys 0.1.27. An exhaustive list of linked objects is unconfirmed. |
| TagSoup 1.2.1 | `Quellen/tagsoup-1.2.1-src.zip` contains the Ant build and generators. The Maven sources JAR includes the generated HTMLModels, HTMLScanner and HTMLSchema. The POM is included. |
| Rhino 1.6R7 | `Quellen/rhino1_6R7/` contains the extracted Mozilla distribution without js.jar and generated Javadoc. The Ant build uses build.xml and build.properties. XMLBeans 2.2.0 was an external build dependency for legacy E4X, see xmlimplsrc/build.xml. The old GUI build expects a separate Sun download. Its exact input is missing. Do not run unverified legacy download rules. |

**Known limits.** TreeTable classes from AbstractCellEditor, JTreeTable, TreeTableModel and TreeTableModelAdapter account for the eleven unmatched classes in js.jar. No later replacement is presented as their original source. See [notices](NOTICES.md) for the Swing class, linking exceptions and other open terms. The JRE and IcedTea-Web sources are supplied with surrounding build files for modification and relinking. Actual replacement and relinking have not been tested.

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
