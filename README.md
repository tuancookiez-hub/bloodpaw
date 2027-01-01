<h1 align="center">
<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="docs/assets/banner.png">
  <img src="docs/assets/banner.webp" width="100%" alt="BloodPaw, a tiny cat for your desktop. A golden shorthair and a ragdoll sit beside the name, run off after the pointer and come back. A single drop falls from one letter.">
</picture>
</h1>

<p align="center">
  <a href="https://github.com/tuancookiez-hub/bloodpaw/blob/main/LICENSE"><img src="https://img.shields.io/github/license/tuancookiez-hub/bloodpaw?color=C9A227" alt="GPL 3.0 licence"></a>
  <a href="https://blood-lang.org"><img src="https://img.shields.io/badge/written%20in-Blood-8B0000" alt="Written in Blood"></a>
  <a href="https://github.com/tuancookiez-hub/bloodpaw/releases/latest"><img src="https://img.shields.io/github/v/release/tuancookiez-hub/bloodpaw?color=C9A227" alt="Latest release"></a>
  <a href="https://github.com/tuancookiez-hub/bloodpaw/releases/latest"><img src="https://img.shields.io/badge/platform-Windows%2011-0078D6?logo=windows&logoColor=white" alt="Windows 11"></a>
  <a href="https://github.com/tuancookiez-hub/bloodpaw/commits/main"><img src="https://img.shields.io/github/last-commit/tuancookiez-hub/bloodpaw/main?color=555555" alt="Last commit on main"></a>
</p>

**BloodPaw is a tiny cat that lives on your Windows desktop.** It runs after your mouse, pounces where you click, rolls along when you scroll, and falls asleep when you
stop. It never gets in the way: clicks go straight through it.

It is a very good cat. Please keep reading. Everything is fine.

**[Download BloodPaw.zip](https://github.com/tuancookiez-hub/bloodpaw/releases/latest/download/BloodPaw.zip)** (1 MB, Windows 11 or 10). Unpack it and start `BloodPaw.exe`. Nothing is installed. Start it a second time to let the cat go.

**Windows may warn you** about an unknown publisher, because the program is not signed: *More info*, then *Run anyway*. The checksum of the file is on the
[release page](https://github.com/tuancookiez-hub/bloodpaw/releases/latest).

[What it does](#what-it-does) · [Meet the cats](#meet-the-cats) · [How to play](#how-to-play) · [It types with you](#it-types-with-you) · [Numbers](#numbers) · [How it is built](#how-it-is-built) · [Build it](#build-it) · [Not done yet](#not-done-yet) · [Credits](#credits)

<h2 id="what-it-does"><img src="docs/assets/does.webp" width="100%" alt="What it does"></h2>

| | |
|---|---|
| <img src="docs/assets/running.webp" width="100%" alt="The ragdoll runs after the pointer."><br>**It follows your mouse,** like a cat and not like a cursor: it notices, sets off, runs a curve, slows down. | <img src="docs/assets/screens.webp" width="100%" alt="The ragdoll runs from one screen to the other."><br>**Two screens?** It comes along. |
| <img src="docs/assets/rolling.webp" width="100%" alt="The shorthair rolls across a page that is being scrolled."><br>**Scroll,** and it rolls over to you. | <img src="docs/assets/belly.webp" width="100%" alt="The shorthair is rubbed on its belly, then eats the pointer and spits it out."><br>**Belly rubs.** It loves them. Not too many. |

It purrs, it naps, it plays with yarn, and it says hello when you come back.

<h2 id="meet-the-cats"><img src="docs/assets/cats.webp" width="100%" alt="Meet the cats"></h2>

<img src="docs/assets/family.webp" width="100%" alt="The golden British Shorthair and the ragdoll sitting. A third place, further right, is dark.">

- **British Shorthair.** Golden, round, and sure that the mouse is his.
- **Ragdoll.** Blue eyes, white mittens, a tail like a feather duster.
- There is a third one. You will meet.

<h2 id="how-to-play"><img src="docs/assets/play.webp" width="100%" alt="How to play"></h2>

<img src="docs/assets/leap.webp" width="100%" alt="The shorthair crouches, sways, leaps and lands with both paws.">

| You | The cat |
|---|---|
| click far away | runs there, crouches, wiggles and **leaps** at the spot |
| click beside it | swats, left or right like your buttons |
| shake the pointer gently over it | rolls over for a belly rub |
| go on for too long | eats your pointer. You get it back |
| shake wildly | gets dizzy and falls over |
| hold and drag | plays with a ball of yarn |
| scroll | rolls to you |
| do nothing | sits, lies down, purrs itself to sleep |
| type | |

`Alt+P`, or the cat beside the clock, opens the panel: cats, size, speed, volume, five languages.

<h2 id="it-types-with-you"><img src="docs/assets/keyboard.webp" width="100%" alt="It types with you"></h2>

<img src="docs/assets/typing.webp" width="100%" alt="A diary says: today i got a cat. The word cat turns red and bleeds, everything goes dark, and the cat pulls a keyboard out of a pool of blood.">

You type. It sits down, turns to you, and pulls **a keyboard out of blood**. Then it hits the same keys you do.

It hears *which key* goes down only to know where to put its paw: one of 31 places on its small keyboard. Then it forgets. Nothing is written down, nothing is sent, and the
program links no internet library. One switch in the panel lets go of your keyboard altogether.

<img src="docs/assets/melting.webp" width="100%" alt="The fur melts off the typing cat. Under it is a cat made of blood.">

This is the third cat.

<h2 id="numbers"><img src="docs/assets/numbers.webp" width="100%" alt="Numbers"></h2>

BloodPaw began as a rewrite of [PawCursor](https://github.com/miniongk/PawCursor), so that is what it is measured against.

| | BloodPaw | PawCursor 1.4.0 |
|---|---|---|
| Memory of its own | **15 MB** | 38 MB |
| Processor, share of one core | 14% | 22% |
| Size of the program | 1.4 MB | **0.8 MB** |
| While you type | **stays, and types along** | hides when Windows hides the pointer |
| Cats | 3 | **7** |
| Toys for the pointer | yarn | **yarn, laser and more** |

**Call the processor a tie.** Both ran at once on a Ryzen 5 5600X, at the same size, following the same hand for three minutes. PawCursor had one heavy spell in that time, and
in an earlier run, with an older BloodPaw, it was the lighter one: 12% against 17%. Early numbers from one PC. Memory came out the same way both times.

Typing is the hardest work here: drawing the cat takes about 3 ms, and about 6 ms with the keyboard.

<h2 id="how-it-is-built"><img src="docs/assets/built.webp" width="100%" alt="How it is built"></h2>

One program, written in [Blood](https://blood-lang.org), the whole way down. No browser inside, no game engine, no C.

There is no picture of a cat in it. For every frame the cat is posed in space and built from a few hundred balls and eggs. The nearest one wins each dot, and the fur or the
blood is worked out there. That is why it can turn to any side.

| Folder | What |
|---|---|
| `src/cat` | what it does and how it moves: postures, running, planting its feet, leaping, typing |
| `src/draw` | the body in space, the fur, the blood, the keyboard |
| `src/app` | Windows, the panel, the menu, sounds, and the tests |
| `assets` | the icon and the sounds |

<h2 id="build-it"><img src="docs/assets/build.webp" width="100%" alt="Build it"></h2>

To play you only need the [download](https://github.com/tuancookiez-hub/bloodpaw/releases/latest). To build it: Windows 11, Blood 0.0.28, LLVM 21 and the Visual Studio 2022 build tools.

```powershell
git clone https://github.com/tuancookiez-hub/bloodpaw
cd bloodpaw
$env:BLOOD_BIN = "C:\path\to\blood\bin"
$env:LLVM_HOME = "C:\path\to\llvm"
powershell -ExecutionPolicy Bypass -File b.ps1 dist     # dist\BloodPaw, and the same as a zip
.\dist\BloodPaw\BloodPaw.exe
```

Start it a second time, or right-click the cat beside the clock, to let it go. `BloodPaw.exe --test` plays 680 pictures and checks what the cat does.
Settings are in `%LOCALAPPDATA%\BloodPaw\settings.txt`.

<h2 id="not-done-yet"><img src="docs/assets/not-yet.webp" width="100%" alt="Not done yet"></h2>

- [ ] **Other PCs.** It has run on one, with Windows 11. It also started and passed its own test on Windows Server 2022, which is close to Windows 10. Windows 10 itself was never tried.
- [ ] **Games and films in full screen:** it should hide there. That was never tried.
- [ ] **macOS and Linux:** not planned.

<h2 id="credits"><img src="docs/assets/credits.webp" width="100%" alt="Credits"></h2>

After **[PawCursor](https://github.com/miniongk/PawCursor) by miniongk** (MIT): the idea, the way the cat is built and drawn, many of its movements and the panel come from there.
The three cats, their pace, the leap, the belly rub, the blood keyboard and the sounds are BloodPaw's own. The plain silhouette of
[Cat Cursor](https://cat-cursor-xi.vercel.app) was an inspiration; nothing of it is in here.

Not affiliated with either, nor with the Blood team.

It only wants to play.

## Contributing

Bug reports, ideas and pull requests are welcome: [CONTRIBUTING.md](CONTRIBUTING.md) says how to build it and what to look out for. Found a security hole? Please tell it
[in private](SECURITY.md).

## Licence

Copyright (C) 2026 [tuancookiez-hub](https://github.com/tuancookiez-hub). BloodPaw is open source under the [GPL 3.0](LICENSE): use it, change it and sell it. If you hand out a changed version, it has to be under the GPL
too, with its source. What comes from others keeps its own licence: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

**Say where it comes from.** The licence asks you to keep the copyright notice in every copy, also when you take only a larger part of the code. A link to
[BloodPaw](https://github.com/tuancookiez-hub/bloodpaw) where your users can see it is not required, but very welcome.

## Support

<a href="https://ko-fi.com/tuandev"><img src="https://raw.githubusercontent.com/tuancookiez-hub/.github/main/assets/kofi.png" width="640" alt="Buy me a coffee: scan the code or click to open ko-fi.com/tuandev"></a>
