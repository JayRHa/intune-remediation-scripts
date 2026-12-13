<!-- jr-brand:start -->
<p align="center">
  <a href="https://jannikreinhard.com/">
    <img src="https://raw.githubusercontent.com/JayRHa/.github/main/assets/readme/brand-header.png" alt="Jannik Reinhard — I help enterprises ship secure AI agents" width="100%">
  </a>
</p>
<p align="center">
  <a href="https://jannikreinhard.com/">Website</a> ·
  <a href="https://www.linkedin.com/in/jannik-r/">LinkedIn</a> ·
  <a href="https://x.com/jannik_reinhard">X</a> ·
  <a href="https://www.youtube.com/@jannikreinhard">YouTube</a>
</p>
<!-- jr-brand:end -->

# Intune remediation scripts

**Type:** Collection · **Status:** Community project

## Overview

Detection and remediation scripts for Microsoft Intune endpoint management.



Detect. Remediate. Automate.

This repository provides a growing library of detection and remediation scripts for [Microsoft Intune Endpoint Analytics](https://learn.microsoft.com/en-us/mem/analytics/proactive-remediations). Each script package includes a detection script and (where applicable) a remediation script that you can deploy directly to your environment.

> **Browse the folders above** to explore all available scripts -- from security hardening and Defender configuration to disk cleanup, Teams management, and more.

## Quickstart

[Which Intune script checks for Windows updates? Watch the 20-second walkthrough](https://raw.githubusercontent.com/JayRHa/intune-remediation-scripts/main/assets/catalog.mp4)

[Browse the searchable catalog](https://jayrha.github.io/intune-remediation-scripts/) · [Offline copy](docs/index.html) · [Import guide](tools/README.md)

From a local clone, preview one package without signing in or creating anything.

```powershell
./tools/Import-RemediationScripts.ps1 -Name 'Activate-Numlock' -WhatIf
```

The [WinRE checks](Check-WinRE-Health/) are two independent detections. They have no remediation partner.

### Deploy a script package in Intune

1. Open the [**Intune Portal**](https://intune.microsoft.com/) and navigate to **Devices** > **Scripts and remediations**

2. Click **+ Create**

   ![Create script package](https://github.com/JayRHa/intune-remediation-scripts/blob/main/assets/1.png)

3. Enter a **Name**, **Description**, **Publisher**, and **Version**, then click **Next**

   ![Enter details](https://github.com/JayRHa/intune-remediation-scripts/blob/main/assets/2.png)

4. Upload the **Detection script** (and optionally the **Remediation script**), then click **Next**

   ![Upload scripts](https://github.com/JayRHa/intune-remediation-scripts/blob/main/assets/3.webp)

5. Configure **Scope tags** and **Assignments**, then click **Review + create**

   ![Assign and create](https://github.com/JayRHa/intune-remediation-scripts/blob/main/assets/4.webp)

## Project Context

Endpoint Analytics Remediation Scripts is a deployable script library for Intune administrators who want ready-to-use detection and remediation packages. The repository is organized around script folders, where each package can be reviewed, tested, and then deployed through Microsoft Intune proactive remediations.

- Use it when endpoint issues should be detected automatically and remediated consistently.
- Each script package is designed to separate detection from remediation so administrators can validate behavior before rollout.
- The repository acts as both a community script catalog and a practical deployment reference.

## How It Works

Administrators pick a script package, review the detection and remediation logic, upload it to Intune, and assign it to the intended device scope. Endpoints run detection first; remediation runs only when the detection result indicates that action is needed.

```mermaid
flowchart LR
    Library[Script package library] --> Review[Review detection and remediation]
    Review --> Intune[Upload to Microsoft Intune]
    Intune --> Assignment[Assign to device scope]
    Assignment --> Detection[Run detection script]
    Detection --> Decision{Issue detected?}
    Decision -- No --> Report[Report compliant result]
    Decision -- Yes --> Remediation[Run remediation script]
    Remediation --> Verify[Verify endpoint state]
    Verify --> Report
```

## Bulk import

Use the [optional import tool](tools/README.md) to preview and import selected packages without assigning them to devices.

## Contributing

Run `python tools/build_catalog.py` after adding or renaming scripts. Optional topic overrides live in `tools/topics.json`.

We love contributions from the Intune community! Here's how you can help:

| | How to contribute |
|---|---|
| **Got an idea?** | [Open an issue](https://github.com/JayRHa/intune-remediation-scripts/issues/new) describing the script you'd like to see |
| **Got a script?** | Use the template in [`0 - Template`](./0%20-%20Template) and submit a pull request |

![Submit an idea](https://github.com/JayRHa/intune-remediation-scripts/blob/main/assets/submitIdea.png)

## Contributors

Thanks to everyone who has contributed to this project!

<a href="https://github.com/JayRHa/intune-remediation-scripts/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=JayRHa/intune-remediation-scripts" />
</a>

### Disclaimer

*This is a community repository. There is no guarantee for the scripts provided here.*
*Please review and test thoroughly before deploying to production environments.*

<br>

**If this repo helps you, consider giving it a :star:**

## License

This project is available under the terms in [LICENSE](LICENSE).

<!-- jr-brand-footer:start -->
---

[Articles and guides](https://jannikreinhard.com/) · [Repository index](https://github.com/JayRHa/.github/blob/main/REPOSITORIES.md)
<!-- jr-brand-footer:end -->
