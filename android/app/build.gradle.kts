plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.zanahfit"
    compileSdk = flutter.compileSdkVersion
    // LÍNEA ELIMINADA: minSdkVersion 28

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11 // Mantenemos VERSION_11 como lo tienes
        targetCompatibility = JavaVersion.VERSION_11 // Mantenemos VERSION_11 como lo tienes
        // Habilita desugaring para compatibilidad con características modernas de Java
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString() // Asegúrate que coincida con JavaVersion.VERSION_11
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.zanahfit"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        //minSdk = flutter.minSdkVersion
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
    
    // Si necesitas configurar packaging para recursos, hazlo aquí.
    packaging {
        resources {
            excludes += "/META-INF/{AL2.0,LGPL2.1}"
        }
    }
}

// AÑADE ESTE BLOQUE 'dependencies' FUERA DEL BLOQUE 'android { ... }'
dependencies {
    // ACTUALIZADA la versión de desugar_jdk_libs a 2.1.4 o superior, según lo solicitado por el error.
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4") // <--- ESTA LÍNEA FUE ACTUALIZADA
    // Puedes verificar la última versión de 'desugar_jdk_libs' en el repositorio de Maven Central si esta falla.
}


flutter {
    source = "../.."
}
