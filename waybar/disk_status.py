#!/usr/bin/env python3
import json
import os

def human(value):
    for unit in ("B", "KiB", "MiB", "GiB", "TiB", "PiB"):
        if value < 1024 or unit == "PiB":
            return f"{value:.1f}{unit}" if unit != "B" else f"{value:.0f}B"
        value /= 1024

def main():
    fs = os.statvfs("/")
    free = fs.f_bavail * fs.f_frsize
    total = fs.f_blocks * fs.f_frsize
    used = (fs.f_blocks - fs.f_bfree) * fs.f_frsize
    print(json.dumps({
        "text": human(free) + " 🗃️",
        "tooltip": f"Диск /: свободно {human(free)} из {human(total)}\n"
                   f"Занято {human(used)}\nНажмите, чтобы обновить",
    }, ensure_ascii=False))

if __name__ == "__main__":
    main()
