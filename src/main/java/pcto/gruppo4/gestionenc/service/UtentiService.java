package pcto.gruppo4.gestionenc.service;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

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

    public List<Utente> findByStessoReparto(String user) {
        var utente = utentiRepo.findById(user);
        if (!utente.isPresent())
            return Collections.emptyList();
        return utentiRepo.findByReparto(utente.get().getReparto());
    }
}
