# 08 · QGIS, GDAL y PostGIS

### Cartografía de escritorio

```bash
sudo apt update && sudo apt install qgis gdal-bin
gdalinfo --version
```

Abre QGIS y arrastra una copia de un GeoTIFF o GeoJSON. Comprueba el sistema de coordenadas de la capa antes de medir. Para curvas de nivel usa un modelo de elevación, verifica las unidades verticales y busca Curvas de nivel en la caja de herramientas de Procesos.

### Base espacial local opcional

En una instalación nueva, ejecuta una sola vez. Si ya existe el rol o la base, revisa lo que tienes antes de continuar.

```bash
sudo apt install postgresql postgis postgresql-postgis
sudo systemctl start postgresql
sudo -u postgres createuser "$USER"
sudo -u postgres createdb -O "$USER" territorio
sudo -u postgres psql -d territorio -c 'CREATE EXTENSION postgis;'
psql -d territorio -c 'SELECT PostGIS_Version();'
```

Si falta el paquete de extensiones, busca el que corresponda a la versión instalada del servidor.

```bash
apt-cache search '^postgresql-[0-9]+-postgis-3$'
```

En QGIS crea una conexión PostgreSQL local con base territorio, puerto 5432 y el usuario de Linux. Usa el directorio de sockets /var/run/postgresql como host. Prueba la conexión antes de importar capas.

---

[Índice](README.md) · [Siguiente · Escritorio y teclado](09-personalizacion.md)
