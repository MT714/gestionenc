package pcto.gruppo4.gestionenc.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import pcto.gruppo4.gestionenc.model.Prodotto;

public interface ProdottiRepository extends JpaRepository<Prodotto, Long> { }
