# Verify companion downloads

Run the checksum check from the repository root after cloning or extracting the complete repository. Use the checksum file from the same revision as the files you downloaded.

On Ubuntu or another system with GNU Coreutils:

```bash
sha256sum --check validation/SHA256SUMS
```

On macOS:

```bash
shasum -a 256 --check validation/SHA256SUMS
```

Each listed file should report `OK`. If a file is missing or differs, check the repository revision and download it again before using it. The checksum confirms the file contents. The project README explains the scope of the corresponding runtime evidence.

Follow the book for host setup, execution, expected results, failure recovery and cleanup.
