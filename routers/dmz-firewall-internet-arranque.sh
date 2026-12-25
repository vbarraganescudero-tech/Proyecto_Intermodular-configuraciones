#!/bin/sh
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
exec > /tmp/arranque-nat.log 2>&1
# eth2 → NAT: IP fija y ruta por defecto hacia internet
ip addr add 192.168.122.103/24 dev eth2
ip link set eth2 up
ip route add default via 192.168.122.1 dev eth2
# activar el reenvío de paquetes (IPv4 e IPv6)
sysctl -w net.ipv4.ip_forward=1
sysctl -w net.ipv6.conf.all.forwarding=1
# NAT: lo que sale a internet desde 10.0.0.0/8 sale con la IP del FRR
(sleep 15; iptables -t nat -A POSTROUTING -s 10.0.0.0/8 -o eth2 -j MASQUERADE) &
# DNS: los dos de Alhena
echo "nameserver 10.1.255.253" > /etc/resolv.conf
echo "nameserver 10.3.255.253" >> /etc/resolv.conf
echo "search alhena.com" >> /etc/resolv.conf
# script que copia el frr.conf a /home/victor/backups en cada wr
nohup /usr/local/bin/copia-frr.sh > /dev/null 2>&1 &
