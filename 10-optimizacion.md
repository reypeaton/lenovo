# 10 · Autonomía, memoria y temperatura

Comienza con el perfil equilibrado en Configuración → Energía. Para medir autonomía, fija el brillo, desconecta el cargador y registra cuánto baja la carga en 30 minutos de uso habitual. Repite con ahorro de energía y la misma carga de trabajo.

```bash
upower -e | grep battery | while read -r bateria; do upower -i "$bateria"; done
free -h
swapon --show
df -h /
```

Distingue percentage (carga actual) de capacity (capacidad conservada). En free observa la columna available. La memoria destinada a caché puede liberarse.

Para identificar procesos persistentes y revisar temperatura durante el trabajo, usa este bloque.

```bash
sudo apt install lm-sensors
sensors
ps -eo comm,%cpu,%mem --sort=-%cpu | head -15
```

Si el equipo se calienta en reposo, espera a que terminen las actualizaciones y repite la lectura. Comprueba ventilación y procesos antes de modificar servicios de energía.

---

[Índice](README.md) · [Siguiente · Respaldos y mantenimiento](11-mantenimiento.md)
