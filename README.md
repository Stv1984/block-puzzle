# Block Puzzle — app Android

Tu juego (`www/index.html`) envuelto con [Capacitor](https://capacitorjs.com). El código del juego no cambió: es el mismo HTML, ahora dentro de una app nativa con ícono, pantalla completa y orientación vertical fija.

## Antes de nada: cambiá el ID de la app

El ID `com.tunombre.blockpuzzle` es un placeholder. Es único e inamovible una vez publicada en Google Play, así que elegí el tuyo ahora (por ejemplo `com.juanperez.blockpuzzle`) y reemplazalo en estos dos archivos:

- `capacitor.config.json` → `appId`
- `android/app/build.gradle` → `namespace` y `applicationId`

Forma más simple de cambiar el ID: editá `appId` en `capacitor.config.json`, borrá la carpeta `android/` y regenerala:

```bash
npm install
npx cap add android
bash scripts/patch-android.sh   # vuelve a aplicar orientación, permiso de vibración e íconos
```

Para probar la app tal cual, no hace falta cambiarlo.

## Opción A — Sin instalar nada (GitHub Actions)

1. Creá un repositorio en GitHub y subí todo el contenido de esta carpeta.
2. Entrá a la pestaña **Actions → Compilar APK → Run workflow** (también corre solo en cada push).
3. Cuando termine (unos 5–8 min), abrí la ejecución y descargá el artefacto **block-puzzle-apk**: adentro está `app-debug.apk`.
4. Pasalo al celular, abrilo y aceptá "instalar apps de orígenes desconocidos".

El APK "debug" sirve para usarlo y compartirlo con amigos, pero **no se puede subir a Google Play** (ver Opción C).

## Opción B — Con Android Studio

Requisitos: [Node 24+](https://nodejs.org) y [Android Studio](https://developer.android.com/studio).

```bash
npm install
npx cap sync android
npx cap open android
```

En Android Studio: esperá a que termine el Gradle sync y tocá ▶ **Run** con el celular conectado por USB (con depuración USB activada) o un emulador.

Cada vez que edites `www/index.html`, corré `npx cap sync android` para copiar los cambios a la app.

## Opción C — Publicar en Google Play

1. Creá una cuenta de [Google Play Console](https://play.google.com/console) (pago único de 25 USD).
2. En Android Studio: **Build → Generate Signed App Bundle / APK → Android App Bundle**. Creá una keystore y **guardala en un lugar seguro con su contraseña**: si la perdés no podés actualizar la app.
3. Subí el `.aab` resultante, completá la ficha (capturas, descripción, política de privacidad, clasificación de contenido) y enviá a revisión.
4. Antes de publicar, subí `versionCode` en `android/app/build.gradle` cada vez que saques una versión nueva.

Nota: las cuentas personales nuevas deben pasar una fase de prueba cerrada (12+ testers durante 14 días) antes de poder publicar en producción.

## Qué incluye

- Orientación vertical bloqueada (`AndroidManifest.xml`).
- Ícono adaptativo generado desde `assets/` (podés reemplazar `icon-only.png`, `icon-foreground.png` e `icon-background.png` y regenerar con `npx capacitor-assets generate --android`).
- Pantalla completa con barra de estado transparente (el juego ya usa `env(safe-area-inset-*)`).
- El récord y las preferencias se guardan en `localStorage`, que persiste dentro de la app.
- Sonidos sintetizados (sin archivos de audio): colocar pieza, reserva, líneas (más notas cuanto más grande el combo), pantalla limpia y fin de partida.
- Vibración al colocar, limpiar líneas, pantalla limpia y fin de partida (permiso `VIBRATE`).
- Botón de pausa arriba a la derecha con Continuar, Reiniciar y activar/desactivar sonido y vibración. El juego se pausa solo al salir de la app o apagar la pantalla.
- Botón Atrás de Android: jugando abre la pausa; en pausa o en el fin de partida cierra la app.

## Pendiente a tener en cuenta

- Esto no se compiló a APK en el entorno donde se armó el proyecto (no tiene Android SDK), así que el primer build es la prueba real. Si Actions o Android Studio muestran un error, pasámelo y lo corregimos.
