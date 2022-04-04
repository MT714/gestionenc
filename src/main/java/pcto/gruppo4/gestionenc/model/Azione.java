package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
@Table(name = "Azioni")
public class Azione implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne
	@JoinColumn(name = "nc")
	private NonConformita nc;

	private LocalDate dataInizio;

	private LocalDate dataFine;

	private String descrizione;

	private String risultato;

	@Setter(AccessLevel.PRIVATE)
	@Enumerated(EnumType.STRING)
	private TipoAzione tipo = TipoAzione.CORRETTIVA;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@ManyToMany(mappedBy = "azioni")
	private List<Utente> utenti;

	// Constructors
	public Azione(NonConformita nc, LocalDate dataInizio, LocalDate dataFine, String descrizione, TipoAzione tipo) {
		this.nc = nc;
		this.dataInizio = dataInizio;
		this.dataFine = dataFine;
		this.descrizione = descrizione;
		this.tipo = tipo;
	}

	public Azione(LocalDate dataInizio, LocalDate dataFine, String descrizione, TipoAzione tipo) {
		this.dataInizio = dataInizio;
		this.dataFine = dataFine;
		this.descrizione = descrizione;
		this.tipo = tipo;
	}

	// Methods
	public boolean isConclusa() {
		return dataFine.compareTo(LocalDate.now()) < 0;
	}

	@Override
	public String toString() {
		return Long.toString(codice);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Azione o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}

	// Inner
	public enum TipoAzione {
		PREVENTIVA,
		CORRETTIVA,
		VERIFICA
	}
}