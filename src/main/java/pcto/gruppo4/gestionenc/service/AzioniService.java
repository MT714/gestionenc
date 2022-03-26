package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.repository.AzioniRepository;

@Service
public class AzioniService {
	@Autowired
    private AzioniRepository azioniRepo;

    public List<Azione> findAllNonConcluse() {
        var azioni = azioniRepo.findAll();

        int i = 0;
        while(i < azioni.size()) {
            if(azioni.get(i).isConclusa()) azioni.remove(i);
            else i++;
        }

        return azioni;
    }

}
