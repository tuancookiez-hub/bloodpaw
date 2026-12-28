# Contributing to BloodPaw

Bug reports, ideas and pull requests are welcome, also small ones such as a typo.

## Report a bug

[Open an issue](https://github.com/tuancookiez-hub/bloodpaw/issues) with what you did, what you expected and what happened instead. Please add:

- your version of Windows, how many screens you have, and their scaling
- a screenshot or a short recording of what the cat did

Take passwords, keys and private things out of logs and screenshots first.

Found a security hole? Not in an issue, please: see [SECURITY.md](SECURITY.md).

## Before a big change

Open an issue first, so that we agree on it before you spend your time. Small fixes can come straight as a pull request.

**Good places to help:** other PCs, and hiding behind full-screen games and films, which [was never tried](README.md#not-done-yet).

## Build it

You need Windows 11, Blood, LLVM 21 and the Visual Studio 2022 build tools. The README names the [version of Blood](README.md#build-it).

```powershell
$env:BLOOD_BIN = "C:\path\to\blood\bin"
$env:LLVM_HOME = "C:\path\to\llvm"
powershell -ExecutionPolicy Bypass -File b.ps1 check    # names and types, in seconds
powershell -ExecutionPolicy Bypass -File b.ps1 dist     # dist\BloodPaw\BloodPaw.exe
.\dist\BloodPaw\BloodPaw.exe --test                      # plays 680 pictures and checks what the cat does
```

There is no `b.ps1 test`: the checks are in the program itself, in `src/app/selftest.blood`.

## Where things are

| | |
|---|---|
| `src/cat` | what it does and how it moves: postures, running, leaping, typing |
| `src/draw` | the body in space, the fur, the blood, the keyboard |
| `src/app` | Windows, the panel, the menu, sounds, and the checks |
| `assets` | the icon and the sounds |

## Rules

- **It never keeps what you type.** It learns which key goes down only to place a paw, and then forgets it. Nothing is written down or sent, and the program links no
  internet library.
- **It stays light.** Drawing the cat takes about 3 ms a frame. If you change `src/draw`, say what it takes before and after.
- Pictures and sounds must be your own, or free to use here. Name those of others in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Before you send it

- [ ] `BloodPaw.exe --test` ends with `0 wrong`.
- [ ] You let the cat run about for a while and watched it.
- [ ] The pull request does one thing, and says what changed, why, and how you tried it.

By contributing, you agree that your work is shared under this project's licence, the [GPL 3.0](LICENSE).
