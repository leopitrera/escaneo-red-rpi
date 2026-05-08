#!/bin/bash
set -e

echo ""
echo "=== Instalador: Escaneo de Red Local ==="
echo ""

# 1. Instalar arp-scan
echo "[1/5] Instalando arp-scan..."
sudo apt update -qq
sudo apt install -y arp-scan

# 2. Actualizar base de datos OUI de fabricantes
echo "[2/5] Actualizando base de datos de fabricantes (OUI)..."
sudo get-oui -v

# 3. Corregir permisos de la base de datos
echo "[3/5] Ajustando permisos..."
sudo chmod 644 /usr/share/arp-scan/ieee-oui.txt
sudo chmod 755 /usr/share/arp-scan/

# 4. Crear el script de escaneo
echo "[4/5] Creando script ~/escanear_red.sh..."
cat > ~/escanear_red.sh << 'EOF'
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
EOF
chmod +x ~/escanear_red.sh

# 5. Crear acceso directo en el escritorio
echo "[5/5] Creando acceso directo en el escritorio..."
mkdir -p ~/Desktop
cat > ~/Desktop/escanear_red.desktop << 'EOF'
[Desktop Entry]
Name=Escanear Red
Exec=bash -c "~/escanear_red.sh"
Terminal=true
Type=Application
Icon=network-wired
EOF
chmod +x ~/Desktop/escanear_red.desktop

echo ""
echo "=== Instalacion completada ==="
echo "Puedes ejecutar el escaneo con:  ~/escanear_red.sh"
echo "O haciendo doble clic en el icono del escritorio."
echo ""
