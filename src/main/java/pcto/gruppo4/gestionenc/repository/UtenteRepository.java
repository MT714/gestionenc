package pcto.gruppo4.gestionenc.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import pcto.gruppo4.gestionenc.model.Reparto;
import pcto.gruppo4.gestionenc.model.Utente;

public interface UtenteRepository extends JpaRepository<Utente, String> {


	public List<Utente> findByReparto(Reparto reparto);
}
