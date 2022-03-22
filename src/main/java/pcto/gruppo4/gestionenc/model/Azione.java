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
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
public class Azione implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id @GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@Setter(AccessLevel.PRIVATE)
	@NotNull
	@ManyToOne @JoinColumn(name = "nc")
	private NonConformita nc;

	@NotNull
	private LocalDate dataInizio;

	private LocalDate dataFine;

	@NotBlank @Size(max = 200)
	private String descrizione;

	@Size(max = 200)
	private String risultato;

	@Setter(AccessLevel.PRIVATE)
	@NotNull @Enumerated(EnumType.STRING)
	private TipoAzione tipo = TipoAzione.CORRETTIVA;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@ManyToMany(mappedBy = "azioni")
	private List<Utente> utenti;

	// Constructors
	public Azione(@NotNull NonConformita nc, @NotNull LocalDate dataInizio, @NotNull LocalDate dataFine,
			@NotBlank @Size(max = 200) String descrizione, boolean diControllo) {
		this.nc = nc;
		this.dataInizio = dataInizio;
		this.dataFine = dataFine;
		this.descrizione = descrizione;
		this.tipo = diControllo ? TipoAzione.CONTROLLO : TipoAzione.CORRETTIVA;
	}	

	public Azione(@NotNull LocalDate dataInizio, @NotBlank @Size(max = 200) String descrizione) {
		this.dataInizio = dataInizio;
		this.descrizione = descrizione;
		this.tipo = TipoAzione.PREVENTIVA;
	}

	// Methods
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
		CONTROLLO
	}
}