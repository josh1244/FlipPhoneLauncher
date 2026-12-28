plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
}

// Same side-load key as the Basic apps, so installs from any machine update in place.
val sideloadKey = rootProject.file("../basic-messaging/bmkey.jks")

android {
    namespace = "com.ham.flipmusic"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.ham.flipmusic"
        minSdk = 26
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    signingConfigs {
        create("sideload") {
            if (sideloadKey.exists()) {
                storeFile = sideloadKey
                storePassword = "android"
                keyAlias = "bm"
                keyPassword = "android"
            }
        }
    }

    buildTypes {
        val key = signingConfigs.getByName(if (sideloadKey.exists()) "sideload" else "debug")
        debug { signingConfig = key }
        release {
            isMinifyEnabled = false
            signingConfig = key
        }
    }
    lint {
        // Back is a physical key here, and media notifications don't need the Android 13 permission.
        disable += listOf("GestureBackNavigation", "NotificationPermission")
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
    kotlinOptions {
        jvmTarget = "11"
    }
}

// Platform APIs only at runtime: the phone has 1 GB of RAM.
dependencies {
    testImplementation(libs.junit)
    testImplementation(libs.json)
}
