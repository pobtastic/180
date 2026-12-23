180 disassembly
===============

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of [180](https://en.wikipedia.org/wiki/180_(video_game)), created using
[SkoolKit](https://skoolkit.ca).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [180 disassembly](https://pobtastic.github.io/180/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/180/))
* [180 disassembly](https://pobtastic.github.io/180/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/180/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/180.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/180.skool > 180.asm

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1986 [Mastertronic](https://en.wikipedia.org/wiki/Mastertronic)
