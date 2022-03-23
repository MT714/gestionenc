package pcto.gruppo4.gestionenc.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioneService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;
import pcto.gruppo4.gestionenc.service.UtenteService;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	private static final String REDIRECT_VISUALIZZA_ASSEGNATE = "redirect:/visualizzaAssegnate";
	private static final String AZIONI = "Azioni";

	@Autowired
	private AzioneService azioneService;
	@Autowired
	private UtenteService utenteService;
	@Autowired
	private NonConformitaService nonConformitaService;

	@GetMapping("")
	public String getIndex() {
		return REDIRECT_VISUALIZZA_ASSEGNATE;
	}

	@GetMapping("visualizzaAssegnate")
	public String getAzioniCorrettive(ModelMap model, Authentication authentication) {
		Utente utente = ControllerUtility.managePageInfo(model, authentication, AZIONI);

		

		return ControllerUtility.VIS_AC;
	}

	@GetMapping("assegnaAP")
	public String getAssegnaAP(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, AZIONI);
		return ControllerUtility.ASS_AP;
	}

	@GetMapping("assegna")
	public String getAssegnaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, AZIONI);

		List<NonConformita> nc = nonConformitaService.findAll();
		model.addAttribute("nc", nc);

		return ControllerUtility.ASS_AC;
	}

	@GetMapping("modifica")
	public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, AZIONI);
		return ControllerUtility.MOD_AC;
	}

	@GetMapping("visualizzaTutte")
	public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, AZIONI);

		List<Azione> azioni = azioneService.findAll();
		model.addAttribute("azioni", azioni);

		return ControllerUtility.VIS_AC_REP;
	}

	@PostMapping("visualizzaTutte")
	public String postVisualizzaAzioni(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, AZIONI);

		return ControllerUtility.VIS_AC_REP;
	}

}
