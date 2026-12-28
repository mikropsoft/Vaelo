import com.android.build.api.variant.FilterConfiguration
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing reads android/key.properties, which is never committed.
// Without that file, release builds are signed with the local debug key so
// that contributors can still build and install them.
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val hasReleaseKey = keyProperties.getProperty("storeFile") != null

android {
    namespace = "com.vaelo.app"
    // The notification plugin is compiled against Android 17.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // Lets scheduled notifications use java.time on older Android versions.
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.vaelo.app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKey) {
            create("release") {
                storeFile = rootProject.file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
                // Every supported Android version checks the stronger newer schemes.
                enableV1Signing = false
                enableV2Signing = true
                enableV3Signing = true
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (hasReleaseKey) "release" else "debug")
        }
    }

    packaging {
        // Packed libraries make the download a good deal smaller. Android unpacks
        // them once when it installs the app.
        jniLibs.useLegacyPackaging = true
    }

    testOptions {
        unitTests.isIncludeAndroidResources = true
    }

    lint {
        // Flutter writes local.properties, which never leaves the computer.
        disable += "PropertyEscape"
    }
}

// Release APKs carry the name and version of the app, for example
// build/app/outputs/apk/release/Vaelo-v1.5.0.apk, and with --split-per-abi the
// kind of phone they are for. One that is not signed with the release key says
// so in its name, so that it is never published by mistake.
androidComponents {
    onVariants(selector().withBuildType("release")) { variant ->
        // Only emulators on a computer need this one, and no phone does.
        variant.packaging.jniLibs.excludes.add("lib/x86_64/**")
        val suffix = if (hasReleaseKey) "" else "-debug-key"
        variant.outputs.forEach { output ->
            val abi = output.filters
                .find { it.filterType == FilterConfiguration.FilterType.ABI }
                ?.let { "-${it.identifier}" }
                .orEmpty()
            output.outputFileName = output.versionName.map { "Vaelo-v$it$abi$suffix.apk" }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    testImplementation("junit:junit:4.13.2")
    // Android has this on board, but not for tests on the computer.
    testImplementation("org.json:json:20180813")
    // Imitates the home screen and the alarms of a phone.
    testImplementation("org.robolectric:robolectric:4.18.1")
}

flutter {
    source = "../.."
}
