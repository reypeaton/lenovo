# 11 · Respaldos y mantenimiento

## Cada semana

Configura Copias de seguridad (Déjà Dup) con destino externo. Incluye documentos, proyectos, capas, fotografías y bibliotecas de investigación. Comprueba las exclusiones. Restaura un archivo en otra carpeta y ábrelo.

Si creaste la base territorio, expórtala antes del respaldo y confirma que el archivo esté incluido.

```bash
mkdir -p ~/Respaldos
archivo="$HOME/Respaldos/territorio-$(date +%Y%m%d-%H%M%S).dump"
pg_dump -Fc territorio -f "$archivo" && pg_restore --list "$archivo" | head
```

El listado comprueba que se puede leer el índice. Para validar la recuperación completa, ensaya una restauración en una base aparte.

## Cada mes

```bash
sudo apt update && sudo apt upgrade
df -h /
systemctl --failed
systemctl status fstrim.timer --no-pager
```

Repite la lectura del SSD y batería del capítulo 2 y compara con tu registro inicial. Si aparecen errores de integridad, prioriza el respaldo. Mantén la USB de Ubuntu para recuperación y guarda las claves de cifrado fuera del equipo. Nunca publiques informes completos en GitHub.

---

[Índice](README.md)
