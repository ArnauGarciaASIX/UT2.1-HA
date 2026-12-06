FROM haproxy:2.8-alpine

COPY haproxy.cfg /usr/local/etc/haproxy/haproxy.cfg

# El procés s'executa amb l'usuari sense privilegis "haproxy" (ve creat a la imatge oficial).
# Tots els ports són > 1024, així que no cal root per escoltar-hi.
USER haproxy
EXPOSE 8080 8443 8404
