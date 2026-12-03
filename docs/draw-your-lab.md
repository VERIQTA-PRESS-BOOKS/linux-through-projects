# Draw and document the lab you build

Use the opening diagram in your chapter to plan the build. Create your own diagram from the hosts, services, and connections you actually configured. Keep it with your project notes so someone else can understand and reproduce your work.

1. Find the chapter’s host inventory, setup steps, and verification steps. List the host roles and the services each host runs. Use the host labels from your own lab.
2. Draw a box for each host. Put the services inside their host’s box. Draw a boundary around each private network. If two services run on one host, put them inside the same box.
3. Start with the main request or data path. Label each arrow with its direction, purpose, and protocol or port. Add management, monitoring, backup, or recovery paths where the project uses them. For a host-only project, draw how accounts, files, processes, or services depend on one another.
4. Check the drawing against your running system. Use the chapter’s verification steps to confirm an arrow or dependency. Mark planned changes separately from what you built.
5. Save the diagram in your own repository, for example as `docs/architecture.md` with a Mermaid diagram or as `docs/architecture.svg`. Link to it from your project README. Use lab names and sanitized details when sharing it publicly.

## Worked example · Production-Style Linux Web Server

This diagram shows two checks from Project 05, Chapter 7. Use it as a starting point and label your own hosts and network.

```mermaid
flowchart LR
    subgraph lab["Private lab network"]
        client["Lab client"]
        subgraph server["Ubuntu web server"]
            firewall["UFW"]
            nginx["Nginx"]
            ssh["SSH service"]
        end
        client -->|"Page request · TCP 80"| firewall
        client -->|"Administration · TCP 22"| firewall
        firewall -->|"Permitted HTTP"| nginx
        firewall -->|"Permitted SSH"| ssh
    end
```

Check HTTP from the client and record the response. For the firewall exercise, check the expected HTTP denial and confirm that authorized SSH remains available. After restoring the rule, check HTTP again. Your notes should show what you observed and which part of the diagram that observation verifies.

For larger labs, use the [architecture design template](../documentation-templates/H-03-architecture-design-document.md) to record dependencies, design decisions, and known limits.
