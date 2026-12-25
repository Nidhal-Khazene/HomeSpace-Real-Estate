import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

fun loadDotEnv(filePath: String): Map<String, String> {
    val content = providers
        .fileContents(rootProject.layout.projectDirectory.file(filePath))
        .asText
        .orNull ?: return emptyMap()

    return buildMap {
        content.lineSequence().forEach { rawLine ->
            val line = rawLine.trim()
            if (line.isEmpty() || line.startsWith("#")) return@forEach
            val separatorIndex = line.indexOf('=')
            if (separatorIndex <= 0) return@forEach

            var key = line.substring(0, separatorIndex).trim()
            if (key.startsWith("export ")) {
                key = key.removePrefix("export ").trim()
            }
            if (key.isEmpty()) return@forEach

            var value = line.substring(separatorIndex + 1).trim()
            if (
                (value.startsWith("\"") && value.endsWith("\"") && value.length >= 2) ||
                (value.startsWith("'") && value.endsWith("'") && value.length >= 2)
            ) {
                value = value.substring(1, value.length - 1)
            }
            put(key, value)
        }
    }
}

val dotEnv = loadDotEnv("../.env")
val androidGoogleMapsApiKey = dotEnv["ANDROID_GOOGLE_MAPS_API_KEY"].orEmpty()
if (androidGoogleMapsApiKey.isEmpty()) {
    logger.warn("ANDROID_GOOGLE_MAPS_API_KEY is missing or empty in .env")
}

android {
    namespace = "com.example.home_space"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "28.2.13676358"
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.home_space"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = maxOf(flutter.minSdkVersion, 21)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["ANDROID_GOOGLE_MAPS_API_KEY"] = androidGoogleMapsApiKey
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_11)
    }
}
