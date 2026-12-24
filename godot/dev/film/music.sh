# The trailer's sound: two tracks by Scott Buckley (MUSIC names the folder with the mp3s) and the game's CC0 sounds.
H=$(cd "$(dirname "$0")" && pwd); A=$H/../../audio; cd "${FILM:-$H/../../../build/film}"; M=$MUSIC; E=$M/Monomyth_The_Encounter.mp3; T=$M/Time_and_Space.mp3
# film times (s): hits 13.5 21 28.5 36 | build 36-52.4 | card | drop 54.39 | cut 73.14 | piano 75
d(){ python3 -c "print(int(round($1*1000)))"; }
ffmpeg -v error -y -ss 20.19 -t 37.6 -i $E -ss 204.68 -t 17.7 -i $E -ss 223.03 -t 20.6 -i $E -ss 187.1 -t 19 -i $T \
 -i $A/amb/drips.ogg -i $A/amb/wind.ogg -i $A/amb/storm.ogg -i $A/amb/fire.ogg -i $A/sfx/thunder_1.ogg -i $A/sfx/thunder_2.ogg -i $A/sfx/click_1.ogg -i $A/sfx/keys_1.ogg -i $A/sfx/crumble_1.ogg -i $A/sfx/choirbell_1.ogg -i $A/amb/drips.ogg \
 -f lavfi -i "aevalsrc='0.9*sin(2*PI*(62*t-14*t*t+1.6*t*t*t))*exp(-2.0*t)':d=2.4:s=48000" \
 -filter_complex "
 [0]aresample=48000,afade=in:d=2.5,volume=6dB,afade=out:st=35.8:d=1.7,adelay=0|0[a];
 [1]aresample=48000,volume=0dB,afade=in:d=0.02,afade=out:st=16.2:d=0.4,adelay=$(d 36.0)|$(d 36.0)[b];
 [2]aresample=48000,volume=0dB,afade=out:st=18.7:d=0.10,adelay=$(d 54.35)|$(d 54.35),asplit[c][c2];
 [c2]atrim=start=72.0:end=73.2,asetpts=PTS-STARTPTS,aecho=0.8:.9:310|530|870|1400:.5|.38|.27|.18,lowpass=f=2600,volume=-5dB,adelay=$(d 72.0)|$(d 72.0),afade=in:st=73.0:d=0.1[ct];
 [3]aresample=48000,volume=10dB,afade=in:d=0.3,afade=out:st=15.4:d=3,adelay=$(d 74.4)|$(d 74.4)[p];
 [4]aresample=48000,atrim=0:14,volume=-3dB,afade=in:d=1.5,afade=out:st=11.8:d=1.7[w1];
 [5]aresample=48000,atrim=0:24,volume=-9dB,afade=in:d=2,afade=out:st=20:d=4,adelay=$(d 13.5)|$(d 13.5)[w2];
 [6]aresample=48000,atrim=0:2.1,volume=1dB,adelay=$(d 61.89)|$(d 61.89)[st];
 [7]aresample=48000,atrim=0:5.1,volume=2dB,afade=in:d=0.4,adelay=$(d 47.28)|$(d 47.28)[fi];
 [8]aresample=48000,volume=-2dB,adelay=$(d 62.3)|$(d 62.3)[t1];
 [9]aresample=48000,volume=-6dB,adelay=$(d 28.6)|$(d 28.6)[t2];
 [10]aresample=48000,apad=whole_dur=1.0,aloop=loop=11:size=48000,atrim=0:12,volume=-10dB,afade=in:d=3,adelay=$(d 1.5)|$(d 1.5)[tk];
 [11]aresample=48000,volume=-7dB,adelay=$(d 40.6)|$(d 40.6)[ky];
 [12]aresample=48000,volume=-6dB,adelay=$(d 21.1)|$(d 21.1)[cr];
 [13]aresample=48000,volume=-8dB,adelay=$(d 56.25)|$(d 56.25)[be];
 [14]aresample=48000,atrim=0:16.4,volume=-6dB,afade=in:d=1.5,afade=out:st=12.5:d=3.9,adelay=$(d 74.4)|$(d 74.4)[w3];
 [15]aformat=channel_layouts=stereo,asplit=6[s1][s2][s3][s4][s5][s6];
 [s1]volume=-3dB,adelay=$(d 13.5)|$(d 13.5)[h1];[s2]volume=-3dB,adelay=$(d 21)|$(d 21)[h2];[s3]volume=-2dB,adelay=$(d 28.5)|$(d 28.5)[h3];[s4]volume=-3dB,adelay=$(d 36)|$(d 36)[h4];[s5]volume=-1dB,adelay=$(d 54.39)|$(d 54.39)[h5];[s6]volume=0dB,adelay=$(d 73.14)|$(d 73.14)[h6];
 [a][b][c][ct][p][w1][w2][st][fi][t1][t2][tk][ky][cr][be][w3][h1][h2][h3][h4][h5][h6]amix=inputs=22:normalize=0:duration=longest,atrim=0:91,afade=out:st=88.5:d=2.5,volume=1dB,alimiter=limit=0.87:level=0:attack=4:release=120,aresample=48000[o]" -map "[o]" -t 91 mix.wav
