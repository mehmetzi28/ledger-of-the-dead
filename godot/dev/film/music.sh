# The trailer's sound: two tracks by Scott Buckley (MUSIC names the folder with the mp3s) and the game's CC0 sounds.
H=$(cd "$(dirname "$0")" && pwd); A=$H/../../audio; cd "${FILM:-$H/../../../build/film}"; M=$MUSIC; E=$M/Monomyth_The_Encounter.mp3; T=$M/Time_and_Space.mp3
# film times (s): hits 16 23.5 31 38.5 46 | build 53.5-69.9 | card | drop 71.89 | cut 101.89 | piano 103.15 | end 120
d(){ python3 -c "x=int(round($1*1000)); print(f'{x}|{x}')"; }
ffmpeg -v error -y -ss 17.69 -t 55.3 -i $E -ss 204.68 -t 17.7 -i $E -ss 223.03 -t 30.2 -i $E -ss 187.1 -t 19 -i $T \
 -stream_loop -1 -t 56 -i $A/amb/wind.ogg -stream_loop -1 -t 20 -i $A/amb/wind.ogg -i $A/amb/storm.ogg -i $A/amb/fire.ogg -i $A/sfx/thunder_1.ogg -i $A/sfx/thunder_2.ogg -i $A/sfx/keys_1.ogg -i $A/sfx/crumble_1.ogg -i $A/sfx/choirbell_1.ogg \
 -f lavfi -i "aevalsrc='0.9*sin(2*PI*(62*t-14*t*t+1.6*t*t*t))*exp(-2.0*t)':d=2.4:s=48000" \
 -filter_complex "
 [0]aresample=48000,afade=in:d=2.5,volume=6dB,afade=out:st=53.3:d=1.7[a];
 [1]aresample=48000,afade=in:d=0.02,afade=out:st=16.2:d=0.4,adelay=$(d 53.5)[b];
 [2]aresample=48000,afade=out:st=29.94:d=0.10,adelay=$(d 71.85),asplit[c][c2];
 [c2]atrim=start=100.7:end=101.95,asetpts=PTS-STARTPTS,aecho=0.8:.9:310|530|870|1400:.5|.38|.27|.18,lowpass=f=2600,volume=-5dB,adelay=$(d 100.7),afade=in:st=101.75:d=0.1[ct];
 [3]aresample=48000,volume=10dB,afade=in:d=0.3,afade=out:st=14.2:d=2.6,adelay=$(d 103.15)[p];
 [4]aresample=48000,volume=-10dB,afade=in:d=2,afade=out:st=48:d=7[w1];
 [5]aresample=48000,volume=-13dB,afade=in:d=1.5,afade=out:st=13:d=4,adelay=$(d 102.3)[w2];
 [6]aresample=48000,atrim=0:3.95,volume=1dB,afade=in:d=0.12,afade=out:st=3.75:d=0.2,adelay=$(d 79.33)[st];
 [7]aresample=48000,atrim=0:5.17,volume=2dB,afade=in:d=0.4,adelay=$(d 64.75)[fi];
 [8]aresample=48000,volume=-2dB,adelay=$(d 80.75)[t1];
 [9]aresample=48000,volume=-6dB,adelay=$(d 46.1)[t2];
 [10]aresample=48000,volume=-7dB,adelay=$(d 58.0)[ky];
 [11]aresample=48000,volume=-6dB,adelay=$(d 31.1)[cr];
 [12]aresample=48000,volume=-8dB,adelay=$(d 73.0)[be];
 [13]aformat=channel_layouts=stereo,asplit=8[s1][s2][s3][s4][s5][s6][s7][s8];
 [s1]volume=-3dB,adelay=$(d 16)[h1];[s2]volume=-3dB,adelay=$(d 23.5)[h2];[s3]volume=-3dB,adelay=$(d 31)[h3];[s4]volume=-2dB,adelay=$(d 38.5)[h4];[s5]volume=-3dB,adelay=$(d 46)[h5];[s6]volume=-3dB,adelay=$(d 53.5)[h6];[s7]volume=-1dB,adelay=$(d 71.89)[h7];[s8]volume=0dB,adelay=$(d 101.89)[h8];
 [a][b][c][ct][p][w1][w2][st][fi][t1][t2][ky][cr][be][h1][h2][h3][h4][h5][h6][h7][h8]amix=inputs=22:normalize=0:duration=longest,atrim=0:120,afade=out:st=117.5:d=2.5,volume=1dB,alimiter=limit=0.87:level=0:attack=4:release=120,aresample=48000[o]" -map "[o]" -t 120 mix.wav
