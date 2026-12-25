#!/bin/sh
# Exporter del Kea 1: espera a que su Control Agent responda y luego arranca en el puerto 9547
( until curl -s -o /dev/null http://10.4.255.254:8000/; do sleep 5; done
kea-exporter --address 0.0.0.0 --port 9547 http://10.4.255.254:8000 ) > /tmp/kea1.log 2>&1 &

# Exporter del Kea 2: lo mismo, en el puerto 9548
( until curl -s -o /dev/null http://10.2.255.254:8000/; do sleep 5; done
kea-exporter --address 0.0.0.0 --port 9548 http://10.2.255.254:8000 ) > /tmp/kea2.log 2>&1 &
