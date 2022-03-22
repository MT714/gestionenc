package pcto.gruppo4.gestionenc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.service.UtenteService;

@Controller
@RequestMapping("utenti")
public class UtentiController {
    @Autowired
    private UtenteService utenteService;

    @GetMapping("")
    public String getIndex() {
        return "redirect:/visualizzaUtenti";
    }

    @GetMapping("visualizzaUtenti")
    public String getVisualizzaUtenti(ModelMap model) {
        List<Utente> utenti = utenteService.findAll();
        model.addAttribute("ut", utenti);
        return PageNames.VIS_UTE;
    }
}
