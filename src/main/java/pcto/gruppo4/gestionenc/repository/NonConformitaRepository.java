package pcto.gruppo4.gestionenc.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import pcto.gruppo4.gestionenc.model.Lotto;
import pcto.gruppo4.gestionenc.model.NonConformita;

public interface NonConformitaRepository extends JpaRepository<NonConformita, Long> {

    public List<NonConformita> findByLotto(Lotto lotto);
}
