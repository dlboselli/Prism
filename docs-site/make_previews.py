#!/usr/bin/env python3
"""Cut a preview picture for each component page out of a full screen image of it.

The image is the component's snapshot test reference, or, for the components that use
Liquid Glass, a picture taken from the running example app by docs-site/capture.sh.
The snapshot tests cannot draw glass, so those references show the components without it.

Each snapshot is one phone-sized screen with the component somewhere on it. The preview is
that screen with the empty space above and below the content cut away.
Run from the repo root on macOS (it uses sips):  python3 docs-site/make_previews.py

Pictures land in Sources/Prism/Prism.docc/Resources as <page>-preview@2x.png and
<page>-preview~dark@2x.png. Pages listed in OVERRIDES get hand-picked rows instead.
"""
import pathlib, struct, subprocess, sys, tempfile

SNAPSHOTS = pathlib.Path('Tests/PrismTests/__Snapshots__')
CAPTURES = pathlib.Path('docs-site/captures')   # simulator pictures, used when present
WIDTH = 780       # every source is brought to this width, the size of a snapshot
# Rows of a simulator picture that hold the Dynamic Island and the home indicator.
CAPTURE_SKIP_TOP, CAPTURE_SKIP_BOTTOM = 105, 50
RESOURCES = pathlib.Path('Sources/Prism/Prism.docc/Resources')
PAD = 28          # blank rows kept above and below the content, in pixels
MAX_HEIGHT = 760  # previews taller than this are cut at a section line or the nearest gap
BIG_GAP = 160     # an empty stretch taller than this ends the preview
TOLERANCE = 6     # how far a pixel may be from the background and still count as empty
# page name -> (first row, last row) in snapshot pixels, when the automatic cut is wrong
OVERRIDES = {
    'Toast': (1470, 1640),  # the toast itself, not the button that shows it (rows of the capture)
    'Comment': (24, 492),   # stops above an image placeholder that is white in dark mode
}
# Button has hand-made pictures. The Banner and BottomSheet snapshots show only the buttons
# that open them, not the component, so those pages get no picture.
SKIP = {'Button', 'Banner', 'BottomSheet'}


def read_rows(png):
    """Return (width, rows) with each row as bytes of BGR(A) pixels, top to bottom."""
    with tempfile.NamedTemporaryFile(suffix='.bmp') as tmp:
        subprocess.run(['sips', '-s', 'format', 'bmp', str(png), '--out', tmp.name],
                       check=True, capture_output=True)
        data = pathlib.Path(tmp.name).read_bytes()
    offset, = struct.unpack('<I', data[10:14])
    width, height = struct.unpack('<ii', data[18:26])
    bpp, = struct.unpack('<H', data[28:30])
    step = bpp // 8
    stride = (width * step + 3) & ~3
    rows = [data[offset + i * stride: offset + i * stride + width * step] for i in range(abs(height))]
    if height > 0:
        rows.reverse()
    return width, step, rows


def bands(width, step, rows):
    """Runs of rows that hold something other than the background (soft shadows ignored)."""
    bg = rows[2][2 * step:2 * step + 3]
    tables = [bytes(0 if abs(v - c) <= TOLERANCE else 1 for v in range(256)) for c in bg]
    def blank(row):
        return not any(any(row[ch::step].translate(tables[ch])) for ch in range(3))
    out, start = [], None
    for y, row in enumerate(rows):
        empty = blank(row)
        if not empty and start is None:
            start = y
        elif empty and start is not None:
            out.append((start, y - 1)); start = None
    if start is not None:
        out.append((start, len(rows) - 1))
    return out


def is_divider(band, width, step, rows):
    """A thin line across most of the screen, used between gallery sections."""
    top, bottom = band
    if bottom - top > 4:
        return False
    row = rows[top]
    middle = row[(width // 2) * step:(width // 2) * step + 3]
    same = sum(1 for x in range(0, width, 4) if row[x * step:x * step + 3] == middle)
    return same > (width // 4) * 0.6 and middle != rows[2][2 * step:2 * step + 3]


def choose_rows(name, width, step, rows, skip_top=0, skip_bottom=0):
    if name in OVERRIDES:
        return OVERRIDES[name]
    # Leave out the Dynamic Island and the home indicator of a simulator picture.
    last = len(rows) - 1 - skip_bottom
    found = [band for band in bands(width, step, rows) if band[0] >= skip_top and band[1] <= last]
    # Content after a large empty gap is a separate thing (a trigger button far above a toast, say).
    kept = [found[0]]
    for band in found[1:]:
        if band[0] - kept[-1][1] > BIG_GAP:
            break
        kept.append(band)
    top = kept[0][0]
    dividers = [i for i, band in enumerate(kept) if is_divider(band, width, step, rows)]
    if dividers:
        # Keep whole sections while they fit. Always keep the first.
        end = dividers[0]
        for i in dividers[1:] + [len(kept)]:
            if kept[i - 1][1] - top > MAX_HEIGHT:
                break
            end = i
        kept = kept[:end]
    else:
        full = kept
        while kept[-1][1] - top > MAX_HEIGHT and len(kept) > 1:
            kept = kept[:-1]
        # A heading sits closer to what follows it than to what came before. Do not end on one.
        while 1 < len(kept) < len(full):
            before = kept[-1][0] - kept[-2][1]
            after = full[len(kept)][0] - kept[-1][1]
            if kept[-1][1] - kept[-1][0] <= 44 and before > after:
                kept = kept[:-1]
            else:
                break
    # sips reads a crop offset of 0 as "center the crop", so never start at row 0.
    return max(1, top - PAD), min(len(rows) - 1, kept[-1][1] + PAD)


def strip_color_chunks(png):
    """Drop color-management chunks so every browser shows the raw sRGB values."""
    data = png.read_bytes()
    out, i = [data[:8]], 8
    while i < len(data):
        size, kind = struct.unpack('>I4s', data[i:i + 8])
        if kind not in (b'gAMA', b'cHRM', b'iCCP', b'sRGB', b'eXIf'):
            out.append(data[i:i + 12 + size])
        i += 12 + size
    png.write_bytes(b''.join(out))


def source_for(name, mode, work):
    """The full screen image to cut from, at WIDTH pixels wide, and whether it is a capture."""
    capture = CAPTURES / f'PDS{name}.{mode}.png'
    if not capture.exists():
        return SNAPSHOTS / f'PDS{name}.{mode}.png', False
    resized = work / f'{name}.{mode}.png'
    subprocess.run(['sips', '--resampleWidth', str(WIDTH), str(capture), '--out', str(resized)],
                   check=True, capture_output=True)
    return resized, True


def main():
    RESOURCES.mkdir(exist_ok=True)
    names = sorted({p.name.split('.')[0][3:] for folder in (SNAPSHOTS, CAPTURES)
                    for p in folder.glob('PDS*.light.png')})
    with tempfile.TemporaryDirectory() as tmp:
        work = pathlib.Path(tmp)
        for name in names:
            if name in SKIP:
                continue
            light, captured = source_for(name, 'light', work)
            width, step, rows = read_rows(light)
            skip = (CAPTURE_SKIP_TOP, CAPTURE_SKIP_BOTTOM) if captured else (0, 0)
            top, bottom = choose_rows(name, width, step, rows, *skip)
            height = bottom - top + 1
            bg = rows[2][2 * step:2 * step + 3][::-1].hex().upper()
            for mode, suffix in (('light', ''), ('dark', '~dark')):
                source, _ = source_for(name, mode, work)
                target = RESOURCES / f'{name.lower()}-preview{suffix}@2x.png'
                subprocess.run(['sips', '-m', '/System/Library/ColorSync/Profiles/sRGB Profile.icc',
                                '-c', str(height), str(width), '--cropOffset', str(top), '0',
                                str(source), '--out', str(target)], check=True, capture_output=True)
                strip_color_chunks(target)
            origin = 'capture ' if captured else 'snapshot'
            print(f'{name:18} {origin} rows {top:4}-{bottom:4}  height {height:4}  background #{bg}')


if __name__ == '__main__':
    sys.exit(main())
