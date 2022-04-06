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
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.AzioniService;
import pcto.gruppo4.gestionenc.service.NonConformitaService;
import pcto.gruppo4.gestionenc.service.UtentiService;
import pcto.gruppo4.gestionenc.utility.ControllerUtility;

@Controller
public class AppController implements ErrorController {
	@Autowired
	private ControllerUtility utility;
	@Autowired
	private UtentiService utentiService;
	@Autowired
	private NonConformitaService ncService;
	@Autowired
	private AzioniService azioniService;

	@GetMapping({ "", "index" })
	public String getIndex() {
		return "redirect:/menu";
	}

	@GetMapping("menu")
	public String getMenu(ModelMap model, Authentication authentication) {
		Utente utente = utility.managePageInfo(model, authentication, "Dashboard", "Menu");

		boolean hasReparto = utente.getReparto() != null;
		model.addAttribute("reparto", hasReparto);

		if (hasReparto) {
			gestisciCruscottoUtente(model, utente);

			if (utente.getAutorita() == Utente.AutoritaUtente.SUPERVISORE)
				gestisciCruscottoReparto(model, utente.getReparto());
		}

		if (utente.getAutorita() == Utente.AutoritaUtente.ADMIN)
			gestisciCruscottoAdmin(model);

		return ControllerUtility.MENU;
	}

	private void gestisciCruscottoUtente(ModelMap model, Utente utente) {
		List<Azione> azioni = utente.getAzioni();
		int preventive = 0;
		int correttive = 0;
		int verifica = 0;

		for (Azione azione : azioni) {
			if (azione.getDataFine().compareTo(LocalDate.now()) <= 0)
				continue;

			switch (azione.getTipo()) {
				case PREVENTIVA:
					preventive++;
					break;
				case CORRETTIVA:
					verifica++;
					break;
				case VERIFICA:
					correttive++;
					break;
			}
		}

		model.addAttribute("preventive", preventive);
		model.addAttribute("correttive", correttive);
		model.addAttribute("verifica", verifica);
	}

	private void gestisciCruscottoReparto(ModelMap model, Reparto reparto) {
		List<NonConformita> nonConf = ncService.findByReparto(reparto);

		int segnalazioni = 0;
		int aperte = 0;
		int verifica = 0;
		int svolgimento = 0;

		for (NonConformita nc : nonConf) {
			switch (nc.getStato()) {
				case APERTA:
					if (controllaSeInVerifica(nc))
						verifica++;
					aperte++;
					break;
				case SEGNALAZIONE:
					segnalazioni++;
					continue;
				default:
					continue;
			}

			for (Azione azione : nc.getAzioni())
				if (!azione.isConclusa())
					svolgimento++;
		}

		model.addAttribute("segnalazioni", segnalazioni);
		model.addAttribute("ncAperte", aperte);
		model.addAttribute("ncVerifica", verifica);
		model.addAttribute("svolgimento", svolgimento);
	}

	private boolean controllaSeInVerifica(NonConformita nc) {
		for (var azione : nc.getAzioni())
			if (azione.getTipo() == Azione.TipoAzione.VERIFICA && !azione.isConclusa())
				return true;
		return false;
	}

	private void gestisciCruscottoAdmin(ModelMap model) {
		int utenti = utentiService.findAllAbilitati().size();

		var nonConf = ncService.findAll();
		int segnalazioni = 0;
		int aperte = 0;
		for (NonConformita nc : nonConf) {
			var stato = nc.getStato();
			if (stato == NonConformita.StatoNC.SEGNALAZIONE) {
				if (nc.getLotto().getFornitore() == null)
					segnalazioni++;
			} else if (stato == NonConformita.StatoNC.APERTA)
				aperte++;
		}

		var azioni = azioniService.findAllNonConcluse();

		model.addAttribute("utentiTot", utenti);
		model.addAttribute("segnalazioniTot", segnalazioni);
		model.addAttribute("ncAperteTot", aperte);
		model.addAttribute("azioniTot", azioni.size());
	}

	@GetMapping("profilo")
	public String getProfilo(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, "", "Profilo utente");

		return ControllerUtility.PROFILO;
	}

	@GetMapping("error")
	public String getError(ModelMap model, Authentication authentication) {
		utility.managePageInfo(model, authentication, "NONE", "Errore");

		return ControllerUtility.ERRORE;
	}
}
