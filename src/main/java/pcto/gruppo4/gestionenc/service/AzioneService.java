package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Azione;
import pcto.gruppo4.gestionenc.repository.AzioneRepository;

@Service
public class AzioneService {
	@Autowired
    private AzioneRepository azioneRepo;

    public List<Azione> findAll() {
        return azioneRepo.findAll();
    }
}
