# Organize your project repository

Use your own GitHub repository to show what you built and how you verified it. Keep the lab workspace and private evidence on your machine. Put only the material you have reviewed and intend to share in your GitHub repository. You can complete the book’s labs without making a public portfolio.

## Start with this layout

~~~text
linux-user-access-management/
├── README.md
├── .gitignore
├── docs/
│   ├── access-model.md
│   ├── security.md
│   ├── troubleshooting.md
│   └── cleanup.md
├── scripts/         # Optional files you are permitted to share
├── tests/           # Optional tests you are permitted to share
└── screenshots/     # Optional sanitized images
~~~

1. **README.md** — Name the book, chapter, and project. Summarize what you built, the lab environment, and one result. Link to your notes and credit the [official companion](../README.md) for any files you used.
2. **docs/access-model.md** — Describe the host, accounts, groups, and directory access. Add a diagram of your own lab if it helps. Record one operation that succeeded and one that was denied.
3. **docs/security.md** — Explain the SSH and delegated administration decisions you applied and how you checked them.
4. **docs/troubleshooting.md** — Record a symptom, what you checked, what you changed, and the result after rerunning the check.
5. **docs/cleanup.md** — List the lab resources you removed or restored, and record how you checked the final state.
6. **scripts/, tests/, screenshots/** — Add your own files or files you have permission to share. Include sanitized screenshots only where they demonstrate a result. If you used a companion file, you can link to it from your README.

## Prepare the files for GitHub

1. Create your own repository in GitHub and choose **Private** while you prepare it. Give it a descriptive name, such as **linux-user-access-management**.
2. In the repository, choose **Add file → Create new file**. To create a folder and file together, type a path such as **docs/access-model.md** as the filename. Write your own notes and commit the file. Repeat for the files you need. GitHub displays a folder once it contains a committed file. If you prefer to work from your terminal, use Chapter 2’s Git workflow.
3. Add a **.gitignore** before staging local work. For the Project 01 workspace, exclude **evidence/**, where the chapter saves private audit output. Keep credentials and private keys outside the repository. Review every staged file as described in Chapter 2, since an ignore rule does not remove files already tracked.
4. Open your GitHub README and follow its links. Check that another reader can identify what you built and see the sanitized evidence you chose to share. If you decide to make it public, review filenames, text, commit history, and screenshots for private details first.

For other projects, keep the README, then adapt the folders to the chapter. A network project may need a topology and address plan. A recovery project may need a restore record. Include files that help explain your own work.
