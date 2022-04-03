package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Utente;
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
        return "redirect:/visualizza";
    }
    
    @GetMapping("profilo")
    public String getProfiloUtente(ModelMap model, Authentication authentication) {
        Utente utente = utility.managePageInfo(model, authentication, "none");

        model.addAttribute("utente", utente);

        return ControllerUtility.PRO_UTE;
    }
    
    @GetMapping("visualizza")
    public String getVisualizzaUtenti(ModelMap model) {
        //List<Utente> utenti = utentiService.findAll();
        //model.addAttribute("ut", utenti);
        return ControllerUtility.VIS_UTE;
    }

}
