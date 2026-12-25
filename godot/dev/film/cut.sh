# Grades each finished shot, then joins them with the titles and the sound: cut.sh seg SHOT:FRAMES..., then cut.sh.
H=$(cd "$(dirname "$0")" && pwd); cd "${FILM:-$H/../../../build/film}"; mkdir -p seg
GR="curves=master='0/0 0.12/0.088 0.5/0.48 0.85/0.83 1/0.97',split[g1][g2];[g2]scale=480:-2,gblur=sigma=9,scale=1920:804[g3];[g1][g3]blend=all_mode=screen:all_opacity=0.13,vignette=PI/5.2,noise=c0s=9:c0f=t,setsar=1"
X="-c:v libx264 -preset fast -crf 12 -pix_fmt yuv420p -r 24 -an"
WM="split[k1][k2];[k2]scale=480:-2,colorchannelmixer=rr=1.5:rb=-1.5:gr=0.62:gb=-0.62:gg=0:br=0.16:bb=-0.16,gblur=sigma=7,scale=1920:804[k3];[k1][k3]blend=all_mode=screen:all_opacity=1,"
one(){ n=$1; N=$2; ex=$3; W=""; case $n in s01|s02|s06|s08|l06|e01) W="$WM";; esac; [ -f seg/$n.mp4 ] && return; d=$(ls -d f/${n}_*); 
 if [ -f $d/f_0002.png ]; then I="-framerate 24"; V=""; elif [ $n = s01 ]; then I="-framerate 9.75"; V="minterpolate=fps=24:mi_mode=mci:mc_mode=aobmc:me_mode=bidir:vsbmc=1:scd=none,"; else I="-framerate 12"; V="minterpolate=fps=24:mi_mode=mci:mc_mode=aobmc:me_mode=bidir:vsbmc=1:scd=none,"; fi
 ffmpeg -v error -y $I -pattern_type glob -i "$d/f_*.png" -filter_complex "[0]${V}scale=1920:804:flags=lanczos,unsharp=5:5:0.45,format=gbrp,$W$GR,tpad=stop_mode=clone:stop=12,trim=end_frame=$N$ex[o]" -map "[o]" -frames:v $N $X seg/$n.mp4; }
card(){ # out frames filter inputs...
 o=$1; N=$2; f=$3; shift 3; a=(); for q in "$@"; do a+=(-loop 1 -framerate 24 -i $q); done; ffmpeg -v error -y -f lavfi -i "color=black:s=1920x804:r=24" "${a[@]}" -filter_complex "$f" -map "[o]" -frames:v $N $X seg/$o.mp4; }
if [ "$1" = seg ]; then shift; for q in "$@"; do IFS=: read n N ex <<<"$q"; one $n $N "$ex"; done; exit; fi
python3 $H/titles.py
card c1 47 "[1]format=rgba,fade=in:st=0:d=0.12:alpha=1[t];[0][t]overlay=shortest=0,noise=c0s=7:c0f=t[o]" t_burn.png
card c2 31 "[0]noise=c0s=5:c0f=t[o]"
card c3 202 "[1]format=rgba,fade=in:st=0.6:d=1.8:alpha=1[a];[2]format=rgba,fade=in:st=3.2:d=1.2:alpha=1[b];[0][a]overlay[x];[x][b]overlay,noise=c0s=6:c0f=t,fade=out:st=7.4:d=0.9[o]" t_title.png t_tag.png
ffmpeg -v error -y -i seg/e01.mp4 -loop 1 -framerate 24 -i t_who.png -filter_complex "[1]format=rgba,fade=in:st=2.4:d=1.2:alpha=1,fade=out:st=6.6:d=0.9:alpha=1[t];[0][t]overlay=shortest=1[o]" -map "[o]" $X seg/e01t.mp4
printf "file '%s.mp4'\n" s01 s02 s03 s04 s05 s06 s07 s08 s09 s10 s11 c1 l02 l04 l05 l06 l07 l08 l09 c2 e01t c3 > seg/l.txt
# the credit stands under the picture, in the black bar
ffmpeg -v error -y -f concat -safe 0 -i seg/l.txt -i mix.wav -loop 1 -framerate 24 -i t_music.png -filter_complex "[0]pad=1920:1080:0:138:black[v];[2]format=rgba,fade=in:st=115.6:d=1:alpha=1,fade=out:st=119:d=0.8:alpha=1[m];[v][m]overlay=0:1006:enable='gte(t,115)'[o]" -map "[o]" -map 1:a -c:v libx264 -preset slow -crf 16 -maxrate 14M -bufsize 28M -pix_fmt yuv420p -r 24 -c:a aac -b:a 256k -movflags +faststart -t 120 film_master.mp4
ffprobe -v error -show_entries stream=nb_frames,duration -of csv film_master.mp4; ls -la film_master.mp4
