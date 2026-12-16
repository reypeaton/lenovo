# 01 · Auditoría inicial en Windows 11

Conecta el cargador. Si Windows exige una cuenta de una empresa anterior, documenta la pantalla para el vendedor y detente. No introduzcas tus credenciales personales.

Pulsa **Windows + X → Terminal (Administrador)** y acepta. Si la línea no empieza con PS, abre Windows PowerShell desde la flecha de la barra superior. Copia el bloque completo y pulsa Enter. Solo consulta información.

```powershell
Get-CimInstance Win32_ComputerSystem | Format-List Manufacturer,Model,SystemFamily,@{Name='RAM_GiB';Expression={[math]::Round($_.TotalPhysicalMemory/1GB,1)}}
Get-CimInstance Win32_Processor | Format-List Name,NumberOfCores,NumberOfLogicalProcessors
Get-CimInstance Win32_PhysicalMemory | Format-Table DeviceLocator,Manufacturer,@{Name='GiB';Expression={$_.Capacity/1GB}},ConfiguredClockSpeed
Get-PhysicalDisk | Format-Table FriendlyName,BusType,HealthStatus,@{Name='GB';Expression={[math]::Round($_.Size/1e9)}}
Get-CimInstance Win32_VideoController | Format-List Name,CurrentHorizontalResolution,CurrentVerticalResolution
Get-CimInstance Win32_BIOS | Format-List SMBIOSBIOSVersion,ReleaseDate
Get-CimInstance Win32_OperatingSystem | Format-List Caption,Version
Get-NetAdapter -Physical | Format-Table InterfaceDescription,Status
Get-PnpDevice -PresentOnly | Where-Object {$_.Status -ne 'OK'} | Format-Table Class,FriendlyName,Status
dsregcmd /status | Select-String 'AzureAdJoined|DomainJoined|WorkplaceJoined'
manage-bde -status C:
```

## Compara con el anuncio

| Dato | Resultado esperado |
|---|---|
| CPU | i5-10310U, 4 núcleos y 8 procesadores lógicos |
| RAM | Los módulos suman 16 GiB. El sistema puede mostrar algo menos |
| Disco | Aproximadamente 512 GB comerciales, equivalentes a 477 GiB |
| Pantalla integrada | 1920 × 1080 en resolución recomendada |
| Windows | Windows 11 Pro. Comprueba la activación en Configuración → Sistema → Activación |

Una conexión Ethernet desconectada es normal sin cable. Si aparece RAID, comprueba si Ubuntu detecta el SSD antes de cambiar ajustes. Un YES de una organización desconocida merece aclaración con el vendedor. Todos los campos en NO tampoco descartan un registro en Autopilot.

Prueba cámara, micrófono, bocinas, teclado, TrackPoint, panel táctil, Wi-Fi, Bluetooth, HDMI y cada puerto con accesorios conocidos. Revisa bisagras y pantalla con fondos blanco y negro. Guarda evidencia privada de cualquier defecto antes de modificar el equipo.

---

[Índice](README.md) · [Siguiente · Batería y desgaste del SSD](02-bateria-ssd.md)
