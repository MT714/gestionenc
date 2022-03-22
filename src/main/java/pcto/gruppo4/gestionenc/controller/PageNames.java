package pcto.gruppo4.gestionenc.controller;

import lombok.AccessLevel;
import lombok.NoArgsConstructor;

@NoArgsConstructor(access = AccessLevel.PRIVATE)
final class PageNames {
	static final String MENU = "menu";
	static final String ERROR = "error";

	// Azioni Correttive
	static final String ASS_AC = "azioni/assegna";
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
	 * 
	 * REP - reparto
	 */
}
