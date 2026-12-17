# Prepare the Claude Desktop Win32 Package

Prepare the official Claude Desktop x64 MSIX and package it for deployment through Microsoft Intune.

## Prerequisites

- Administrative access to Microsoft Intune.
- Intune-managed Windows devices.
- Windows 10 22H2 or later and x64 architecture (reference requirements).
- Microsoft Win32 Content Prep Tool (`IntuneWinAppUtil.exe`).
- Official Claude Desktop x64 MSIX from Anthropic's deployment documentation.

## Working files

```text
C:\IntuneApps
├── Claude
│   ├── Source
│   │   ├── Claude.msix
│   │   └── Install-Claude.ps1
│   └── Output
└── Tool
    └── IntuneWinAppUtil.exe
```

## Procedure

1. Download the official Claude Desktop x64 MSIX and rename it `Claude.msix`.
2. Place it in `C:\IntuneApps\Claude\Source`.
3. Copy [Install-Claude.ps1](Install-Claude.ps1) into the same folder.
4. Run `IntuneWinAppUtil.exe` from `C:\IntuneApps\Tool`.
5. Enter the following values:

| Prompt | Value |
| --- | --- |
| Source folder | `C:\IntuneApps\Claude\Source` |
| Setup file | `Install-Claude.ps1` |
| Output folder | `C:\IntuneApps\Claude\Output` |
| Catalog folder | `N` |

<img width="800" alt="Win32 Content Prep Tool packaging the Claude source folder" src="images/package-preparation.png">
<br>
<sub><strong>Figure 1.</strong> Creating the Install-Claude.intunewin package with the Microsoft Win32 Content Prep Tool.</sub>

6. Confirm that `Install-Claude.intunewin` is present in the Output folder after packaging completes.
7. Continue with the [Intune deployment procedure](deploy-into-intune.md).

> Keep `Detect-Claude.ps1` outside the Source folder. It is uploaded separately in the Intune detection rule.

## Troubleshooting

- Verify the source folder contains the MSIX and the installation script.
- Confirm that the package is the official x64 MSIX and that the output folder is writable.
- Review any Content Prep Tool errors before uploading the package.
