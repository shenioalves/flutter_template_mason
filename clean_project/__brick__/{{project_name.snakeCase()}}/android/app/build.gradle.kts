plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "{{org_name}}.{{project_name.snakeCase()}}"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO(lojas): confirme o applicationId cadastrado na Google Play antes de publicar.
        applicationId = "{{org_name}}.{{project_name.snakeCase()}}"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

   
    flavorDimensions += "env"
    productFlavors {
        create("develop") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            // TODO(app): nome exibido no launcher para o ambiente develop.
            manifestPlaceholders["appName"] = "{{project_name.titleCase()}} Dev"
        }
        create("production") {
            dimension = "env"
            // TODO(app): nome exibido no launcher para o ambiente production.
            manifestPlaceholders["appName"] = "{{project_name.titleCase()}}"
        }
    }

    buildTypes {
        release {
            // TODO(lojas): configure aqui a assinatura release com seu keystore de upload (não a chave pública de compras).
            // TODO(lojas): substitua debug pela signingConfig release antes de publicar; veja docs/PERSONALIZACAO.md.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
