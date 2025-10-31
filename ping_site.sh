#!/data/data/com.termux/files/usr/bin/bash

# Website Ping Script for Termux
# Usage: ./ping_site.sh <website>

SITE="$1"

if [ -z "$SITE" ]; then
  echo "Usage: $0 <website>"
  echo "Example: $0 google.com"
  exit 1
fi

echo "📡 Pinging $SITE..."

# Run ping and capture output
PING_OUTPUT=$(ping -c 4 "$SITE")

# Display full ping output
echo "$PING_OUTPUT"

# Extract and display packet statistics
PACKETS_LINE=$(echo "$PING_OUTPUT" | grep -i "packets transmitted")
echo -e "\n📊 Packet Stats:"
echo "$PACKETS_LINE"

# Check if ping was successful
if echo "$PACKETS_LINE" | grep -q "0 received"; then
  echo "❌ $SITE is not reachable."
else
  echo "✅ $SITE is reachable."
fi
