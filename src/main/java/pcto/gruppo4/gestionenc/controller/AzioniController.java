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
				redirect += "listaAzienda";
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
		azioni.addAll(azioniService.findAllPreventive());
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

	@GetMapping("listaAzienda")
	public String getListaAzienda(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI, "Visualizza Azioni Azienda");

		List<Azione> azioni = azioniService.findAll();
		List<Azione> svolgimento = new ArrayList<>();
		List<Azione> concluse = new ArrayList<>();

		for (Azione azione : azioni)
			if (azione.isConclusa())
				concluse.add(azione);
			else
				svolgimento.add(azione);

		model.addAttribute("azioniSvolgimento", svolgimento);
		model.addAttribute("azioniConcluse", concluse);

		return ControllerUtility.VIS_AZ_AZI;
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
		Utente utente = utility.managePageInfo(model, authentication, AZIONI, "Visualizza Azioni");

		model.addAttribute("assegnaUtility", new AssegnaUtility(codice));
		model.addAttribute("utenti", utente.getReparto().getUtenti());

		return ControllerUtility.ASS_AZ;
	}

	@GetMapping("{codice}/modifica")
	public String getModifica(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, AZIONI, "Modifica Azione");

		model.addAttribute("azione", azioniService.findByCodice(codice));

		return ControllerUtility.MOD_AC;
	}

	@PostMapping("saveAssegna")
	public String postSaveAssegna(@ModelAttribute AssegnaUtility assegnaUtility) {
		Utente utente = utentiService.findByUser(assegnaUtility.getUser());

		if (utente == null)
			return "redirect:/azioni/errore";

		Azione azione = azioniService.findByCodice(assegnaUtility.getAzione());

		utente.getAzioni().add(azione);
		azione.getUtenti().add(utente);

		utentiService.update(utente);
		azioniService.update(azione);

		return "redirect:/azioni";
	}

	@PostMapping("salvaAzione")
	public String postSaveAssegna(@ModelAttribute Azione azione) {
		if (!azione.isValid())
			return "redirect:/azioni/errore";

		if (azione.getCodice() == 0)
			azioniService.save(azione);
		else
			azioniService.update(azione);

		return "redirect:/azioni";
	}

	@GetMapping("errore")
	public String getErrore(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI, "Errore Azione");

		return ControllerUtility.ERR_AZ;
	}

	@GetMapping("nuovaAP")
	public String getNuovaAP(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, AZIONI, "Nuova AP");

		model.addAttribute("azione", new Azione(Azione.TipoAzione.PREVENTIVA));

		return ControllerUtility.NUO_AP;
	}

	@PostMapping("{codice}/concludiAzione")
	public String postTerminaAzione(@PathVariable long codice) {
		System.out.println("TEST");
		Azione azione = azioniService.findByCodice(codice);
		if (!azione.isValid())
			return "redirect:/azioni/errore";

		azione.concludi();
		
		return "redirect:/azioni";
	}
}
