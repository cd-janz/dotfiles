#!/bin/bash

while true; do
  IFACE=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $5; exit}')

  if [ -z "$IFACE" ]; then
    echo "Disconnected;0 KB/s;0 KB/s"
    sleep 1
    continue
  fi

  R1=$(cat /sys/class/net/$IFACE/statistics/rx_bytes 2>/dev/null || echo 0)
  T1=$(cat /sys/class/net/$IFACE/statistics/tx_bytes 2>/dev/null || echo 0)

  PING_RES=$(ping -c 1 -W 1 1.1.1.1 2>/dev/null)

  if [ $? -ne 0 ]; then
    STATUS="Unstable" # Falló el ping
  else
    PING_MS=$(echo "$PING_RES" | awk -F'time=' '/time=/{print $2}' | cut -d' ' -f1 | cut -d. -f1)

    if [ -z "$PING_MS" ] || [ "$PING_MS" -gt 200 ]; then
      STATUS="Unstable"
    else
      STATUS="Connected"
    fi
  fi

  sleep 1

  R2=$(cat /sys/class/net/$IFACE/statistics/rx_bytes 2>/dev/null || echo 0)
  T2=$(cat /sys/class/net/$IFACE/statistics/tx_bytes 2>/dev/null || echo 0)

  RB=$((R2 - R1))
  TB=$((T2 - T1))

  RX_OUT=$(awk -v bytes=$RB 'BEGIN { if (bytes > 1048576) printf "%.1f MB/s", bytes/1048576; else printf "%d KB/s", bytes/1024 }')
  TX_OUT=$(awk -v bytes=$TB 'BEGIN { if (bytes > 1048576) printf "%.1f MB/s", bytes/1048576; else printf "%d KB/s", bytes/1024 }')

  echo "$STATUS;$RX_OUT;$TX_OUT"
done
