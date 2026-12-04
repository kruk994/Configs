#!/bin/bash
# <xbar.title>Mac czuwa (caffeinate)</xbar.title>
# <xbar.desc>Pokazuje, że agenci (buduj.sh / zrzuty.sh / UI testy) trzymają Maca przed uśpieniem — i jak długo.</xbar.desc>
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>true</swiftbar.hideLastUpdated>
# <swiftbar.hideDisablePlugin>true</swiftbar.hideDisablePlugin>
# <swiftbar.hideSwiftBar>true</swiftbar.hideSwiftBar>
# Brak aktywnego caffeinate → pusty wynik → SwiftBar chowa ikonę.
blok=$(pmset -g assertions | grep -A3 "(caffeinate)")
[ -z "$blok" ] && exit 0
sek=$(printf '%s\n' "$blok" | sed -n 's/.*Timeout will fire in \([0-9]*\) secs.*/\1/p' | sort -n | tail -1)
kto=$(ps -o user= -p "$(printf '%s\n' "$blok" | sed -n 's/.*pid \([0-9]*\)(caffeinate).*/\1/p' | head -1)" 2>/dev/null)
if [ -n "$sek" ]; then
  min=$(( (sek + 59) / 60 ))
  echo "${min}m | sfimage=cup.and.saucer.fill"
  echo "---"
  echo "Mac nie uśnie jeszcze ok. ${min} min"
else
  echo " | sfimage=cup.and.saucer.fill"
  echo "---"
  echo "Mac nie uśnie (bez limitu czasu)"
fi
echo "Blokadę trzyma: ${kto:-?} (caffeinate) | color=gray"
echo "Odnawiana przy każdym buildzie, zrzutach i UI testach | color=gray"
echo "Zamknięta klapa i tak usypia (bez zasilania i monitora) | color=gray"
