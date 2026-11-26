# FUA – Fedora Update Analyzer

FUA tests system updates **before** they touch your real system.

It takes a btrfs snapshot of `/`, runs a security scan (OpenSCAP, CIS Server Level 1) inside the snapshot, installs the pending updates **only in the snapshot**, scans again, and compares the two results. If no rule changed its result, the update is applied to the real system. If anything changed, nothing is installed and the differences are written to a log.

## Status
 
FUA is an educational prototype, not a finished or production-ready tool. It is not perfect and may crash, fail on some setups, or leave temporary files behind (for example a leftover snapshot).
 
Because the last step runs `dnf update -y` on the real system, I recommend trying it first in a virtual machine or on a system with a backup. Use it at your own risk.

## Motivation
This project was developed as a practical exercise in security hardening testing, automated parsing of XML reports, and the observation of system behaviour before and after updates. It serves as preparation for my bachelor thesis.

## How it works

```mermaid
flowchart TD
    A[Check dependencies] --> B[Collect updates by severity]
    B --> C[Generate package list]
    C --> D{Critical packages?}
    D -- yes, no -c flag --> X[Stop]
    D -- no / -c flag --> E[Create btrfs snapshot]
    E --> F[Scan #1 in container: before_install.xml]
    F --> G[Update packages inside snapshot]
    G --> H[Scan #2 in container: after_install.xml]
    H --> I{Any rule result changed?}
    I -- yes --> L[Write diff to log.txt, keep system untouched]
    I -- no --> J[Delete snapshot]
    J --> K[dnf update -y on the real system]
```

## Requirements

Requirements are specified in the **dependencies.txt** file.

## Installation & Usage

Clone the repository and make the main script executable:

```bash
git clone https://github.com/masef3/fua.git
cd fua
./install_cron # If you want to run it as cronjob (anacrontab)
./run_wrapper # [Options] see -h
```

| Option | Meaning |
|---|---|
| `-c` | Allow Critical packages to be tested and installed |
| `-h` | Show help |

## Output files

All reports and logs are stored in `~/.fua-reports/`.

| File | Content |
|---|---|
| `before_install.xml` | OpenSCAP results before the update |
| `after_install.xml` | OpenSCAP results after the update |
| `log.txt` | Timestamped diff of rule results, written only when something changed |
| `internal_log.txt` | Errors of the individual steps, with the step name and its output |

Other generated files (next to the scripts directory): `packages_to_update.txt` and `.dnfout/`.

### Reading the diff

Each line has the form `rule_id -> result`. Lines starting with `-` come from the first scan, lines starting with `+` from the second:

```diff
-xccdf_org.ssgproject.content_rule_sshd_enable_pam -> pass
+xccdf_org.ssgproject.content_rule_sshd_enable_pam -> fail
```

This example means the rule passed before the update and fails after it. The update was **not** applied.

If a run crashed and left a snapshot behind:

```bash
./snapshot.sh -d
sudo btrfs subvolume delete /.snapshots/sandbox # if above is not working
```

## Limitations

- Only packages found in `dnf updateinfo list` are tested in the sandbox, but the final `dnf update -y` on the real system updates **everything**.
- The test judges only the OpenSCAP CIS Server L1 rules. It does not prove that your applications still work.
- Rules with `error` or `notapplicable` results are compared like any other result.
- There is no differentiating between pass -> fail and fail -> pass.
- Requires btrfs; there is no support for other filesystems.
