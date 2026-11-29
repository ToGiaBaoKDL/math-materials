"""Find full-width vertical gaps between the running head and foot of a PDF."""

import argparse
import re
import subprocess
from pathlib import Path

from pdf import page_count

DPI = 72
MM_PER_PIXEL = 25.4 / DPI
DEFAULT_THRESHOLD_MM = 25
# The running head and foot occupy the outer 13 and 12 mm respectively.
HEAD_ROWS = round(14 / MM_PER_PIXEL)
FOOT_ROWS = round(13 / MM_PER_PIXEL)
INK = re.compile(rb"[\x00-\xee]")


def page_gaps(pdf: Path, page: int, *, include_tail: bool) -> list[tuple[int, int]]:
    data = subprocess.check_output(["pdftoppm", "-f", str(page), "-l", str(page), "-r", str(DPI), "-gray", str(pdf)])
    magic, size, maximum, pixels = data.split(b"\n", 3)
    width, height = map(int, size.split())
    if magic != b"P5" or maximum != b"255" or len(pixels) != width * height:
        raise ValueError(f"Unexpected grayscale page from pdftoppm: {pdf}, page {page}")

    end = height - FOOT_ROWS
    start = HEAD_ROWS
    gaps = []
    for y in range(start, end):
        if INK.search(pixels, y * width, (y + 1) * width):
            if y > start:
                gaps.append((start, y))
            start = y + 1
    if include_tail or start == HEAD_ROWS:  # Also flag a completely empty final page.
        gaps.append((start, end))
    return gaps


def report_whitespace(pdf: Path, pages: int, threshold_mm: float = DEFAULT_THRESHOLD_MM) -> None:
    for page in range(1, pages + 1):
        for start, end in page_gaps(pdf, page, include_tail=page < pages):
            gap_mm = (end - start) * MM_PER_PIXEL
            if gap_mm > threshold_mm:
                print(f"  {pdf.name} · trang {page}: khoảng trắng {gap_mm:.1f} mm, từ {start * MM_PER_PIXEL:.1f} mm")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("--threshold-mm", type=float, default=DEFAULT_THRESHOLD_MM)
    args = parser.parse_args()
    if not 0 < args.threshold_mm < float("inf"):
        parser.error("--threshold-mm must be positive and finite")
    report_whitespace(args.pdf, page_count(args.pdf), args.threshold_mm)
