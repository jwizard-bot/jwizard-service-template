#!/bin/bash

source ./init.sh

[ -z "$JW_MIGRATION_PIPELINE" ] && { echo "ERROR: JW_MIGRATION_PIPELINE is empty"; exit 1; }
[ -z "$JW_PROJECT_NAME" ] && { echo "ERROR: JW_PROJECT_NAME is empty"; exit 1; }
[ -z "$JW_PROJECT_FANCY_NAME" ] && { echo "ERROR: JW_PROJECT_FANCY_NAME is empty"; exit 1; }
[ -z "$JW_PROJECT_DESCRIPTION" ] && { echo "ERROR: JW_PROJECT_DESCRIPTION is empty"; exit 1; }
[ -z "$JW_SERVICE_ACRONYM" ] && { echo "ERROR: JW_SERVICE_ACRONYM is empty"; exit 1; }
[ -z "$JW_VAULT_APPLICATION_NAME" ] && { echo "ERROR: JW_VAULT_APPLICATION_NAME is empty"; exit 1; }

echo "Starting backup"

rm -rf .temp
mkdir -p .temp/.github/workflows
mkdir -p .temp/docker

cp .github/workflows/docker-image.yml .temp/.github/workflows/docker-image.yml
cp .github/workflows/docker-readme.yml .temp/.github/workflows/docker-readme.yml
cp docker/README.md .temp/docker/README.md
cp build.gradle.kts .temp/build.gradle.kts
cp Dockerfile .temp/Dockerfile
cp Dockerfile.pipeline .temp/Dockerfile.pipeline
cp NOTICE .temp/NOTICE
cp settings.gradle.kts .temp/settings.gradle.kts

mkdir -p .temp/jwst-app/src
mkdir -p .temp/jwst-core/src

cp -r jwst-app/src/* .temp/jwst-app/src
cp -r jwst-app/build.gradle.kts .temp/jwst-app/build.gradle.kts
cp -r jwst-core/src/* .temp/jwst-core/src
cp -r jwst-core/build.gradle.kts .temp/jwst-core/build.gradle.kts

echo "Backup completed"

sed -i \
  -e "s|__JW_MIGRATION_PIPELINE__|$JW_MIGRATION_PIPELINE|g" \
  -e "s|__JW_DOCKER_IMAGE_NAME__|$JW_PROJECT_NAME|g" \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  ./.github/workflows/docker-image.yml
echo "Updated .github/workflows/docker-image.yml file"

sed -i \
  -e "s|__JW_DOCKER_IMAGE_NAME__|$JW_PROJECT_NAME|g" \
  -e "s|__JW_DOCKER_IMAGE_DESCRIPTION__|$JW_PROJECT_DESCRIPTION|g" \
  ./.github/workflows/docker-readme.yml
echo "Updated .github/workflows/docker-readme.yml file"

sed -i \
  -e "s|__JW_DOCKER_IMAGE_NAME__|$JW_PROJECT_NAME|g" \
  -e "s|__JW_PROJECT_FANCY_NAME__|$JW_PROJECT_FANCY_NAME|g" \
  ./docker/README.md
echo "Updated docker/README.md file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  -e "s|__JW_JAR_NAME__|$JW_PROJECT_NAME|g" \
  ./jwst-app/build.gradle.kts
echo "Updated jwst-app/build.gradle.kts file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  ./build.gradle.kts
echo "Updated build.gradle.kts file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  -e "s|__JW_JAR_NAME__|$JW_PROJECT_NAME|g" \
  ./Dockerfile
echo "Updated Dockerfile file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  -e "s|__JW_JAR_NAME__|$JW_PROJECT_NAME|g" \
  ./Dockerfile.pipeline
echo "Updated Dockerfile.pipeline file"

sed -i \
  -e "s|__JW_ROOT_PROJECT_NAME__|$JW_PROJECT_NAME|g" \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  ./settings.gradle.kts
echo "Updated settings.gradle.kts file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  ./jwst-app/src/main/kotlin/pl/jwizard/jwst/app/JWizardServiceEntrypoint.kt
echo "Updated jwst-app/src/main/kotlin/pl/jwizard/jwst/app/JWizardServiceEntrypoint.kt file"

sed -i \
  -e "s|__JW_SERVICE_ACRONYM__|$JW_SERVICE_ACRONYM|g" \
  -e "s|__JW_PROJECT_NAME__|$JW_PROJECT_NAME|g" \
  ./jwst-core/src/main/kotlin/pl/jwizard/jwst/core/MainAppInitiator.kt
echo "Updated jwst-core/src/main/kotlin/pl/jwizard/jwst/core/MainAppInitiator.kt file"

sed -i \
  -e "s|__JW_VAULT_APPLICATION_NAME__|$JW_VAULT_APPLICATION_NAME|g" \
  ./jwst-app/src/main/resources/config/application.yml
echo "Updated jwst-app/src/main/resources/config/application.yml file"

sed -i \
  -e "s|__JW_PROJECT_NAME__|$JW_PROJECT_NAME|g" \
  ./jwst-app/src/main/resources/util/frame.txt
echo "Updated jwst-app/src/main/resources/util/frame.txt file"

sed -i \
  -e "s|__JW_PROJECT_FANCY_NAME__|$JW_PROJECT_FANCY_NAME|g" \
  ./NOTICE
echo "Updated NOTICE file"

if [ "$JW_SERVICE_ACRONYM-app" != "jwst-app" ]; then
  mv jwst-app "$JW_SERVICE_ACRONYM-app"
	mkdir -p "$JW_SERVICE_ACRONYM-app/src/main/kotlin/pl/jwizard/$JW_SERVICE_ACRONYM/app"
	mv $JW_SERVICE_ACRONYM-app/src/main/kotlin/pl/jwizard/jwst/app/* \
		 $JW_SERVICE_ACRONYM-app/src/main/kotlin/pl/jwizard/$JW_SERVICE_ACRONYM/app/
	rm -rf "$JW_SERVICE_ACRONYM-app/src/main/kotlin/pl/jwizard/jwst"
	echo "Update app submodule package structure"
fi

if [ "$JW_SERVICE_ACRONYM-core" != "jwst-core" ]; then
  mv jwst-core "$JW_SERVICE_ACRONYM-core"
	mkdir -p "$JW_SERVICE_ACRONYM-core/src/main/kotlin/pl/jwizard/$JW_SERVICE_ACRONYM/core"
	mv $JW_SERVICE_ACRONYM-core/src/main/kotlin/pl/jwizard/jwst/core/* \
		 $JW_SERVICE_ACRONYM-core/src/main/kotlin/pl/jwizard/$JW_SERVICE_ACRONYM/core/
	rm -rf "$JW_SERVICE_ACRONYM-core/src/main/kotlin/pl/jwizard/jwst"
	echo "Update core submodule package structure"
fi

echo "Prepared completed!"
