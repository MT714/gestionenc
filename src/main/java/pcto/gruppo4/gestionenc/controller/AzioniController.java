package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioneService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;
import pcto.gruppo4.gestionenc.service.UtenteService;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	private static final String REDIRECT_VISUALIZZA_TUTTE = "redirect:/visualizzaTutte";

	@Autowired
	private AzioneService azioneService;
	@Autowired
	private UtenteService utenteService;
	@Autowired
	private NonConformitaService nonConformitaService;

	public String getIndex() {
		return REDIRECT_VISUALIZZA_TUTTE;
	}

	@GetMapping("assegnaAP")
	public String getAssegnaAP(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Azioni");
		return ControllerUtility.ASS_AP;
	}

	@GetMapping("assegnaAContr")
	public String getAssegnaAContr(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Azioni");
		return ControllerUtility.ASS_ACONTR;
	}

	@GetMapping("assegna")
	public String getAssegnaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Azioni");

		List<NonConformita> nc = nonConformitaService.findAll();
		model.addAttribute("nc", nc);

		return ControllerUtility.ASS_AC;
	}

	@GetMapping("modifica")
	public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Azioni");
		return ControllerUtility.MOD_AC;
	}

	@GetMapping("visualizzaTutte")
	public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Dashboard");

		List<Azione> azioni = azioneService.findAll();
		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC_REP;
	}

	@GetMapping("visualizzaAssegnate")
	public String getAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "Dashboard");

		List<Azione> azioni = azioneService.findAll();

		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC;
	}
}
