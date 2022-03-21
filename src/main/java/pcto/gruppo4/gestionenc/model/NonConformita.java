package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Digits;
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
public class NonConformita implements Serializable {
	@Setter(AccessLevel.PRIVATE)
	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long codice;

	@NotBlank
	@Size(max = 200)
	private String descrizione;

	@Column(columnDefinition = "enum('SEGNALAZIONE','RIFIUTATA', 'APERTA', 'CHIUSA')")
	@NotNull
	@Enumerated(EnumType.STRING)
	private StatoNC stato;

	@NotNull
	private LocalDate dataSegnalazione;

	private LocalDate dataFineAnalisi;

	@DecimalMin("0")
	@Digits(integer = 18, fraction = 2)
	private BigDecimal costoRilevato;

	@NotNull
	@ManyToOne
	@JoinColumn(name = "lotto")
	private Lotto lotto;

	@ManyToOne
	@JoinColumn(name = "cliente")
	private Cliente cliente;

	@ManyToOne
	@JoinColumn(name = "utente")
	private Utente utente;

	@ManyToOne
	@JoinColumn(name = "reparto")
	private Reparto reparto;

	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "nc")
	private List<AzioneCorrettiva> azioniCorrettive;

	public NonConformita(@NotBlank @Size(max = 200) String descrizione, @NotNull Lotto lotto, Utente utente) {
		this.descrizione = descrizione;
		stato = StatoNC.SEGNALAZIONE;
		dataSegnalazione = LocalDate.now();
		this.lotto = lotto;
		this.utente = utente;
	}

	public NonConformita(@NotBlank @Size(max = 200) String descrizione, @NotNull Lotto lotto, Reparto reparto) {
		this.descrizione = descrizione;
		stato = StatoNC.SEGNALAZIONE;
		dataSegnalazione = LocalDate.now();
		this.lotto = lotto;
		this.reparto = reparto;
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
