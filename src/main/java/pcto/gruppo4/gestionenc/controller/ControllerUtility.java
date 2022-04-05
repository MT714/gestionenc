package pcto.gruppo4.gestionenc.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Component;
import org.springframework.ui.ModelMap;

import lombok.AccessLevel;
import lombok.NoArgsConstructor;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.UtentiService;

@NoArgsConstructor(access = AccessLevel.PRIVATE)
@Component
public class ControllerUtility {
	static final String MENU = "menu";
	static final String PROFILO = "profilo";
	static final String ERRORE = "errore";

	// Azioni Correttive
	static final String ASS_AC = "azioni/assegna";
	static final String ASS_AP = "azioni/assegnaAP";
	static final String MOD_AC = "azioni/modifica";
	static final String VIS_AC = "azioni/visualizzaAssegnate";
	static final String VIS_AC_REP = "azioni/visualizzaTutte";
<<<<<<< HEAD
	static final String VIS_INFO_AZ = "azioni/info";

	// Non Conformita
	static final String ESE_SEG = "nonConformita/eseguiSegnalazione";
	static final String VIS_SEG = "nonConformita/visualizza";
	static final String ESE_NC_REP = "nonConformita/eseguiNCRep";
=======
	static final String INFO_A = "azioni/infoAzione";

	// Non Conformita
	static final String ESE_NC = "nonConformita/eseguiSegnalazione";
	static final String ESE_NC_REP = "nonConformita/eseguiSegnalazioneRep";
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
	static final String MOD_NC = "nonConformita/modifica";
	static final String VIS_NC = "nonConformita/visualizzaSegnalazioni";
	static final String VIS_NC_REP = "nonConformita/visualizzaNCRep";

	// Utenti
	static final String VIS_UTE_REP = "utenti/visualizzaRep";
	static final String VIS_UTE_AZ = "utenti/visualizzaAzienda";

	/**
	 * Nomenclatura:
	 * ESE - esegui
	 * VIS - visualizza
	 * MOD - modifica
	 * ASS - assegna
	 * 
	 * SEG - segnalazione
	 * NC - non conformita'
	 * AC - azione correttiva
	 * AP - azione preventiva
	 * 
	 * REP - reparto
	 */

	@Autowired
	private UtentiService utenteService;

	public Utente managePageInfo(ModelMap model, Authentication authentication, String sideSelected, String pageTitle) {
		String user = authentication.getName();
		Utente utente = utenteService.findByUser(user);

		model.addAttribute("utente", utente);
		model.addAttribute("selezionato", sideSelected);
		model.addAttribute("titoloPagina", pageTitle);

		return utente;
	}
}
