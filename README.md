<picture>
    <img alt="MadeForKiCad(forthebadge.com)" src="assets/made-for-kicad.svg">
</picture>

# Our journey with KiCad

A simple repository with scripts, codes and tips that I'm using every day, to wish you a pleasant journey with KiCad, for your studies or hobbies.

## Codes :

* For new project, Bash scripts : [new_project](new_project/) folder
    * `new_PCB_project.sh` : when you start a new KiCad project with folders...
    * `add_CDR_file.sh` : when you want to add a custom design rules (CDR) file to a KiCad project
* To manage project, Bash script : [manage_project](manage_project/) folder

## Text variables :

:bulb: In KiCad, you can define common global variables for the schematic/PCB drawing sheets. 

To not re-enter these text variables in each new project, you can add this JSON code in the `.kicad_pro` file, in the section `text_variables` (don't forget to close all KiCad windows before) :

```json
"text_variables": {
    "PROJECT_TITLE": "Your project name",
    "PROJECT_LINK": "Your project link : https://your-project-url",
    "PCB_VERSION": "V1.0.0",
    "SCHEMATIC_VERSION": "V1.0.0",
    "YOUR_VARIABLE_NAME": "Your text, component reference, link"
}
```
After that, just add any variable names in your schematic or PCB (texts, symbols, drawing sheet zones...) with a specific call  `${PROJECT_TITLE}` for the project name.

Otherwise if you have these text variables in one of your project, you can import it directly from KiCad :
* From the schematic or board setup window, select the button 'Import settings from another project' or 'Import settings from another board'
* Select 'Text variables' in the options list

More informations : https://docs.kicad.org/master/en/eeschema/eeschema.html#variant-text-variables

## Printed Circuit Board (PCB) :

If you want a quick and affordable manufacturer for your next electronic project, get a unique 10€ coupon code in <ins>your first order</ins> in AISLER with my referral code : `MakeInEurope-ECYPW` :heart:

Big thanks to [AISLER](https://aisler.net) PCB manufacturer :eu:

## TODO :

- [x] [code][new] Add script for creating new KiCad project folders, files
- [x] [code][manage] Add script for managing KiCad project with a normal workflow : schematic, PCB...
- [x] [code][new] Add script for creating custom design rules (.kicad_dru), step by step
- [ ] [code][new] Add script for creating common jobsets file (template) **WIP**
- [ ] [code][new] Add an empty KiCad project files (template), version 9 or 10 ?
- [ ] [code] Add more scripts and codes, any ideas ? :laughing:

## Documentation :

KiCad :
* https://www.kicad.org
* https://docs.kicad.org
* Plugins repository : https://www.kicad.org/pcm/

KiCad forum :
* https://forum.kicad.info/ :wave:

KiCad YouTube channel :
* https://www.youtube.com/@kicadeda (with last KiCad KiCon Europe 2026) :clap:

KiCad workflows :
* Electrical Rule Check (ERC) ⟶ schematic :
    * https://docs.kicad.org/master/en/eeschema/eeschema.html#erc

* Custom Design Rules (CDR) ⟶ PCB :
    * https://docs.kicad.org/master/en/pcbnew/pcbnew.html#custom-design-rules

* Design Rule Check (DRC) ⟶ PCB :
    * https://docs.kicad.org/master/en/pcbnew/pcbnew.html#design-rule-checking

* Jobsets ⟶ project :
    * https://docs.kicad.org/master/en/kicad/kicad.html#jobsets

* Command Line Interface (CLI) ⟶ project :
    * https://docs.kicad.org/master/en/cli/cli.html

KiCad Inter-Process Communication API (> KiCad v9.x) :
* https://dev-docs.kicad.org/en/apis-and-binding/index.html

KiCad useful plugins :
* Interactive HTML BOM : https://github.com/openscopeproject/InteractiveHtmlBom :thumbsup:
* Board2Pdf : https://gitlab.com/dennevi/Board2Pdf
* KiKit PCB panelization : https://github.com/yaqwsx/KiKit :thumbsup:
* PcbDraw convert PCB into 2D drawing : https://github.com/yaqwsx/PcbDraw :thumbsup:
* Solarized Dark theme : https://github.com/pointhi/kicad-color-schemes

KiCad external symbols, footprints, 3D libraries :
* https://componentsearchengine.com
* https://www.snapeda.com
* https://www.ultralibrarian.com

KiCad manufacturers support repositories :
* https://github.com/AislerHQ/aisler-support

Projects using KiCad :
* https://passionelectronique.fr with many tutorials from Jérôme Tomski [FR] :ok_hand:
* https://www.elektormagazine.com/labs?sort=relevancy&q=kicad from Elektor Labs and contributors
* https://www.hackster.io/kicad from Hackster.io and contributors

KiCad books :
* **NEW** Elektor Ebook "KiCad Like a Pro – Getting Started" 5th edition :\
https://www.elektor.fr/products/kicad-like-a-pro-getting-started from [Peter Dalmaris](https://github.com/futureshocked) :ok_hand:
* For the Raspberry Pi Pico board "Design an RP2040 board with KiCad" from the Raspberry Pi foundation :\
https://magazine.raspberrypi.com/books/design-rp2040-pcb-board-kicad

Bash script :
* https://www.gnu.org/software/bash/manual/
* https://linuxcommand.org from William Shotts :penguin: :pray:
* https://github.com/bobbyiliev/introduction-to-bash-scripting from Bobby Iliev :ok_hand:
* https://itsfoss.com/bash-scripting-tutorial/ [beginners]


> [!NOTE]
> Big thanks to the GNU/Linux, [KiCad](https://www.kicad.org) and plugins communities. :heart:

Happy commanding, schematicing, routing, soldering & have fun ! :partying_face:
