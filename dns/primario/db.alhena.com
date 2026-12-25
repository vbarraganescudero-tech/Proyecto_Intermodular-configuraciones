$ORIGIN .
$TTL 86400	; 1 day
alhena.com		IN SOA	ns1.alhena.com. admin.alhena.com. (
				2026122362 ; serial
				28800      ; refresh (8 hours)
				7200       ; retry (2 hours)
				2419200    ; expire (4 weeks)
				86400      ; minimum (1 day)
				)
			NS	ns1.alhena.com.
			NS	ns2.alhena.com.
$ORIGIN _tcp.alhena.com.
_dns-exporter		SRV	0 0 9119 dns-exporter.alhena.com.
_grafana		SRV	0 0 3000 grafana.alhena.com.
_kea-exporter		SRV	0 0 9547 kea-exporter.alhena.com.
_prometheus		SRV	0 0 9090 prometheus.alhena.com.
_snmp-exporter		SRV	0 0 9116 snmp-exporter.alhena.com.
$ORIGIN _udp.alhena.com.
_dhcp			SRV	0 0 67 dhcp-primario.alhena.com.
			SRV	0 0 67 dhcp-secundario.alhena.com.
_dhcpv6			SRV	0 0 547 dhcp-primario.alhena.com.
			SRV	0 0 547 dhcp-secundario.alhena.com.
_domain			SRV	0 0 53 ns1.alhena.com.
			SRV	0 0 53 ns2.alhena.com.
$ORIGIN alhena.com.
$TTL 600	; 10 minutes
adm-jefe		A	10.3.20.1
			DHCID	( AAEBdrU0nec9tmkvmwrmFweWFdVjh2tLQ2OJyhZXZV9K
				9Ic= ) ; 1 1 32
age-nerea		A	10.2.10.1
			DHCID	( AAEBHtTYAdoqHFtFhY+o4xk9krjmPhug4zYU7kuHh3TF
				zU4= ) ; 1 1 32
$TTL 86400	; 1 day
controlador		CNAME	prometheus
despacho1		A	10.2.0.1
despacho2		A	10.3.0.1
despacho3		A	10.1.0.1
dhcp-primario		A	10.4.255.254
			AAAA	2021:16:17:4::255:254
dhcp-secundario		A	10.2.255.254
			AAAA	2021:16:17:2::255:254
dns			CNAME	ns1
dns-exporter		A	10.5.0.15
$TTL 600	; 10 minutes
ger-victor		A	10.1.40.2
			DHCID	( AAEB/btOmahzH+D5TCnqWUMZvef8eLs+JsuuBrK5X8Jp
				LL0= ) ; 1 1 32
$TTL 86400	; 1 day
grafana			A	10.5.0.11
$TTL 600	; 10 minutes
inf-david		A	10.3.30.1
			DHCID	( AAEBw0vr6uhZJH6OitEY0Ofb33fJ8eOg+pw1m9n/YxFS
				Gk0= ) ; 1 1 32
inf-honorio		A	10.4.30.1
			DHCID	( AAEB/25YKMjdKeScXoRBm9bR6m3ItnXmuF79Kc///tWE
				CVY= ) ; 1 1 32
inf-veronica		A	10.2.30.1
			DHCID	( AAEBzOIAxnjBzpoqY+rao6+8kO0Ymlp4aVInWs/Vfe7a
				e30= ) ; 1 1 32
$TTL 86400	; 1 day
kea-exporter		A	10.5.0.14
monitor			CNAME	grafana
ns1			A	10.1.255.253
			AAAA	2021:16:17:1::255:253
ns2			A	10.3.255.253
			AAAA	2021:16:17:3::255:253
$TTL 1333	; 22 minutes 13 seconds
pc6-2021-16-17-2--30-2	AAAA	2021:16:17:2::30:2
			DHCID	( AAIB80cJ0dq/jHj2d7VNSVnM/qurbC3e95vCIKLK/nbQ
				1K4= ) ; 2 1 32
pc6-2021-16-17-4--30-2	AAAA	2021:16:17:4::30:2
			DHCID	( AAIBBE6gORbD3OHpzTVK+7fR8E1Cwq3ZJGCavgF0lJar
				rB4= ) ; 2 1 32
$TTL 86400	; 1 day
prometheus		A	10.5.0.10
r-central		A	10.4.0.1
snmp-exporter		A	10.5.0.12
z-monitorizacion	A	10.5.0.1
