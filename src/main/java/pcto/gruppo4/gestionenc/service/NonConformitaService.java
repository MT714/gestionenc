package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.repository.NonConformitaRepository;

@Service
public class NonConformitaService {
	@Autowired
    private NonConformitaRepository ncRepo;

    public List<NonConformita> findAll() {
        return ncRepo.findAll();
    }
}
