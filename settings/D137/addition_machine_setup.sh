#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Copyright (c) 2026, AVerMedia Technologies, Inc. All rights reserved.
MODE_TYPE=$1  # 0 for Normal, 1 for Super

if [ "${MODE_TYPE:-0}" -eq 0 ]; then
    CONF="jetson-orin-d137"
else
    CONF="jetson-orin-d137-super"
fi
