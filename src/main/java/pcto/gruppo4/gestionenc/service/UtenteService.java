package pcto.gruppo4.gestionenc.service;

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
}
