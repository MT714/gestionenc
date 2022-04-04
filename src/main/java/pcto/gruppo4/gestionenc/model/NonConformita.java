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

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity
public class NonConformita implements Serializable {
	// Fields
	@Setter(AccessLevel.PRIVATE)
	@Id @GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	private String descrizione;

	@Enumerated(EnumType.STRING)
	private StatoNC stato = StatoNC.SEGNALAZIONE;

	@Setter(AccessLevel.PRIVATE)
	private LocalDate dataSegnalazione = LocalDate.now();

	private LocalDate dataFineAnalisi;

	private String risultatoAnalisi;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne @JoinColumn(name = "lotto")
	private Lotto lotto;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne @JoinColumn(name = "cliente")
	private Esterno cliente;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne @JoinColumn(name = "utente")
	private Utente utente;

	@Setter(AccessLevel.PRIVATE)
	@ManyToOne @JoinColumn(name = "reparto")
	private Reparto reparto;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "nc")
	private List<Azione> azioni;

	// Constructors
	public NonConformita(String descrizione,  Lotto lotto,  Utente utente) {
		this.descrizione = descrizione;
		this.lotto = lotto;
		this.utente = utente;
	}

	public NonConformita(String descrizione,  Lotto lotto,  Reparto reparto) {
		this.descrizione = descrizione;
		this.lotto = lotto;
		this.reparto = reparto;
	}

	// Methods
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
