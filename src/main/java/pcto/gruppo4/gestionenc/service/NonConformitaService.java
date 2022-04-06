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
		List<NonConformita> nonConf = new ArrayList<>();
		for (Lotto lotto : reparto.getLottiProdotti())
			for (var nc : lotto.getNonConformita())
				if (!nonConf.contains(nc))
					nonConf.add(nc);
		return nonConf;
	}

	public NonConformita save(NonConformita nc) {
		return ncRepo.save(nc);
	}

	public void update(NonConformita nc) {
		var nonConf = ncRepo.findById(nc.getCodice());
		if (nonConf.isPresent()) {
			NonConformita nn = nonConf.get();
			nn.setDescrizione(nc.getDescrizione());
			nn.setRisultatoAnalisi(nc.getRisultatoAnalisi());
			nn.setDataFineAnalisi(nc.getDataFineAnalisi());
			nn.setStato(nc.getStato());
			ncRepo.save(nn);
		}
	}

	public NonConformita findByCodice(long codice) {
		var nc = ncRepo.findById(codice);
		if (nc.isPresent())
			return nc.get();
		return null;
	}
}
