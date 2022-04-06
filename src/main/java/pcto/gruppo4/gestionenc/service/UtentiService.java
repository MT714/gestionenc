package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.repository.UtentiRepository;

@Service
public class UtentiService {
    @Autowired
    private UtentiRepository utentiRepo;

    public List<Utente> findAll() {
        return utentiRepo.findAll();
    }
    
    public Utente findByUser(String user) {
        var utente = utentiRepo.findById(user);
        if (utente.isPresent())
            return utente.get();
        return null;
    }

    public List<Utente> findAllAbilitati() {
        var utenti = utentiRepo.findAll();

        int i = 0;
        while(i < utenti.size()) {
            if(utenti.get(i).isAbilitato()) i++;
            else utenti.remove(i);
        }

        return utenti;
    }


    public List<Utente> findUtentiByReparto(Reparto reparto){
        var utentiRep = reparto.getUtenti();

        return utentiRep;
    }

    public void update(Utente ute) {
		var utente = utentiRepo.findById(ute.getUser());
		if (utente.isPresent()) {
			Utente u = utente.get();
			u.setAzioni(ute.getAzioni());
			utentiRepo.save(u);
		}
	}
}
