package pcto.gruppo4.gestionenc.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import pcto.gruppo4.gestionenc.model.Lotto;
import pcto.gruppo4.gestionenc.model.NonConformita;
import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.repository.NonConformitaRepository;

@Service
public class NonConformitaService {
	@Autowired
	private NonConformitaRepository ncRepo;

	public List<NonConformita> findAll() {
		return ncRepo.findAll();
	}

	public List<NonConformita> findByReparto(Reparto reparto) {
		List<NonConformita> nc = new ArrayList<>();
		for (Lotto lotto : reparto.getLottiProdotti())
			nc.addAll(lotto.getNonConformita());
		return nc;
	}
}
