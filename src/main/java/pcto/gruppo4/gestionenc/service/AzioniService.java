package pcto.gruppo4.gestionenc.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;
import pcto.gruppo4.gestionenc.repository.AzioniRepository;

@Service
public class AzioniService {
    @Autowired
    private AzioniRepository azioniRepo;

    public List<Azione> findAllNonConcluse() {
        List<Azione> azioni = azioniRepo.findAll();

        int i = 0;
        while (i < azioni.size()) {
            if (azioni.get(i).isConclusa())
                azioni.remove(i);
            else
                i++;
        }

        return azioni;
    }

    public List<Azione> findByReparto(Reparto reparto) {
        List<Azione> a = new ArrayList<>();
        List<Utente> utenti = reparto.getUtenti();
        for (Utente ute : utenti)
            a.addAll(ute.getAzioni());
        return a;
    }

    public Azione findByCodice(long codice) {
        return azioniRepo.getById(codice);
    }

    public Azione saveAzione(Azione a) {
        return azioniRepo.save(a);
    }

    public void updateAzione(Azione a) {
        var azione = azioniRepo.findById(a.getCodice());
        if (azione.isPresent()) {
            Azione az = azione.get();
            az.setDataInizio(a.getDataInizio());
            az.setDataFine(a.getDataFine());
            az.setDescrizione(a.getDescrizione());
            az.setRisultato(a.getRisultato());
        }
    }

}
