#!/bin/sh
# Arranca kea-dhcp6 al levantar la red (lo llama "up" en /etc/network/interfaces).
# Si el nodo se recrea y el programa no esta instalado, usa la copia guardada en /etc/kea.
BIN=/usr/sbin/kea-dhcp6
[ -x "$BIN" ] || BIN=/etc/kea/kea-dhcp6.bin
mkdir -p /run/kea /var/log/kea
pgrep -x kea-dhcp6 >/dev/null && exit 0
setsid sh -c "
  sleep 6
  if $BIN -t /etc/kea/kea-dhcp6.conf >/var/log/kea/check6.log 2>&1; then
    exec $BIN -c /etc/kea/kea-dhcp6.conf >>/var/log/kea/kea-dhcp6.log 2>&1
  fi
" >/dev/null 2>&1 &
exit 0
