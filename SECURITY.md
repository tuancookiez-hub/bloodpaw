# Security

**Found a weakness?** Please tell it in private: on GitHub, under **Security**, then **Report a vulnerability**. Do not open a public issue for it.
Only the newest version gets fixes.

## Good to know

- **The program is not signed.** Take it from the [release page](https://github.com/tuancookiez-hub/bloodpaw/releases/latest) only, and compare the SHA-256 there with `Get-FileHash`.
- **It hears your keyboard,** to put a paw on the right key. It learns which key went down, turns that into one of 31 places on its small keyboard, and forgets it. Nothing
  is written down or sent. One switch in the panel turns it off.
- **It never goes online,** and links no internet library.
- **It keeps one file,** its settings, in `%LOCALAPPDATA%\BloodPaw\settings.txt`.

Any way in which keys could be stored, sent or read by someone else is exactly what to report.
