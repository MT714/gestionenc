package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
@Table(name = "Reparti")
public class Reparto implements Serializable {
	// Fields

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	private String nome;

	private String descrizione;

	// Children

	@OneToMany(mappedBy = "reparto")
	private List<Utente> utenti;

	@OneToMany(mappedBy = "produttore")
	private List<Lotto> lottiProdotti;

	@OneToMany(mappedBy = "reparto")
	private List<NonConformita> reclami;

	// Methods
	@Override
	public String toString() {
		return Long.toString(codice);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Reparto o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}
}
