# 05 · Primer arranque y actualizaciones

Abre la terminal con Ctrl + Alt + T. Al escribir la contraseña de sudo no aparecen caracteres. Revisa las operaciones antes de aceptarlas.

```bash
cat /etc/os-release
sudo apt update && sudo apt upgrade
sudo snap refresh
```

Reinicia desde el menú. Conecta el cargador y consulta el firmware disponible.

```bash
fwupdmgr get-devices
fwupdmgr refresh
fwupdmgr get-updates
```

Revisa si aparecen BIOS o Thunderbolt. Con respaldo y alimentación estable, aplica las actualizaciones ofrecidas desde la aplicación de firmware. No interrumpas el proceso. La ausencia de resultados puede indicar que el fabricante no publica actualizaciones por este medio.

Vuelve a probar audio, suspensión y Wi-Fi. Si algo falla, registra el modelo y controlador con este comando.

```bash
lspci -nnk
```

---

[Índice](README.md) · [Siguiente · Aplicaciones de trabajo](06-aplicaciones.md)
