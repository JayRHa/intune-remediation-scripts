# Windows Recovery Environment checks

Jan (wolkenman.nl) contributed two independent detections in [#113](https://github.com/JayRHa/intune-remediation-scripts/pull/113). Run each separately in 64-bit PowerShell as SYSTEM on a pilot PC. Exit 0 means the check passed. Exit 1 means the condition failed or could not be verified.

- The health check reads the installation state and location from ReAgent.xml.
- The image check looks for Winre.wim at that location on the OS disk. A separate recovery disk or inaccessible volume needs manual verification.

Neither check enables recovery or changes a partition. These files are excluded from paired imports.
