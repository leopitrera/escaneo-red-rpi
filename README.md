# Escaneo de Red Local — Raspberry Pi / Linux

Herramienta para descubrir todos los equipos conectados a la red local y mostrarlos en una tabla con **IP, MAC y fabricante**.

## Instalación rápida

Ejecuta este único comando en la Raspberry Pi:

```bash
curl -sSL https://raw.githubusercontent.com/masespacio/escaneo-red-rpi/main/install.sh | bash
```

Esto instala `arp-scan`, actualiza la base de datos de fabricantes, crea el script y añade un icono en el escritorio.

---

## Instalación manual paso a paso

### 1. Instalar arp-scan

```bash
sudo apt update
sudo apt install arp-scan
```

### 2. Actualizar base de datos de fabricantes (OUI)

```bash
sudo get-oui -v
sudo chmod 644 /usr/share/arp-scan/ieee-oui.txt
sudo chmod 755 /usr/share/arp-scan/
```

### 3. Crear el script

```bash
nano ~/escanear_red.sh
```

Pega este contenido:

```bash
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
```

```bash
chmod +x ~/escanear_red.sh
```

### 4. Crear acceso directo en el escritorio

```bash
nano ~/Desktop/escanear_red.desktop
```

Pega este contenido:

```
[Desktop Entry]
Name=Escanear Red
Exec=bash -c "~/escanear_red.sh"
Terminal=true
Type=Application
Icon=network-wired
```

```bash
chmod +x ~/Desktop/escanear_red.desktop
```

---

## Uso

```bash
~/escanear_red.sh
```

Salida esperada:

```
Escaneando red local...

IP               MAC                  FABRICANTE
---------------------------------------------------------------
192.168.1.1      44:ad:b1:df:67:69    Cisco Systems, Inc
192.168.1.6      18:e8:29:4a:96:8b    Samsung Electronics
192.168.1.50     dc:a6:32:41:bf:c6    Raspberry Pi Foundation
```

---

## Problemas frecuentes

| Problema | Solución |
|---|---|
| `arp-scan: command not found` | `sudo apt install arp-scan` |
| `Permission denied` en ieee-oui.txt | `sudo chmod 644 /usr/share/arp-scan/ieee-oui.txt` |
| Fabricantes aparecen como `(Unknown)` | `sudo get-oui -v` y usar `--ouifile=` en el script |
| El `.desktop` da error en `Exec` | No incrustar el comando en `Exec`; llamar al script |
