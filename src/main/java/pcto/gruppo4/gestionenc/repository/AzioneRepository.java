package pcto.gruppo4.gestionenc.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import pcto.gruppo4.gestionenc.model.Azione;

@Repository
public interface AzioneRepository extends JpaRepository<Azione, Long> { }