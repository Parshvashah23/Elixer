buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.google.gms:google-services:4.4.2")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    
    // Fix for older plugins missing namespace or requesting missing SDK versions
    afterEvaluate {
        if (project.hasProperty("android")) {
            val android = project.extensions.getByName("android")
            
            // Force compileSdkVersion and targetSdkVersion to 34
            try {
                val compileSdkVersionMethod = android::class.java.getMethod("setCompileSdkVersion", Int::class.javaPrimitiveType)
                compileSdkVersionMethod.invoke(android, 36)
            } catch (e: Exception) {}

            try {
                // Use reflection to set namespace if not present
                val getNamespace = android::class.java.getMethod("getNamespace")
                if (getNamespace.invoke(android) == null) {
                    val setNamespace = android::class.java.getMethod("setNamespace", String::class.java)
                    // Dynamically set namepace to project.group (which matches the plugin's package name)
                    setNamespace.invoke(android, project.group.toString())
                }
            } catch (e: Exception) {}
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
