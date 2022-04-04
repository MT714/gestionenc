package pcto.gruppo4.gestionenc.controller;

import java.util.ArrayList;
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
import pcto.gruppo4.gestionenc.service.AzioniService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	@Autowired
	private ControllerUtility utility;

	private static final String AZIONI = "Azioni";

	// @Autowired
	// private AzioniService azioniService;
	// @Autowired
	// private NonConformitaService nonConformitaService;

	@GetMapping("")
	public String getIndex() {
		return "redirect:/listaAssegnate";
	}

	@GetMapping("listaAssegnate")
	public String getListaAssegnate(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, AZIONI, "Lista azioni assegnate");

		List<Azione> azioni = utente.getAzioni();
		List<Azione> svolgimento = new ArrayList<>();
		List<Azione> concluse = new ArrayList<>();

		for (Azione azione : azioni) {
			if(azione.isConclusa()) concluse.add(azione);
			else svolgimento.add(azione);
		}

		model.addAttribute("azioniSvolgimento", svolgimento);
		model.addAttribute("azioniConcluse", concluse);

		return ControllerUtility.VIS_AC;
	}

	// @GetMapping("assegnaAP")
	// public String getAssegnaAP(ModelMap model, Authentication authentication) {
	// 	utility.managePageInfo(model, authentication, AZIONI, "Assegna azione preventiva");
	// 	return ControllerUtility.ASS_AP;
	// }

	// @GetMapping("assegna")
	// public String getAssegnaAzioniCorrettive(ModelMap model, Authentication authentication) {
	// 	utility.managePageInfo(model, authentication, AZIONI, "Assegna azione");

	// 	List<NonConformita> nc = nonConformitaService.findAll();
	// 	model.addAttribute("nc", nc);

	// 	return ControllerUtility.ASS_AC;
	// }

	// @GetMapping("modifica")
	// public String getModificaAzioniCorrettive(ModelMap model, Authentication authentication) {
	// 	utility.managePageInfo(model, authentication, AZIONI, "Modifica azione");
	// 	return ControllerUtility.MOD_AC;
	// }

	// @GetMapping("visualizzaTutte")
	// public String getVisualizzaAzioniCorrettive(ModelMap model, Authentication authentication) {
	// 	utility.managePageInfo(model, authentication, AZIONI, "Visualizza tutte le azioni");

	// 	//List<Azione> azioni = azioniService.findAll();
	// 	//model.addAttribute("azioni", azioni);

	// 	return ControllerUtility.VIS_AC_REP;
	// }

	// @PostMapping("visualizzaTutte")
	// public String postVisualizzaAzioni(ModelMap model, Authentication authentication) {
	// 	utility.managePageInfo(model, authentication, AZIONI, "Visualizza tutte le azioni");

	// 	//

	// 	return ControllerUtility.VIS_AC_REP;
	// }

}
