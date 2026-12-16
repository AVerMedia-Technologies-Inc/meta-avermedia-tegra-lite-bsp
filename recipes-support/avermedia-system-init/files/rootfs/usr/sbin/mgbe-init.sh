#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Copyright (c) 2026, AVerMedia Technologies, Inc. All rights reserved.
#
# MGBE Network Interface Initialization Script (Ultra Simple)
# Prerequisite: NetworkManager has already handled all interfaces
# Function: only runs 'ip link set up' to make sure the interfaces are brought up
#

LOG_FILE="/var/log/mgbe-init.log"

MGBE_INTERFACES=("mgbe0_0" "mgbe1_0" "mgbe2_0" "mgbe3_0")

mkdir -p "$(dirname "$LOG_FILE")"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_success() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✓ $1" | tee -a "$LOG_FILE"
}

log_info() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ℹ $1" | tee -a "$LOG_FILE"
}

log_error() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✗ $1" | tee -a "$LOG_FILE"
}

log "========================================="
log "MGBE init script (Ultra Simple - After NM)"
log "========================================="

PROCESSED_COUNT=0

# Wait for NetworkManager to fully settle
log_info "Waiting for NetworkManager to settle..."
sleep 3

# Only one job: set all MGBE interfaces UP
for iface in "${MGBE_INTERFACES[@]}"; do
    log "Processing: $iface"
    
    # Check whether the interface exists
    if ! ip link show "$iface" &>/dev/null; then
        log_error "  Interface $iface does not exist, skipping"
        continue
    fi
    
    # Run ip link set up
    if ip link set "$iface" up 2>/dev/null; then
        log_success "  Interface $iface set UP"
        
        # Short delay
        sleep 0.3
        
        # Verify state
        if ip link show "$iface" | grep -q "<.*UP.*>"; then
            log_success "  Verified: Admin State = UP"
            
            # Check carrier (optional)
            CARRIER_FILE="/sys/class/net/$iface/carrier"
            if [ -e "$CARRIER_FILE" ]; then
                CARRIER=$(cat "$CARRIER_FILE" 2>/dev/null || echo "unknown")
                case "$CARRIER" in
                    1)
                        log_success "  Carrier: Detected (cable connected)"
                        ;;
                    0)
                        log_info "  Carrier: No (no cable, link comes up automatically once plugged in)"
                        ;;
                esac
            fi
            
            ((PROCESSED_COUNT++))
        else
            log_error "  Verification failed: Admin State is not UP"
        fi
    else
        log_error "  ip link set up failed"
    fi
done

log "========================================="
log "Initialization complete"
log "Interfaces brought up: $PROCESSED_COUNT"
log "========================================="
log ""
log "State already handled by NetworkManager:"
log "  - Connection profiles: mgbe0~3 already exist"
log "  - IP configuration: managed by NM (DHCP or Link-Local)"
log ""
log "This script only runs:"
log "  - ip link set mgbe0_0 up"
log "  - ip link set mgbe1_0 up"
log "  - ip link set mgbe2_0 up"
log "  - ip link set mgbe3_0 up"
log ""
log "Usage:"
log "  1. Plug in the QSFP28 cable"
log "  2. NetworkManager configures the IP automatically"
log "  3. The interface shows up in ifconfig (since it has an IP)"
log ""
log "Check commands:"
log "  - nmcli device status | grep mgbe"
log "  - ip link show | grep mgbe"
log "  - ifconfig | grep mgbe"

if [ $PROCESSED_COUNT -gt 0 ]; then
    exit 0
else
    log_info "No interfaces were processed"
    exit 0
fi
