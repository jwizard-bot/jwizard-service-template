plugins {
	alias(libs.plugins.shadowJar)
}

dependencies {
	rootProject.subprojects
		.filter { it.name != project.name }
		.forEach { implementation(project(":${it.name}")) }
}

tasks {
	jar {
		manifest {
			attributes(
				"Main-Class" to "pl.jwizard.__JW_SERVICE_ACRONYM__.app.JWizardServiceEntrypointKt"
			)
		}
	}

	shadowJar {
		archiveBaseName.set("__JW_JAR_NAME__")
		archiveClassifier.set("")
		archiveVersion.set("")
		destinationDirectory.set(file("$rootDir/.bin"))
	}
}
