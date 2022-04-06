package pcto.gruppo4.gestionenc.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Lotto;
import pcto.gruppo4.gestionenc.repository.LottiRepository;

@Service
public class LottiService {
	@Autowired
    private LottiRepository lottiRep;

    public List<Lotto> findAll(){
        return lottiRep.findAll();
    }
}
