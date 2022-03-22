package pcto.gruppo4.gestionenc.repository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.jpa.repository.JpaRepository;

import pcto.gruppo4.gestionenc.model.Reparto;

public interface RepartoRepository extends JpaRepository<Reparto, Long> {
    //@Autowired
    //private RepartoRepository repartoRepo();

}
