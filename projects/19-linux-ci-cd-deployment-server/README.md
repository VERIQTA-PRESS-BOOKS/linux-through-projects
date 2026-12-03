# Project 19 · Linux CI/CD Deployment Server

First edition, Chapter 21. Prepare the CI and application guests and verify SSH host identity before configuring Jenkins. Follow the book for the deployment account, target-side wrappers, site, service and permitted deployment command.

| Book step | Download | Destination |
| --- | --- | --- |
| Create the Application | [application/app.py](application/app.py) | CI project workspace |
| Create Automated Tests | [application/test_app.py](application/test_app.py) | CI project workspace |
| Create Test Script | [scripts/test.sh](scripts/test.sh) | CI project workspace |
| Phase 3: Build the Artifact Process | [scripts/build.sh](scripts/build.sh) | CI project workspace |
| Phase 15: Create the Jenkins Pipeline | [Jenkinsfile](Jenkinsfile) | CI project workspace |
| Create Version File | [application/VERSION](application/VERSION) | CI project workspace |

Keep the paths together in your own CI project repository. Replace APP01_IP with the verified lab address as directed by the chapter. Store the deployment key in Jenkins credentials. The repository contains no private key. Keep the exact chapter name `~/project09-baseline` for the local baseline directory.

The earlier two-host run exercised source-controlled deployment, failed-health rollback and reboot recovery with a lab Git remote. Follow the book to prepare the target, perform the staged checks and confirm the expected response from the client.
