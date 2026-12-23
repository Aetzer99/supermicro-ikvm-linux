# Supermicro-iKVM V1.0.0 · Lizenz- und Urheberhinweise

**V1.0.0 · Die öffentliche Weitergabe ist ungeklärt.** Die folgenden Hinweise gehören zu Programm, Dokumentation und Quellmaterial. Diese unabhängige Integration ist kein Produkt von Super Micro Computer, Inc. Die Produktnamen bezeichnen die jeweiligen Systeme und Komponenten. Es wird keine Unterstützung oder Zertifizierung durch deren Anbieter behauptet.

## Scope and distribution status

Copyright (c) 2026 Wolfgang Probst. The [MIT licence](LICENSE) applies to original scripts and desktop integration. The [CC BY 4.0 licence](LICENSE-DOCS) applies to original documentation and PDF guides to the extent of the author's rights. Credit Wolfgang Probst, cite Supermicro-iKVM 1.0.0, link to the work where available and to [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), and identify modifications. The English guide translates the revised German guide. Developed using ChatGPT and OpenAI Codex. Third-party terms and credits remain in effect. There is no single licence for the entire DEB.

Distribution remains unresolved. The IcedTea-Web file ThreadCheckingRepaintManager.java states that its licence is unknown. The exact source and permissions for eleven historical Rhino TreeTable classes are unconfirmed. The later BSD notice cannot establish rights for those classes. Other unresolved points include the scope of linking exceptions for Apache-licensed TagSoup in a mixed GPLv2 distribution, files without clear individual notices and the practical ability to relink LGPL components. See [source coverage](SOURCES.md).

The package uses LGPL components including NetX and Mozilla ECC. Modification for personal use and reverse engineering to debug those modifications are permitted. Refer to the licence texts and the source bundle for the libraries, build materials and integration. Keep the following acknowledgements, including the complete [Lucent notice](Lizenzen/Rhino/DToA.txt), with the accompanying documentation.

## Eigene Bestandteile

Copyright (c) 2026 Wolfgang Probst

Diese Urheberangabe und die Lizenzierung gelten ausschließlich für die eigenen Projektbestandteile, soweit daran eigene Urheber- oder Nutzungsrechte bestehen.

- Für den Code einschließlich Paketierskript, Starter und Desktop-Integration gilt die [MIT License](Lizenzen/Eigenanteile/MIT). Der Urheber- und Erlaubnisvermerk ist beizubehalten.
- Für die eigene Dokumentation einschließlich Pakettexten und beider PDF-Anleitungen gilt [CC BY 4.0](Lizenzen/Eigenanteile/CC-BY-4.0). Als Quellenangabe eignet sich „Supermicro-iKVM V1.0.0, Wolfgang Probst, 2026, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)“. Bei Weiterverwendung den jeweiligen Werklink, soweit verfügbar, und Änderungen angeben. Frühere Änderungshinweise erhalten. Keine zusätzlichen Beschränkungen auferlegen.

Entwickelt unter Verwendung von ChatGPT und OpenAI Codex.

Die enthaltenen Fremdkomponenten unterliegen weiterhin ihren jeweiligen ursprünglichen Lizenzbedingungen und Urheberangaben. Diese bleiben auch bei Auszügen, Schriftarten und in eigenen Dateien wiedergegebenen Hinweisen maßgeblich. Eine einheitliche Lizenz für das DEB wird nicht erteilt.

## Begleittexte für Programm und Anleitung

- This product includes software developed by IAIK of Graz University of Technology.
- This software is based in part on the work of the Independent JPEG Group.
- Portions of this software are copyright © 1996–2026 The FreeType Project (www.freetype.org). All rights reserved. Diese Software basiert teilweise auf der Arbeit des FreeType-Teams.
- Portions Copyright Eastman Kodak Company 1991-2003.
- The Graphics Interchange Format(c) is the Copyright property of CompuServe Incorporated. GIF(sm) is a Service Mark property of CompuServe Incorporated.
- Beide PDF-Anleitungen enthalten Teilmengen von DejaVu Sans, Sans Bold und Sans Mono 2.37. Die [Fontbedingungen](Lizenzen/Ergaenzungen/DejaVu-2.37) einschließlich Bitstream Vera und Tavmjong Bah bleiben erhalten.

Die vollständigen [IJG-Hinweise](Lizenzen/Ergaenzungen/IJG-6b-README), der [Vermerk für David M. Gay und Lucent Technologies](Lizenzen/Rhino/DToA.txt) und die übrigen Texte in diesem Verzeichnis sind Bestandteile der Begleitdokumentation. Bei jeder Kopie der zugehörigen Dokumentation den vollständigen Lucent-Vermerk mitgeben.

## Enthaltene Software und Quellenzugang

Zum DEB gehören die Begleitarchive `Supermicro-iKVM-1.0.0-Sources.tar.gz` und `Supermicro-iKVM-1.0.0-Licenses.tar.gz`. Quellpfade beziehen sich auf das entpackte Quellarchiv. Siehe [Quellenübersicht](SOURCES.md). Originale Urheberangaben und Haftungsausschlüsse stehen in den verlinkten Dateien und in den jeweiligen Quellköpfen.

- **Eclipse Temurin HotSpot JRE 11.0.33.1+1** verwendet OpenJDK unter [GPLv2 samt Classpath Exception](Lizenzen/Temurin/legal/java.base/LICENSE), soweit ausgewiesen. [NOTICE](Lizenzen/Temurin/NOTICE), [Modulhinweise](Lizenzen/Temurin/legal/), [Assembly Exception](Lizenzen/Temurin/legal/java.base/ASSEMBLY_EXCEPTION) und [Lizenzabgrenzung](Lizenzen/Temurin/legal/java.base/ADDITIONAL_LICENSE_INFO) gelten fort. Eclipse Temurin ist eine Marke der Eclipse Foundation, Java eine Marke von Oracle. Das Originalarchiv unter `Quellen/OpenJDK11U-jdk-sources_11.0.33.1_1.tar.gz` enthält auch FreeType (hier GPLv2) und Mozilla ECC. Hinzu kommen `Quellen/temurin-build-*.tar.gz` und die Build-Metadaten. Für die Buildskripte gelten die [gesonderten Hinweise](Lizenzen/Temurin-Build/) einschließlich IBM und curl.
- **Mozilla-Daten** unter [MPL 2.0](Lizenzen/Ergaenzungen/MPL-2.0) sind im selben Archiv zugänglich. Die Public Suffix List steht in `Quellen/public_suffix_list.dat`, die Zertifikatsdaten in `security/certdata.txt` im temurin-build-Archiv. Hinweise und Rechte an diesen Quellen bleiben erhalten.
- **IcedTea-Web 1.8.8** von den [Mitwirkenden](Lizenzen/icedtea-web/AUTHORS), u. a. Jon A. Maxwell und Red Hat, enthält GPL- und LGPL-Code sowie ausdrücklich bezeichnete Ausnahmen. Siehe [LICENSE](Lizenzen/icedtea-web/LICENSE), [GPLv2](Lizenzen/icedtea-web/COPYING), [LGPLv2](Lizenzen/Ergaenzungen/LGPL-2), [LGPLv2.1](Lizenzen/Ergaenzungen/LGPL-2.1) und die Dateiköpfe in `downloads/icedtea-web-1.8.8-source.tar.gz`. Das Paket verwendet [NanoXML 2 Lite](Lizenzen/icedtea-web/NanoXML-XMLElement.txt) von Marc De Scheemaecker in der von NetX angepassten Fassung. Der Lizenzstatus der Klasse ThreadCheckingRepaintManager ist offen.
- **Rhino 1.6 Release 7** enthält Code von Netscape Communications Corporation und weiteren Autoren. Für entsprechend gekennzeichnete Dateien wird der GPLv2-Zweig genutzt. Die Alternative [MPL 1.1](Lizenzen/Ergaenzungen/MPL-1.1) bleibt erhalten. `Quellen/rhino1_6R7/` enthält die Quellen und Ant-Skripte. Die [Sun-Hinweise zur späteren TreeTable-Fassung](Lizenzen/Rhino/LICENSE-2008.txt) werden vorsorglich mitgeliefert. Die Übertragbarkeit auf die elf historischen Klassen ist offen.
- **TagSoup 1.2.1** ist Copyright 2002–2008 John Cowan, [Apache License 2.0](Lizenzen/Ergaenzungen/Apache-2.0). [Zusätzliche Vermerke](Lizenzen/TagSoup/) einschließlich David Megginson und der weiteren Lizenzoptionen in PYXScanner bleiben erhalten. Quellen und Generatoren stehen in `Quellen/tagsoup-1.2.1-*`.
- **Rust 1.34.1** einschließlich Standardbibliothek und statisch verwendeter Hilfsbibliotheken kommt in den drei Startern zum Einsatz. Siehe [Urheber und Sonderbedingungen](Lizenzen/Rust/COPYRIGHT), [MIT](Lizenzen/Rust/LICENSE-MIT), [Apache 2.0](Lizenzen/Rust/LICENSE-APACHE), [weitere Einzeltexte](Lizenzen/Rust/) und `Quellen/rustc-1.34.1-src.tar.gz`.

**Offene Punkte.** Für ThreadCheckingRepaintManager ist die Lizenz ausdrücklich unbekannt. Für die elf TreeTable-Klassen fehlen gesicherte Originalquellen und eindeutige Nutzungsrechte. Die Reichweite der Verknüpfungsausnahmen für das Zusammenspiel von GPLv2 und TagSoup unter Apache 2.0 bleibt ungeklärt. Das betrifft auch die Zuordnung einzelner Dateien ohne eindeutigen Lizenzkopf, der Rust-Starter und weiterer Ressourcen. Ein Hinweis oder eine spätere Lizenzfassung klärt die Rechte nicht rückwirkend.

**Hinweis zur LGPL.** Dieses Produkt verwendet LGPL-lizenzierte Teile von NetX und Mozilla ECC in libsunec sowie ALSA-Schnittstellen. Änderungen zum eigenen Gebrauch und Reverse Engineering zur Fehlersuche an solchen Änderungen sind gestattet. Die Laufzeit lädt die separate Bibliothek `jre/lib/libsunec.so`. NetX ist Teil von `icedtea/icedtea-web-image/share/icedtea-web/javaws.jar`. Unterhalb von `/opt/supermicro-ikvm/` können kompatible Eigenfassungen diese Dateien ersetzen. Zum erneuten Verknüpfen der integrierten Teile liegen die Quellen einschließlich der umgebenden JRE bzw. von IcedTea-Web und ihrer Buildregeln bei. Es besteht keine zusätzliche vertragliche Beschränkung der Rechte aus GPL, LGPL oder MPL. Der Funktionsnachweis mit ausgetauschten Bibliotheken steht aus.

Die jeweiligen Gewährleistungs- und Haftungsausschlüsse gelten nach Maßgabe der Lizenztexte und des anwendbaren Rechts. Die Integration umfasst keine BMC-Viewer, Firmware oder Nutzerdaten. Für vom BMC nachgeladene Programme werden keine Rechte eingeräumt.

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
