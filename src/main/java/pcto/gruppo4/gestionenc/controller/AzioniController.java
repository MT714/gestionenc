package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioneService;
import pcto.gruppo4.gestionenc.service.RepartoService;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	private static final String REDIRECT_VISUALIZZA_TUTTE = "redirect:/visualizzaTutte";

	@Autowired
	private AzioneService azioneService;
	@Autowired
	private RepartoService repartoService;

	public String getIndex() {
		return REDIRECT_VISUALIZZA_TUTTE;
	}

	@GetMapping("assegna")
	public String getAssegnaAzioniCorrettive(ModelMap model, Authentication authentication) {
		String user = authentication.getName();
		model.addAttribute("user", user);

		List<Utente> utenti = repartoService.findUtentiBySupervisore(user);
		model.addAttribute("utenti", utenti);

		return PageNames.ASS_AC;
	}

	@GetMapping("modifica")
	public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
		String user = authentication.getName();
		model.addAttribute("user", user);

		return PageNames.MOD_AC;
	}

	@GetMapping("visualizzaTutte")
	public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
		String user = authentication.getName();
		model.addAttribute("user", user);

		List<Azione> azioni = azioneService.findAll();
		model.addAttribute("azioni", azioni);

		return PageNames.VIS_AC_REP;
	}

	@GetMapping("visualizzaAssegnate")
	public String getAzioniCorrettive(ModelMap model, Authentication authentication) {
		String user = authentication.getName();
		model.addAttribute("user", user);

		List<Azione> azioni = azioneService.findAll();

		model.addAttribute("azioni", azioni);

		return PageNames.VIS_AC;
	}
}
