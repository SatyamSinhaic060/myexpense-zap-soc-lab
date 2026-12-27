#!/bin/bash

# Check that the user provided a target IP
if [ -z "$1" ]; then
    echo "Usage: $0 <MYEXPENSE_IP> [INTERFACE]"
    echo "Example: $0 192.168.1.7 eth0"
    exit 1
fi

TARGET_IP="$1"
INTERFACE="${2:-eth0}"
ZAP_PORT="8090"

# Explicit paths so sudo never breaks PATH or HOME
USER_HOME="/home/Satyam_1BM23IC060"
ZAP_CLI="$USER_HOME/.local/bin/zap-cli"

BASE_DIR="$USER_HOME/myexpense-zap-soc-lab"
PCAP_FILE="$BASE_DIR/logs/myexpense_zap.pcap"
TXT_LOG="$BASE_DIR/logs/tshark_http_summary.txt"
REPORT_FILE="$BASE_DIR/scans/myexpense_zap_report.md"

# Verify zap-cli exists before starting
if [ ! -x "$ZAP_CLI" ]; then
    echo "[-] Error: zap-cli not found or not executable at $ZAP_CLI"
    exit 1
fi

echo "[*] Creating output directories..."
mkdir -p "$BASE_DIR/scans" "$BASE_DIR/logs"

echo "[*] Starting ZAP daemon on 127.0.0.1:$ZAP_PORT..."
zaproxy -daemon -host 127.0.0.1 -port "$ZAP_PORT" -config api.disablekey=true > /dev/null 2>&1 &
ZAP_PID=$!

# Wait until ZAP daemon is ready
echo "[*] Waiting for ZAP daemon to initialize..."
sleep 15

echo "[*] Starting packet capture on $INTERFACE for host $TARGET_IP..."
sudo tcpdump -i "$INTERFACE" -s 0 -w "$PCAP_FILE" host "$TARGET_IP" > /dev/null 2>&1 &
TCPDUMP_PID=$!
sleep 2

echo "[*] Checking ZAP status and running quick scan against http://$TARGET_IP/ ..."
"$ZAP_CLI" --port "$ZAP_PORT" status
"$ZAP_CLI" --port "$ZAP_PORT" quick-scan -r "http://$TARGET_IP/"

echo "[*] Exporting ZAP report to $REPORT_FILE ..."
"$ZAP_CLI" --port "$ZAP_PORT" report -o "$REPORT_FILE" -f md

echo "[*] Stopping packet capture..."
sudo kill "$TCPDUMP_PID" 2>/dev/null
wait "$TCPDUMP_PID" 2>/dev/null

echo "[*] Shutting down ZAP daemon..."
"$ZAP_CLI" --port "$ZAP_PORT" shutdown
wait "$ZAP_PID" 2>/dev/null

echo "[*] Extracting readable HTTP summary with tshark..."
sudo tshark -r "$PCAP_FILE" -Y "http" > "$TXT_LOG"

echo "[+] Done!"
echo "    - ZAP Report:   $REPORT_FILE"
echo "    - PCAP Capture: $PCAP_FILE"
echo "    - HTTP Summary: $TXT_LOG"
