# 02 · Batería y desgaste del SSD

En PowerShell como administrador, genera y abre un informe local.

```powershell
$informe = Join-Path $env:TEMP 'bateria-t14.html'
powercfg /batteryreport /output "$informe"
if ($LASTEXITCODE -eq 0) { Start-Process $informe }
```

En **Installed batteries** apunta Design Capacity, Full Charge Capacity y Cycle Count. Divide la segunda cifra entre la primera y multiplica por 100. Por ejemplo, 40 000 / 50 000 equivale al 80 % de capacidad conservada. Un guion en ciclos significa dato desconocido. Compara con lo prometido por el vendedor y prueba el equipo desconectado.

```powershell
Get-PhysicalDisk | Get-StorageReliabilityCounter | Format-List Temperature,PowerOnHours,Wear,ReadErrorsUncorrected,WriteErrorsUncorrected
```

Wear indica porcentaje consumido cuando el controlador lo reporta. Un campo vacío no acredita desgaste cero. Las horas corresponden al disco, que pudo ser sustituido. Si hay errores sin corregir, revisa el diagnóstico Lenovo antes de instalar.

## Segunda lectura desde Probar Ubuntu

Con internet, abre Ctrl + Alt + T. En la sesión de prueba, los paquetes instalados son temporales.

```bash
sudo apt update && sudo apt install smartmontools
sudo smartctl --scan
```

Solo si aparece /dev/nvme0, ejecuta este bloque. Si cambia la ruta, sustituye el dispositivo.

```bash
sudo smartctl -a /dev/nvme0 | grep -Ei 'Critical Warning|Temperature|Available Spare|Percentage Used|Data Units Written|Power Cycles|Power On Hours|Unsafe Shutdowns|Media and Data Integrity Errors'
```

Busca Critical Warning igual a 0 y cero errores de integridad. Si hay alertas, conserva evidencia y consulta al vendedor. Un apagado inseguro aislado no demuestra una falla.

[Microsoft sobre los indicadores del disco](https://learn.microsoft.com/en-us/powershell/module/storage/get-storagereliabilitycounter)

---

[Índice](README.md) · [Siguiente · Diagnóstico Lenovo y BIOS](03-bios.md)
