#!/bin/sh
# Mostra no log as assinaturas (javap) das classes listadas em tools/classes.txt
[ -s tools/classes.txt ] || exit 0
CP=$(find "$HOME/.gradle" .gradle -name '*.jar' 2>/dev/null | grep -Ei 'minecraft|fabric|brigadier|datafixer' | grep -v sources | tr '\n' ':')
while read -r c; do echo "=== $c"; javap -cp "$CP" "$c" 2>&1; done < tools/classes.txt
