# Michel Fútbol Master - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Michel Fútbol Master** (Dinamic, 1989) for the MSX, a two-sided tape, with the match on one and the events on the other.

- **100 %** of the binary explained: 35,703 bytes of code and 49,722 of named data; not one byte unassigned.
- **52.9 %** of the instructions commented, 1,606 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The match and the tournament: [THE MATCH](docs/THE-MATCH.md). The five events, with what it takes to pass them: [SUPER SKILLS](docs/SUPER-SKILLS.md).
- The FAFULIN FAFULON cheat, the 48 missing bytes and the post that helps the computer: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/MichelFutbolMaster-disassembly/>
(in Spanish: <https://antxiko.github.io/MichelFutbolMaster-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `michel_a.tsx` (sha1 `7b194818...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
