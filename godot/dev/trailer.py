#!/usr/bin/env python3
"""The trailer, filmed from the game and cut (docs/design/21-showing.md).

  python3 godot/dev/trailer.py film [CLIP...]    films the clips with dev/film.gd (GODOT= names the binary, J=n at once)
  python3 godot/dev/trailer.py cut OUT.mp4       cuts them, with the captions and the music below
  python3 godot/dev/trailer.py times             where each shot begins

Needs ffmpeg, Pillow and a display (it uses xvfb-run when there is none). The clips go to build/film (not in git).
Local only: the trailer is a draft and is not published anywhere.
"""
import os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

GD = Path(__file__).resolve().parent.parent
FILM = Path(os.environ.get("FILM", GD.parent / "build" / "film"))
GODOT = os.environ.get("GODOT", "godot")
W, H, FPS = 1920, 1080, 30
BONE, GOLD = (233, 223, 200), (201, 164, 92)

# What is seen: (clip, from which second, how long, words over it, where they stand); a clip of "" is a black card.
# "low": the foot of the picture; "left": the empty left side of the title's yard; "mid": the middle (cards).
# Of the story it shows only the first night and what the first keepers leave behind; the rest is for the player to find out.
SHOTS = [
    ("chapel", 0.2, 3.6, "You found a book in a drowned chapel.", "low"),
    ("chapel", 4.2, 3.6, "You wrote your name in it.", "low"),
    ("fight", 1.6, 4.2, None, ""),
    ("", 0, 1.5, "What you kill", "mid"),
    ("raise", 0.2, 4.1, None, ""),
    ("", 0, 1.5, "gets up again.", "mid"),
    ("town", 0.2, 4.2, "By day your dead work, guard and raid.", "low"),
    ("", 0, 2.0, "By night you go down together.", "mid"),
    ("descent", 0.2, 4.7, None, ""),
    ("talk", 0.3, 8.3, None, ""),
    ("", 0, 1.7, "You are not alone down there.", "mid"),
    ("hunted", 0.2, 4.3, None, ""),
    ("", 0, 2.4, "When the light runs low,\nsomeone has to burn.", "mid"),
    ("burnt", 0.2, 5.0, None, ""),
    ("", 0, 1.8, "Seven gates. Seven keepers.", "mid"),
    ("room0", 0.5, 1.1, None, ""),
    ("room1", 0.6, 1.1, None, ""),
    ("room2", 0.6, 1.1, None, ""),
    ("room4", 0.6, 1.1, None, ""),
    ("room3", 0.6, 1.1, None, ""),
    ("room6", 0.6, 1.1, None, ""),
    ("room5", 0.6, 1.4, None, ""),
    ("boss2", 1.9, 2.5, None, ""),
    ("boss4", 1.9, 2.5, None, ""),
    ("boss3", 1.9, 2.5, None, ""),
    ("boss5", 1.9, 5.0, None, ""),
    ("", 0, 3.6, "Not all of them want to be fought.\nEach of them has something of yours.", "mid"),
    ("rope", 0.1, 2.4, "A rope your hands remember.", "low"),
    ("boatkey", 0.1, 2.4, "A key you know how to turn.", "low"),
    ("", 0, 2.6, "Who were you, before the book?", "mid"),
    ("", 0, 5.0, "TITLE", "mid"),
]
# Music, by the shot it begins with: (file, from which second of it, first shot, last shot, dB, fade in, fade out).
# Only Crow Shade's tracks (CC BY 4.0: any use, with credit) and CC0 sounds: the other makers' licences speak of games,
# not of films (audio/CREDITS.md).
MUSIC = [
    ("music/town_calm", 0.0, 0, 7, -5, 0.5, 2.0),
    ("music/town_uneasy", 2.0, 7, 13, -5, 1.5, 1.5),
    ("music/boss_horn", 0.0, 14, 16, -4, 0.0, 1.0),
    ("music/town_afraid", 24.0, 15, 25, -2, 0.3, 0.25),
    ("sfx/thunder_2", 0.0, 26, 27, -8, 0.0, 1.0),
    ("music/town_calm", 0.0, 26, 30, -6, 2.0, 2.5),
]
GAME_DB = -3   # the game's own sounds, under the music
CREDIT = "Music by Crow Shade (CC BY 4.0). All pictures are from the game."


def starts():
    t, out = 0.0, []
    for s in SHOTS:
        out.append(t)
        t += s[2]
    return out + [t]


def stage(home):
    """The project by links, but with a window of W x H: the movie writer takes its size from project.godot, not --resolution."""
    at = Path(home) / "game"
    at.mkdir()
    for f in GD.iterdir():
        if f.name != "project.godot":
            (at / f.name).symlink_to(f)
    s = (GD / "project.godot").read_text()
    s, n = re.subn(r"(window/size/viewport_width=)\d+", rf"\g<1>{W}", s)
    s, m = re.subn(r"(window/size/viewport_height=)\d+", rf"\g<1>{H}", s)
    if not (n and m):
        sys.exit("project.godot names no window size")
    (at / "project.godot").write_text(s + "\n[editor]\n\nmovie_writer/video_quality=0.95\n")
    return at


def film_one(clip):
    FILM.mkdir(parents=True, exist_ok=True)
    out = FILM.resolve() / (clip + ".avi")
    with tempfile.TemporaryDirectory() as home:   # its own user://, so nobody's saves or settings are touched
        cmd = [GODOT, "--path", str(stage(home)), "--rendering-driver", "opengl3", "--audio-driver", "Dummy", "--resolution", f"{W}x{H}",
               "--fixed-fps", str(FPS), "--write-movie", str(out), "-s", "res://dev/film.gd", "--", "--clip=" + clip, "--gfx=high"]
        if not os.environ.get("DISPLAY") and shutil.which("xvfb-run"):
            cmd = ["xvfb-run", "-a", "-s", f"-screen 0 {W}x{H}x24"] + cmd
        r = subprocess.run(cmd, env=dict(os.environ, XDG_DATA_HOME=home), capture_output=True, text=True)
    (FILM / (clip + ".log")).write_text(r.stdout + r.stderr)
    return clip, on_off(clip)


def on_off(clip):
    log = (FILM / (clip + ".log")).read_text()
    a, b = re.search(r"^ON (\d+)", log, re.M), re.search(r"^OFF (\d+)", log, re.M)
    return (int(a[1]), int(b[1])) if a and b else None


def words(text, where, path):
    from PIL import Image, ImageDraw, ImageFilter, ImageFont
    im = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    cinzel = lambda px: ImageFont.truetype(str(GD / "fonts/Cinzel-Bold.ttf"), px)
    garamond = lambda px: ImageFont.truetype(str(GD / "fonts/EBGaramond-Regular.ttf"), px)
    d = ImageDraw.Draw(im)
    if text == "TITLE":
        d.text((W / 2, H / 2 - 40), "Ledger of the Dead", font=cinzel(132), fill=BONE, anchor="mm")
        d.line((W / 2 - 330, H / 2 + 62, W / 2 + 330, H / 2 + 62), fill=GOLD, width=2)
        d.text((W / 2, H / 2 + 118), "Write carefully.", font=garamond(52), fill=GOLD, anchor="mm")
        d.text((W / 2, H - 70), CREDIT, font=garamond(26), fill=(150, 142, 126), anchor="mm")
    else:
        f = cinzel(70 if where == "mid" else 54)
        at, an = {"mid": ((W / 2, H / 2), "mm"), "low": ((W / 2, H - 130), "mm"), "left": ((80, H * 0.52), "lm")}[where]
        d.multiline_text(at, text, font=f, fill=BONE, anchor=an, align="left" if where == "left" else "center", spacing=22)
        if where != "mid":   # a soft dark behind words that stand on the picture
            a = im.getchannel("A").filter(ImageFilter.GaussianBlur(14)).point(lambda v: min(255, v * 3))
            back = Image.new("RGBA", im.size, (0, 0, 0, 0))
            back.putalpha(a)
            im = Image.alpha_composite(back, im)
    im.save(path)


def cut(out):
    t = starts()
    tmp = Path(tempfile.mkdtemp())
    ins, fc, pairs, n = [], [], "", 0
    for i, (clip, at, dur, text, where) in enumerate(SHOTS):
        if clip:
            on, off = on_off(clip)
            if at + dur > (off - on) / FPS + 0.01:
                sys.exit(f"{clip} is {(off - on) / FPS:.1f} s long; shot {i} wants it up to {at + dur:.1f}")
            ins += ["-ss", f"{on / FPS + at:.4f}", "-t", str(dur), "-i", str(FILM / (clip + ".avi"))]
            fc.append(f"[{n}:v]fps={FPS},scale={W}:{H},setsar=1,format=yuv420p,setpts=PTS-STARTPTS[p{i}]")
            fc.append(f"[{n}:a]aresample=48000,aformat=channel_layouts=stereo,apad,atrim=0:{dur},asetpts=PTS-STARTPTS,"
                      f"afade=t=in:d=0.04,afade=t=out:st={dur - 0.12:.3f}:d=0.12[a{i}]")
            n += 1
        else:
            fc.append(f"color=black:s={W}x{H}:r={FPS}:d={dur},format=yuv420p[p{i}]")
            fc.append(f"anullsrc=r=48000:cl=stereo,atrim=0:{dur}[a{i}]")
        if text:
            png = tmp / f"{i}.png"
            words(text, where, png)
            ins += ["-loop", "1", "-framerate", str(FPS), "-t", str(dur), "-i", str(png)]
            fi, fo = (0.9, 0.9) if text == "TITLE" else (0.35, 0.3)
            fc.append(f"[{n}:v]format=rgba,fade=t=in:d={fi}:alpha=1,fade=t=out:st={dur - fo:.3f}:d={fo}:alpha=1[w{i}]")
            fc.append(f"[p{i}][w{i}]overlay=shortest=1,format=yuv420p,setsar=1[v{i}]")
            n += 1
        else:
            fc.append(f"[p{i}]null[v{i}]")
        pairs += f"[v{i}][a{i}]"
    fc.append(f"{pairs}concat=n={len(SHOTS)}:v=1:a=1[v0x][game]")
    fc.append("[v0x]fade=t=in:d=1.0[v]")
    fc.append(f"[game]volume={GAME_DB}dB[g]")
    mix = "[g]"
    for j, (f, at, a, b, db, fi, fo) in enumerate(MUSIC):
        dur = t[b + 1] - t[a]
        ins += ["-ss", str(at), "-t", f"{dur:.3f}", "-i", str(GD / "audio" / (f + ".ogg"))]
        fc.append(f"[{n}:a]aresample=48000,aformat=channel_layouts=stereo,afade=t=in:d={fi or 0.01},afade=t=out:st={dur - fo:.3f}:d={fo},"
                  f"volume={db}dB,adelay={int(t[a] * 1000)}:all=1[m{j}]")
        mix += f"[m{j}]"
        n += 1
    fc.append(f"{mix}amix=inputs={len(MUSIC) + 1}:normalize=0:duration=first,volume=2.5dB,alimiter=limit=0.89[a]")
    subprocess.run(["ffmpeg", "-v", "error", "-stats", "-y", *ins, "-filter_complex", ";".join(fc), "-map", "[v]", "-map", "[a]",
                    "-c:v", "libx264", "-preset", "medium", "-crf", "16", "-profile:v", "high", "-c:a", "aac", "-b:a", "192k",
                    "-movflags", "+faststart", "-t", f"{t[-1]:.3f}", out], check=True)
    shutil.rmtree(tmp)


if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else ""
    if what == "film":
        clips = sys.argv[2:] or list(dict.fromkeys(s[0] for s in SHOTS if s[0]))
        with ThreadPoolExecutor(int(os.environ.get("J", 2))) as ex:
            for clip, ok in ex.map(film_one, clips):
                print(clip, "frames %d to %d" % ok if ok else "FAILED: see its .log", flush=True)
    elif what == "cut" and len(sys.argv) == 3:
        cut(sys.argv[2])
    elif what == "times":
        for s, a in zip(SHOTS, starts()):
            print(f"{a:6.1f}  {s[0] or 'card':<11} {(s[3] or '').splitlines()}")
        print(f"{starts()[-1]:6.1f}  end")
    else:
        sys.exit(__doc__)
