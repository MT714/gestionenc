package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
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
@Entity @Table(name = "Fornitori")
public class Fornitore implements Serializable {
	@Setter(AccessLevel.PRIVATE)
	@Id @Size(min = 11, max = 11)
	private String piva;

	@NotBlank @Size(max = 100)
	private String nome;

	@Column(unique = true)
	@NotNull @Size(min = 10, max = 10)
	private String telefono;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "fornitore")
	private List<Lotto> lottiForniti;

	@Override
	public String toString() {
		return piva;
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Fornitore o)
			return piva.equals(o.piva);
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(piva);
	}
}
