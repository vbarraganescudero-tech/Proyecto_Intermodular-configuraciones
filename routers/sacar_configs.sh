#!/bin/bash
# Saca la configuración de los 6 routers de Alhena Simulator por SSH/SCP
# y la guarda en una carpeta con la fecha. Se ejecuta en el anfitrión (tu Ubuntu).
# Antes: sudo ip route add 10.0.0.0/8 via 192.168.122.103   (eth2 del FRR)
#        sudo tac_plus -C /etc/tac_plus.conf   (los Cisco usan TACACS para victor)

# Carpeta de destino: Escritorio/Alhena_configs/AAAA-MM-DD
DESTINO="$HOME/Escritorio/Alhena_configs/$(date +%F)"
mkdir -p "$DESTINO"

# Opciones SSH: aceptar la huella la primera vez y no esperar eternamente
OPC="-o StrictHostKeyChecking=accept-new -o ConnectTimeout=5"

# Despacho-1 (Cisco, 10.3.0.1): running-config por SCP con victor
echo "== Despacho-1 (Cisco)"
scp $OPC -O -T victor@10.3.0.1:system:running-config "$DESTINO/despacho1.cfg"

# Despacho-3 (Cisco, 10.1.0.1): igual que el Despacho-1
echo "== Despacho-3 (Cisco)"
scp $OPC -O -T victor@10.1.0.1:system:running-config "$DESTINO/despacho3.cfg"

# Despacho-2 (MikroTik, 10.2.0.1): /export por SSH (victor tiene permiso de lectura)
echo "== Despacho-2 (MikroTik)"
ssh $OPC victor@10.2.0.1 "/export" > "$DESTINO/despacho2.rsc"

# R-Central (VyOS, 10.4.0.1): config.boot y la versión en comandos set
echo "== R-Central (VyOS)"
ssh $OPC vyos@10.4.0.1 "cat /config/config.boot" > "$DESTINO/r-central.config.boot"
ssh $OPC vyos@10.4.0.1 "/opt/vyatta/bin/vyatta-op-cmd-wrapper show configuration commands" > "$DESTINO/r-central.conf"

# z-monitorizacion (Junos, 10.5.0.1): configuración en formato set con victor
echo "== z-monitorizacion (Junos)"
ssh $OPC victor@10.5.0.1 "show configuration | display set | no-more" > "$DESTINO/z-monitorizacion.conf"

# DMZ-Firewall-Internet (FRR, 10.6.0.1): última copia que copia-frr.sh deja en ~/backups de victor en cada wr
echo "== DMZ-Firewall-Internet (FRR)"
ssh $OPC victor@10.6.0.1 'cat ~/backups/frr.conf' > "$DESTINO/dmz-firewall-internet.conf"
# script de arranque del FRR: IP de eth2, NAT y DNS (lo lanza el start command del nodo)
ssh $OPC victor@10.6.0.1 'cat /etc/frr/arranque-nat.sh' > "$DESTINO/dmz-firewall-internet-arranque.sh"

# Resumen: tamaño de cada fichero (si alguno sale con 0 bytes, ese router falló)
echo
ls -l "$DESTINO"
