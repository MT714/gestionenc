package pcto.gruppo4.gestionenc.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioniService;
import pcto.gruppo4.gestionenc.service.UtentiService;
import pcto.gruppo4.gestionenc.utility.AssegnaUtility;
import pcto.gruppo4.gestionenc.utility.ControllerUtility;

@Controller
@RequestMapping("azioni")
public class AzioniController {
	@Autowired
	private ControllerUtility utility;
	@Autowired
	private UtentiService utentiService;

	private static final String AZIONI = "Azioni";

	@Autowired
	private AzioniService azioniService;

	@GetMapping("")
	public String getIndex(Authentication authentication) {
		Utente utente = utentiService.findByUser(authentication.getName());

		String redirect = "redirect:/azioni/";
		switch (utente.getAutorita()) {
			case UTENTE:
				redirect += "listaAssegnate";
				break;
			case SUPERVISORE:
				redirect += "listaReparto";
				break;
			case ADMIN:
				redirect += "";
				break;
		}
		return redirect;
	}

	@GetMapping("listaAssegnate")
	public String getListaAssegnate(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, AZIONI, "Lista azioni assegnate");

		List<Azione> azioni = utente.getAzioni();
		List<Azione> svolgimento = new ArrayList<>();
		List<Azione> concluse = new ArrayList<>();

		for (Azione azione : azioni) {
			if (azione.isConclusa())
				concluse.add(azione);
			else
				svolgimento.add(azione);
		}

		model.addAttribute("azioniSvolgimento", svolgimento);
		model.addAttribute("azioniConcluse", concluse);

		return ControllerUtility.VIS_ASS;
	}

	@GetMapping("listaReparto")
	public String getListaReparto(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, AZIONI, "Visualizza Azioni Reparto");

		List<Azione> azioni = azioniService.findByReparto(utente.getReparto());
		List<Azione> svolgimento = new ArrayList<>();
		List<Azione> concluse = new ArrayList<>();

		for (Azione azione : azioni)
			if (azione.isConclusa())
				concluse.add(azione);
			else
				svolgimento.add(azione);

		model.addAttribute("azioniSvolgimento", svolgimento);
		model.addAttribute("azioniConcluse", concluse);

		return ControllerUtility.VIS_AZ_REP;
	}

	@GetMapping("{codice}")
	public String getInfoIndex(@PathVariable long codice) {
		return "redirect:/azione/" + codice + "/info";
	}

	@GetMapping("{codice}/info")
	public String getInfo(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, AZIONI, "Visualizza Azioni Reparto");

		model.addAttribute("azione", azioniService.findByCodice(codice));

		return ControllerUtility.VIS_INFO_AZ;
	}

	@GetMapping("{codice}/assegna")
	public String getAssegna(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, AZIONI, "Visualizza Azioni");

		model.addAttribute("assegnaUtility", new AssegnaUtility(codice));

		return ControllerUtility.ASS_AZ;
	}

	@GetMapping("{codice}/modifica")
	public String getModifica(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, AZIONI, "Modifica Azione");

		model.addAttribute("azione", azioniService.findByCodice(codice));
		model.addAttribute("tipi", Azione.TipoAzione.values());

		return ControllerUtility.MOD_AC;
	}

	@PostMapping("saveAssegna")
	public String postSaveAssegna(@ModelAttribute AssegnaUtility assegnaUtility) {
		Utente utente = utentiService.findByUser(assegnaUtility.getUser());

		if(utente == null)
			return "redirect:/azioni/errore";

		// utente.getAzioni().add(azioniService.findById(assegnaUtility.getAzione());
		// forse serve usare i service per fare .save()
		// non se se anche per solo epr utenti o anche per azioni o solo azioni o boh

		return "redirect:/azioni";
	}




	// @GetMapping("assegna")
	// public String getAssegnaAzioniCorrettive(ModelMap model, Authentication
	// authentication,
	// @RequestParam("codice") long codice) {
	// utility.managePageInfo(model, authentication, AZIONI);

	// model.addAttribute("codice", codice);

	// // model.addAttribute("azioniSvolgimento", svolgimento);
	// // model.addAttribute("azioniConcluse", concluse);

	// // return ControllerUtility.VIS_AC_REP;
	// }

	// @GetMapping("info/{codice}")
	// public String getInfoAzione(ModelMap model, Authentication authentication,
	// @PathVariable("codice") long codice) {
	// utility.managePageInfo(model, authentication, AZIONI, "Info azione");
	// System.out.print(codice);
	// Azione azione = azioniService.findByCodice(codice);
	// model.addAttribute("azione", azione);
	// model.addAttribute("conclusa", azione.isConclusa());

	// return ControllerUtility.VIS_INFO_AZ;
	// }

	// @GetMapping("assegna")
	// public String getAssegnaAzione(ModelMap model, Authentication authentication,
	// @RequestParam long codice) {
	// utility.managePageInfo(model, authentication, AZIONI, "Assegna azione");

	// model.addAttribute("codice", codice);

	// return ControllerUtility.ASS_AC;
	// }

	// @PostMapping("info")
	// public String postInfoAzione(ModelMap model, Authentication authentication,
	// @RequestParam long codice,
	// @RequestParam String user) {
	// utility.managePageInfo(model, authentication, AZIONI, "Info azione");

	// Azione azione = azioniService.findByCodice(codice);
	// Utente utente = utentiService.findByUser(user);
	// if (utente != null)
	// azione.getUtenti().add(utente);

	// model.addAttribute("azione", azione);
	// model.addAttribute("conclusa", azione.isConclusa());

	// return ControllerUtility.VIS_INFO_AZ;
	// }

	// @GetMapping("modifica/{codice}")
	// public String getModifica(ModelMap model, @PathVariable long codice) {
	// model.addAttribute("azione", azioniService.findByCodice(codice));

	// return "redirect:/listaReparto";
	// }

	// @PostMapping("modifica")
	// public String postModifica(@ModelAttribute("azione") Azione azione) {
	// if (azione.getCodice() == 0)
	// azioniService.saveAzione(azione);
	// else
	// azioniService.updateAzione(azione);

	// return "redirect:/listaReparto";
	// }

	// @GetMapping("assegnaAP")
	// public String getAssegnaAP(ModelMap model, Authentication authentication) {
	// utility.managePageInfo(model, authentication, AZIONI, "Assegna azione
	// preventiva");

	// return ControllerUtility.ASS_AP;
	// }

	// @PostMapping("assegnaAP")
	// public String getAssegnaAP(@ModelAttribute("azione") Azione azione,
	// @RequestParam String user) {
	// azione = azioniService.saveAzione(azione);
	// azione.getUtenti().add(utentiService.findByUser(user));

	// return "redirect:/listaReparto";
	// }

	// @PostMapping("visualizzaReparto")
	// public String postVisualizzaAzioni(ModelMap model, Authentication
	// authentication) {
	// utility.managePageInfo(model, authentication, AZIONI);

	// return ControllerUtility.VIS_AC_REP;
	// }

	// @PostMapping("infoAzione")
	// public String postInfoAzione(ModelMap model, Authentication authentication,
	// @RequestParam("codice") long codice,
	// @RequestParam("user") String user) {
	// utility.managePageInfo(model, authentication, AZIONI);

	// Azione azione = azioniService.findAzioniByID(codice);
	// Utente utente = utentiService.findByUser(user);
	// List<Utente> utenti = azione.getUtenti();
	// utenti.add(utente);
	// model.addAttribute("azione", azione);
	// model.addAttribute("utenti", utenti);

	// return ControllerUtility.INFO_A;
	// }

	// @GetMapping("infoAzione")
	// public String getInfoAzione(ModelMap model, Authentication authentication,
	// @RequestParam("codice") long codice) {
	// utility.managePageInfo(model, authentication, AZIONI);

	// Azione azione = azioniService.findAzioniByID(codice);
	// model.addAttribute("azione", azione);
	// model.addAttribute("utenti", azione.getUtenti());

	// return ControllerUtility.INFO_A;
	// }
}
