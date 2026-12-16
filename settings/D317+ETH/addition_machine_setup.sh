#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Copyright (c) 2026, AVerMedia Technologies, Inc. All rights reserved.

echo "--------------------------------------------"
echo "   0) AGX Orin"
echo "   1) AGX Orin Industrial"
echo "   2) AGX Orin 32G super mode"
echo "--------------------------------------------"

if [ -z "$1" ];then
    # Ask the user to select one profile
    read -p "Please select AGX Orin module(0 - 2): " uservar
else
    uservar="$1"
    echo "Module selection (non-interactive): ${uservar}"
fi

if [ "$uservar" == "0" ]; then
    CONF="jetson-agx-orin-d317ao-eth"
elif [ "$uservar" == "1" ]; then
    CONF="jetson-agx-orin-d317ao-eth-industrial"
elif [ "$uservar" == "2" ]; then
    CONF="jetson-agx-orin-d317ao-eth-super"
else
    echo "Incorrect selection. $uservar"
    exit 1
fi
