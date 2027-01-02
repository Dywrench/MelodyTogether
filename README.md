# Melody Together

Salas privadas para 2, 3 o 4 jugadores de Melody 2021 en Windows x64. Cada participante necesita su propia PC con el juego y WebView2. El juego y el híbrido se obtienen por separado.

**[Descargar el ZIP con la guía](https://github.com/Dywrench/MelodyTogether/releases/latest/download/Para-invitados.zip)** · [Solo el EXE](https://github.com/Dywrench/MelodyTogether/releases/latest/download/MelodyTogether.exe) · [Versiones](https://github.com/Dywrench/MelodyTogether/releases)

## Instalación

Extrae el ZIP en una carpeta donde puedas escribir y abre **MelodyTogether.exe**. Para instalar en tu perfil y añadir un acceso al menú Inicio, también puedes usar PowerShell sin permisos de administrador. El comando descarga y ejecuta [esta versión del instalador](https://github.com/Dywrench/MelodyTogether/blob/434f5fa817aa46001634f8841cac7f6a54cf2ab9/Instalar.ps1). Revísala antes de ejecutarla.

```powershell
irm https://raw.githubusercontent.com/Dywrench/MelodyTogether/434f5fa817aa46001634f8841cac7f6a54cf2ab9/Instalar.ps1 | iex
```

El instalador comprueba el SHA-256 del EXE publicado en GitHub. Puedes repetir el comando con Together cerrado para actualizar la copia de `%LOCALAPPDATA%\MelodyTogether`. Si usas la versión portátil, actualízala desde **Buscar actualización** fuera de la sala. Mantén activas las protecciones de Windows.

## Primera partida con la versión 0.7.8

1. Usen la misma versión en todas las PC. Escriban sus nombres y dejen marcada **Guardar nuevos amigos en esta PC** si quieren invitarse después sin copiar el código.
2. El anfitrión elige **Joy-Con** o **Celular** en Together. Para Joy-Con, usa el híbrido 0.5.7 y entra en Songs. Para celular, elige Mobile Device en Melody. Selecciona el total de jugadores y pulsa **Crear sala**. Comparte el código MT6 en privado.
3. Cada invitado elige Mobile Device en Melody y **Unirme** en Together. Pega el código MT6 y pulsa **Unirme a la sala**.
4. Quienes usen celular deben dejar sin usar el código de seis dígitos del juego. Conecta tu celular al Wi-Fi de tu PC, escanea el QR de tu propia pantalla y pulsa **Activar sensor**. Deja la página visible. Cada jugador puede estar en una red distinta.
5. Entren en Songs, pulsen **Estoy listo** una vez por sala y vuelvan a Melody. El anfitrión resalta una canción dos segundos y pulsa Enter una vez. Cada invitado elige bailarín y pulsa **Listo** en su celular. J1 inicia la cuenta atrás con F8 o con **Bailar** en su celular.
6. Al terminar, dejen el podio visible diez segundos y vuelvan a Songs. Cada canción tiene su propia selección de bailarines.

## Volver a jugar con amigos

Abran Together en ambas PC. En **Amigos**, el anfitrión pulsa **Invitar** junto al nombre del contacto. La sala se crea con el mando y el tamaño seleccionados. El invitado tiene 90 segundos para aceptar. El QR del celular se renueva en cada sesión.

Si ambos activan la opción, el anfitrión y cada invitado guardan el contacto al conectarse. Los invitados no se agregan entre ellos. La lista se guarda en el perfil de Windows. Usa **Amigos → Editar** para eliminar contactos. Si cambias de PC o la invitación no llega, comparte un código nuevo.

La sincronización y el marcador de grupo están en prueba. Los puntos en directo son estimaciones y pueden faltar valoraciones breves. Consulten el podio del anfitrión para el resultado final.

## Privacidad

Comparte la invitación solo con personas de confianza. Las conexiones pueden revelar tu IP a los participantes. Al marcarte listo compartes movimiento y resultados con el grupo y permites al anfitrión dirigir la selección y el inicio. La lectura de la pantalla del juego se procesa localmente. Cancela para detener tu participación.

Proyecto independiente de la comunidad. Este repositorio distribuye la aplicación compilada, el instalador y las instrucciones.
