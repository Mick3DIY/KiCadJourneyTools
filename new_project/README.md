> [!TIP]
> * KiCad general workflow : Schematic ⟶ Printed Circuit Board (PCB) ⟶ Exports for fabrication
> * Schematic workflow : Electrical Rule Check (ERC) ⟶ export Bill Of Materials (BOM), schematic (print files)
> * PCB workflow : Design Rule Check (DRC) ⟶ export board (Step, Gerber, print files)

## Code :

* For new project, two scripts :
    * `new_PCB_project.sh` : when you start a new KiCad project with multiple default folders and files :
        ```bash
        #!/bin/bash
        # -----------------------------------------------------------------------------
        # Automated creation of a new KiCad PCB project (FR/EN)
        # GitHub project : https://github.com/Mick3DIY/KiCadJourneyTools
        # -----------------------------------------------------------------------------
        # Usage :
        # - with your default language : ./new_PCB_project.sh <project_name>
        # - with a particular language : LANG=en ./new_PCB_project.sh <project_name>
        # ---------------------------------------------------------
        # New project folders overview (by default) :
        # 2026-09_<project_name>/
        # ├── Code
        # ├── FreeCad
        # ├── GitHub
        # │   ├── assets
        # │   ├── code
        # │   ├── freecad
        # │   ├── kicad
        # │   ├── CHANGELOG.md
        # │   ├── LICENSE
        # │   ├── README.md
        # │   ├── .gitignore
        # ├── Images
        # │   ├── Schematics
        # │   └── 3DViews
        # ├── KiCad
        # │   ├── Datasheets
        # │   ├── Libraries
        # │   │   ├── 3DModels
        # │   │   ├── Footprints
        # │   │   └── Symbols
        # │   └── aisler-support.zip -> AISLER archive to extract (optional)
        # └── TODO.txt
        ...
        ```
    * `add_CDR_file.sh` : when you want to add a custom design rules (CDR) file to a KiCad project
        ```bash
        #!/bin/bash
        # ---------------------------------------------------------------------------------------
        # Automated creation of a custom design rules file for KiCad PCB project (FR/EN)
        # GitHub project : https://github.com/Mick3DIY/KiCadJourneyTools
        # ---------------------------------------------------------------------------------------
        # Usage :
        # - with your default language : ./add_CDR_file.sh <project_name>
        # - with a particular language : LANG=en ./add_CDR_file.sh <project_name>
        ...
        ```