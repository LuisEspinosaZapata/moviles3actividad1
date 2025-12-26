plugins {
    id("com.android.application")
    // 🔥 Firebase
    id("com.google.gms.google-services")
    id("kotlin-android")
    // Flutter plugin (SIEMPRE AL FINAL)
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.datos_app"
    compileSdk = 34
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    defaultConfig {
        applicationId = "com.example.datos_app"

        // 🔥 Firebase requiere mínimo 21
        minSdk = flutter.minSdkVersion
        targetSdk = 34

        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
