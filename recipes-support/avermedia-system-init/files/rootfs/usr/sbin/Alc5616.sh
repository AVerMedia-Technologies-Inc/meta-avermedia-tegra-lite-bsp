#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Copyright (c) 2025-2026, AVerMedia Technologies, Inc. All rights reserved.
echo "Alc5616 script started" | sudo tee /dev/kmsg
#==== Audio HP initial ===
amixer -c APE cset name="I2S4 Mux" "ADMAIF1"

amixer -c APE cset name="CVB-RT DAC MIXL INF1 Switch" on
amixer -c APE cset name="CVB-RT DAC MIXR INF1 Switch" on

amixer -c APE cset name="CVB-RT Stereo DAC MIXL DAC L1 Switch" on
amixer -c APE cset name="CVB-RT Stereo DAC MIXR DAC R1 Switch" on

amixer -c APE cset name="CVB-RT HPO MIX DAC1 Switch" on
amixer -c APE cset name="CVB-RT HPO MIX HPVOL Switch" on

amixer -c APE cset name="CVB-RT HP Playback Switch" on
amixer -c APE cset name="CVB-RT HPVOL Playback Switch" on

amixer -c APE cset name="CVB-RT HP Playback Volume" 39 
amixer -c APE cset name="CVB-RT DAC1 Playback Volume" 

sleep 1

#==== Audio Mic initial ===
amixer -c APE cset name="ADMAIF2 Mux" "I2S4"
amixer -c APE cset name="CVB-RT ADC Capture Switch" on
amixer -c APE cset name="CVB-RT ADC Capture Volume" 50
amixer -c APE cset name="CVB-RT ADC Boost Volume" 1
amixer -c APE cset name="CVB-RT Stereo1 ADC MIXL ADC1 Switch" on
amixer -c APE cset name="CVB-RT Stereo1 ADC MIXR ADC1 Switch" on
amixer -c APE cset name="CVB-RT IN1 Boost Volume" 1
amixer -c APE cset name="CVB-RT RECMIXL INL1 Switch" off
amixer -c APE cset name="CVB-RT RECMIXR INR1 Switch" off

amixer -c APE cset name="CVB-RT RECMIXL BST1 Switch" on
amixer -c APE cset name="CVB-RT RECMIXR BST1 Switch" on

amixer -c APE cset name="CVB-RT RECMIXL BST2 Switch" off
amixer -c APE cset name="CVB-RT RECMIXR BST2 Switch" off

sudo echo 12288000 | sudo tee /sys/kernel/debug/bpmp/debug/clk/aud_mclk/rate
