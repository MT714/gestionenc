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

import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.NonConformitaService;
import pcto.gruppo4.gestionenc.service.UtentiService;

@Controller
@RequestMapping("nonConformita")
public class NonConformitaController {
	@Autowired
	private ControllerUtility utility;

	@Autowired
	private NonConformitaService ncService;
	@Autowired
	private UtentiService utentiService;

	private static final String NON_CONFORMITA = "NonConformita";

	@GetMapping("")
	public String getIndex(Authentication authentication) {
		Utente utente = utentiService.findByUser(authentication.getName());

		String redirect = "redirect:/nonConformita/";
		switch (utente.getAutorita()) {
			case UTENTE:
				redirect += "visualizzaSegnalazioni";
				break;
			case SUPERVISORE:
				redirect += "";
				break;
			case ADMIN:
				redirect += "";
				break;
		}
		return redirect;
	}

	@GetMapping("segnala")
	public String getSegnala(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, NON_CONFORMITA, "Segnala");

		model.addAttribute("nc", new NonConformita(utente));
		model.addAttribute("lotti", utente.getReparto().getLottiProdotti());

		return ControllerUtility.ESE_SEG;
	}

	@PostMapping("salvaNC")
	public String postSalvaNC(@ModelAttribute("nc") NonConformita nc) {
		if (nc.getLotto() == null)
			return "redirect:/nonConformita";

		if (nc.getCodice() == 0)
			ncService.save(nc);
		else
			ncService.update(nc);

		return "redirect:/nonConformita";
	}

	@GetMapping("visualizzaSegnalazioni")
	public String getVisualizzaSegnalazione(ModelMap model, Authentication authentication) {
		Utente ute = utility.managePageInfo(model, authentication,
				NON_CONFORMITA, "Visualizza Segnalazioni");

		model.addAttribute("nc", ute.getSegnalazioni());

		return ControllerUtility.VIS_SEG;
	}

	// @GetMapping("visualizzaNCRep")
	// public String getVisualizzaSegnalazioni(ModelMap model, Authentication
	// authentication) {

	// Utente sup = utility.managePageInfo(model, authentication,
	// NON_CONFORMITA,"visualizza Segnalazioni Reparto");

	// List<NonConformita> nc = ncService.findByReparto(sup.getReparto());
	// model.addAttribute("nc", nc);
	// return ControllerUtility.VIS_NC_REP;
	// }

	// @GetMapping("eseguiSegnalazioneRep")
	// public String getSegnalazioneRep(ModelMap model, Authentication
	// authentication) {
	// utility.managePageInfo(model, authentication, NON_CONFORMITA,"esegui
	// segnalazione reparto");

	// return ControllerUtility.ESE_NC_REP;
	// }

}
