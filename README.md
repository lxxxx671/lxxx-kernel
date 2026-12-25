# lxxx-kernel

A reproducible build project based on the Linux 6.12 LTS stable tree.

## Build

```bash
sudo apt-get install -y build-essential bc bison flex libelf-dev libssl-dev cpio zstd
./scripts/fetch-linux.sh
./scripts/build.sh
```

The kernel image is written to `linux/arch/x86/boot/bzImage` and copied to `lxxx-bzImage`.

## Layout

- `scripts/fetch-linux.sh` fetches the upstream Linux 6.12 stable branch.
- `scripts/build.sh` creates an x86-64 defconfig build.
- `linux/` is generated locally and excluded from Git.
