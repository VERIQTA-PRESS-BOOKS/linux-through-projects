# Record system health

Use this block in Chapter 4, Section 4.5, Step 3. On your Ubuntu lab VM, work as your named administrator from `~/linux-server-security-hardening`. Finish Step 2 first so the `evidence` directory exists.

Use the copy button to copy the whole block. Paste it into Bash, including both braces and the final `tee` line. Press Enter if the last line is still waiting.

~~~bash
{
    date -Is
    hostnamectl
    uname -r
    grep '^PRETTY_NAME=' /etc/os-release
    uptime
    df -h /
    free -h
} | tee evidence/baseline-system.txt
~~~

The report should appear in your terminal and be saved to `evidence/baseline-system.txt`. If `tee` reports that the directory is missing, check your working directory and repeat Step 2. Return to Step 3 in Chapter 4 to record the result before continuing.
