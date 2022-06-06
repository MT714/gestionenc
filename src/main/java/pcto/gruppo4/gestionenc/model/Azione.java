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

import org.springframework.format.annotation.DateTimeFormat;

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
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	@ManyToOne
	@JoinColumn(name = "nc")
	private NonConformita nc;

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dataInizio;

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dataFine;

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dataScadenza;

	private String descrizione;

	private String risultato;

	@Enumerated(EnumType.STRING)
	private TipoAzione tipo = TipoAzione.CORRETTIVA;

	

	// Children
	@ManyToMany(mappedBy = "azioni")
	private List<Utente> utenti;

	// Constructors
	public Azione(TipoAzione tipo) {
		this.tipo = tipo;
	}

	public Azione(NonConformita nc) {
		this.nc = nc;
	}

	// Methods
	public boolean isValid() {
		return descrizione != null && tipo != null;
	}

	public boolean isConclusa() {
		return dataFine != null && dataFine.isBefore(LocalDate.now());
	}

	public void concludi() {
		if(dataFine != null) return;
		dataFine = LocalDate.now();
		nc.setStato(NonConformita.StatoNC.CHIUSA);
 	}

	public boolean isScaduta() {
		return dataScadenza.isBefore(LocalDate.now());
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