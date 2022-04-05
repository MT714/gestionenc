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

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
@Table(name = "Lotti")
public class Lotto implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
<<<<<<< HEAD
	@Id @GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	
	@ManyToOne @JoinColumn(name = "prodotto")
=======
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	@NotNull
	@ManyToOne
	@JoinColumn(name = "prodotto")
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
	private Prodotto prodotto;

	private int quantita = 1;

<<<<<<< HEAD
=======
	@NotNull
	@DecimalMin("0")
	@Digits(integer = 18, fraction = 2)
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20
	private BigDecimal prezzo;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne
	@JoinColumn(name = "produttore")
	private Reparto produttore;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne
	@JoinColumn(name = "fornitore")
	private Esterno fornitore;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "lotto")
	private List<NonConformita> nonConformita;


	// Methods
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
