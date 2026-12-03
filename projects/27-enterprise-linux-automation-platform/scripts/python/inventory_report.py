#!/usr/bin/env python3

import json
import subprocess
import sys
from pathlib import Path


def run_inventory():
    inventory_file = Path("inventories/lab/hosts.yml")
    if not inventory_file.is_file():
        raise ValueError(f"Inventory file not found: {inventory_file}")

    command = [
        "ansible-inventory",
        "-i",
        str(inventory_file),
        "--list",
    ]

    result = subprocess.run(
        command,
        check=True,
        capture_output=True,
        text=True,
    )

    return json.loads(result.stdout)


def main():
    try:
        inventory = run_inventory()
    except subprocess.CalledProcessError as exc:
        print("Inventory command failed.", file=sys.stderr)
        print(exc.stderr, file=sys.stderr)
        return 1
    except json.JSONDecodeError as exc:
        print(f"Inventory returned invalid JSON: {exc}", file=sys.stderr)
        return 1
    except (ValueError, OSError) as exc:
        print(f"Unable to load inventory: {exc}", file=sys.stderr)
        return 1

    hostvars = inventory.get("_meta", {}).get("hostvars", {})

    if not hostvars:
        print("Inventory resolved to zero managed hosts.", file=sys.stderr)
        return 1

    report = {
        "host_count": len(hostvars),
        "hosts": [],
    }

    for hostname in sorted(hostvars):
        variables = hostvars[hostname]

        report["hosts"].append(
            {
                "hostname": hostname,
                "ansible_host": variables.get("ansible_host"),
                "ansible_user": variables.get("ansible_user"),
            }
        )

    output_path = Path("reports/inventory-report.json")
    output_path.parent.mkdir(parents=True, exist_ok=True)

    output_path.write_text(
        json.dumps(report, indent=2) + "\n",
        encoding="utf-8",
    )

    print(f"Hosts discovered: {report['host_count']}")

    for host in report["hosts"]:
        print(
            f"{host['hostname']:<12} "
            f"{host['ansible_host'] or '-':<16} "
            f"{host['ansible_user'] or '-'}"
        )

    print(f"\nReport written to {output_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
