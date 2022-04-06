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
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
public class NonConformita implements Serializable {
	// Fields
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private long codice;

	private String descrizione;

	@Enumerated(EnumType.STRING)
	private StatoNC stato = StatoNC.SEGNALAZIONE;

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dataSegnalazione = LocalDate.now();

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dataFineAnalisi;

	private String risultatoAnalisi;

	@ManyToOne
	@JoinColumn(name = "lotto")
	private Lotto lotto;

	@ManyToOne
	@JoinColumn(name = "cliente")
	private Esterno cliente;

	@ManyToOne
	@JoinColumn(name = "utente")
	private Utente utente;

	@ManyToOne
	@JoinColumn(name = "reparto")
	private Reparto reparto;

	// Children
	@OneToMany(mappedBy = "nc")
	private List<Azione> azioni;

	// Constructors
	public NonConformita(Utente utente) {
		this.utente = utente;
	}

	public NonConformita(Reparto reparto){
		this.reparto = reparto;
	}

	// Methods
	public boolean isValid() {
		return descrizione != null && stato != null && lotto != null;
	}

	@Override
	public String toString() {
		return Long.toString(codice);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof NonConformita o)
			return codice == o.codice;
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(codice);
	}

	// Inner
	public enum StatoNC {
		SEGNALAZIONE,
		RIFIUTATA,
		APERTA,
		CHIUSA
	}
}
