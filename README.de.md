# Ruby von den Grundlagen bis zur Projektpraxis - Codelistings

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | Deutsch | [Español](README.es.md)

## Über dieses Buch

Dieses Buch ist eine praxisorientierte Einführung in Ruby und Rails für Leserinnen und Leser ohne Programmierkenntnisse. Es nutzt die bewährte zweistufige Struktur von *Python Crash Course* — „Sprachgrundlagen + aufbauende Projekte“ — und trägt den Untertitel „Sprachgrundlagen × 7 aufbauende Projekte“. Es führt von der ersten Codezeile bis dazu, dass Sie eigenständig nutzbare Kommandozeilenwerkzeuge, Datenverwaltungsskripte und Webanwendungen erstellen und dabei ein Portfolio aufbauen, das Sie direkt in Ihren Lebenslauf schreiben können.

Das Buch basiert auf der Versionsbasis Ruby 3.3+ / Ruby 4.0 und folgt der offiziellen Ausrichtung von Ruby. Teil 1 (Kapitel 1-20) vermittelt systematisch die Sprachgrundlagen: Einrichtung der Entwicklungsumgebung, Variablen und Konstanten, Strings, Arrays und Hashes, Kontrollfluss, Methoden und Closures, reguläre Ausdrücke, Dateioperationen und IO, Fehlerbehandlung, Klassen und Objekte, Module und Mixin, Metaprogrammierung, Unit-Tests und Gem-Verwaltung. Teil 2 (Kapitel 21-40) setzt dies in sieben vollständigen Projekten mit schrittweise steigender Komplexität um: Todo-CLI → Zahlenratespiel → Kontaktverwaltung → Sinatra-Blog → Rails-Social-App → E-Commerce-API → Bereitstellung auf Alibaba Cloud; damit wird die gesamte Kette von Kommandozeilenwerkzeugen über Webanwendungen bis zur Cloud-Bereitstellung abgedeckt.

Das Buch eignet sich für Einsteiger ohne Programmiervorkenntnisse, die Ruby als erste Sprache lernen möchten; für Entwicklerinnen und Entwickler mit Kenntnissen in Python, JavaScript, Java oder ähnlichen Sprachen, die schnell in Ruby/Rails einsteigen wollen; für Lernende, die in die Webentwicklung wechseln möchten, aber nicht wissen, wo sie anfangen sollen; sowie für Interessierte, die sich für die prägnante Syntax und Metaprogrammierung von Ruby begeistern.

## Merkmale dieses Buchs

**Erstens: aktuelle Versionen und ein vollständiges System.** Das Buch ist auf die Versionsbasis Ruby 3.3+ / Ruby 4.0 festgelegt und deckt die vollständige Wissenslandkarte von der grundlegenden Syntax bis zur Webentwicklung und Metaprogrammierung ab; es bleibt nicht bei veralteten Versionen stehen.

**Zweitens: durch aufbauende Projekte getrieben.** Die sieben aufbauenden Projekte führen von Kommandozeilenwerkzeugen über Webanwendungen bis zur Cloud-Bereitstellung; der Schwierigkeitsgrad steigt Stufe für Stufe, und das Erfolgserlebnis wird laufend eingelöst. Am Ende halten Sie ein Portfolio in der Hand, das Sie direkt in den Lebenslauf schreiben können — Schluss mit „gelernt und wieder vergessen“.

**Drittens: durch ein Entscheidungsframework getrieben.** Symbol vs String, include vs extend, Blöcke und Proc — das Buch erklärt nicht nur Syntax, sondern auch die ingenieurtechnischen Gründe hinter jeder Wahl, damit Leserinnen und Leser in echten Projekten vernünftige Entscheidungen treffen.

**Viertens: Code als Dokumentation.** Jede Codedatei entspricht einer im Buch klar nummerierten „代码清单 N-M“ (Listing N-M); der Dateiname enthält Kapitelnummer und Inhaltszusammenfassung, sodass Sie im jeweiligen Kapitel direkt zum Kontext zurückgehen können. Lesbarkeit geht vor Effekthascherei.

## Fall-Repositories

| Repository | Beschreibung |
| :--- | :--- |
| [ruby-book](https://github.com/zcqiand/ruby-book) @ v1.0.0-20261002 | Repository mit den Codelistings des gesamten Buchs auf Basis von Ruby 3.3+ / Ruby 4.0; es deckt die Sprachgrundlagen und die sieben aufbauenden Projekte ab (Todo-CLI → Zahlenratespiel → Kontaktverwaltung → Sinatra-Blog → Rails-Social-App → E-Commerce-API → Bereitstellung auf Alibaba Cloud), und jedes Listing ist ein eigenständig ausführbares Skript |

> Das begleitende Code-Repository folgt der Namenskonvention „代码清单 N-M“ (Listing N-M), hat einen eingefrorenen Tag und lässt sich nach dem Klonen Listing für Listing ausführen und prüfen.

## Zu den Codelistings

Alle Codelistings des Buchs sind in diesem Verzeichnis gesammelt und entsprechen den Überschriftenblöcken „代码清单 N-M“ (Listing N-M) im Manuskript.

### Laufzeitumgebung

```bash
# Anforderungen: Ruby 3.3+ (Versionsbasis des Buchs: Ruby 3.3+ / Ruby 4.0)
ruby --version
# Eine einzelne Listing-Datei ausführen: Jedes Listing ist ein eigenständiges Ruby-Skript und kann nach dem Klonen dieses Repositorys direkt ausgeführt werden
ruby src/代码清单2-1_*.rb
# Die Projektkapitel (Kapitel 21-40) hängen von Drittanbieter-Gems ab; wechseln Sie in das entsprechende Projektverzeichnis und installieren Sie zuerst die Abhängigkeiten
bundle install
```

### Verzeichnisstruktur

```
src/
├── 代码清单1-* … 代码清单40-*   # Kapitel 1-40, insgesamt 496 Listing-Dateien (Benennung „代码清单N-M_ 描述.扩展名“, d. h. ListingN-M_description.ext)
└── extracted_code_manifest.json   # Index aller Listings (title/lang/chapter_file/line/extracted_file/source)
```
