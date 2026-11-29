# Provenance

## bro-skill
- **Source:** https://github.com/luchasarie/bro-skill
- **Author:** LuchasArie (`Copyright (c) 2026 Hermes Agent + Luka`)
- **Revision:** `6c08e7ee5eb8ef8b9bf0588d400170654abc256b` (`2026-10-12T21:37:50Z`)
- **License:** MIT; obligations: retain copyright and permission notice below verbatim
- **Outcome:** new skill `bro`
- **Files affected:** `skills/bro/SKILL.md`, `skills/bro/references/provenance.md`
- **Incorporated:** Core `/bro [text]` mechanism, zero-tool / no-new-answers constraint, untrusted-data prompt-injection guard, verbatim-facts invariant (paths, commands, filenames, numbers, URLs, decisions), "simpler, not necessarily shorter" clarity rule, structure flattening, and input-language matching; adapted into `skeleton.md` format with `disable-model-invocation: true`, plain human tone, and zero em-dashes.
- **Rejected:** Upstream `install.sh` and harness-specific command wrappers (this repo owns `install.sh` and forbids wrapper skills), and `examples/*.md` (omitted to keep the skill minimal).

```text
MIT License

Copyright (c) 2026 Hermes Agent + Luka

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
