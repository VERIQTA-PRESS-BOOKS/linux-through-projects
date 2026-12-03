# Check that a download arrived intact

A SHA-256 checksum is a fingerprint of a file’s contents. Comparing it with the value in [SHA256SUMS](SHA256SUMS) is an optional way to check whether your downloaded copy matches the repository file. You can start a project directly from its README.

## If you downloaded the whole repository

Open a terminal in the extracted repository folder, where you can see `README.md` and `validation/`. Use the checksum list from that same download.

On Ubuntu:

```bash
sha256sum --check validation/SHA256SUMS
```

On macOS:

```bash
shasum -a 256 --check validation/SHA256SUMS
```

Each listed file should report `OK`.

## If you downloaded one file

Run `sha256sum filename` on Ubuntu or `shasum -a 256 filename` on macOS, replacing `filename` with your downloaded file’s name. Find that file’s repository path in [SHA256SUMS](SHA256SUMS) and compare the first value on each line. If they differ, download the file again from the same repository revision before using it. Use the chapter’s own verification steps to check the behavior of your lab.
