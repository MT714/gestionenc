package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Digits;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Lotti")
public class Lotto implements Serializable {
	@Setter(AccessLevel.PRIVATE)
	@Id @GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@NotNull
	@ManyToOne @JoinColumn(name = "prodotto")
	private Prodotto prodotto;

	@NotNull @Min(1)
	private int quantita;

	@NotNull @DecimalMin("0")
	@Digits(integer = 18, fraction = 2)
	private BigDecimal prezzo;

	@ManyToOne @JoinColumn(name = "reparto")
	private Reparto reparto;

	@ManyToOne @JoinColumn(name = "fornitore")
	private Fornitore fornitore;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "lotto")
	private List<NonConformita> nonConformita;

	@Override
	public String toString() {
		return Long.toString(codice);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Lotto o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}
}
