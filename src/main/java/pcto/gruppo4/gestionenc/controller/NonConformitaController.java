package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
@RequestMapping("nonConformita")
public class NonConformitaController {
	@Autowired
	private ControllerUtility utility;

	@Autowired
	private NonConformitaService ncService;

	private static final String NON_CONFORMITA = "nonConformita";

	@GetMapping("eseguiSegnalazione")
	public String getSegnalazione(ModelMap model) {
		// if (result.hasErrors())
		// return ControllerUtility.ERROR;
		// model.addAttribute("codice", nc.getCodice());
		// model.addAttribute("descrizione", nc.getDescrizione());
		// model.addAttribute("stato", nc.getStato());
		// model.addAttribute("dataSegnalazione", nc.getDataSegnalazione());
		// model.addAttribute("dataFineAnalisi", nc.getDataFineAnalisi());
		// model.addAttribute("costoRilevato", nc.getCostoRilevato());
		// model.addAttribute("lotto", nc.getLotto());
		// model.addAttribute("utente", nc.getUtente());
		// model.addAttribute("reparto", nc.getReparto());
		// model.addAttribute("azioniCorrettive", nc.getAzioniCorrettive());

		return ControllerUtility.ESE_NC;
	}

	@GetMapping("visualizza")
	public String getVisualizzaSegnalazione(ModelMap model) {
		List<NonConformita> nc = ncService.findAll();
		model.addAttribute("nc", nc);
		return ControllerUtility.VIS_NC;
	}

	@GetMapping("eseguiRep")
	public String getSegnalazioneRep(ModelMap model) {
		return ControllerUtility.ESE_NC_REP;
	}

	@GetMapping("modifica")
	public String getModificaNonConformita(ModelMap model) {
		return ControllerUtility.MOD_NC;
	}

	@GetMapping("visualizzaa")
	public String getVisualizzaNonConformita(ModelMap model) {
		List<NonConformita> nonConformita = ncService.findAll();
		model.addAttribute("nc", nonConformita);
		return ControllerUtility.VIS_NC;
	}

	@GetMapping("visualizzaRep")
	public String getVisualizzaSegnalazioni(ModelMap model, Authentication authentication) {
		Utente sup = utility.managePageInfo(model, authentication, NON_CONFORMITA);
		//List<NonConformita> nc = ncService.findBySupervisore(sup);
		//model.addAttribute("nc", nc);
		return ControllerUtility.VIS_NC_REP;
	}

	@PostMapping("visualizzaRep")
	public String setVisualizzaSegnalazioni(ModelMap model, Authentication authentication) {
		Utente sup = utility.managePageInfo(model, authentication, NON_CONFORMITA);

		//Azione az = .....
		//azioniService.save(az);
		
		//List<NonConformita> nc = ncService.findBySupervisore(sup);
		//model.addAttribute("nc", nc);
		return ControllerUtility.VIS_NC_REP;
	}
}
