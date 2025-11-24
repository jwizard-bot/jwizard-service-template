package pl.jwizard.__JW_SERVICE_ACRONYM__.app

import pl.jwizard.jwl.AppRunner
import pl.jwizard.jwl.ioc.AppContextInitiator

@AppContextInitiator
class JWizardServiceEntrypoint

fun main() {
	AppRunner.run(JWizardServiceEntrypoint::class)
}
