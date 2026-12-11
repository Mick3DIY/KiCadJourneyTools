#!/bin/bash
# ---------------------------------------------------------------------------------------
# Automated creation of a custom design rules file for KiCad PCB project (FR/EN)
# GitHub project : https://github.com/Mick3DIY/KiCadJourneyTools
# ---------------------------------------------------------------------------------------
# Usage :
# - with your default language : ./add_CDR_file.sh <project_name>
# - with a particular language : LANG=en ./add_CDR_file.sh <project_name>
# ---------------------------------------------------------
# Check Bash script (strict mode)
set -euo pipefail
# ---------------------------------------------------------
# Language detection, translations
# ---------------------------------------------------------
# Default language is 'en' if not 'fr'
LANG_CODE="${LANG:-en}"
if [[ "$LANG_CODE" =~ ^fr ]]; then
    USER_LANG="fr"
else
	USER_LANG="en"
fi
# Default messages array, feel free to add your own language ^^
declare -A MSG_FR MSG_EN
# French messages
MSG_FR[prompt_name]="Saisir le nom du projet : "
MSG_FR[err_no_name]="Erreur : Aucun nom de projet fourni."
MSG_FR[create_success]="Le fichier de règles sur-mesure a été créé avec succès : %s"
# English messages
MSG_EN[prompt_name]="Enter the project name : "
MSG_EN[err_no_name]="Error : No project name provided."
MSG_EN[create_success]="The custom design rules file created successfully : %s"
# Translation helper
trans() {
    key="$1" # Message parameter
    shift
    if [[ "$USER_LANG" == "fr" ]]; then
        printf "${MSG_FR[$key]}" "$@"
    else
        printf "${MSG_EN[$key]}" "$@"
    fi
}
# ---------------------------------------------------------
# Global constants
# ---------------------------------------------------------
# ANSI colors for messages : https://en.wikipedia.org/wiki/ANSI_escape_code
GREEN="\e[32m"
RED="\e[0;31m"
RESET="\e[0m"
# All design rule values (mm), customize as needed
RULES_PREFIX="MyCDR-"
MIN_TRACK_WIDTH="0.2"
MIN_CLEARANCE="0.15"
MIN_VIA_DIAMETER="0.3"
MIN_VIA_HOLE="0.25"
MIN_ANNULAR_RING="0.2"
MIN_EDGE_CLEARANCE="0.3"
MAX_HOLE_SIZE="5.6"
MIN_SILK_CLEARANCE="0.125"
MIN_TEXT_HEIGHT="0.8"
MIN_TEXT_THICKNESS="0.15"
# ---------------------------------------------------------
# Global functions
# ---------------------------------------------------------
create_rules() {
    local file="$1"
    cat > "$file" <<EOF
(version 1.1)
# Minimal rules, feel free to customize !
# From AISLER HASL surface finish : https://community.aisler.net/t/pcb-design-rules/41
# 2 Layer 1.6 mm 35 µm HASL : https://community.aisler.net/t/2-layer-1-6-mm-35-m-hasl-design-rules/3735

(rule "${RULES_PREFIX}min-track-width"
    (layer outer)
    (condition "A.Type == 'track'")
    (constraint track_width (min ${MIN_TRACK_WIDTH}mm)))

(rule "${RULES_PREFIX}min-clearance"
  (layer outer)
  (condition "A.Type == 'track' && B.Type == 'track'")
  (constraint clearance (min ${MIN_CLEARANCE}mm)))

(rule "${RULES_PREFIX}min-via-diameter"
  (condition "A.Type == 'via'")
  (constraint via_diameter (min ${MIN_VIA_DIAMETER}mm)))

(rule "${RULES_PREFIX}min-via-hole"
  (condition "A.Type == 'via'")
  (constraint hole_size (min ${MIN_VIA_HOLE}mm)))

(rule "${RULES_PREFIX}min-annular-ring"
  (condition "A.Type == 'via'")
  (constraint annular_width (min ${MIN_ANNULAR_RING}mm)))

(rule "${RULES_PREFIX}edge-clearance"
  (condition "A.Type == 'track' || A.Type == 'pad' || A.Type == 'zone'")
  (constraint edge_clearance (min ${MIN_EDGE_CLEARANCE}mm)))

(rule "${RULES_PREFIX}max-hole-size"
  (condition "A.Type == 'via' || A.Type == 'pad'")
  (constraint hole_size (max ${MAX_HOLE_SIZE}mm)))

(rule "${RULES_PREFIX}silk-clearance"
  (layer outer)
  (condition "A.Type == 'pad' && (B.Type == 'text' || B.Type == 'graphic')")
  (constraint silk_clearance (min ${MIN_SILK_CLEARANCE}mm)))

(rule "${RULES_PREFIX}min-text"
  (layer "?.SilkS")
  (constraint text_height (min ${MIN_TEXT_HEIGHT}mm))
  (constraint text_thickness (min ${MIN_TEXT_THICKNESS}mm)))

# From AISLER custom DRC rules
(rule "AISLER-Max Drill Hole Size PTH"
    (constraint hole_size (max ${MAX_HOLE_SIZE}mm))
    (condition "A.Pad_Type == 'Through-hole'"))

(rule "AISLER-Disallow buried via"
   (constraint disallow buried_via))

(rule "AISLER-Disallow micro via"
   (constraint disallow micro_via))

(rule "AISLER-Disallow solder mask margin overrides"
    (constraint assertion "A.Soldermask_Margin_Override == 0mm || A.Soldermask_Margin_Override == null")
    (condition "A.Type == 'Pad'"))
EOF
}
# ---------------------------------------------------------
# Main actions, customize as needed !
# ---------------------------------------------------------
clear
project_name="${1:-}"
if [[ -z "$project_name" ]]; then
    read -r -p "$(trans prompt_name)" project_name
    if [[ -z "$project_name" ]]; then
        echo -e "${RED}$(trans err_no_name)${RESET}" >&2; exit 1;
    fi
fi
# CDR file name
rules_file="${project_name}.kicad_dru"
# Add rules to the CDR file
create_rules "${rules_file}"
# Success ! ^^
echo -e "${GREEN}$(trans create_success "$rules_file")${RESET}"