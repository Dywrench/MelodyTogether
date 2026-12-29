# Melody Together

Salas privadas para 2, 3 o 4 jugadores de Melody 2021 en Windows x64. Cada participante necesita su propia PC con el juego y WebView2. El juego y el híbrido se obtienen por separado.

**[Descargar el ZIP con la guía](https://github.com/Dywrench/MelodyTogether/releases/latest/download/Para-invitados.zip)** · [Solo el EXE](https://github.com/Dywrench/MelodyTogether/releases/latest/download/MelodyTogether.exe) · [Versiones](https://github.com/Dywrench/MelodyTogether/releases)

## Instalación

Extrae el ZIP en una carpeta donde puedas escribir y abre **MelodyTogether.exe**. Para instalar en tu perfil y añadir un acceso al menú Inicio, también puedes usar PowerShell sin permisos de administrador. El comando descarga y ejecuta [esta versión del instalador](https://github.com/Dywrench/MelodyTogether/blob/434f5fa817aa46001634f8841cac7f6a54cf2ab9/Instalar.ps1). Revísala antes de ejecutarla.

```powershell
irm https://raw.githubusercontent.com/Dywrench/MelodyTogether/434f5fa817aa46001634f8841cac7f6a54cf2ab9/Instalar.ps1 | iex
```

El instalador comprueba el SHA-256 del EXE publicado en GitHub. Puedes repetir el comando con Together cerrado para actualizar la copia de `%LOCALAPPDATA%\MelodyTogether`. Si usas la versión portátil, actualízala desde **Buscar actualización** fuera de la sala. Mantén activas las protecciones de Windows.

## Primera partida

1. **Anfitrión** · Con el híbrido 0.5.6 instalado, selecciona el Joy-Con nativo y entra en Songs. En Together elige el número total de jugadores, crea la sala y envía la invitación en privado.
2. **Invitados** · En cada PC elige Mobile Device en Melody. Pega la invitación en Together y pulsa Unirme. Escanea el QR de tu propia PC con el celular conectado a tu Wi-Fi. Pulsa Activar sensor y deja la página visible.
3. **Todos** · Entren en Songs, pulsen Estoy listo y devuelvan el foco a Melody. El anfitrión resalta la canción dos segundos y pulsa Enter una vez. Esperen en la selección mientras aparecen los jugadores.

Usen la misma versión. La sincronización y el marcador de grupo están en prueba. Los puntos en directo son estimaciones y pueden faltar valoraciones breves. Consulten el podio del anfitrión para el resultado final.

## Privacidad

Comparte la invitación solo con personas de confianza. Las conexiones pueden revelar tu IP a los participantes. Al marcarte listo compartes movimiento y resultados con el grupo y permites al anfitrión dirigir la selección y el inicio. La lectura de la pantalla del juego se procesa localmente. Cancela para detener tu participación.

Proyecto independiente de la comunidad. Este repositorio distribuye la aplicación compilada, el instalador y las instrucciones.
