package pcto.gruppo4.gestionenc.utility;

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
	public static final String MENU = "menu";
	public static final String PROFILO = "profilo";
	public static final String ERRORE = "errore";

	// Azioni Correttive
	public static final String ASS_AZ = "azioni/assegna";
	public static final String NUO_AP = "azioni/nuovaAP";
	public static final String MOD_AC = "azioni/modifica";
	public static final String VIS_ASS = "azioni/visualizzaAssegnate";
	public static final String VIS_AZ_REP = "azioni/visualizzaReparto";
	public static final String VIS_AZ_AZI = "azioni/visualizzaAzienda";
	public static final String VIS_INFO_AZ = "azioni/infoAzione";
	public static final String ERR_AZ = "azioni/erroriAzione";

	// Non Conformita
	public static final String ESE_SEG = "nonConformita/eseguiSegnalazione";
	public static final String VIS_SEG = "nonConformita/visualizzaSegnalazioni";
	public static final String ESE_SEG_REP = "nonConformita/eseguiSegnalazioneRep";

	public static final String MOD_NC = "nonConformita/modifica";
	public static final String VIS_NC_REP = "nonConformita/visualizzaNCRep";
	public static final String VIS_NC_AZ = "nonConformita/visualizzaNCAzienda";
	public static final String VIS_INFO_NC = "nonConformita/infoNC";
	public static final String ERR_NC = "nonConformita/erroriNC";
	public static final String NUO_AC = "nonConformita/nuovaAC";

	// Utenti
	public static final String VIS_UTE_REP = "utenti/visualizzaRep";
	public static final String VIS_UTE_AZ = "utenti/visualizzaAzienda";
	public static final String VIS_INFO_UTE = "utenti/infoAzienda";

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
	 * ERR - errore
	 * NUO - nuova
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
