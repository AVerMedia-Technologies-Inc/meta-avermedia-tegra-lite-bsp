#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Copyright (c) 2026, AVerMedia Technologies, Inc. All rights reserved.

CONF="jetson-agx-thor-d333"
echo "--------------------------------------------"
echo "   0) AGX Thor T5000"
echo "   1) AGX Thor T4000"
echo "--------------------------------------------"

if [ -z "$1" ];then
    # Ask the user to select one profile
    read -p "Please select AGX Thor module(0 - 1): " uservar
else
    uservar="$1"
    echo "Module selection (non-interactive): ${uservar}"
fi

if [ "$uservar" == "0" ]; then
    CONF="jetson-agx-thor-d333"
elif [ "$uservar" == "1" ]; then
    CONF="jetson-agx-thor-t4000-d333"
else
    echo "Incorrect selection. $uservar"
    exit 1
fi

# --- QSFP MGBE speed ---
# Sets AVT_MGBE_SPEED for thor-mgbe.inc. 10G links with a passive DAC; the
# D333 layout does not meet the NVIDIA design guide, so 25G needs an active cable.
echo "--------------------------------------------"
echo "   10) 10G (default, passive DAC or active cable)"
echo "   25) 25G (QSFP28 active cable required)"
echo "--------------------------------------------"
if [ -z "$4" ]; then
    read -p "Select the QSFP MGBE speed (10/25) [10]: " mgbe_speed
else
    mgbe_speed="$4"
    echo "QSFP MGBE speed (non-interactive): ${mgbe_speed}"
fi

case "${mgbe_speed:-10}" in
    10)
        AVT_MGBE_SPEED="10G"
        ;;
    25)
        AVT_MGBE_SPEED="25G"
        echo -e "${COLOR_YELLOW}[Notice] D333 links at 25G only with a QSFP28 active cable; a passive DAC will not work.${COLOR_NONE}"
        ;;
    *)
        echo "Incorrect QSFP MGBE speed. $mgbe_speed"
        exit 1
        ;;
esac
