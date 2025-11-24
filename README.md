![](.github/banner.png)

[[About project](https://jwizard.pl/about)]
| [[Docker installation](./docker/README.md)]

JWizard is an open-source Discord music bot handling audio content from various multimedia sources
with innovative web player. This repository contains a template for JWizard backend services with
built-in scaffolding and project bootstrapping automation.

## Table of content

* [Clone and install](#clone-and-install)
* [Prepare template](#prepare-template)
* [Contributing](#contributing)
* [License](#license)

## Clone and install

1. Make sure you have at least JDK 21 and Kotlin 2.2.
2. Clone **JWizard Lib** from organization repository via:

```bash
$ git clone https://github.com/jwizard-bot/jwizard-lib
```

3. Clone this repository via:

```bash
$ git clone https://github.com/jwizard-bot/jwizard-service-template <service name>
```

where `service name` is the name of the service.

6. Create `.env` file in root of the project path (based on `example.env`) and insert Vault token:

```properties
JWIZARD_VAULT_TOKEN=<vault token>
```

where `<value token>` property is the Vault token stored in configured `.env` file
in [jwizard-lib](https://github.com/jwizard-bot/jwizard-lib) repository.

## Prepare template

1. To init preparing template, open `init.sh` script and fill up these variables:

```bash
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
```

2. To prepare project, run `prepare.sh` script via:

```bash
$ ./prepare.sh
```

3. To restore previous raw project template, type:

```bash
$ ./restore.sh
```

4. To clean `.temp` directory, type:

```bash
$ ./clean.sh
```

5. After prepared, load gradle project.

## Contributing

We welcome contributions from the community! Please read our [CONTRIBUTING](./CONTRIBUTING.md) file
for guidelines on how to get involved.

## License

This project is licensed under the Apache 2.0 License - see the LICENSE file for details.
