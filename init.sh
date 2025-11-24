#!/bin/bash

# migrator context, used in ci/cd pipeline (see https://github.com/jwizard-bot/jwizard-tools)
JW_MIGRATION_PIPELINE="infra"

# project name (docker image, root project, jar name)
JW_PROJECT_NAME="jwizard-service-template"

# fancy project name (with spaces, for UI)
JW_PROJECT_FANCY_NAME="JWizard Service Template"

# docker image description (max 100 characters)
JW_PROJECT_DESCRIPTION="JWizard service template image. Scaffold for JWizard services."

# short service acronym (ex. jwizard-service-template -> jwst)
JW_SERVICE_ACRONYM="jwst"

# vault application name (without jwizard- prefix)
JW_VAULT_APPLICATION_NAME="service-template"
