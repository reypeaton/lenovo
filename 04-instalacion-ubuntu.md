# 04 · Prueba e instalación de Ubuntu Desktop 26.04.1 LTS

## Preparar la USB en Mac

Descarga la [ISO oficial AMD64](https://releases.ubuntu.com/26.04.1/). Compara el resultado siguiente con la entrada del mismo archivo en SHA256SUMS del sitio. Si difieren, vuelve a descargar.

```bash
shasum -a 256 ~/Downloads/ubuntu-26.04.1-desktop-amd64.iso
```

En balenaEtcher elige Flash from file, la ISO, Select target y una USB de 8 GB o más. Verifica la capacidad y pulsa Flash. Se borra la USB. Espera la validación y expúlsala. Si macOS ofrece inicializarla, elige Expulsar.

## Probar sin borrar Windows

1. Con la USB conectada reinicia la ThinkPad y pulsa F12 al aparecer Lenovo. Selecciona la USB UEFI.
2. Elige Try or Install Ubuntu y después **Probar Ubuntu**. Abre Firefox y vuelve a github.com/reypeaton/lenovo.
3. Prueba Wi-Fi, sonido, brillo, cámara, teclado y suspensión al cerrar y abrir la tapa. Comprueba el disco en la terminal.

```bash
lsblk -o NAME,SIZE,MODEL,TYPE,TRAN
```

Si el instalador no ve el SSD o muestra una advertencia sobre RST o BitLocker, detente. Evita cambiar el modo de almacenamiento a ciegas.

## Instalar únicamente si decidiste sustituir Windows

Guarda primero documentos, claves y medios de recuperación necesarios. Desconecta otros discos externos. Si deseas conservar Windows, detente antes del borrado.

1. Abre Instalar Ubuntu. Elige español, Ciudad de México y la distribución de teclado que corresponda al teclado físico. Prueba ñ, @ y acentos.
2. Elige instalación interactiva y selección predeterminada. Con internet puedes habilitar software de terceros para hardware y multimedia.
3. **Borrar disco e instalar Ubuntu elimina Windows, archivos y particiones de recuperación del disco seleccionado.** Confirma el modelo del SSD interno de 512 GB. Si deseas cifrado, elige la opción con contraseña y guarda la frase fuera del equipo.
4. Lee el resumen antes de confirmar. Crea tu usuario, termina la instalación y retira la USB cuando se solicite.

[Guía de instalación de Canonical](https://ubuntu.com/tutorials/install-ubuntu-desktop)

---

[Índice](README.md) · [Siguiente · Primer arranque y actualizaciones](05-configuracion-inicial.md)
