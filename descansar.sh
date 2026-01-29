#!/bin/bash

# Color codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
RESET='\033[0m'
BOLD='\033[1m'

print_usage() {
  printf "use: descansar.sh -m 30 -d"
}

# Function to display progress bar with countdown
show_progress() {
  local total=$1
  
  for ((current=0; current<=total; current++)); do
    local bar_width=30
    
    # Calculate progress
    local progress=$((current * 100 / total))
    local filled=$((current * bar_width / total))
    local empty=$((bar_width - filled))
    
    # Calculate time remaining
    local remaining=$((total - current))
    local mins=$((remaining / 60))
    local secs=$((remaining % 60))
    
    # Progress bar
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done
    

    
    # Clear line and print status (more compact)
    printf "\r\033[2K${CYAN}${bar}${RESET} ${BOLD}%3d%%${RESET} ${YELLOW}%02d:%02d${RESET} ${MAGENTA}${RESET}" $progress $mins $secs
    
    sleep 1
  done
  echo ""
}
# mins:: implies that option -mins has value but is optional. '::' means optional.
# dim is a no-value option
mins=20
dim=false
if [ $# > 1 ]
then
while getopts 'm::d' arg; do
  case "${arg}" in
    m) mins="${OPTARG}" ;;
    d) dim=true ;;
    *) print_usage
       exit 1 ;;
  esac
done
fi

echo -e "${GREEN}${BOLD}Take a break!${RESET} Break interval: ${YELLOW}$mins minutes${RESET}"
echo ""
seconds=$(( $mins*60 ))

# Interactive countdown for initial period
show_progress $seconds
brightness=5
count=0
breakseconds=20
while true;
do
	afplay /System/Library/Sounds/Funk.aiff 
	if [ "$dim" = true ]; then 
		for i in `seq 1 $brightness`
		do
			osascript -e 'tell application "System Events"' -e 'key code 145' -e ' end tell' #dec
		done
	fi
	# say drink water
	sleep $breakseconds
	afplay /System/Library/Sounds/Bottle.aiff 
	if [ "$dim" = true ]; then 
		for i in `seq 1 $brightness`
		do
			osascript -e 'tell application "System Events"' -e 'key code 144' -e ' end tell' #inc
		done
	fi
	let count=count+1
	dt=`date +%H:%M:%S`
	echo -e "${GREEN}Break #$count completed at $dt${RESET}"
	echo ""
	# osascript -e 'display alert "'"#$count | time: $dt"'" message "break"'
	
	# Interactive countdown until next break
	show_progress $seconds
done
