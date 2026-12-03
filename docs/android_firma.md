# Android: proyecto, permisos y firma

El zip original no incluía la carpeta `android/`. Desde la raíz del repositorio:

```bash
flutter create --platforms=android --project-name senal_vial --org cl.ceduc .
```
(No sobrescribe `lib/` ni `pubspec.yaml` si respondes que conserves los existentes; revisa con `git diff`.)

## 1) Firebase
```bash
dart pub global activate flutterfire_cli
flutterfire configure     # genera lib/firebase_options.dart y android/app/google-services.json
```
Habilita Email/Password en Authentication, crea Firestore y Storage y publica `firestore.rules` y `storage.rules`. `google-services.json` está en `.gitignore`.

## 2) AndroidManifest (`android/app/src/main/AndroidManifest.xml`)
Dentro de `<manifest>`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.INTERNET" />
```

## 3) minSdk
`mobile_scanner` y Firebase requieren `minSdk` ≥ 23. En `android/app/build.gradle(.kts)`: `minSdk = 23`.

## 4) Keystore propio (NO subir a Git)
```bash
keytool -genkey -v -keystore ~/senal-vial-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

`android/key.properties` (ignorado por Git; ejemplo con valores ficticios):
```properties
storePassword=<CONTRASEÑA_ALMACEN>
keyPassword=<CONTRASEÑA_CLAVE>
keyAlias=upload
storeFile=/ruta/absoluta/senal-vial-upload.jks
```

`android/app/build.gradle.kts` (arriba, antes de `android { }`):
```kotlin
import java.util.Properties
import java.io.FileInputStream

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
```
Dentro de `android { }`:
```kotlin
signingConfigs {
    create("release") {
        keyAlias = keystoreProperties["keyAlias"] as String?
        keyPassword = keystoreProperties["keyPassword"] as String?
        storeFile = keystoreProperties["storeFile"]?.let { file(it) }
        storePassword = keystoreProperties["storePassword"] as String?
    }
}
buildTypes {
    release { signingConfig = signingConfigs.getByName("release") }
}
```
(Si tu proyecto usa Groovy `build.gradle`, la sintaxis equivalente está en la guía oficial de Flutter "Build and release an Android app".)

## 5) Compilar y verificar
```bash
flutter build apk --release
flutter build appbundle --release
jarsigner -verify -verbose -certs build/app/outputs/bundle/release/app-release.aab
```
Guarda la salida de verificación como evidencia, **sin** contraseñas.
