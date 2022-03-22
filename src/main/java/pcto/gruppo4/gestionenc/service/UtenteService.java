package pcto.gruppo4.gestionenc.service;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.repository.UtenteRepository;

@Service
public class UtenteService {
    @Autowired
    private UtenteRepository utenteRepo;

    public List<Utente> findAll() {
        return utenteRepo.findAll();
    }

    public Utente findByUser(String user) {
        var utente = utenteRepo.findById(user);
        if (utente.isPresent())
            return utente.get();
        return null;
    }

    public List<Utente> findByStessoReparto(String user) {
        var utente = utenteRepo.findById(user);
        if (!utente.isPresent())
            return Collections.emptyList();
        return utenteRepo.findByReparto(utente.get().getReparto().getCodice());
    }
}
