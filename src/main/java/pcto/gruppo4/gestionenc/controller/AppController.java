package pcto.gruppo4.gestionenc.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.Lotto;
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
public class AppController implements ErrorController {
	private static final String DASHBOARD = "Dashboard";

	@Autowired
	NonConformitaService ncService;

	@GetMapping({ "", "index" })
	public String getIndex() {
		return "redirect:/menu";
	}

	@GetMapping("menu")
	public String getMenu(ModelMap model, Authentication authentication) {
		Utente utente = ControllerUtility.managePageInfo(model, authentication, DASHBOARD);

		model.addAttribute("segnalazioni", utente.getSegnalazioni().size());

		List<Azione> azioni = utente.getAzioni();
		int aperte = 0;
		int chiuse = 0;
		for (Azione azione : azioni) {
			if (azione.getTipo() == Azione.TipoAzione.PREVENTIVA) {
				if (azione.getDataFine().compareTo(LocalDate.now()) >= 0)
					chiuse++;
				else
					aperte++;
			} else {
				if (azione.getNc().getStato() == NonConformita.StatoNC.CHIUSA)
					chiuse++;
				else
					aperte++;
			}
		}

		model.addAttribute("assegnate", aperte);
		model.addAttribute("chiuse", chiuse);

		if (utente.getAutorita() != Utente.AutoritaUtente.UTENTE) {
			List<Lotto> lotti = utente.getReparto().getLottiProdotti();

			List<NonConformita> nc = ncService.findByLotti(lotti);

			int ncAperte = 0;
			int ncVerifica = 0;
			int ncChiuse = 0;

			for (NonConformita nonC : nc) {
				if (nonC.getStato() == NonConformita.StatoNC.APERTA) {
					var azioniNC = nonC.getAzioni();
					boolean inVerifica = false;
					for (Azione azioneNC : azioniNC) {
						if (azioneNC.getTipo() == Azione.TipoAzione.CONTROLLO
								&& azioneNC.getDataFine().compareTo(LocalDate.now()) < 0) {
							inVerifica = true;
							ncVerifica++;
							break;
						}
					}
					if (!inVerifica)
						ncAperte++;
				} else if (nonC.getStato() == NonConformita.StatoNC.CHIUSA)
					ncChiuse++;

			}

			model.addAttribute("ncAperte", ncAperte);
			model.addAttribute("ncChiuse", ncChiuse);
			model.addAttribute("ncVerifica", ncVerifica);
		}

		return ControllerUtility.MENU;
	}

	@GetMapping("error")
	public String getError(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, DASHBOARD);
		return ControllerUtility.ERROR;
	}

}
