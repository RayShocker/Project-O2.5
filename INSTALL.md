# Install (rc1)

Download: [Google Drive](https://drive.google.com/drive/folders/1uX2UwjBB3BbsFGbNA00CZ25UZvAVHNR2)

`Project-O2.5-rc1-beyond1lte-TWRP-zstd.zip`, 3777319761 B, sha256 `7013fcc4729ec8c759d149e0b129c8f9c8d7607c55f6bc02395fdcea6fe88147`

## Before you start

- SM-G973F with the Android 12 bootloader, revision 16 (`G973FXXSGHWC1`), and TWRP.
- A first install erases everything on the phone. Back up your files and the EFS partition, and keep the copies off the phone.
- **This ROM does not encrypt `/data`.** Anyone who holds the phone can read it from the recovery. Only Secure Folder has its own encryption.
- The original S10 partition sizes are enough. A repartitioned phone with larger partitions works too.

## First install

1. In TWRP: Wipe > Format Data, type `yes`.
2. Wipe > Advanced Wipe > select Data > Repair or Change File System > Change File System > EXT4.
3. Copy the zip to the phone and flash it. The screen must show `Mode: CLEAN`, and at the end `Done (clean)`.
4. Reboot System. The first boot can take more than 10 minutes.

**Do not use Format Data after step 2.** TWRP then makes `/data` f2fs again, and the phone restarts over and over at the end of the boot logo. If that happens, repeat step 2 and reboot; the ROM does not have to be flashed again.

## Update from an earlier build of this ROM

Flash the zip without wiping anything. The screen must show `Mode: UPGRADE (data kept)`. Only the parts that differ are written.

## If the installer stops

| Message | What to do |
| --- | --- |
| `/data holds an installation that is not Project O2.5`, `encrypted installation`, `leftovers of a boot that never finished` | back up, then do the first install from step 1 |
| `userdata is mounted: NOT formatted; do Format Data at the end` | do step 2 instead, not Format Data |
| `bootloader … is not revision 16` | install the last Samsung firmware (Android 12) with Odin first |
| `WARNING: writing has started` | do not reboot; flash the zip again until it says `Done` |

Log: `/tmp/o25_install.log`. Copy it before you reboot.

Check without writing: `adb shell touch /tmp/o25_dryrun`, then flash the zip.

## Known issues of rc1

- The installer does not convert an f2fs `/data` when the zip is on the phone's own storage (step 2).
- The installer treats a `/data` that is not ext4 as empty. Flashed from a USB drive or with adb sideload, it formats it: back up first.
- See also the status table in the [README](README.md).
