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
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Prodotti")
public class Prodotto implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id @GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	@NotBlank @Size(max = 50)
	private String nome;

	@NotNull @Size(max = 200)
	private String descrizione;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "prodotto")
	private List<Lotto> lotti;

	// Constructors
	public Prodotto(@NotBlank @Size(max = 50) String nome, @NotNull @Size(max = 200) String descrizione) {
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
		if (obj instanceof Prodotto o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}
}
