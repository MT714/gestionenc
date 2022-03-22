package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
@RequestMapping("non-conformita")
public class NonConformitaController {
	@Autowired
	private NonConformitaService ncService;

	// @GetMapping("eseguiSegnalazione")
	// public String getSegnalazione(NonConformita nc, BindingResult result, ModelMap model) {
	// 	if (result.hasErrors())
	// 		return PageNames.ERROR;
	// 	model.addAttribute("codice", nc.getCodice());
	// 	model.addAttribute("descrizione", nc.getDescrizione());
	// 	model.addAttribute("stato", nc.getStato());
	// 	model.addAttribute("dataSegnalazione", nc.getDataSegnalazione());
	// 	model.addAttribute("dataFineAnalisi", nc.getDataFineAnalisi());
	// 	model.addAttribute("costoRilevato", nc.getCostoRilevato());
	// 	model.addAttribute("lotto", nc.getLotto());
	// 	model.addAttribute("utente", nc.getUtente());
	// 	model.addAttribute("reparto", nc.getReparto());
	// 	model.addAttribute("azioniCorrettive", nc.getAzioniCorrettive());
		
	// 	return PageNames.ESE_NC;
	// }

	@GetMapping("visualizzaSegnalazione")
	public String getVisualizzaSegnalazione(ModelMap model) {
		List<NonConformita> nc = ncService.findAll();
		model.addAttribute("nc", nc);
		return PageNames.VIS_NC;
	}

	@GetMapping("eseguiSegnalazioneRep")
	public String getSegnalazioneRep(ModelMap model) {
		return PageNames.ESE_NC_REP;
	}

	@GetMapping("modificaNonConformita")
	public String getModificaNonConformita(ModelMap model) {
		return PageNames.MOD_NC;
	}

	@GetMapping("visualizzaNonConformita")
	public String getVisualizzaNonConformita(ModelMap model) {
		List<NonConformita> nonConformita = ncService.findAll();
		model.addAttribute("nc", nonConformita);
		return PageNames.VIS_NC;
	}

	@GetMapping("visualizzaSegnalazioneRep")
	public String getVisualizzaSegnalazioni(ModelMap model) {
		List<NonConformita> nc = ncService.findAll();
		model.addAttribute("nc", nc);
		return PageNames.VIS_NC_REP;
	}
}
