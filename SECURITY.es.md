# Política de seguridad

[Català](SECURITY.ca.md) · [English](SECURITY.md) · [Español](SECURITY.es.md)

CineOliva descarga y ejecuta otros programas en el ordenador del usuario (Node.js, yoinks, yt-dlp, FFmpeg) y, en Windows, cambia la directiva de ejecución de PowerShell del usuario actual. La mayoría de las personas que la usan no son técnicas, y confían en que la aplicación lo hace de forma segura. Los informes de seguridad responsables se toman en serio.

## Versiones con soporte

| Versión | Soporte de seguridad |
|---|---|
| 1.3.x (última versión) | Sí |
| Versiones anteriores | No |

## Cómo informar de una vulnerabilidad

No abras incidencias ni pull requests públicas para vulnerabilidades.

Canales privados, por orden de preferencia:

1. GitHub → **Security** → **Report a vulnerability**, en este repositorio.
2. Correo: albert@losimo.cat

## Qué debe incluir el informe

- La versión de la aplicación y la de Windows o macOS.
- Una descripción clara de la vulnerabilidad y de su impacto.
- Los pasos para reproducirla, o una prueba de concepto si la tienes.

No envíes contraseñas, tokens ni datos privados que no sean estrictamente necesarios.

## Compromiso de respuesta

Este proyecto se mantiene en tiempo personal. No hay ningún SLA formal, pero el compromiso es:

- Confirmar que se ha recibido, normalmente en una semana.
- Hacer una primera valoración y proponer un plan, normalmente en 30 días.
- Acordar contigo la corrección y la publicación antes de cualquier anuncio público.

## Qué se considera una vulnerabilidad

Entre otras:

- Un enlace, un título de vídeo o un nombre de carpeta que hace que la aplicación ejecute una orden, escriba fuera de la carpeta elegida o sobrescriba archivos que no debería tocar.
- Descargar una dependencia de un sitio que no sea su fuente oficial, o con una conexión insegura.
- Cualquier cosa que permita a otro programa o usuario del mismo ordenador sustituir los binarios que ejecuta la aplicación (yt-dlp, FFmpeg, Node.js).
- Dejar la directiva de ejecución de Windows más abierta que `RemoteSigned` para el usuario actual.
- Que salgan datos del ordenador aparte de los necesarios para descargar los vídeos y las dependencias.

## Limitaciones conocidas

- Las dependencias se descargan por HTTPS de sus fuentes oficiales, pero todavía no se comprueba su suma de verificación. Una contribución que lo haga es bienvenida: Node.js publica `SHASUMS256.txt` y yt-dlp publica `SHA2-256SUMS`.
- El `.exe` y la aplicación de macOS todavía no están firmados digitalmente, y por eso el sistema avisa la primera vez. Está documentado y no es, por sí solo, una vulnerabilidad.

## Fuera de alcance

- Las vulnerabilidades de yoinks, yt-dlp, FFmpeg o Node.js: infórmalas a sus proyectos.
- Un ordenador que ya está comprometido.
- Los falsos positivos del antivirus con `yt-dlp.exe`.

Si no sabes si algo es un problema de seguridad, usa igualmente el canal privado.
