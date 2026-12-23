# Supermicro-iKVM 1.0.0

[English](README.md) · [Deutsche Anleitung (PDF)](docs/Supermicro-iKVM_1.0.0_Anleitung_DE.pdf) · [English guide (PDF)](docs/Supermicro-iKVM_1.0.0_Guide_EN.pdf)

Das Paket startet die Java-IPMI-Konsole älterer Supermicro-Server von einem Ubuntu-Desktop aus. Es registriert eine Anwendung für JNLP-Dateien und verwendet eine private Laufzeit unter `/opt/supermicro-ikvm/`. Viewer und native Bibliotheken liefert der Management-Controller (BMC) des Servers. Das Projekt ist unabhängig vom Hersteller.

> **Freigabe ausstehend.** Ungeklärt sind unter anderem die Rechte an einer IcedTea-Web-Klasse und die exakten Quellen von elf Rhino-Klassen. Die [Hinweise](NOTICES.md) und die [Quellenübersicht](SOURCES.md) erläutern die Grenzen. Die eigenen Lizenzen gelten ausschließlich für Eigenanteile.

## Unterstützte Systeme

Ausschließlich Ubuntu **24.04** und **26.04** auf **amd64** mit X11 oder Wayland. Erforderlich sind Firefox ESR oder Firefox Snap und ein vertrauenswürdiger BMC mit Java-Konsole. System-Java kann installiert bleiben. Die Tests in beiden Ubuntu-VMs liefen mit dem Vorläufer 0.1.0. Für 1.0.0 wurde der Betrieb auf zwei physischen Rechnern bestätigt. Die vollständige VM-Testreihe wurde dafür nicht wiederholt.

## Prüfen und installieren

DEB und zugehörige .sha256-Datei auf dem Desktop-Rechner im selben Verzeichnis ablegen. Die Begleitarchive `Supermicro-iKVM-1.0.0-Licenses.tar.gz` und `Supermicro-iKVM-1.0.0-Sources.tar.gz` gehören zur selben Ausgabe. GitHubs automatisch erzeugte Repository-Archive enthalten das gesonderte Quellarchiv nicht.

```sh
sha256sum -c supermicro-ikvm_1.0.0_amd64.deb.sha256
```

Erwartet wird `6707015147eb2be841f678762371a5beda4ebf15a3f45069ba4c29a135345c2b`. Bei Abweichung abbrechen. Die Prüfsumme allein bestätigt die Herkunft nicht. Nach erfolgreicher Prüfung die von APT vorgeschlagenen Abhängigkeiten prüfen.

```sh
sudo apt install ./supermicro-ikvm_1.0.0_amd64.deb
```

1. Über ein vertrauenswürdiges Verwaltungsnetz oder VPN am BMC anmelden und unter „Remote Control“ die **Java-Konsole** anfordern.
2. Die frische JNLP-Datei mit **Supermicro iKVM** öffnen. Firefox Snap zeigt gegebenenfalls **System Handler** an. Bei gespeichertem Download helfen `about:downloads` und die Einstellungen unter „Anwendungen“.
3. Quelle, Zertifikat und Herausgeber prüfen. JNLP-Dateien und Protokolle können Sitzungsdaten enthalten und müssen vertraulich bleiben.

## Komponenten und Grenzen

| Bestandteil | Aufgabe |
|---|---|
| Eclipse Temurin HotSpot JRE 11.0.33.1+1 | Private Laufzeit ohne Aktualisierung durch System-Java |
| IcedTea-Web 1.8.8 | Java Web Start, NetX, NanoXML und mit Rust 1.34.1 gebaute Starter |
| Rhino 1.6R7 und TagSoup 1.2.1 | Automatische Proxykonfiguration und fehlertolerantes Einlesen |
| Starter und Desktop-Eintrag | Lokale JNLP-Datei an javaws übergeben, Firefox-Profile unverändert lassen |

Die private Laufzeit ist keine Sicherheits-Sandbox. Für Sicherheitsupdates der Laufzeit ist ein aktualisiertes Paket nötig. Fehlende BMC-Bibliotheken kann das Paket nicht ersetzen. Auf den erprobten Geräten funktionierten X9 mit 3.52 und A1SRM-2558F mit 3.45. Bei X9 mit 3.64 und 3.66 fehlten abrufbare Linux-64-Bit-Ressourcen, bei 3.64 trat zusätzlich ein Signaturproblem auf. Beim A1SRM-2558F mit 4.00 scheiterten Java und HTML5. Daraus folgt keine allgemeine Firmwareempfehlung. Bei Problemen mit wiederholtem Vollbildwechsel im ATEN-Viewer **Auto Resize Window** deaktivieren und mit **F3** umschalten.

## Deinstallation und optionale Paketierung

Konsolen schließen und `sudo apt purge supermicro-ikvm` ausführen. Firefox-Zuordnungen und persönliche Ordner namens `supermicro-ikvm` unter `~/.config`, `~/.cache` und `~/.local/share` bleiben erhalten. Das gemeinsam genutzte Verzeichnis `~/.java` beibehalten.

Das optionale [build.sh](build.sh) mit `bash build.sh` ohne Root-Rechte in einer separaten sauberen Arbeitskopie ausführen. Erforderlich sind Bash, dpkg, dpkg-deb, coreutils, awk, wget, tar, gzip, unzip und aktuelle CA-Zertifikate. Das Skript prüft drei Downloads gegen feste SHA256-Werte, erstellt `build/supermicro-ikvm/` neu und legt DEB und Prüfsumme unter `packages/` ab. Es installiert nichts. Ein Nachbau kann vom Original abweichen. Mehr dazu in der [Quellenübersicht](SOURCES.md).

## Lizenzen

Copyright (c) 2026 Wolfgang Probst. Für eigene Skripte und Desktop-Integration gilt die [MIT License](LICENSE), für eigene Dokumentation und beide Anleitungen [CC BY 4.0](LICENSE-DOCS). Entwickelt unter Verwendung von ChatGPT und OpenAI Codex. Die [Hinweise zu fremden Rechten](NOTICES.md) gehören zu Programm und Dokumentation und sind mitzugeben.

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
