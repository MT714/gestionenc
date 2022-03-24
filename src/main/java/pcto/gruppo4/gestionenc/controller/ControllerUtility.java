package pcto.gruppo4.gestionenc.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.core.Authentication;
import org.springframework.ui.ModelMap;

import lombok.AccessLevel;
import lombok.NoArgsConstructor;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.UtentiService;

@NoArgsConstructor(access = AccessLevel.PRIVATE)
@Configuration
public class ControllerUtility {
	static final String MENU = "menu";
	static final String ERRORE = "errore";

	// Azioni Correttive
	static final String ASS_AC = "azioni/assegna";
	static final String ASS_AP = "azioni/assegnaAP";
	static final String MOD_AC = "azioni/modifica";
	static final String VIS_AC = "azioni/visualizzaAssegnate";
	static final String VIS_AC_REP = "azioni/visualizzaTutte";

	// Non Conformita
	static final String ESE_NC = "nonConformita/eseguiSegnalazione";
	static final String VIS_NC = "nonConformita/visualizza";
	static final String ESE_NC_REP = "nonConformita/eseguiNCRep";
	static final String MOD_NC = "nonConformita/modifica";
	static final String VIS_NC_REP = "nonConformita/visualizzaNCRep";

	// Utenti
	static final String VIS_UTE = "utenti/visualizza";
	static final String PRO_UTE = "utenti/profilo";
		

	/**
	 * Nomenclatura:
	 * ESE - esegui
	 * VIS - visualizza
	 * MOD - modifica
	 * ASS - assegna
	 * 
	 * 
	 * NC - non conformita'
	 * AC - azione correttiva
	 * AP - azione preventiva
	 * 
	 * REP - reparto
	 */

	private static UtentiService utenteService;

	@Autowired
	public ControllerUtility(UtentiService service) {
		utenteService = service;
	}

	public static Utente managePageInfo(ModelMap model, Authentication authentication, String sideSelect) {
		String user = authentication.getName();
		Utente utente = utenteService.findByUser(user);
		String autorita = utente == null ? "INESISTENTE" : utente.getAutorita().name();
		model.addAttribute("user", user);
		model.addAttribute("autorita", autorita);
			
		model.put("selezionato", sideSelect);

		return utente;
	}
}
