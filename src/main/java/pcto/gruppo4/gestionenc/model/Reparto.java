package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Reparti")
public class Reparto implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id @GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@NotBlank @Size(max = 30)
	private String nome;

	@NotBlank @Size(max = 200)
	private String descrizione;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "reparto")
	private List<Utente> utenti;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "produttore")
	private List<Lotto> lottiProdotti;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "reparto")
	private List<NonConformita> segnalazioni;

	// Constructors
	public Reparto(@NotBlank @Size(max = 30) String nome, @NotBlank @Size(max = 200) String descrizione) {
		this.nome = nome;
		this.descrizione = descrizione;
	}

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
