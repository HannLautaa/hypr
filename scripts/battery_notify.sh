#!/bin/bash

while true; do
  battery_level=$(cat /sys/class/power_supply/BAT0/capacity)
  charging_status=$(cat /sys/class/power_supply/BAT0/status)

  get_icon() {
    current=$battery_level
    if [[ "$current" -lt 25 ]]; then
      echo "$HOME/.config/hypr/scripts/battery.png"
    elif [[ "$current" == 50 ]]; then
      echo "$HOME/.config/hypr/scripts/battery-50.png"
    elif [[ "$current -ge 51" ]]; then
      echo "$HOME/.config/hypr/scripts/battery-full2.png"
    fi
  }

  # if [[ "$battery_level" -lt 51 && "$charging_status" != "Charging" ]]; then
  #   notify-send critical "Your battery is at $battery_level%."
  # fi

  if [[ "$battery_level" -lt 21 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL -i "$(get_icon)" "Battery LOW" "Battery Level: $battery_level%."
  fi

  if [[ "$battery_level" -lt 30 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery LOW" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 40 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery LOW" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 50 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL -i "$(get_icon)" "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 60 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 70 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 80 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -lt 85 && "$charging_status" != "Charging" ]]; then
    notify-send --urgency=NORMAL "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  if [[ "$battery_level" -ge 90 && "$charging_status" != "Discharging" ]]; then
    notify-send --urgency=NORMAL -i "$(get_icon)" "Battery Status" "Battery Level: $battery_level%."
    sleep 1200
  fi

  sleep 60 # Cek setiap 60 detik
done
