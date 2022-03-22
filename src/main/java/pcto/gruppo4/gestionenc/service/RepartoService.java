package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.repository.RepartoRepository;
import pcto.gruppo4.gestionenc.repository.UtenteRepository;

@Service
public class RepartoService {
    @Autowired
    private RepartoRepository repartoRepo;
    @Autowired
    private UtenteRepository utenteRepo;

    public List<Utente> findUtentiBySupervisore(String supervisore) {

        return null;
    }
}
