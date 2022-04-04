package pcto.gruppo4.gestionenc.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.model.Utente.AutoritaUtente;
import pcto.gruppo4.gestionenc.service.UtentiService;

@Controller
@RequestMapping("utenti")
public class UtentiController {
    @Autowired
	private ControllerUtility utility;
    @Autowired
    private UtentiService utentiService;

    @GetMapping("")
    public String getIndex() {
        return "redirect:/profilo";
    }
    
    @GetMapping("profilo")
    public String getProfilo(ModelMap model, Authentication authentication) {
        utility.managePageInfo(model, authentication, "none", "Profilo utente");

        return ControllerUtility.PRO_UTE;
    }

    @GetMapping("lista")
    public String getLista(ModelMap model, Authentication authentication) {
        Utente utente = utility.managePageInfo(model, authentication, "Utenti", "Lista utenti");

        return utente.getAutorita() == AutoritaUtente.SUPERVISORE ?
            getListaRepato(model, utente.getReparto()) : getListaAzienda(model);
    }

    private String getListaRepato(ModelMap model, Reparto reparto) {
        model.addAttribute("utenti", reparto.getUtenti());

        return ControllerUtility.VIS_UTE_REP;
    }

    private String getListaAzienda(ModelMap model) {
        model.addAttribute("utenti", utentiService.findAll());

        return ControllerUtility.VIS_UTE_AZ;
    }
}
