#!/bin/bash
# ---------------------------------------------------------------------------------------
# Automated creation of a custom design rules file for KiCad PCB project (FR/EN)
# GitHub project : https://github.com/Mick3DIY/KiCadJourneyTools
# ---------------------------------------------------------------------------------------
# Usage :
# - with your default language : ./add_CDR_project.sh <project_name>
# - with a particular language : LANG=en ./add_CDR_project.sh <project_name>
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
MIN_TRACK_WIDTH="0.125"
MIN_CLEARANCE="0.125"
MIN_VIA_DIAMETER="0.45"
MIN_VIA_HOLE="0.25"
MIN_ANNULAR_RING="0.15"
MIN_EDGE_CLEARANCE="0.3"
MAX_HOLE_SIZE="5.6"
MIN_SILK_CLEARANCE="0.15"
MIN_TEXT_HEIGHT="1.0"
MIN_TEXT_THICKNESS="0.15"
# ---------------------------------------------------------
# Global functions
# ---------------------------------------------------------
create_rules() {
    local file="$1"
    cat > "$file" <<EOF
(version 1)
# Minimal rules, feel free to add yours !

(rule "min-track-width"
    (layer outer)
    (condition "A.Type == 'track'")
    (constraint track_width (min ${MIN_TRACK_WIDTH}mm)))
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
#
rules_file="${project_name}.kicad_dru"
#
create_rules "${rules_file}"
# Success ! ^^
echo -e "${GREEN}$(trans create_success "$rules_file")${RESET}"