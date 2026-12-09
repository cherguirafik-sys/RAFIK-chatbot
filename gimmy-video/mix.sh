#!/bin/bash
# Pose les clips de voix off (voix/s1.mp3 ... s6.mp3) sur gimmy.mp4 -> "${OUT:-gimmy_voix.mp4}"
# Chaque clip est accéléré x1.1 et démarre au début de sa scène (en millisecondes).
cd "$(dirname "$0")"
declare -A START=([1]=200 [2]=6200 [3]=12700 [4]=20400 [5]=34600 [6]=43700)
inputs=(); filters=""; labels=""; n=0
for i in 1 2 3 4 5 6; do
  [ -f "voix/s$i.mp3" ] || continue
  inputs+=(-i "voix/s$i.mp3"); n=$((n+1))
  filters+="[$n:a]atempo=1.1,adelay=${START[$i]}:all=1[a$n];"; labels+="[a$n]"
done
ffmpeg -v error -y -i "${IN:-gimmy.mp4}" "${inputs[@]}" \
  -filter_complex "${filters}${labels}amix=inputs=$n:normalize=0,apad=whole_dur=50,atrim=0:50[aout]" \
  -map 0:v -map "[aout]" -c:v copy -c:a aac -b:a 192k "${OUT:-gimmy_voix.mp4}"
echo "OK : $n clip(s) de voix posés -> ${OUT:-gimmy_voix.mp4}"
