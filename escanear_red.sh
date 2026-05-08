#!/bin/bash
echo ""
echo "Escaneando red local..."
echo ""
sudo arp-scan --localnet --ouifile=/usr/share/arp-scan/ieee-oui.txt | sort -t . -k4 -n | awk '
BEGIN{printf "%-16s %-20s %s\n", "IP", "MAC", "FABRICANTE";
      print "---------------------------------------------------------------"}
/^[0-9]/{printf "%-16s %-20s %s\n", $1, $2, $3}'
echo ""
echo "Pulsa Enter para cerrar..."
read
