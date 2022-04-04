package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Esterni")
public class Esterno implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id
	private String piva;

	private String nome;

	private String telefono;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "fornitore")
	private List<Lotto> lottiForniti;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "cliente")
	private List<NonConformita> reclami;

	// Constructors
	public Esterno(String piva, String nome, String telefono) {
		this.piva = piva;
		this.nome = nome;
		this.telefono = telefono;
	}

	// Methods
	@Override
	public String toString() {
		return piva;
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Esterno o)
			return piva.equals(o.piva);
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(piva);
	}
}
