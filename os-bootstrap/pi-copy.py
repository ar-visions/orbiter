import errno
import fcntl
import os
from pathlib import Path
import stat
import subprocess
import sys
import time


def active():
    if cancel.exists():
        sys.exit("The SD card installation was cancelled.")
    os.kill(parent, 0)


def check_target():
    active()
    card = subprocess.check_output(
        ["sh", lookup, "/sys", port], text=True).strip()
    if card != disk or sequence.read_text() != initial:
        sys.exit("The Pi SD card changed. Installation stopped.")


def claim():
    # An exclusive open prevents mounts on all partitions.
    for _ in range(50):
        check_target()
        try:
            return os.open(dev, os.O_RDWR | os.O_EXCL | os.O_NOFOLLOW)
        except OSError as error:
            if error.errno != errno.EBUSY:
                raise
        for part in [base, *base.glob(disk + "[0-9]*")]:
            path = "/dev/" + part.name
            if subprocess.call(
                    ["findmnt", "-rn", "-S", path],
                    stdout=subprocess.DEVNULL) == 0:
                check_target()
                subprocess.run(["umount", path], check=True)
        time.sleep(0.1)
    sys.exit("The Pi SD card is busy. No card was written.")


def copy_image(fd):
    check_target()
    if not stat.S_ISBLK(os.fstat(fd).st_mode):
        sys.exit("Expected a Pi SD card.")
    if (base / "ro").read_text().strip() != "0":
        sys.exit("The Pi SD card is read-only.")
    size = os.stat(image).st_size
    if not size or os.lseek(fd, 0, os.SEEK_END) < size:
        sys.exit("The image is empty or too large for the Pi SD card.")
    os.lseek(fd, 0, os.SEEK_SET)
    flags = fcntl.fcntl(fd, fcntl.F_GETFL)
    print("The Pi SD card is", dev, flush=True)
    with subprocess.Popen(["dd", "if=" + image, "bs=4M",
                           "oflag=direct", "conv=fsync",
                           "status=progress"], stdout=fd) as writer:
        try:
            while writer.poll() is None:
                active()
                time.sleep(0.5)
        finally:
            if writer.poll() is None:
                writer.terminate()
        if writer.returncode:
            sys.exit("Writing the Pi SD card failed.")
    print("Checking the SD card against the image. Leave it connected.",
          flush=True)
    check_target()
    # cmp needs buffered reads on the same handle.
    fcntl.fcntl(fd, fcntl.F_SETFL, flags)
    os.lseek(fd, 0, os.SEEK_SET)
    if subprocess.call(["cmp", "-n", str(size), image, "-"], stdin=fd):
        sys.exit("The SD card did not verify. Do not boot it.")
    check_target()
    print("All image bytes match the SD card.", flush=True)


if __name__ == "__main__":
    port, disk, image, marker, pid = sys.argv[1:]
    parent = int(pid)
    cancel = Path(marker)
    lookup = Path(__file__).with_name("pi-target.sh")
    dev = "/dev/" + disk
    base = Path("/sys/block") / disk
    sequence = base / "diskseq"
    try:
        initial = sequence.read_text()
        with os.fdopen(claim(), "r+b", buffering=0) as card:
            copy_image(card.fileno())
    except (OSError, subprocess.CalledProcessError) as error:
        sys.exit(f"Pi SD card installation failed. {error}")
