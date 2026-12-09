<p align="center">
  <img src="docs/images/banner.svg" alt="GNU grep for OpenVMS: a DECterm window running grep, with the GNU head" width="100%">
</p>

# GNU grep for OpenVMS

[![Release](https://img.shields.io/github/v/release/issinoho/vms-grep?label=release)](https://github.com/issinoho/vms-grep/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/issinoho/vms-grep/total?label=downloads)](https://github.com/issinoho/vms-grep/releases)
![OpenVMS](https://img.shields.io/badge/OpenVMS-IA64%20%7C%20x86--64%20%7C%20Alpha-blue)
[![License](https://img.shields.io/github/license/issinoho/vms-grep)](COPYING)

A port of current GNU grep to OpenVMS on **IA64**, **x86-64** and **Alpha**, kept as a thin layer over the
official GNU release so that it can follow upstream releases with minimal effort. VSI's GNV kit
ships a grep that is many releases behind; this port starts from **GNU grep 3.12**. It belongs to
the same family as [GNU sed](https://github.com/issinoho/vms-sed),
[GNU awk](https://github.com/issinoho/vms-awk), [GNU make](https://github.com/issinoho/vms-make),
[GNU diffutils](https://github.com/issinoho/vms-diffutils),
[GNU patch](https://github.com/issinoho/vms-patch), [GNU m4](https://github.com/issinoho/vms-m4),
[GNU Bison](https://github.com/issinoho/vms-bison), [flex](https://github.com/issinoho/vms-flex),
[GNU Wget](https://github.com/issinoho/vms-wget), [curl](https://github.com/issinoho/vms-curl),
[PCRE2](https://github.com/issinoho/vms-pcre2), [zlib](https://github.com/issinoho/vms-zlib),
[libxml2](https://github.com/issinoho/vms-libxml2), [SQLite](https://github.com/issinoho/vms-sqlite),
[GNU gzip](https://github.com/issinoho/vms-gzip), [GNU tar](https://github.com/issinoho/vms-tar),
[GNU findutils](https://github.com/issinoho/vms-findutils),
[GNU less](https://github.com/issinoho/vms-less),
[Vim](https://github.com/issinoho/vms-vim),
[bzip2](https://github.com/issinoho/vms-bzip2), [XZ Utils](https://github.com/issinoho/vms-xz),
[Zstandard](https://github.com/issinoho/vms-zstd),
[libssh2](https://github.com/issinoho/vms-libssh2),
[MariaDB](https://github.com/issinoho/vms-mariadb),
[lighttpd](https://github.com/issinoho/vms-lighttpd),
[PHP](https://github.com/issinoho/vms-php),
[Steward](https://github.com/issinoho/vms-steward),
[HISTSH](https://github.com/issinoho/vms-histsh),
[VLMF](https://github.com/issinoho/vms-vlmf),
[VTREE](https://github.com/issinoho/vms-vtree),
[VUPDATE](https://github.com/issinoho/vms-vupdate),
[VTOP](https://github.com/issinoho/vms-vtop),
[VFTP](https://github.com/issinoho/vms-vftp),
[rsync](https://github.com/issinoho/vms-rsync),
the [beszel agent](https://github.com/issinoho/vms-beszel),
[Apache Maven](https://github.com/issinoho/vms-maven),
[Apache Ant](https://github.com/issinoho/vms-ant),
[vmsotel](https://github.com/issinoho/vmsotel),
[vmsnotify](https://github.com/issinoho/vmsnotify),
[vms-hass](https://github.com/issinoho/vms-hass)
and [fastfetch](https://github.com/issinoho/vms-fastfetch) for OpenVMS.

This repository holds **only our changes**. Upstream source is never stored here: every
build starts from the signed release tarball, applies our patches, adds our VMS-only
files, and generates the configuration for VSI C.

## Status

| | IA64 (OpenVMS V8.4-2L3, VSI C 7.4) | x86-64 (OpenVMS E9.2-4, VSI C 7.7) |
|---|---|---|
| Builds with MMS | yes | yes |
| DCL smoke test | 20/20 | 20/20 |
| Regex tables (BRE, ERE, Spencer) | 330/330 | 330/330 |
| Upstream test suite (128 tests) | not runnable (GNV too old) | 96 pass, 0 unexpected failures |
| `grep -P` (PCRE2 10.49, [vms-pcre2](https://github.com/issinoho/vms-pcre2)) | yes | yes |
| PCSI kit ([v3.12-vms3](https://github.com/issinoho/vms-grep/releases/tag/v3.12-vms3)) | `ISSINOHO-I64VMS-GREP-V0312-3-1.PCSI` | `ISSINOHO-X86VMS-GREP-V0312-3-1.PCSI` |

**Alpha (v3.12-vms4, a dedicated Alpha release; IA64 and x86-64 stay on vms3):** built on OpenVMS
Alpha V8.4-2L2 with VSI C V7.4-002 and PCRE2 10.49 from vms-pcre2 (no compiler warnings, only
informational messages, as on x86-64); DCL smoke test 20/20 (including `grep -P`); regex tables
330/330 (no Perl there: a DCL runner does the same work); kit
`ISSINOHO-AXPVMS-GREP-V0312-4-1.PCSI`. A full configure run on the Alpha gave the IA64
answers (see `vms-manual.site`). The upstream suite needs GNV, which the Alpha node
does not have.

See [docs/TESTING.md](docs/TESTING.md) for the details of every skipped, excluded and
expected-to-fail test.

## Installing the kit

Download the kits from the
[latest release](https://github.com/issinoho/vms-grep/releases/latest); the current
release is [v3.12-vms3](https://github.com/issinoho/vms-grep/releases/tag/v3.12-vms3) for
IA64 and x86-64, and [v3.12-vms4](https://github.com/issinoho/vms-grep/releases/tag/v3.12-vms4)
for Alpha (`ISSINOHO-AXPVMS-GREP-V0312-4-1.PCSI`).
Check them against the release's `SHA256SUMS`. The kits are PCSI files, named
`ISSINOHO-<base>-GREP-V0312-3-1.PCSI` (grep 3.12, VMS patch level 3). `<base>` is `I64VMS`
or `X86VMS`. A kit downloaded through a non-VMS system arrives without its record format,
so restore that first, then install it:

```
$ SET FILE/ATTRIBUTE=(RFM:FIX,LRL:8192,MRS:8192,RAT:NONE) ISSINOHO-*-GREP-V0312-3-1.PCSI
$ PRODUCT INSTALL GREP /PRODUCER=ISSINOHO /SOURCE=dev:[dir]
```

The kits have been tested by installing, verifying and removing them on both architectures.
`GREP.EXE` is self-contained: PCRE2 is linked in, so nothing else needs installing for
`grep -P`. The kits are not signed, so PCSI notes that it cannot validate a signature. It installs
`[GREP.BIN]GREP.EXE`, the documentation in `[GREP.DOC]` (`README.VMS`, a plain-text
manual `GREP.TXT`, `GREP.1`, `NEWS`, `COPYING`) and two procedures:

- `SYS$STARTUP:GREP$STARTUP.COM` defines `GREP$ROOT`. It runs once at installation and
  prints the post-installation tasks. To run it at every boot, add
  `$ @SYS$STARTUP:GREP$STARTUP.COM` to `SYS$MANAGER:SYSTARTUP_VMS.COM`.
- `[GREP]GREP$SETUP.COM` defines `grep`, `egrep` and `fgrep` for a user (add it to
  `LOGIN.COM`): `$ @GREP$ROOT:[000000]GREP$SETUP.COM`.

Removing the product (`PRODUCT REMOVE GREP`) deassigns `GREP$ROOT`.

## Using grep on OpenVMS

These notes are for people running the resulting `GREP.EXE`:

- **Defining the command:** define it as a foreign command, `$ grep :== $dev:[dir]GREP.EXE`,
  or put the directory in `DCL$PATH`.
- **Case of options and patterns:** under the default `PARSE_STYLE=TRADITIONAL`, DCL
  upper-cases the command line and the C runtime then lower-cases it, so `grep -E Foo`
  arrives as `grep -e foo`. Use `$ SET PROCESS/PARSE_STYLE=EXTENDED` (grep then preserves
  case), or quote the arguments: `grep "-E" "Foo"`.
- **Exit status:** grep returns POSIX exit codes (0 = match, 1 = no match, 2 = error),
  encoded in `$STATUS` as C-facility values. In DCL, `($STATUS .AND. %X7F8) / 8` gives the
  code.
- **`grep -P`:** Perl-compatible regular expressions use PCRE2 10.49 (8-bit, Unicode, no
  JIT). Quote the option and the pattern under traditional parsing, for example
  `grep "-P" "\d+" file.txt`. `grep --version` names the PCRE2 version.
- **Capturing grep's output:** reading grep's output from another program (Perl backticks,
  pipes) works as on Unix; patch 0010 fixed a case where it came back empty.
- **File names:** these are reported in Unix form (`dir/file.txt`). `-r` recurses through
  directories.
- **Locales:** set a locale with a logical name or an environment variable, for example
  `$ DEFINE LC_ALL "UTF8-20"`, or `LC_ALL=ja_JP.UTF-8` under GNV bash. VMS has no
  `en_US.UTF-8`; use the generic `UTF8-xx` locales. IA64 ships only `UTF8-20`
  (at most 3-byte characters).
- **Overriding the C runtime switches:** grep sets several of these at start-up (Unix file
  names, case preservation, …; see `overlay/vms/vms_crtl_init.c`). Defining the
  corresponding `DECC$` logical name yourself overrides grep's choice.

## Repository layout

```
upstream.conf          upstream version, tarball URL, SHA-256, signing key
patches/               unified diffs against the upstream tree, applied in order (series)
overlay/               new files only, copied into the tree (never replaces upstream files)
  vms/                 DESCRIP.MMS, BUILD.COM, VMS C sources, test procedures
  vms/config/          configure answers for VSI C (generated + hand-settled), compiler flags
tools/                 host-side scripts: fetch, prepare, push, configure, build, test
snapshot/              resolved config.h, source lists, every configure answer (reviewed)
probes/                raw logs of the VMS function/header probes
docs/                  plan, VMS environment findings, testing
cache/ staging/ out/   generated locally, not committed
```

## Patches

| Patch | Purpose |
|---|---|
| 0001 | `assert.h`: redefine `assert` on each inclusion. The CRTL header is include-guarded. |
| 0002 | `getprogname`: VMS implementation using `JPI$_IMAGNAME`. |
| 0003 | `open`: the CRTL cannot `open()` a directory (ENOENT); use gnulib's dummy-descriptor fallback. Makes `-r` work. |
| 0004 | tests: no `tr()` shell function on VMS (GNV bash mangles function arguments in pipelines). |
| 0005 | tests: finite producers instead of `yes \| head` (no SIGPIPE on VMS pipes). |
| 0006 | grep: also take `LC_ALL`/`LC_*`/`LANG` from environment variables (the CRTL reads only logical names). |
| 0007 | `mbrtowc`: correct the CRTL's UTF-8 decoding (accepts surrogates, rejects U+10FFFF). |
| 0008 | tests: a whole-second `timeout` capability check on VMS. |
| 0009 | grep: write output with `putc` on VMS. For record-oriented stdout (terminal, log file, mailbox) the CRTL turns each `fwrite` item into a record, so lines came out one character per line. |
| 0010 | grep: on VMS, check the device name before treating stdout as `/dev/null`. When Perl or another program captured grep's output, the mailbox looked like `/dev/null` to `fstat`, and grep printed nothing. |

Patches 0004, 0005 and 0008 change only the test suite.

## How to build

The build has two halves. A **Linux host** prepares a ready-to-compile source tree from
the GNU release, and an **OpenVMS system** compiles it with VSI C and MMS. The scripts in
`tools/` can drive the VMS side over ssh. The prepared tree is self-contained, though, so
you can also copy it to VMS any way you like and build there by hand.

### What you need

- **Linux host:** git, bash, python3, gcc and make (for the host-side `configure` run),
  curl and gpg. ssh/sftp too, if you want the automated route.
- **OpenVMS IA64, x86-64 or Alpha:** VSI C and MMS. OpenSSH for the automated route. VSI Perl for
  the regex tests, and GNV (bash 4.4 and coreutils, x86-64) for the full upstream suite.
  The build has been tested on IA64 V8.4-2L3 with VSI C 7.4, on x86-64 E9.2-4 with
  VSI C 7.7, and on Alpha V8.4-2L2 with VSI C V7.4-002 (no Perl there: the regex tables
  run from DCL).

### 0. Build PCRE2 first

`grep -P` uses PCRE2, linked statically into `GREP.EXE`. Build
[vms-pcre2](https://github.com/issinoho/vms-pcre2) first; its README explains how.
On each VMS system this produces an install tree such as
`[.PCRE2-10_49.INSTALL_IA64]`. The grep build finds it through the rooted logical name
`PCRE2$ROOT`:
- **Using the PCRE2 kit:** if the [PCRE2 PCSI kit](https://github.com/issinoho/vms-pcre2/releases/latest)
  is installed, `PCRE2$ROOT` is already defined system-wide, and a hand build can use it as is.
- **Building by hand:** define it yourself, e.g.
  `$ DEFINE/TRANSLATION=CONCEALED PCRE2$ROOT dev:[dir.PCRE2-10_49.INSTALL_IA64.]`.
- **Building over ssh:** `tools/build.sh` defines it for the tree named by `PCRE2_TREE` in
  `upstream.conf`, in the same work directory.

### 1. Prepare the source tree (Linux)

```sh
git clone https://github.com/issinoho/vms-grep.git
cd vms-grep
tools/prepare.sh
```

This downloads the grep release named in `upstream.conf`, and checks its SHA-256 and GPG
signature against the GNU keyring. It then applies `patches/`, adds `overlay/`, generates
`config.h`, the gnulib headers and the MMS source list, and leaves the result in
`staging/grep-3.12/`.

### 2a. Build on VMS by hand

Copy these parts of `staging/grep-3.12/` to a directory on the VMS system, keeping the
directory structure: `config.h`, `lib/`, `src/` and `vms/` (`tests/` too, for the test
suites). Any method works: sftp, a ZIP made on the host, or NFS. Then, on VMS, with
`PCRE2$ROOT` defined (step 0):

```
$ SET DEFAULT dev:[dir.GREP-3_12]
$ @[.VMS]BUILD                    ! -> [.BIN_IA64]GREP.EXE or [.BIN_X86_64]GREP.EXE
$ @[.VMS]TEST_SMOKE               ! quick functional test (20 checks, incl. -P)
$ @[.VMS]REGEX_TESTS              ! regex tables, if VSI Perl is installed
$ @[.VMS.KIT]MAKE_KIT             ! PCSI kit -> [.KIT_<arch>]
```

`@[.VMS]BUILD ALL KEEP_GOING` carries on past compile errors so that one run reports them
all. `@[.VMS]BUILD CLEAN` removes the objects; do that after changing compiler flags,
because MMS doesn't track them.

### 2b. Build on VMS from the host over ssh

One-time setup:

1. Create an ssh key with no passphrase, e.g. `~/.ssh/vms_ed25519` (or point `VMS_SSH_KEY`
   at another key). Install its public key in `SYS$LOGIN:[.SSH]AUTHORIZED_KEYS.` on each
   node. The login directory must not be group- or world-writable, or sshd ignores the key.
2. Copy `tools/nodes.conf.example` to `tools/nodes.conf` and fill in each node: host,
   port, user, VMS work directory and the matching sftp path. This file is git-ignored.
3. Create the work directory on each node, e.g.
   `$ CREATE/DIRECTORY DISK$USER:[USERNAME.VMS_GREP]`.
4. Check access: `tools/vms.sh ia64 dcl 'show time'`.

Then, from the host:

```sh
tools/build.sh ia64         # upload changed files, MMS build on the node
tools/test.sh ia64          # DCL smoke test
tools/gnvtest.sh x86        # full upstream test suite under GNV (about 90 minutes)
tools/kit.sh ia64           # build, then make the PCSI kit -> out/kits/
```

The names (`ia64`, `x86`) are the node names from `tools/nodes.conf`. `tools/push.sh`
uploads only files whose content changed, so rebuilds are incremental.

### 3. Install

See [Installing the kit](#installing-the-kit). To try the image without a kit, define a
foreign command: `$ grep :== $dev:[dir.GREP-3_12.BIN_IA64]GREP.EXE`.

## Tools

| Script | What it does |
|---|---|
| `tools/fetch.sh` | Downloads the tarball and verifies its SHA-256 and GPG signature (GNU keyring). |
| `tools/prepare.sh` | Builds `staging/<name>-<version>`: patches, overlay, offline `configure`, headers, MMS rules, snapshot. |
| `tools/push.sh <node>` | Uploads the prepared tree (changed files only). |
| `tools/build.sh <node> [target] [KEEP_GOING]` | Pushes, then runs `[.VMS]BUILD.COM`. |
| `tools/test.sh <node>` | Runs `[.VMS]TEST_SMOKE.COM`. |
| `tools/gnvtest.sh <node> [test...]` | Runs the upstream suite in batch and fetches results to `out/gnvtests-<node>/`. |
| `tools/kit.sh <node>` | Builds, then makes the PCSI kit on the node (`[.VMS.KIT]MAKE_KIT.COM`) and fetches it to `out/kits/`. |
| `tools/installcheck.sh <node>` | Installs the kit on the node, verifies it, runs the smoke test on the installed image and removes it. Changes the system while it runs. |
| `tools/vms_configure.sh <node>` | Runs upstream `configure` with VSI C on the node as the compiler (once per release). |
| `tools/vms.sh <node> dcl\|run\|batch\|put\|get …` | Reliable remote execution and file transfer (see below). |

`tools/vms.sh` exists because output from `ssh host <command>` is unreliable on these
systems, and sessions sometimes never close. Every remote step writes a log and a
completion marker, which are fetched with sftp.

## How configuration works

GNU `configure` cannot run usefully on VMS, so it runs on the Linux host with VMS answers:

1. `tools/vms_configure.sh <node>` runs upstream `configure` in cross mode with
   `tools/vmscc` as the compiler. Every compile, link and preprocessor test is sent to
   `vms_ccserver.com` on the node and judged by VSI C; results are memoised by content
   hash. It takes 50–70 minutes, once per upstream release, and writes
   `overlay/vms/config/configure-<node>.cache` (committed). The IA64 and x86-64 answers are
   identical apart from the CPU name, and so are Alpha's (a full run on the Alpha took
   111 minutes), so one `config.h` serves all three.
2. `overlay/vms/config/vms-manual.site` holds hand-settled answers, each with a reason:
   run-time behaviour that cross mode cannot test, and CRTL quirks.
3. `overlay/vms/config/next-headers.site` (generated) maps gnulib's wrapper headers to
   CRTL text-library modules. VSI C has no `#include_next`, so gnulib's `lib/stdio.h` uses
   `#include STDIO`, which VSI C reads from `SYS$LIBRARY:DECC$RTLDEF.TLB`.
4. `tools/prepare.sh` replays these answers through the host `configure` offline. It
   generates `config.h`, the gnulib headers and `vms/sources.mms`, and records the result
   in `snapshot/`. Review `git diff -- snapshot` whenever it changes.

## Moving to a new upstream release

1. Update `upstream.conf` (version, URL, SHA-256).
2. Run `tools/prepare.sh`. Patch rejects are the first to-do list; refresh the affected patches.
3. Run `tools/vms_configure.sh ia64` (and `x86`) to refresh the answers, and compare the two
   cache files.
4. Run `tools/prepare.sh` again, then review `git diff -- snapshot`.
5. Build and test on both nodes (smoke test, regex tables, `tools/gnvtest.sh x86`), then fix
   anything new with a patch or an overlay file.

## Layout of a prepared tree on VMS

```
[.GREP-3_12]                config.h, lib/, src/, tests/, vms/
[.GREP-3_12.VMS]            BUILD.COM, DESCRIP.MMS, SOURCES.MMS, test procedures, VMS sources
[.GREP-3_12.OBJ_<arch>]     grep objects, GREPUTILS.OLB, link map
[.GREP-3_12.OBJ_<arch>.LIB] gnulib objects
[.GREP-3_12.BIN_<arch>]     GREP.EXE
[.GREP-3_12.KIT_<arch>]     the PCSI kit (MAKE_KIT.COM)
```

## Roadmap

1. ~~A port to OpenVMS **Alpha**, alongside IA64 and x86-64.~~ Done: see Status (Alpha kit, patch level 4).
2. VMS-specific behaviour: native record formats (VAR/VFC files), wildcard file
   specifications typed at DCL, and a review of the compiler's warnings.
3. Bring in vms-sed's fix for the C run-time library's UTF-8 decoding (sed patch 0012).
4. Offer the patches that are not VMS packaging to grep and gnulib.

The family of ports, all for IA64 and x86-64 (MariaDB, PHP, SQLite: x86-64 only), some also for Alpha and VAX as noted, each following its upstream releases:

| Port | Latest release | |
|---|---|---|
| **GNU grep** (this port) — [vms-grep](https://github.com/issinoho/vms-grep) | [v3.12-vms4](https://github.com/issinoho/vms-grep/releases/tag/v3.12-vms4) (Alpha), [v3.12-vms3](https://github.com/issinoho/vms-grep/releases/tag/v3.12-vms3) (x86-64, IA64) | with `grep -P` through PCRE2 |
| PCRE2 — [vms-pcre2](https://github.com/issinoho/vms-pcre2) | [v10.49-vms2](https://github.com/issinoho/vms-pcre2/releases/tag/v10.49-vms2) (Alpha), [v10.49-vms1](https://github.com/issinoho/vms-pcre2/releases/tag/v10.49-vms1) (x86-64, IA64) | the regular-expression library |
| GNU sed — [vms-sed](https://github.com/issinoho/vms-sed) | [v4.10-vms2](https://github.com/issinoho/vms-sed/releases/tag/v4.10-vms2) (Alpha), [v4.10-vms1](https://github.com/issinoho/vms-sed/releases/tag/v4.10-vms1) (x86-64, IA64) | the stream editor |
| GNU awk (gawk) — [vms-awk](https://github.com/issinoho/vms-awk) | [v5.4.2-vms1](https://github.com/issinoho/vms-awk/releases/tag/v5.4.2-vms1) | built with gawk's own VMS port |
| zlib — [vms-zlib](https://github.com/issinoho/vms-zlib) | [v1.4-vms1](https://github.com/issinoho/vms-zlib/releases/tag/v1.4-vms1) | the compression library; IA64, x86-64 and Alpha (VAX: [v1.3.2-vms1](https://github.com/issinoho/vms-zlib/releases/tag/v1.3.2-vms1)) |
| libxml2 — [vms-libxml2](https://github.com/issinoho/vms-libxml2) | [v2.15.4-vms1](https://github.com/issinoho/vms-libxml2/releases/tag/v2.15.4-vms1) | the XML library and xmllint, built with VSI clang (64-bit); it provides PHP's XML extensions |
| SQLite — [vms-sqlite](https://github.com/issinoho/vms-sqlite) | [v3.54.1-vms1](https://github.com/issinoho/vms-sqlite/releases/tag/v3.54.1-vms1) | the database engine and the sqlite3 shell, built with VSI clang (64-bit); one database shared safely by several processes and accounts; it provides PHP's sqlite3 and pdo_sqlite |
| GNU gzip — [vms-gzip](https://github.com/issinoho/vms-gzip) | [v1.15-vms3](https://github.com/issinoho/vms-gzip/releases/tag/v1.15-vms3) (security) | gzip, gunzip and zcat |
| GNU tar — [vms-tar](https://github.com/issinoho/vms-tar) | [v1.35-vms2](https://github.com/issinoho/vms-tar/releases/tag/v1.35-vms2) (security) | `-z`/`-j`/`-J`/`--zstd` through the compressor kits; VMS names as Unix members |
| GNU findutils — [vms-findutils](https://github.com/issinoho/vms-findutils) | [v4.11.0-vms3](https://github.com/issinoho/vms-findutils/releases/tag/v4.11.0-vms3) | find, xargs and locate; `-exec` and xargs run DCL commands; VMS names for a VMS starting point |
| GNU less — [vms-less](https://github.com/issinoho/vms-less) | [v710-vms1](https://github.com/issinoho/vms-less/releases/tag/v710-vms1) | the pager; keyboard and screen through the terminal driver; VT, DECterm and xterm |
| Vim — [vms-vim](https://github.com/issinoho/vms-vim) | [v9.2.1240-vms2](https://github.com/issinoho/vms-vim/releases/tag/v9.2.1240-vms2) | the editor, from upstream's signed releases; VMS fixes for record files, CTRL/C, `:!`, `vim -es` scripts; runtime installed with its real names |
| bzip2 — [vms-bzip2](https://github.com/issinoho/vms-bzip2) | [v1.0.8-vms2](https://github.com/issinoho/vms-bzip2/releases/tag/v1.0.8-vms2) (x86-64, Alpha), [v1.0.8-vms1](https://github.com/issinoho/vms-bzip2/releases/tag/v1.0.8-vms1) (IA64, VAX) | the bzip2 compressor and libbz2; x86-64, IA64, Alpha and VAX |
| XZ Utils — [vms-xz](https://github.com/issinoho/vms-xz) | [v5.8.4-vms2](https://github.com/issinoho/vms-xz/releases/tag/v5.8.4-vms2) (Alpha), [v5.8.4-vms1](https://github.com/issinoho/vms-xz/releases/tag/v5.8.4-vms1) (x86-64, IA64) | xz and liblzma |
| Zstandard — [vms-zstd](https://github.com/issinoho/vms-zstd) | [v1.6.0-vms2](https://github.com/issinoho/vms-zstd/releases/tag/v1.6.0-vms2) (x86-64, Alpha), [v1.5.7-vms1](https://github.com/issinoho/vms-zstd/releases/tag/v1.5.7-vms1) (IA64) | zstd and libzstd |
| libssh2 — [vms-libssh2](https://github.com/issinoho/vms-libssh2) | [v1.11.1-vms1](https://github.com/issinoho/vms-libssh2/releases/tag/v1.11.1-vms1) | the SSH2 client library (SFTP, SCP), linked statically; built against VSI's OpenSSL 3 kit; it provides VFTP's SFTP and SCP |
| curl — [vms-curl](https://github.com/issinoho/vms-curl) | [v8.23.0-vms3](https://github.com/issinoho/vms-curl/releases/tag/v8.23.0-vms3) (x86-64, Alpha), [v8.23.0-vms2](https://github.com/issinoho/vms-curl/releases/tag/v8.23.0-vms2) (security), [v8.22.0-vms2](https://github.com/issinoho/vms-curl/releases/tag/v8.22.0-vms2) (IA64, no fix yet) | alongside VSI's curl kit, following curl's own releases |
| GNU Wget — [vms-wget](https://github.com/issinoho/vms-wget) | [v1.25.0-vms5](https://github.com/issinoho/vms-wget/releases/tag/v1.25.0-vms5) (x86-64, Alpha, security), [v1.25.0-vms2](https://github.com/issinoho/vms-wget/releases/tag/v1.25.0-vms2) (IA64, no fix yet) | the web retriever |
| GNU m4 — [vms-m4](https://github.com/issinoho/vms-m4) | [v1.4.21-vms3](https://github.com/issinoho/vms-m4/releases/tag/v1.4.21-vms3) (x86-64, Alpha), [v1.4.21-vms1](https://github.com/issinoho/vms-m4/releases/tag/v1.4.21-vms1) (IA64) | the macro processor |
| GNU Bison — [vms-bison](https://github.com/issinoho/vms-bison) | [v3.8.2-vms3](https://github.com/issinoho/vms-bison/releases/tag/v3.8.2-vms3) (x86-64), [v3.8.2-vms2](https://github.com/issinoho/vms-bison/releases/tag/v3.8.2-vms2) (IA64) | the parser generator; runs GNU m4 |
| flex — [vms-flex](https://github.com/issinoho/vms-flex) | [v2.6.4-vms2](https://github.com/issinoho/vms-flex/releases/tag/v2.6.4-vms2) (x86-64), [v2.6.4-vms1](https://github.com/issinoho/vms-flex/releases/tag/v2.6.4-vms1) (IA64) | the scanner generator; runs GNU m4 |
| GNU make — [vms-make](https://github.com/issinoho/vms-make) | [v4.4.1-vms2](https://github.com/issinoho/vms-make/releases/tag/v4.4.1-vms2) (Alpha), [v4.4.1-vms1](https://github.com/issinoho/vms-make/releases/tag/v4.4.1-vms1) (x86-64, IA64) | built with make's own VMS port |
| GNU diffutils — [vms-diffutils](https://github.com/issinoho/vms-diffutils) | [v3.12-vms2](https://github.com/issinoho/vms-diffutils/releases/tag/v3.12-vms2) (Alpha), [v3.12-vms1](https://github.com/issinoho/vms-diffutils/releases/tag/v3.12-vms1) (x86-64, IA64) | cmp, diff, diff3, sdiff |
| GNU patch — [vms-patch](https://github.com/issinoho/vms-patch) | [v2.8.1-vms1](https://github.com/issinoho/vms-patch/releases/tag/v2.8.1-vms1) (x86-64, Alpha), [v2.8-vms1](https://github.com/issinoho/vms-patch/releases/tag/v2.8-vms1) (IA64) | applies diffs; 2.8.1-vms1 is a security release (IA64 has no fix yet) |
| fastfetch — [vms-fastfetch](https://github.com/issinoho/vms-fastfetch) | [v0.2.2](https://github.com/issinoho/vms-fastfetch/releases/tag/v0.2.2) (x86-64), [v0.2.1](https://github.com/issinoho/vms-fastfetch/releases/tag/v0.2.1) (IA64) | the system banner; a C99 rewrite, not a port |
| HISTSH — [vms-histsh](https://github.com/issinoho/vms-histsh) | [v0.2.1](https://github.com/issinoho/vms-histsh/releases/tag/v0.2.1) | DCL command history across sessions: up-arrow reaches earlier sessions from one shared history file; Ctrl/R search; switched on per user by a rights identifier; written for OpenVMS, not a port; x86-64 and IA64, early test |
| VTREE — [vms-vtree](https://github.com/issinoho/vms-vtree) | [v0.1.1](https://github.com/issinoho/vms-vtree/releases/tag/v0.1.1) | full-screen file manager inspired by XTree Gold, in DEC style: tree and file window, tagging, view, copy, move, rename, delete, purge, prune, graft, protection, owner and ACLs; protection always applies, deletes previewed and asked; written for OpenVMS, not a port; x86-64 and IA64, early test |
| VUPDATE — [vms-vupdate](https://github.com/issinoho/vms-vupdate) | [v0.4.3](https://github.com/issinoho/vms-vupdate/releases/tag/v0.4.3) | updates VSI products, OpenVMS patches and security fixes from the VSI Service Platform, like winget: check, show, upgrade with prerequisites (from the portal and the kits' release notes), MD5-checked downloads, signed-kit installs, a dry run that prints the PCSI commands, per-node exclusions and holds, a change log, licence reports (licences ending soon, portal licence bundles, handed to VLMF), and with /ISSINOHO this family's ports from their GitHub releases (SHA-256-checked), a nightly check; needs a VSI portal account; written for OpenVMS, not a port; x86-64 and Alpha, early test |
| VTOP — [vms-vtop](https://github.com/issinoho/vms-vtop) | [v0.1.1](https://github.com/issinoho/vms-vtop/releases/tag/v0.1.1) | full-screen system monitor inspired by btop: CPU by mode and per CPU, memory, disks, network graphs; processes sorted, filtered, as a tree, with suspend, resume, delete and priority (each asked first); cluster, shadow sets and queues; enables no privilege; written for OpenVMS, not a port; x86-64, IA64 and Alpha, early test |
| VFTP — [vms-vftp](https://github.com/issinoho/vms-vftp) | [v0.1.2](https://github.com/issinoho/vms-vftp/releases/tag/v0.1.2) (x86-64, security), [v0.1.1](https://github.com/issinoho/vms-vftp/releases/tag/v0.1.1) (IA64, no fix yet) | full-screen FTP, SFTP and SCP client in DEC style: local and remote panes, Get and Put of files and directories, text or binary, saved sites, permissions, resume; downloads are new versions, replacing or deleting on a server asks first, passwords never stored; written for OpenVMS, not a port; x86-64 and IA64, early test |
| rsync — [vms-rsync](https://github.com/issinoho/vms-rsync) | [v20260730-vms1](https://github.com/issinoho/vms-rsync/releases/tag/v20260730-vms1) | rsync from openrsync: keeps a VMS tree and another system's in step over ssh or rsync://, and VMS to VMS; text files as LF lines and records again, updates as new versions with --keep-versions, VMS specifications as arguments; a client for now; x86-64 and IA64, early test |
| VLMF — [vms-vlmf](https://github.com/issinoho/vms-vlmf) | [v0.1.2](https://github.com/issinoho/vms-vlmf/releases/tag/v0.1.2) | full-screen license manager: view, register (typed or from a PAK file), modify, remove, disable, enable and load licenses; shows the LICENSE commands and asks before every change, backs up the database first; written for OpenVMS, not a port; x86-64 and IA64, early test |
| MariaDB — [vms-mariadb](https://github.com/issinoho/vms-mariadb) | [v11.4.14-vms1](https://github.com/issinoho/vms-mariadb/releases/tag/v11.4.14-vms1) | server and clients; x86-64 only, preview |
| lighttpd — [vms-lighttpd](https://github.com/issinoho/vms-lighttpd) | [v1.4.85-vms7](https://github.com/issinoho/vms-lighttpd/releases/tag/v1.4.85-vms7) (x86-64, Alpha, security), [v1.4.85-vms3](https://github.com/issinoho/vms-lighttpd/releases/tag/v1.4.85-vms3) (IA64, phpBB: edit the rules by hand) | web server: HTTPS, HTTP/2, PHP over FastCGI (no PHP on Alpha) |
| PHP — [vms-php](https://github.com/issinoho/vms-php) | [v8.5.13-vms1](https://github.com/issinoho/vms-php/releases/tag/v8.5.13-vms1) | PHP 8.5: CLI and FastCGI, opcache, mysqli, SQLite and PDO (sqlite3, pdo_sqlite, pdo_mysql), openssl, Argon2; built with VSI clang (64-bit); x86-64 only; 8.5.13 is a security release (17 advisories, 11 in parts this kit builds) |
| Steward — [vms-steward](https://github.com/issinoho/vms-steward) | [v0.16.1](https://github.com/issinoho/vms-steward/releases/tag/v0.16.1) (Alpha), [v0.16.0](https://github.com/issinoho/vms-steward/releases/tag/v0.16.0) (x86-64, IA64) | system management in a browser: a live dashboard; users (create, copy, modify, delete) and rights identifiers; access history (who signed in, when, from where, how); logical names; processes; batch and print queues; system parameters, licences (read-only); installed products (install and remove through PCSI); monitoring; the error log; written for OpenVMS, not a port; x86-64, IA64 and Alpha, early test |
| beszel agent — [vms-beszel](https://github.com/issinoho/vms-beszel) | [v0.21.1-vms2](https://github.com/issinoho/vms-beszel/releases/tag/v0.21.1-vms2) (Alpha), [v0.21.1-vms1](https://github.com/issinoho/vms-beszel/releases/tag/v0.21.1-vms1) (x86-64, IA64) | reports the system to a beszel 0.21 monitoring hub, unprivileged; a C99 re-implementation of the agent protocol, not a port; x86-64, IA64 and Alpha |
| Apache Maven — [vms-maven](https://github.com/issinoho/vms-maven) | [v3.9.16-vms1](https://github.com/issinoho/vms-maven/releases/tag/v3.9.16-vms1) (x86-64) | the Java build tool on VSI OpenJDK 8; an MVN image that keeps the case of goals and options; patched for VMS file behaviour; forked tests, javadoc and antrun work; IA64 to follow |
| Apache Ant — [vms-ant](https://github.com/issinoho/vms-ant) | [v1.10.18-vms1](https://github.com/issinoho/vms-ant/releases/tag/v1.10.18-vms1) (x86-64) | the Java build tool on VSI OpenJDK 8; an ANT image that keeps the case of targets and options; forked java, javac, JUnit and javadoc work; DCL commands from `<exec>`; installs beside VSI's ANT; IA64 to follow |
| vmsotel — [vmsotel](https://github.com/issinoho/vmsotel) | [v0.1.2](https://github.com/issinoho/vmsotel/releases/tag/v0.1.2) | OpenTelemetry agent: system metrics, chosen processes, and the operator log and audit journal as logs, to any OpenTelemetry collector over OTLP/HTTP and TLS; runs as its own account with only the privileges it needs; written for OpenVMS, not a port; x86-64, IA64, Alpha and VAX |
| vmsnotify — [vmsnotify](https://github.com/issinoho/vmsnotify) | [v0.1.0](https://github.com/issinoho/vmsnotify/releases/tag/v0.1.0) | the operator log and audit journal to Gotify, Apprise API, ntfy or a webhook you run yourself: break-ins, login failures, UAF and auditing changes, OPCOM errors and operator messages, repeats summarised; runs as its own account with NETMBX, TMPMBX and READALL; written for OpenVMS, not a port; x86-64, IA64 and Alpha |
| vms-hass — [vms-hass](https://github.com/issinoho/vms-hass) | [v0.1.5](https://github.com/issinoho/vms-hass/releases/tag/v0.1.5) (x86-64, Alpha, VAX), [v0.1.2](https://github.com/issinoho/vms-hass/releases/tag/v0.1.2) (IA64) | the system in Home Assistant over MQTT: CPU, memory, disks, network, queues, shadow sets and cluster as a discovered device, with problem sensors for alerts and automations; read-only, its own unprivileged account; written for OpenVMS, not a port; x86-64, IA64, Alpha and VAX, early test |
| DCL tools — [vms-dcl-tools](https://github.com/issinoho/vms-dcl-tools) | no kit: plain DCL | command procedures in DEC-style boxes: BOOTMAP (how the system boots and starts up, in plain language), SYSINFO, REPORT, TOOLCHAIN, SPACE, DEV, UPTIME, live DEVMON and QUEMON, PSCAN, DELTREE, SSHLOGS and LOGROTATE housekeeping, printing |

## Further reading

- [docs/PLAN.md](docs/PLAN.md): the overall plan and decisions.
- [docs/vms-environment.md](docs/vms-environment.md): toolchain, CRTL and GNV findings, and
  operational quirks of the nodes.
- [docs/TESTING.md](docs/TESTING.md): the test layers, results and every exception with
  its reason.

## Web site

[openvms.issinoho.com](https://openvms.issinoho.com) is the home page for all the vms-*
ports. Its source is in `site/` and `.github/workflows/pages.yml` publishes it to GitHub
Pages. The ports are listed in `site/projects.json`; add a new port there. Release details
come from each repository's recent GitHub releases: for each architecture, the kit from the
newest release that has one, so a release with only an Alpha kit leaves the x86-64 and IA64
kits of the release before it on the page. The workflow takes a snapshot
(`tools/site-releases.sh`) when it deploys, every six hours, and when a `release-published`
repository dispatch arrives. The page then checks the GitHub API itself, so a new release
appears without waiting for a redeploy.

## Upstream releases

`.github/workflows/upstream-watch.yml` runs `tools/upstream_watch.py` every Monday, and by hand
from the Actions tab, optionally as a dry run. For each port in `tools/upstream-watch.json` it
compares the version the port is built from with the newest stable release on
[release-monitoring.org](https://release-monitoring.org):

- **The port's version** is `UPSTREAM_VERSION` in its `upstream.conf`; for vms-fastfetch,
  `FF_UPSTREAM_VERSION`.
- **Upstream's version** is limited to one release series where a port follows one (`track`:
  MariaDB 11.4, lighttpd 1.4, PHP 8.5).
- **When upstream is newer,** an issue labelled `upstream` opens here, titled
  `[vms-x] name N released (we ship M)`, with a checklist: a port's (patches, signed tarball),
  vms-fastfetch's (`kind: interface`) or vms-beszel's (`kind: protocol`, the wire format and
  conformance tests). If upstream moves again, the issue is
  updated. Once the port ships that version, the issue closes itself.

The issues live in this repository because the workflow's own token can write only here. To add a
port, add its repository and release-monitoring.org project id to `tools/upstream-watch.json`.

## Artwork

`docs/images/banner.svg` and `docs/images/icon.svg` were made for this project in the style of
classic DECwindows and VT terminals. They incorporate the
[GNU head](https://www.gnu.org/graphics/heckert_gnu.html) by Aurelio A. Heckert, © 2003 Free
Software Foundation, Inc., used under the Creative Commons Attribution-ShareAlike 2.0 licence.
The two images are therefore also licensed under
[CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/).

OpenVMS is a trademark of VMS Software, Inc. This project is not affiliated with VMS
Software, Inc., with the Free Software Foundation or with the GNU Project.

## Licence

GNU grep and gnulib are licensed under the GNU General Public License, version 3 or later.
The patches and the VMS build files in this repository are distributed under the same
terms; see `COPYING`.
