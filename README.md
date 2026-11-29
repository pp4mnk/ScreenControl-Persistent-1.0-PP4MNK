# 🖥️ ScreenControl-Persistent 1.0 — by PP4MNK

![Version](https://img.shields.io/badge/version-1.0-blue)
![Platform](https://img.shields.io/badge/platform-Puppy%20Linux-orange)
![Package](https://img.shields.io/badge/package-PET-green)
![Author](https://img.shields.io/badge/author-PP4MNK-purple)

**Persistent brightness and color temperature control for Puppy Linux.**

**Control persistente del brillo y la temperatura de color para Puppy Linux.**

[🇬🇧 English](#english) | [🇪🇸 Español](#espanol)

---

<a id="english"></a>

## 🇬🇧 English

### 📖 Overview

**ScreenControl-Persistent 1.0 — by PP4MNK** is a lightweight utility designed to make screen brightness and color temperature settings persistent in Puppy Linux, with particular attention to F96CE_XFCE_FUSILLI.

Instead of manually readjusting your display after every reboot or X server restart, the utility saves your preferred settings and automatically restores them when the graphical session starts.

It integrates brightness and color temperature control through `xrandr`, retaining the existing icon and slider-based interface. Its design prioritizes simplicity, low resource consumption and compatibility with older computers.

### ✨ Main features

- Brightness adjustment from 10% to 100%.
- Color temperature adjustment from 2400 K to 6500 K.
- Automatic saving of display preferences.
- Automatic restoration after reboot or X server restart, provided the settings have been saved persistently.
- Retains the existing icon and slider interface.
- Unified display adjustment through `xrandr`.
- No Python dependency.
- No additional continuously running background process required.
- No need to manually modify `/root/Startup`.
- Backup of affected original components.
- PET package for straightforward installation.
- Uninstallation through Puppy Package Manager.

### 🎛️ Display controls

| Setting | Range | Purpose |
| --- | --- | --- |
| Brightness | 10–100% | Adjust perceived screen brightness |
| Color temperature | 2400–6500 K | Adjust the screen from warmer to more neutral tones |
| Persistence | Automatic | Retain the selected preferences |
| Restoration | Graphical session startup | Reapply the saved configuration |

Lower color temperatures produce warmer, more reddish tones, while higher values produce more neutral or cooler tones. The temperature is approximated through RGB adjustments rather than measured or calibrated color output.

### 📦 Installation

1. Obtain `ScreenControl-Persistent-1.0-PP4MNK.pet`.
2. Open the PET package by double-clicking it in your file manager.
3. Confirm the installation when prompted by Puppy Linux.
4. Open the existing screen control interface and adjust the brightness and color temperature.
5. If running in PUPMODE=13, use Save2Flash to commit the changes to your persistent storage.
6. Restart the graphical session or reboot to verify that the selected values are restored.

A manual installation from a terminal is also possible on Puppy systems providing the `petget` command:

```bash
petget ./ScreenControl-Persistent-1.0-PP4MNK.pet
```

### ⚙️ How it works

The utility uses `xrandr` to apply software-based brightness and RGB gamma adjustments. Whenever the user changes the supported display preferences, the configuration is saved for subsequent graphical sessions. The saved values are then reapplied automatically during session initialization.

```text
User adjusts display settings
           |
           v
Apply brightness and RGB adjustments
           |
           v
Save preferences
           |
           v
Restore preferences at next graphical startup
```

This approach does not require a dedicated Python application or an additional resident monitoring service.

### 🐶 Puppy Linux persistence and PUPMODE=13

Puppy Linux may keep filesystem changes in RAM before committing them to a savefile or savefolder.

If your system uses PUPMODE=13, the application can save its preferences within the current session, but Puppy must also commit those changes to persistent storage for them to survive a reboot.

Use the Save2Flash icon or run:

```bash
save2flash
```

Wait for the save operation to finish before rebooting. If you intentionally discard session changes or boot without persistent storage, settings may not survive.

### 🔧 Requirements and compatibility

- Puppy Linux or a compatible derivative with PET package support.
- An X11 graphical session.
- `xrandr` and a display driver supporting the required RandR adjustments.
- The existing compatible screen control interface and its dependencies.
- Persistent storage if preferences must survive a reboot.

Check whether `xrandr` is available:

```bash
command -v xrandr
xrandr --query
```

| Environment | Compatibility status |
| --- | --- |
| F96CE_XFCE_FUSILLI | Primary target; runtime verification pending |
| Other X11-based Puppy derivatives | Potentially compatible; not verified |
| EasyOS and other Linux distributions | Not verified |
| Wayland | Not supported by this X11-based approach |

### 🚀 Advantages

- Avoids repeated manual screen adjustments.
- Lightweight design suitable for older hardware.
- No additional resident service consuming resources continuously.
- Convenient for users who prefer a consistent screen appearance.
- Integrates with the Puppy Linux package management workflow.
- Software-based adjustment does not require access to physical monitor buttons.

### ⚠️ Limitations

`xrandr` brightness is a software adjustment, not necessarily physical backlight control. It does not guarantee reduced monitor power consumption. RGB-based temperature adjustments are approximate and are not intended for professional color calibration.

Other applications such as Redshift, Night Light or gamma adjustment tools may override the selected values. Multi-monitor behavior and compatibility with different graphics drivers have not been verified.

### 🛠️ Troubleshooting

| Problem | Suggested check |
| --- | --- |
| Settings disappear after reboot | Commit changes with Save2Flash if using PUPMODE=13 |
| Brightness does not change | Check `xrandr --query` and driver support |
| Color settings are overridden | Check for other active color adjustment tools |
| Settings are not restored after restarting X | Check session initialization and report the issue |
| Package fails to install | Verify PET support and required dependencies |

### 🗑️ Uninstallation

Open Puppy Package Manager, locate ScreenControl-Persistent and uninstall it. The package includes a backup of affected original components. If necessary, use that backup to recover the original configuration. Restart the graphical session and verify that the original controls work correctly.

### 📝 Changelog

#### Version 1.0

- Initial release.
- Persistent brightness and color temperature preferences.
- Automatic restoration of saved display settings.
- Unified `xrandr` adjustment mechanism.
- PET installation and backup support.

---

<a id="espanol"></a>

## 🇪🇸 Español

### 📖 Descripción general

**ScreenControl-Persistent 1.0 — by PP4MNK** es una utilidad ligera diseñada para conservar los ajustes de brillo y temperatura de color en Puppy Linux, especialmente en F96CE_XFCE_FUSILLI.

En lugar de volver a configurar manualmente la pantalla después de cada reinicio del equipo o del servidor gráfico X, la utilidad guarda los valores seleccionados y los recupera automáticamente al iniciar la sesión gráfica.

Unifica los ajustes mediante `xrandr`, conservando el icono y la interfaz de deslizadores existentes. Su diseño prioriza la sencillez, el bajo consumo de recursos y el uso en equipos antiguos.

### ✨ Características principales

- Ajuste de brillo entre el 10 % y el 100 %.
- Ajuste de temperatura de color entre 2400 K y 6500 K.
- Guardado automático de las preferencias de pantalla.
- Restauración automática tras reiniciar el equipo o el servidor X, siempre que se hayan guardado los cambios de forma persistente.
- Conservación del icono y de la interfaz de deslizadores existentes.
- Control unificado mediante `xrandr`.
- Sin dependencia de Python.
- Sin necesidad de un proceso residente adicional.
- Sin necesidad de modificar manualmente `/root/Startup`.
- Copia de seguridad de los componentes originales afectados.
- Instalación sencilla mediante paquete PET.
- Desinstalación mediante Puppy Package Manager.

### 🎛️ Controles de pantalla

| Parámetro | Rango | Función |
| --- | --- | --- |
| Brillo | 10–100 % | Ajustar el brillo percibido de la pantalla |
| Temperatura de color | 2400–6500 K | Ajustar tonalidades cálidas o más neutras |
| Persistencia | Automática | Conservar las preferencias seleccionadas |
| Restauración | Inicio de sesión gráfica | Recuperar los valores guardados |

Las temperaturas bajas generan tonalidades más cálidas y rojizas, mientras que las altas producen tonalidades más neutras o frías. La temperatura se aproxima mediante ajustes RGB, sin realizar una calibración física del monitor.

### 📦 Instalación

1. Obtén el archivo `ScreenControl-Persistent-1.0-PP4MNK.pet`.
2. Haz doble clic sobre el paquete desde el gestor de archivos.
3. Confirma la instalación cuando Puppy Linux lo solicite.
4. Abre la interfaz habitual de control de pantalla y ajusta el brillo y la temperatura de color.
5. Si utilizas PUPMODE=13, ejecuta Save2Flash para guardar los cambios de forma persistente.
6. Reinicia el servidor gráfico o el equipo para comprobar que se recuperan los valores seleccionados.

También puedes instalarlo desde una terminal en sistemas Puppy que dispongan de `petget`:

```bash
petget ./ScreenControl-Persistent-1.0-PP4MNK.pet
```

### ⚙️ Funcionamiento interno

La utilidad emplea `xrandr` para aplicar ajustes de brillo por software y correcciones gamma RGB. Al modificar los parámetros compatibles, las preferencias se guardan para las siguientes sesiones gráficas. Durante la inicialización de la sesión se recuperan y aplican los valores guardados.

```text
El usuario ajusta la pantalla
           |
           v
Aplicación del brillo y ajustes RGB
           |
           v
Guardado de preferencias
           |
           v
Restauración en el siguiente inicio gráfico
```

Este sistema evita la necesidad de utilizar una aplicación Python o un servicio adicional de monitorización permanente.

### 🐶 Persistencia en Puppy Linux y PUPMODE=13

Puppy Linux puede mantener los cambios del sistema de archivos en RAM antes de escribirlos en el savefile o savefolder.

En PUPMODE=13, aunque la aplicación guarde sus preferencias durante la sesión, es necesario que Puppy confirme esos cambios en el almacenamiento persistente para conservarlos tras reiniciar.

Utiliza el icono Save2Flash o ejecuta:

```bash
save2flash
```

Espera a que termine el guardado antes de reiniciar. Si descartas los cambios de la sesión o arrancas sin almacenamiento persistente, las preferencias pueden perderse.

### 🔧 Requisitos y compatibilidad

- Puppy Linux o una distribución compatible con paquetes PET.
- Sesión gráfica X11.
- `xrandr` y un controlador gráfico compatible con los ajustes RandR necesarios.
- Interfaz de control de pantalla existente y sus dependencias.
- Almacenamiento persistente para conservar los ajustes tras reiniciar.

Para comprobar la disponibilidad de `xrandr`:

```bash
command -v xrandr
xrandr --query
```

| Entorno | Estado de compatibilidad |
| --- | --- |
| F96CE_XFCE_FUSILLI | Objetivo principal; pendiente de verificación en ejecución |
| Otros Puppy Linux con X11 | Potencialmente compatibles; no verificados |
| EasyOS y otras distribuciones Linux | No verificados |
| Wayland | No compatible con este método basado en X11 |

### 🚀 Ventajas

- Evita configurar repetidamente la pantalla.
- Diseño ligero, adecuado para equipos antiguos.
- Sin consumo continuo de recursos por un servicio residente adicional.
- Facilita mantener una apariencia visual constante.
- Integración con el sistema de paquetes de Puppy Linux.
- Permite ajustar la imagen sin utilizar los botones físicos del monitor.

### ⚠️ Limitaciones

El brillo de `xrandr` se ajusta por software y no implica necesariamente modificar la retroiluminación física ni reducir el consumo eléctrico del monitor. La temperatura de color mediante RGB es aproximada y no sustituye una calibración profesional.

Redshift, Night Light u otras herramientas de ajuste gamma pueden sobrescribir los valores seleccionados. El comportamiento con varios monitores y diferentes controladores gráficos no ha sido verificado.

### 🛠️ Solución de problemas

| Problema | Posible solución |
| --- | --- |
| Se pierden los ajustes al reiniciar | Ejecutar Save2Flash si se utiliza PUPMODE=13 |
| El brillo no cambia | Comprobar `xrandr --query` y el controlador gráfico |
| Se modifican solos los colores | Comprobar si existen otras herramientas de ajuste activas |
| No se restauran los valores al reiniciar X | Revisar la inicialización de sesión y comunicar el problema |
| Error al instalar | Comprobar la compatibilidad PET y las dependencias |

### 🗑️ Desinstalación

Abre Puppy Package Manager, localiza ScreenControl-Persistent y desinstálalo. El paquete incluye una copia de seguridad de los componentes originales afectados. Si fuera necesario, utiliza dicha copia para recuperar la configuración original. Reinicia la sesión gráfica y comprueba el funcionamiento de los controles originales.

### 📝 Historial de versiones

#### Versión 1.0

- Primera versión.
- Persistencia de brillo y temperatura de color.
- Restauración automática de preferencias.
- Control unificado mediante `xrandr`.
- Instalación PET y copia de seguridad.

---

## 👨‍💻 Author / Autor

**PP4MNK**

- GitHub: https://github.com/pp4mnk
- SourceForge: https://sourceforge.net/u/pp4mnk/profile

## 🤝 Feedback / Colaboración

Bug reports, suggestions and compatibility test results are welcome through GitHub Issues. Please include your Linux distribution, version, window manager, graphics hardware and a description of the problem.

Se agradecen los informes de errores, sugerencias y pruebas de compatibilidad a través de GitHub Issues. Incluye la distribución, versión, gestor de ventanas, hardware gráfico y una descripción del problema.

## 📄 License / Licencia

See the repository's LICENSE file, if provided. / Consulta el archivo LICENSE del repositorio, si está disponible.

---

**ScreenControl-Persistent 1.0 — by PP4MNK**

*Lightweight. Simple. Persistent.*

*Ligero. Sencillo. Persistente.*
