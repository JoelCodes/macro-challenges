#!/usr/bin/env python3
"""Minimal pure-stdlib port of lz-string's compressToBase64.

The Lean web editor (live.lean-lang.org) loads a shared file from the URL
fragment `#codez=<lz-string>`, which is exactly what its own Share button
produces. The `codez` form is base64 lz-string WITHOUT `=` padding (the plain
`#code=` path is unreliable, and the URI-safe alphabet is the wrong one — the
editor emits `/`). We percent-encode the base64 for the URL.

Ported from lz-string (MIT, pieroxy) — the `_compress` core with bitsPerChar=6
and the base64 alphabet. Self-check in __main__ reproduces a known-good string
emitted by the editor (challenge 0006, which exercises the `/` slot that the
URI-safe alphabet would get wrong).
"""

_KEY_BASE64 = (
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
)


def _compress(uncompressed, bits_per_char, get_char):
    if uncompressed is None:
        return ""
    dictionary = {}
    to_create = {}
    w = ""
    enlarge_in = 2
    dict_size = 3
    num_bits = 2
    data = []
    data_val = 0
    data_pos = 0

    def emit_bits(value, nbits):
        nonlocal data_val, data_pos
        for _ in range(nbits):
            data_val = (data_val << 1) | (value & 1)
            if data_pos == bits_per_char - 1:
                data_pos = 0
                data.append(get_char(data_val))
                data_val = 0
            else:
                data_pos += 1
            value >>= 1

    def output_w(cw):
        nonlocal enlarge_in, num_bits
        if cw in to_create:
            if ord(cw[0]) < 256:
                emit_bits(0, num_bits)  # 0 flag, then 8-bit char
                emit_bits(ord(cw[0]), 8)
            else:
                emit_bits(1, num_bits)  # 1 flag, then 16-bit char
                emit_bits(ord(cw[0]), 16)
            enlarge_in -= 1
            if enlarge_in == 0:
                enlarge_in = 2 ** num_bits
                num_bits += 1
            del to_create[cw]
        else:
            emit_bits(dictionary[cw], num_bits)

    for c in uncompressed:
        if c not in dictionary:
            dictionary[c] = dict_size
            dict_size += 1
            to_create[c] = True
        wc = w + c
        if wc in dictionary:
            w = wc
        else:
            output_w(w)
            enlarge_in -= 1
            if enlarge_in == 0:
                enlarge_in = 2 ** num_bits
                num_bits += 1
            dictionary[wc] = dict_size
            dict_size += 1
            w = c

    if w != "":
        output_w(w)
        enlarge_in -= 1
        if enlarge_in == 0:
            enlarge_in = 2 ** num_bits
            num_bits += 1

    # Mark end of stream (value 2), then flush.
    emit_bits(2, num_bits)
    while True:
        data_val = (data_val << 1)
        if data_pos == bits_per_char - 1:
            data.append(get_char(data_val))
            break
        data_pos += 1

    return "".join(data)


def compress_to_base64(s):
    # lz-string base64 but UNPADDED — the editor's `codez` carries no `=`.
    return _compress(s, 6, lambda i: _KEY_BASE64[i])


if __name__ == "__main__":
    # Fixed synthetic vector (independent of any challenge file) that exercises
    # the `/` slot — the one char that would differ under the wrong (URI-safe)
    # alphabet — and is unpadded (len % 4 == 3), guarding against re-adding `=`.
    src = (
        "The quick brown fox jumps over the lazy dog 0123456789 +/-$ " * 4
    )
    expected = (
        "CoCwpgBAjgrglgYwNYQEYCcD2B3AdhAM0wA8IArGAWwAcBnCTANzHQgBdwIAbAQwC8AnhAA"
        "mmAOYQADAEYATAGYALAFYAbAHYAHAE4IAagD0AWgAkEUJFiIUGHPiKkKNekxbtOvQSPFS5"
        "StVq6hqbmnFbIaFh4hCTkVHQMzKwckJ5CohIyCioaOvrGZhbQ8BG20Q5xzoluKdz86T5Z/"
        "rlBBRBAA"
    )
    got = compress_to_base64(src)
    assert got == expected, f"\n got={got}\nwant={expected}"
    print("lzstring self-check OK")
