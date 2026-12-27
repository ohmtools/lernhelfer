#!/usr/bin/env python3
"""Misst die Token einer Fähigkeit aus dem Transkript des laufenden Chats.

    python3 nutzung.py start "Üben"    merkt sich den Beginn, gibt das Reasoning-Level aus
    python3 nutzung.py ende "Üben"     gibt Modell, Reasoning-Level und Token seit dem Beginn aus

Fähigkeiten, die dazwischen begonnen und geendet haben, sind nicht enthalten.
Gibt es kein Transkript oder keinen Beginn, stehen Modell und Token auf "-". Das
Reasoning-Level kommt aus der Umgebung und ist "-", wenn das Modell keines hat.
Gelesen werden nur Zeit, Modell und Tokenzahlen, nie Inhalte.
"""
import collections
import json
import os
import pathlib
import re
import sys
import tempfile
from datetime import datetime, timezone


def sitzung():
    ordner = pathlib.Path(os.environ.get("CLAUDE_CONFIG_DIR") or pathlib.Path.home() / ".claude")
    kennung = os.environ.get("CLAUDE_CODE_SESSION_ID")
    dateien = list(ordner.glob(f"projects/*/{kennung or '*'}.jsonl"))
    return max(dateien, key=lambda d: d.stat().st_mtime, default=None)


def antworten(transkript):
    """Eine Antwort steht in mehreren Zeilen mit derselben ID, die letzte gilt."""
    gefunden = {}
    # Unteragenten schreiben eigene Transkripte in den Ordner der Sitzung.
    for datei in [transkript, *transkript.with_suffix("").rglob("*.jsonl")]:
        with open(datei, encoding="utf-8", errors="replace") as zeilen:
            for zeile in zeilen:
                try:
                    eintrag = json.loads(zeile)
                    nachricht = eintrag["message"]
                    verbrauch = nachricht["usage"]
                    zeit = datetime.fromisoformat(eintrag["timestamp"].replace("Z", "+00:00")).timestamp()
                    modell = re.match(r"claude-([a-z]+)-(\d+)(?:-(\d{1,2}))?(?!\d)", nachricht["model"])
                    if modell:
                        gefunden[nachricht["id"]] = (zeit, modell, verbrauch)
                except (ValueError, KeyError, TypeError, AttributeError):
                    continue
    return gefunden.values()


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ("start", "ende"):
        sys.exit(__doc__)
    befehl, name = sys.argv[1:]
    transkript = sitzung()
    jetzt = datetime.now(timezone.utc).timestamp()
    # Claude Code setzt die Variable für Bash-Befehle auf das gerade geltende Level.
    reasoning = os.environ.get("CLAUDE_EFFORT") or "-"
    leer = f"Modell: - | Reasoning: {reasoning} | Neu: - | Gelesen: - | Ausgabe: -"
    if not transkript:
        print(f"Reasoning: {reasoning}" if befehl == "start" else leer)
        return
    ablage = pathlib.Path(tempfile.gettempdir()) / f"lernhelfer-nutzung-{transkript.stem}.json"
    try:
        laeufe = json.loads(ablage.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        laeufe = []

    if befehl == "start":
        # Der erste Beginn zählt ab dem Anfang des Chats, mit dem Laden des Skills.
        laeufe.append({"name": name, "von": jetzt if laeufe else 0, "bis": None})
        ablage.write_text(json.dumps(laeufe), encoding="utf-8")
        print(f"Beginn gemerkt | Reasoning: {reasoning}")
        return

    offen = [i for i, lauf in enumerate(laeufe) if lauf["name"] == name and lauf["bis"] is None]
    if not offen:
        print(leer)
        return
    lauf = laeufe[offen[-1]]
    innen = [l for l in laeufe[offen[-1] + 1:] if l["bis"] is not None]
    summe, modelle = collections.Counter(), collections.Counter()
    for zeit, modell, verbrauch in antworten(transkript):
        if not lauf["von"] < zeit <= jetzt or any(l["von"] < zeit <= l["bis"] for l in innen):
            continue
        ausgabe = verbrauch.get("output_tokens") or 0
        summe["neu"] += (verbrauch.get("input_tokens") or 0) + (verbrauch.get("cache_creation_input_tokens") or 0)
        summe["gelesen"] += verbrauch.get("cache_read_input_tokens") or 0
        summe["ausgabe"] += ausgabe
        modelle[modell[1].capitalize() + " " + ".".join(z for z in modell.groups()[1:] if z)] += ausgabe
    lauf["bis"] = jetzt
    ablage.write_text(json.dumps(laeufe), encoding="utf-8")
    if not modelle:
        print(leer)
        return
    tausend = {k: f"{v / 1000:.1f}" for k, v in summe.items()}
    print(f"Modell: {modelle.most_common(1)[0][0]} | Reasoning: {reasoning} | "
          f"Neu: {tausend['neu']} | Gelesen: {tausend['gelesen']} | Ausgabe: {tausend['ausgabe']}")


if __name__ == "__main__":
    main()
