package pcto.gruppo4.gestionenc.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import pcto.gruppo4.gestionenc.model.Utente;

public interface UtentiRepository extends JpaRepository<Utente, String> {
}
