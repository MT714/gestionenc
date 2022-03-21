package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
@Table(name = "AzioniCorrettive")
public class AzioneCorrettiva implements Serializable {
	@Setter(AccessLevel.PRIVATE)
	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@NotNull
	@ManyToOne
	@JoinColumn(name = "nc")
	private NonConformita nc;

	@NotNull
	private LocalDate dataInizio;

	@NotNull
	private LocalDate dataFine;

	@NotBlank
	@Size(max = 200)
	private String descrizione;

	@NotBlank
	@Size(max = 200)
	private String risultato;

	@NotNull
	private boolean diControllo;

	@Setter(AccessLevel.PRIVATE)
	@ManyToMany(mappedBy = "azioniCorrettive")
	private List<Utente> utenti;

	@Override
	public String toString() {
		return Long.toString(codice);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof AzioneCorrettiva o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}
}