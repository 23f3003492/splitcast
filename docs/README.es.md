<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Solo 266 KB."></a>
</p>

<p align="center">
  <b>Escucha el sonido de tu PC en hasta ocho auriculares a la vez, con una app más pequeña que tu selfi.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Descargar para Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <b>Español</b> · <a href="README.pt-BR.md">Português</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. Eso es todo.

<img src="size.svg" width="640" alt="Tamaño de descarga: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Un solo archivo. Sin instalador, sin controladores, sin reiniciar y sin cuenta.

## Noche de cine, sin compartir auricular

Un portátil, dos personas y dos pares de auriculares. Windows solo envía el sonido a uno. Splitcast lo envía a los dos,
o a los ocho.

- 🎧 **Cualquier auricular.** Bluetooth, con cable o USB, de cualquier marca.
- 🎚️ **Cada uno con su volumen.** Alto para ti, bajo para los demás.
- ⏱️ **Todos a la vez.** Nadie oye el chiste antes de tiempo.
- 🌙 **Habitación en silencio.** Silencia el PC y los demás siguen escuchando.
- 🔒 **Privado.** Gratis, sin cuenta y sin conexión.
- ⌨️ **Para todos.** Se maneja con el teclado y habla con los lectores de pantalla.

## Instalación

Elige la opción que prefieras. Es la misma aplicación y ninguna necesita permisos de administrador.

### winget

```powershell
winget install Splitcast.Splitcast
```

Después abre una terminal nueva y escribe `splitcast`.

### Descarga directa

**[Descarga Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** y ábrelo. No hay nada que instalar.

> [!TIP]
> Puede que Windows diga que no reconoce la aplicación. Lo muestra con cualquier programa nuevo sin un certificado de
> pago; no significa que haya encontrado algo. Elige **Más información** y luego **Ejecutar de todas formas**.

### Con acceso en el menú Inicio

Pega esto en PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Actualizar · Desinstalar

| | Actualizar | Desinstalar |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Empieza en tres pasos

1. **Abre** Splitcast.
2. **Marca** a todos los que van a escuchar.
3. Pulsa **Share**.

## Compatible con

Si Windows puede reproducir sonido en un dispositivo, Splitcast puede compartirlo con él: auriculares Bluetooth, con
cable y USB, altavoces, y televisores y monitores por HDMI o DisplayPort.

**Windows 11, y Windows 10 desde la versión 1607**, de 64 bits. Lo hemos probado en Windows 11 con auriculares Bluetooth,
altavoces integrados y FxSound. ¿Tienes otra cosa?
**[Cuéntanos cómo funciona](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## ¿Algo no va bien?

- **El sonido va por detrás de la imagen:** pon un par de auriculares como salida de Windows y comparte con los demás.
- **Uno lo oye antes que otro:** pulsa **Sync** en su fila y mueve el control hasta que coincidan.
- **Suena como una llamada:** una app está usando el micrófono de los auriculares. En **Configuración → Sistema → Sonido →
  Entrada**, elige el micrófono del PC.
- **No aparecen en la lista:** comprueba que estén conectados a Windows y no a tu teléfono.

Para más ayuda, consulta la [guía completa](troubleshooting.md) (en inglés) o
[informa de un problema](https://github.com/23f3003492/splitcast/issues/new/choose). Puedes escribir en español.

Si Splitcast te ha salvado la noche de cine, una ⭐ ayuda a que otros lo encuentren.

<sub>[Licencia MIT](../LICENSE). Si ves un error en la traducción, avísanos.</sub>
