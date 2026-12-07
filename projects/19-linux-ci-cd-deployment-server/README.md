# Project 19 · Linux CI/CD Deployment Server

## 1. Prepare your lab

Use these files with Chapter 21. Prepare the CI and application guests and verify SSH host identity before configuring Jenkins. Follow the book for the deployment account, target-side wrappers, site, service and permitted deployment command.

You’ll test a small application, package it as a versioned artifact, and use Jenkins to deploy it to `app01`. Work through the local test and build steps in Chapter 21 before running the pipeline. That gives you a way to tell whether a failure comes from the application, packaging, or deployment.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| Create the Application | [application/app.py](application/app.py) | CI project workspace |
| Create Automated Tests | [application/test_app.py](application/test_app.py) | CI project workspace |
| Create Test Script | [scripts/test.sh](scripts/test.sh) | CI project workspace |
| Phase 3: Build the Artifact Process | [scripts/build.sh](scripts/build.sh) | CI project workspace |
| Phase 15: Create the Jenkins Pipeline | [Jenkinsfile](Jenkinsfile) | CI project workspace |
| Create Version File | [application/VERSION](application/VERSION) | CI project workspace |

### Prepare the files for your current step

1. Open your CI project workspace and keep the directory structure shown in the table. For example, save the test script as `scripts/test.sh` inside that workspace. Keep `~/project09-baseline` as the separate location where Chapter 21 records the lab’s starting state.
2. To enter a listing by hand, open `nano scripts/test.sh` or `vi scripts/test.sh`, then paste the full script. In `nano`, press Ctrl+O, Enter, then Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. At the test and build steps, run `bash -n` followed by the corresponding script path, then apply the chapter’s execute permissions. Run `./scripts/test.sh` first and confirm it passes before running `./scripts/build.sh` at the artifact step. Check the artifact against the version set in `application/VERSION`.
4. When you reach the Jenkins phase, save `Jenkinsfile` at the root of your CI project repository. Replace `APP01_IP` with the verified IP address of your lab’s `app01` as the chapter directs. Follow the book to set up Jenkins credentials and the deployment account. Keep the private key out of your Git repository.

## 3. Verify your result

Check the pipeline result in Jenkins, then use the chapter’s client check to confirm that the deployed application responds with the expected version. After rollback, verify that the client sees the previous working release. Repeat the client check after the chapter’s reboot exercise before completing cleanup.
