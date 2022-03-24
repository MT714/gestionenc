package pcto.gruppo4.gestionenc.controller;

import java.time.LocalDate;
import java.util.HashSet;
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
import pcto.gruppo4.gestionenc.service.NonConformitaService;

@Controller
public class AppController implements ErrorController {
	@Autowired
	private NonConformitaService ncService;

	@GetMapping({ "", "index" })
	public String getIndex() {
		return "redirect:/menu";
	}

	@GetMapping("menu")
	public String getMenu(ModelMap model, Authentication authentication) {
		Utente utente = ControllerUtility.managePageInfo(model, authentication, "Dashboard");

		gestisciCruscottoUtente(model, utente);

		if (utente.getAutorita() != Utente.AutoritaUtente.UTENTE) {
			Reparto reparto = utente.getReparto();
			gestisciNCReparto(model, reparto);
			gestisciAzioniReparto(model, reparto);
			model.addAttribute("reclami", reparto.getReclami().size());
		}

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
			var tipo = azione.getTipo();
			if (tipo == Azione.TipoAzione.PREVENTIVA)
				preventive++;
			else if (azione.getNc().getStato() != NonConformita.StatoNC.CHIUSA) {
				if (tipo == Azione.TipoAzione.CORRETTIVA)
					correttive++;
				else
					verifica++;
			}
		}

		model.addAttribute("preventive", preventive);
		model.addAttribute("correttive", correttive);
		model.addAttribute("verifica", verifica);
	}

	private void gestisciNCReparto(ModelMap model, Reparto reparto) {
		List<NonConformita> nonConf = ncService.findByLotti(reparto.getLottiProdotti());

		int segnalazioni = 0;
		int aperte = 0;
		int verifica = 0;
		int chiuse = 0;

		for (NonConformita nc : nonConf) {
			var stato = nc.getStato();
			if (stato == NonConformita.StatoNC.SEGNALAZIONE)
				segnalazioni++;
			else if (stato == NonConformita.StatoNC.APERTA) {
				if (controllaSeInVerifica(nc))
					verifica++;
				else
					aperte++;
			} else if (stato == NonConformita.StatoNC.CHIUSA)
				chiuse++;
		}

		model.addAttribute("segnalazioni", segnalazioni);
		model.addAttribute("ncAperte", aperte);
		model.addAttribute("ncVerifica", verifica);
		model.addAttribute("ncChiuse", chiuse);
	}

	private boolean controllaSeInVerifica(NonConformita nc) {
		for (var azione : nc.getAzioni())
			if (azione.getTipo() == Azione.TipoAzione.VERIFICA &&
					azione.getDataFine().compareTo(LocalDate.now()) < 0)
				return true;
		return false;
	}

	private void gestisciAzioniReparto(ModelMap model, Reparto reparto) {
		List<Utente> utenti = reparto.getUtenti();
		int svolgimento = 0;
		int concluse = 0;

		var azioni = new HashSet<Azione>();
		for (var utente : utenti)
			azioni.addAll(utente.getAzioni());

		for (Azione azione : azioni) {
			if (azione.getDataFine().compareTo(LocalDate.now()) <= 0 ||
					(azione.getTipo() != Azione.TipoAzione.PREVENTIVA &&
							azione.getNc().getStato() == NonConformita.StatoNC.CHIUSA))
				concluse++;
			else
				svolgimento++;
		}
		model.addAttribute("azioniSvolgimento", svolgimento);
		model.addAttribute("azioniConcluse", concluse);
	}

	@GetMapping("error")
	public String getError(ModelMap model, Authentication authentication) {
		ControllerUtility.managePageInfo(model, authentication, "NONE");

		return ControllerUtility.ERRORE;
	}
}
