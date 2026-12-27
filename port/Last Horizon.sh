#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
elif [ -d "/roms/ports/PortMaster/" ]; then
  controlfolder="/roms/ports/PortMaster"
elif [ -d "/mnt/sdcard/Roms/PORTS/PortMaster/" ]; then
  controlfolder="/mnt/sdcard/Roms/PORTS/PortMaster"
elif [ -d "/mnt/mmc/Roms/PORTS/PortMaster/" ]; then
  controlfolder="/mnt/mmc/Roms/PORTS/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# Resolve GAMEDIR robustly across TF1/TF2 and case-sensitive/insensitive filesystems
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$SCRIPT_DIR/lasthorizon" ]; then
  GAMEDIR="$SCRIPT_DIR/lasthorizon"
elif [ -d "/$directory/PORTS/lasthorizon" ]; then
  GAMEDIR="/$directory/PORTS/lasthorizon"
else
  GAMEDIR="/$directory/ports/lasthorizon"
fi

GMLOADER_JSON="$GAMEDIR/gmloader.json"

# CD and set log
cd "$GAMEDIR"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

# Ensure save directory exists
mkdir -p "$GAMEDIR/saves"

# Exports
export LD_LIBRARY_PATH="/usr/lib:$GAMEDIR/lib:$LD_LIBRARY_PATH"
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"

# Permissions
$ESUDO chmod +x "$GAMEDIR/gmloadernext.aarch64"

# Assign gptokeyb controls and launch the game
$GPTOKEYB "gmloadernext.aarch64" -c "$GAMEDIR/lasthorizon.gptk" &
pm_platform_helper "$GAMEDIR/gmloadernext.aarch64"
./gmloadernext.aarch64 -c "$GMLOADER_JSON"

# Cleanup
pm_finish
