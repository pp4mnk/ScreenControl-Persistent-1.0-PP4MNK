#!/bin/bash
set -e
B=$(command -v BrightSelect.sh)
T=$(command -v TempSelect.sh)
S=/root/my-applications/bin/ScreenControl.sh
D=/root/.config/ScreenControl
mkdir -p "$D"
for f in "$B" "$T" "$S"; do test -f "$f"; test -e "$f.original-pp4mnk" || cp -a "$f" "$f.original-pp4mnk"; done
cat > "$D/apply.sh" <<'EOT'
#!/bin/bash
D=/root/.config/ScreenControl
# Apply brightness first, then SCT (both manipulate the gamma ramp).
if [[ -s $D/brightness ]]; then
 b=$(cat "$D/brightness")
 if [[ $b =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  while read -r mon; do xrandr --output "$mon" --brightness "$(awk -v b="$b" 'BEGIN{print b/100}')"; done < <(xrandr -q | awk '$2=="connected"{print $1}')
 fi
fi
if [[ -s $D/temperature ]]; then
 t=$(cat "$D/temperature")
 [[ $t =~ ^[0-9]+$ ]] && sct "$t"
fi
EOT
# SCT may overwrite the brightness ramp; xrandr may overwrite SCT. Preserve original backends.
python_cmd=$(command -v python3 || true)
if [ -z "$python_cmd" ]; then echo 'Python3 is required for installation'; exit 1; fi
"$python_cmd" - "$B" "$T" "$S" <<'PY'
import sys,pathlib
b,t,s=map(pathlib.Path,sys.argv[1:])
for p in (b,t,s):
 original=pathlib.Path(str(p)+'.original-pp4mnk').read_text()
 if p==b:
  original=original.replace('BrMax="100"','[ -s /root/.config/ScreenControl/brightness ] && BrCur=$(cat /root/.config/ScreenControl/brightness)\nBrMax="100"')
  original=original.replace('xrandr --output $MON --brightness $(awk "BEGIN {print $BrNew/100}")','[[ $BrNew =~ ^[0-9]+([.][0-9]+)?$ ]] || continue\nfor mon in $MON; do xrandr --output "$mon" --brightness $(awk -v b="$BrNew" \'BEGIN {print b/100}\'); done\nprintf "%s\\n" "$BrNew" > /root/.config/ScreenControl/brightness')
 elif p==t:
  original=original.replace('/tmp/sct_value','/root/.config/ScreenControl/temperature')
 else:
  original=original.replace('yad --notification','/root/.config/ScreenControl/apply.sh\n\nyad --notification')
 p.write_text(original)
PY
chmod +x "$D/apply.sh" "$B" "$T" "$S"
echo 'Installed. Restart X, adjust sliders and save Puppy session.'
