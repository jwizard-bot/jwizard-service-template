package pl.jwizard.__JW_SERVICE_ACRONYM__.core

import org.springframework.stereotype.Component
import pl.jwizard.jwl.AppInitiator
import pl.jwizard.jwl.util.logger

@Component
internal class MainAppInitiator() : AppInitiator {
	companion object {
		private val log = logger<MainAppInitiator>()
	}

	override fun onInit() {
		log.info("Hello from __JW_PROJECT_NAME__!")
	}
}
