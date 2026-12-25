# Alhena Simulator en GNS3

Ficheros de configuración de la infraestructura de red de la agencia Alhena Viajes,
montada en GNS3 (proyecto intermodular de 2º ASIR, IES Ilíberis).

| Carpeta | Contenido |
|---|---|
| `routers/` | Configuración de los 5 routers (VyOS, Cisco, MikroTik y Junos) y el script que la saca |
| `kea/primario/`, `kea/secundario/` | Kea DHCPv4/DHCPv6 en alta disponibilidad, D2 (DDNS), Control Agent y Edit config |
| `dns/primario/`, `dns/secundario/` | BIND9: zonas de alhena.com y sus inversas IPv4/IPv6 |
| `monitorizacion/` | prometheus.yml, arranque de los exporters de Kea y Edit config del dns-exporter |

Las claves se han sustituido por marcadores (por ejemplo `<CLAVE_TSIG>`).
