# Pi Roam Desktop (Linux)

Cliente de escritorio **no oficial** para Linux de [Pi Roam](https://github.com/earendil-works/pi/), escrito en Blood sobre GTK4 y WebKitGTK 6. Es una ventana nativa para la interfaz web: Pi Roam tiene que estar **instalado previamente** en el equipo.

## Binario precompilado (x86_64)

Descarga `pi-roam-desktop-<versión>-linux-x86_64.tar.gz` desde [Releases](https://github.com/semoac/pi-roam-blood/releases), descomprímelo y ejecuta `./install.sh`. No necesita `blood` ni `clang`, solo Pi Roam, GTK4, WebKitGTK 6, libsoup 3, glibc 2.34 o superior y una CPU x86-64-v3.

## Requisitos para compilar

- Pi Roam instalado.
- `blood` 0.0.28.
- `clang` 16 o superior.
- Bibliotecas de ejecución de GTK4 (`gtk4`) y WebKitGTK 6 (`webkitgtk6.0`).

`vendor/lib` contiene *linker scripts* que apuntan a `/usr/lib64`, así que se asume una distribución con el esquema de Fedora.

## Instalación

```sh
./install.sh
```

No usa `sudo`. Compila la aplicación e instala:

- el binario en `~/.local/bin/pi-roam-desktop`;
- el lanzador y el icono en `~/.local/share` (o `$XDG_DATA_HOME`).

Para desinstalar:

```sh
./install.sh --uninstall
```

## Uso

Abre **Pi Roam** desde el menú de aplicaciones o ejecuta:

```sh
~/.local/bin/pi-roam-desktop
```

| Atajo | Acción |
| --- | --- |
| `Ctrl+R` | Recargar |
| `Ctrl++` / `Ctrl+-` | Aumentar / reducir zoom |
| `Ctrl+0` | Restablecer zoom |
| `F11` | Pantalla completa |
| `Ctrl+Q` | Salir |

## Depuración

```sh
PI_ROAM_DEBUG=1 ~/.local/bin/pi-roam-desktop
```
