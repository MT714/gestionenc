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
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioniService;
import pcto.gruppo4.gestionenc.service.UtentiService;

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
	private UtentiService utentiService;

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
			@RequestParam("codice") long codice) {
		utility.managePageInfo(model, authentication, AZIONI);

		model.addAttribute("codice", codice);

		return ControllerUtility.ASS_AC;
	}

	@GetMapping("modifica")
	public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI);

		return ControllerUtility.MOD_AC;
	}

	@GetMapping("visualizzaReparto")
	public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
		Utente sup = utility.managePageInfo(model, authentication, AZIONI);

		List<Azione> azioni = azioniService.findAzioniByReparto(sup.getReparto());
		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC_REP;
	}

	@PostMapping("visualizzaReparto")
	public String postVisualizzaAzioni(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI);

		return ControllerUtility.VIS_AC_REP;
	}

	@PostMapping("infoAzione")
	public String postInfoAzione(ModelMap model, Authentication authentication, @RequestParam("codice") long codice,
			@RequestParam("user") String user) {
		utility.managePageInfo(model, authentication, AZIONI);

		Azione azione = azioniService.findAzioniByID(codice);
		Utente utente = utentiService.findByUser(user);
		List<Utente> utenti = azione.getUtenti();
		utenti.add(utente);
		model.addAttribute("azione", azione);
		model.addAttribute("utenti", utenti);

		return ControllerUtility.INFO_A;
	}

	@GetMapping("infoAzione")
	public String getInfoAzione(ModelMap model, Authentication authentication, @RequestParam("codice") long codice) {
		utility.managePageInfo(model, authentication, AZIONI);

		Azione azione = azioniService.findAzioniByID(codice);
		model.addAttribute("azione", azione);
		model.addAttribute("utenti", azione.getUtenti());

		return ControllerUtility.INFO_A;
	}
}
