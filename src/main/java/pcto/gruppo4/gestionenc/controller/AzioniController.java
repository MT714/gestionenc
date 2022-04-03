package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioniService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	@Autowired
	private ControllerUtility utility;

	private static final String REDIRECT_VISUALIZZA_ASSEGNATE = "redirect:/visualizzaAssegnate";
	private static final String AZIONI = "Azioni";

	@Autowired
	private AzioniService azioniService;
	@Autowired
	private NonConformitaService nonConformitaService;

	@GetMapping("")
	public String getIndex() {
		return REDIRECT_VISUALIZZA_ASSEGNATE;
	}

	@GetMapping("visualizzaAssegnate")
	public String getAzioniCorrettive(ModelMap model, Authentication authentication) {
		Utente ute = utility.managePageInfo(model, authentication, AZIONI);

		List<Azione> azioni = ute.getAzioni();
		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC;
	}

	@GetMapping("assegnaAP")
	public String getAssegnaAP(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI);
		return ControllerUtility.ASS_AP;
	}

	@GetMapping("assegna")
	public String getAssegnaAzioniCorrettive(ModelMap model, Authentication authentication,
			@ModelAttribute("azione") Azione a) {

		if (a.getCodice() == 0)
			azioniService.saveAzione(a);

		return ControllerUtility.ASS_AC;
	}

	@GetMapping("modifica")
	public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI);
		return ControllerUtility.MOD_AC;
	}

	@GetMapping("visualizzaTutte")
	public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
		Utente sup = utility.managePageInfo(model, authentication, AZIONI);

		List<Azione> azioni = azioniService.findAzioniByReparto(sup);
		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC_REP;
	}

	@PostMapping("visualizzaTutte")
	public String postVisualizzaAzioni(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI);

		return ControllerUtility.VIS_AC_REP;
	}

	@GetMapping("infoAzioni")
	public String getInfoAzioni(ModelMap model, Authentication authentication, @RequestParam("codice") long codice) {

		Azione azione = azioniService.findAzioniByID(codice);
		model.addAttribute("azione", azione);

		return ControllerUtility.INFO_A;
	}
}
