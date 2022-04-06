package pcto.gruppo4.gestionenc.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import pcto.gruppo4.gestionenc.model.Azione;

@Repository
public interface AzioniRepository extends JpaRepository<Azione, Long> {

    public List<Azione> findByTipo(Azione.TipoAzione tipo);
}