#!/bin/bash

info=$(upower -i $(upower -e | grep BAT))

state=$(echo "$info" | grep "state" | awk '{print $2}')
warn=$(echo "$info" | grep "warning" | awk '{print $2}')
percent=$(echo "$info" | grep "percentage" | awk '{print $2}' | tr -d '%')

# Get appropriate time based on state
if [[ "$state" == "charging" ]]; then
    time=$(echo "$info" | grep -E "^\s*time to full" | awk -F: '{print $2$3}' | xargs)
    time_label="to full"
else
    time=$(echo "$info" | grep -E "^\s*time to empty" | awk -F: '{print $2$3}' | xargs)
    time_label="remaining"
fi


# Make bar
bars=$((percent / 5))
bar=""
for i in $(seq 1 20); do
  if [ "$i" -le "$bars" ]; then
    bar+="█"
  else
    bar+="░"
  fi
done

# Color mapping
if [[ "$warn" == "critical" || "$warn" == "action" ]]; then
  color="\033[1;31m"  # Red
elif [[ "$warn" == "low" ]]; then
  color="\033[1;33m"  # Yellow
elif [[ "$state" == "charging" || "$state" == "fully-charged" ]]; then
  color="\033[1;32m"  # Green
elif [[ "$state" == "discharging" ]]; then
  color="\033[1;37m"  # White
else
  color="\033[0m"     # Default
fi

# Output
echo -e "${color}${bar}\033[0m  ${percent}%"
[[ -n "$time" && "$time" != "unknown" ]] && echo -e "$time $time_label"
