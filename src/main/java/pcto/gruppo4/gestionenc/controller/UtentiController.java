package pcto.gruppo4.gestionenc.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.model.Utente.AutoritaUtente;
import pcto.gruppo4.gestionenc.service.UtentiService;
import pcto.gruppo4.gestionenc.utility.ControllerUtility;

@Controller
@RequestMapping("utenti")
public class UtentiController {
    @Autowired
    private ControllerUtility utility;
    @Autowired
    private UtentiService utentiService;


    private static final String UTENTI = "utente";

    @GetMapping("")
    public String getIndex() {
        return "redirect:/utenti/lista";
    }

    @GetMapping("lista")
    public String getLista(ModelMap model, Authentication authentication) {
        Utente utente = utility.managePageInfo(model, authentication, "Utenti", "Lista utenti");

        return utente.getAutorita() == AutoritaUtente.SUPERVISORE ? getListaRepato(model, utente.getReparto())
                : getListaAzienda(model);
    }

    private String getListaRepato(ModelMap model, Reparto reparto) {
        model.addAttribute("utenti", reparto.getUtenti());

        return ControllerUtility.VIS_UTE_REP;
    }

    private String getListaAzienda(ModelMap model) {
        model.addAttribute("utenti", utentiService.findAll());

        return ControllerUtility.VIS_UTE_AZ;
    }

    @GetMapping("{codice}")
	public String getInfoIndex(@PathVariable String user) {
		return "redirect:/utenti/" + user + "/info";
	}

    @GetMapping("{codice}/info")
	public String getInfo(ModelMap model, Authentication authentication, @PathVariable String user) {
		utility.managePageInfo(model, authentication, UTENTI, "Info Utente");

		model.addAttribute("nc", utentiService.findByUser(user));

		return ControllerUtility.VIS_INFO_UTE;
	}
}
