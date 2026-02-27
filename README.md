# Intradia MT5 Copier SLAVE (Tkinter)

Esta versión está reescrita para ser *a prueba de cuelgues*:

- **Nunca** toca Tkinter desde threads (TCP/MT5).
- HUB inbound y status se procesan en el main thread con `after()` y **caps** por tick.
- MT5 corre en un `ThreadPoolExecutor(max_workers=1)` para que la GUI no se congele.
- Captura de errores: Tk callbacks + threads + fatal exceptions → log rotativo.

## Directorios (modo producto)

Esta versión escribe TODO en una carpeta por usuario (no ensucia la carpeta del EXE):

- **Windows**: `%APPDATA%\Intradia\Slave\`
  - `data\settings.json`
  - `data\mapping.json`
  - `logs\slave.log`

> En el primer arranque, si no existe `settings.json`, se crea automáticamente (con plantilla).

## Ejecutar
1. `INSTALL_DEPS.bat`
2. `RUN_SLAVE.bat`

## Logs
- `%APPDATA%\Intradia\Slave\logs\slave.log`

## Settings
- `%APPDATA%\Intradia\Slave\data\settings.json`

## Updater (server-authoritative + firmado)

En `settings.json`:

```json
"update": {
  "enabled": true,
  "manifest_url": "https://TU_DOMINIO/updates/slave/manifest.json",
  "public_key_b64": "<ED25519_PUBLIC_KEY_BASE64>"
}
```

El manifest debe devolver:

```json
{
  "version": "1.0.1",
  "url": "https://.../mt5_slave.exe",
  "sha256": "<sha256_del_exe>",
  "sig_b64": "<firma_ed25519_base64_de 'version|sha256|url'>"
}
```

## Compilar .EXE

1) Crear venv e instalar deps:

```bat
py -m venv .venv
.\.venv\Scripts\activate
pip install -U pip
pip install -r requirements.txt
pip install pyinstaller
```

2) Compilar:

```bat
build_exe.bat
```

Salida:

`dist\mt5_slave.exe`

## Compilar instalador (Inno Setup)

1) Instalar Inno Setup 6
2) Compilar el exe (paso anterior)
3) Ejecutar:

```bat
build_installer.bat
```
