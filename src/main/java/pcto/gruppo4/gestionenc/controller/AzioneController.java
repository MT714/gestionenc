package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.service.AzioneService;

@Controller
@RequestMapping("azioni")
public class AzioneController {
	@Autowired
	private AzioneService azioneService;

	@GetMapping("assegnaAzioniCorrettive")
	public String getAssegnaAzioniCorrettive(ModelMap model) {
		return PageNames.ASS_AC;
	}

	@GetMapping("modificaAzioniCorrettive")
	public String getModificaAzioniCorrettive(ModelMap model) {
		return PageNames.MOD_AC;
	}

	@GetMapping("visualizzaAzioniCorrettiveRep")
	public String getVisualizzaAzioniCorrettive(ModelMap model) {
		List<Azione> azioni = azioneService.findAll();
		model.addAttribute("azioni", azioni);

		return PageNames.VIS_AC_REP;
	}

	@GetMapping("visualizza")
	public String getAzioniCorrettive(ModelMap model, HttpServletRequest request) {

		// String user = request.getUserPrincipal().getName();
		List<Azione> azioni = azioneService.findAll();

		model.addAttribute("azioni", azioni);

		return PageNames.VIS_AC;
	}
}
