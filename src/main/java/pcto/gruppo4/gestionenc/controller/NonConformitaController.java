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

import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.LottiService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;
import pcto.gruppo4.gestionenc.service.UtentiService;
import pcto.gruppo4.gestionenc.utility.ControllerUtility;

@Controller
@RequestMapping("nonConformita")
public class NonConformitaController {
	@Autowired
	private ControllerUtility utility;

	@Autowired
	private NonConformitaService ncService;
	@Autowired
	private UtentiService utentiService;
	@Autowired
	private LottiService lottiService;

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
				redirect += "visualizzaNCReparto";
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

//	DA CONTROLLARE PERCHE' NON VISUALLIZZA NELLA TABELLA E SUL DATABASE NON AGGIUNGE IL REPARTO
	@GetMapping("reclama")
	public String getReclamo(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, NON_CONFORMITA, "Reclama");

		Reparto reparto = utente.getReparto();

		model.addAttribute("nc", new NonConformita(reparto));
		model.addAttribute("lotti", lottiService.findAll());

		return ControllerUtility.ESE_SEG_REP;
	}

	@PostMapping("salvaNC")
	public String postSalvaNC(@ModelAttribute("nc") NonConformita nc) {
		if (!nc.isValid())
			return "redirect:/nonConformita/errore";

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

	@GetMapping("visualizzaNCReparto")
	public String getVisualizzaSegnalazioni(ModelMap model, Authentication authentication) {
		Utente sup = utility.managePageInfo(model, authentication, NON_CONFORMITA, "Visualizza NC Reparto");

		List<NonConformita> nonConf = ncService.findByReparto(sup.getReparto());
		List<NonConformita> segnalazioni = new ArrayList<>();
		List<NonConformita> rifiutate = new ArrayList<>();
		List<NonConformita> aperte = new ArrayList<>();
		List<NonConformita> chiuse = new ArrayList<>();
		for (var nc : nonConf) {
			switch (nc.getStato()) {
				case SEGNALAZIONE:
					segnalazioni.add(nc);
					break;
				case RIFIUTATA:
					rifiutate.add(nc);
					break;
				case APERTA:
					aperte.add(nc);
					break;
				case CHIUSA:
					chiuse.add(nc);
					break;
			}
		}

		model.addAttribute("segnalazioni", segnalazioni);
		model.addAttribute("rifiutate", rifiutate);
		model.addAttribute("aperte", aperte);
		model.addAttribute("chiuse", chiuse);

		return ControllerUtility.VIS_NC_REP;
	}

	@GetMapping("{codice}")
	public String getInfoIndex(@PathVariable long codice) {
		return "redirect:/nonConformita/" + codice + "/info";
	}

	@GetMapping("{codice}/info")
	public String getInfo(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, NON_CONFORMITA, "Info Segnalazione");

		model.addAttribute("nc", ncService.findByCodice(codice));

		return ControllerUtility.VIS_INFO_NC;
	}

	@GetMapping("{codice}/modifica")
	public String getModifica(ModelMap model, Authentication authentication, @PathVariable long codice) {
		utility.managePageInfo(model, authentication, NON_CONFORMITA, "Modifica Non Conformita");

		model.addAttribute("nc", ncService.findByCodice(codice));
		model.addAttribute("stati", NonConformita.StatoNC.values());

		return ControllerUtility.MOD_NC;
	}

	@GetMapping("errore")
	public String getErrore(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, NON_CONFORMITA, "Errore");

		return ControllerUtility.ERR_NC;
	}
}
