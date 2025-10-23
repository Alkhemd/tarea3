import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.example.verygoodcore.flutter_todos"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.verygoodcore.flutter_todos"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (System.getenv("ANDROID_KEYSTORE_PATH") != null) {
                storeFile = file(System.getenv("ANDROID_KEYSTORE_PATH"))
                keyAlias = System.getenv("ANDROID_KEYSTORE_ALIAS")
                keyPassword = System.getenv("ANDROID_KEYSTORE_PRIVATE_KEY_PASSWORD")
                storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD")
                
            } else {
                keyAlias = keystoreProperties["keyAlias"] as String?
                keyPassword = keystoreProperties["keyPassword"] as String?
                storeFile = keystoreProperties["storeFile"]?.let { file(it) }
                storePassword = keystoreProperties["storePassword"] as String?
            }
        }
    }

    flavorDimensions += "default"
    productFlavors {
        create("production") {
            dimension = "default"
            applicationIdSuffix = ""
            manifestPlaceholders["appName"] = "Flutter Todos"
        }
        create("staging") {
            dimension = "default"
            applicationIdSuffix = ".stg"
            manifestPlaceholders["appName"] = "[STG] Flutter Todos"
        }
        create("development") {
            dimension = "default"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "[DEV] Flutter Todos"
        }
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            proguardFiles(
                getDefaultProguardFile("proguard-android.txt"),
                "proguard-rules.pro"
            )
        }
        getByName("debug") {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:2.2.10")
}

// Copy the development debug APK to a consistent filename after assemble
// so tools that expect a single apk (without explicit --flavor) can find it.
// This is a conservative helper for local dev only.
afterEvaluate {
    // Register a copy task that will run after assemble tasks finish.
    // Use finalizedBy to avoid circular dependsOn relationships: the assemble task will run,
    // then this copy task will execute and place a consistent app-debug.apk where Flutter tooling expects it.
    val copyDevApk = tasks.register("copyDevApk") {
        doLast {
            // buildDir points to <project>/build/app, but Flutter's outputs are under build/app/outputs/flutter-apk
            // On our earlier run the task referenced an incorrect path with an extra 'app' segment. Use buildDir/outputs/flutter-apk
            val apkDir = file("${buildDir.absolutePath}/outputs/flutter-apk")
            val devApk = file("${apkDir}/app-development-debug.apk")
            val target = file("${apkDir}/app-debug.apk")
            if (devApk.exists()) {
                copy {
                    from(devApk)
                    into(apkDir)
                    rename { _ -> "app-debug.apk" }
                }
                println("Copied ${devApk} -> ${target}")
            } else {
                println("Development APK not found at ${devApk}")
            }
        }
    }

    // If assembleDevelopmentDebug exists, run the copy after it finishes.
    tasks.findByName("assembleDevelopmentDebug")?.finalizedBy(copyDevApk)
    // Also ensure the generic assembleDebug will finalize with the copy (covers some build invocations).
    tasks.findByName("assembleDebug")?.finalizedBy(copyDevApk)
}
