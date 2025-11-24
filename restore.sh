#!/bin/bash

cp .temp/.github/workflows/docker-image.yml .github/workflows/docker-image.yml
cp .temp/.github/workflows/docker-readme.yml .github/workflows/docker-readme.yml
cp .temp/docker/README.md docker/README.md
cp .temp/build.gradle.kts build.gradle.kts
cp .temp/Dockerfile Dockerfile
cp .temp/Dockerfile.pipeline Dockerfile.pipeline
cp .temp/NOTICE NOTICE
cp .temp/settings.gradle.kts settings.gradle.kts
echo "Restored template files"

find . -maxdepth 1 -type d -path "*-app" -exec rm -rf {} +
find . -maxdepth 1 -type d -path "*-core" -exec rm -rf {} +
cp -r .temp/jwst-app/ jwst-app
cp -r .temp/jwst-core/ jwst-core
echo "Restored source code structure"

echo "Restoring completed!"
