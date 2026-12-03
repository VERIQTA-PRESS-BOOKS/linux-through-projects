# Prepare your lab and find your files

1. Complete Chapters 1 and 2. Identify the guest, account and terminal each step uses. Select the operating system and topology required by the project.
2. Find the chapter in the [project index](project-index.md). Open the linked project README for its available files. A title without a project link currently has no downloads listed.
3. Open the file and select **Raw** or GitHub’s download control for a single file. To get all the available files, use **Code → Download ZIP**, or clone the repository with Git if you have access.

   ```bash
   git clone https://github.com/VERIQTA-PRESS-BOOKS/linux-through-projects.git
   cd linux-through-projects
   git rev-parse HEAD
   ```

4. Confirm guest access, network isolation and a recovery point before changing networking, authentication, firewalls or disks. Verify the [file checksums](../validation/README.md) if you downloaded the complete repository.
5. Copy the file to the lab host and path shown in the project README. Review it first. Use the chapter to determine when to run it, which permissions it needs, and what result to expect. For example, Project 03 uses the Phase 8 starter and Phase 9 replacement at the same lab path.
6. Record expected and observed results. Use your own [portfolio repository](portfolio.md) for sanitized evidence. Keep credentials, private keys and unredacted evidence out of Git.
7. Follow the chapter’s verification, recovery and cleanup steps inside the lab.
