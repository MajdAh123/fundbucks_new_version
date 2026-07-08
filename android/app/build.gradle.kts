import java.util.Properties

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Load signing props (android/key.properties)
val keystoreProperties = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) load(f.inputStream())
}

android {
    namespace = "com.fundbucks.app"

    // Plugins require 35/36; use 36
    compileSdk = 36

    defaultConfig {
        applicationId = "com.fundbucks.app"
        // Many plugins require 23+. If you prefer, you can hard-set to 23.
        minSdk = maxOf(23, flutter.minSdkVersion)
        targetSdk = 36

        // Pulled from pubspec (1.0.0+1)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Required by share_plus, url_launcher_android, webview_flutter_android
    ndkVersion = "27.0.12077973"

    // Java 17 + core library desugaring
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }
    kotlinOptions { jvmTarget = "17" }

    signingConfigs {
        create("release") {
            if (keystoreProperties.isNotEmpty()) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            // Use your real release keystore if provided, otherwise fall back to debug
            signingConfig = if (keystoreProperties.isNotEmpty())
                signingConfigs.getByName("release")
            else
                signingConfigs.getByName("debug")

            // Optional hardening
            isMinifyEnabled = true
            
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // Avoid duplicate META-INF entries
    packaging {
        resources.excludes += setOf("/META-INF/{AL2.0,LGPL2.1}")
    }
}

dependencies {
    // Needed when isCoreLibraryDesugaringEnabled = true
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    implementation("org.slf4j:slf4j-android:1.7.36")
}

flutter {
    source = "../.."
}
