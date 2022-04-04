package pcto.gruppo4.gestionenc.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Utenti")
public class Utente implements Serializable {
	// Fields
	@Id
	private String user;

	private String psw;

	@Enumerated(EnumType.STRING)
	private AutoritaUtente autorita = AutoritaUtente.UTENTE;

	private boolean abilitato = true;

	private String email;

	private String nome;

	private String cognome;

	@Setter(AccessLevel.PRIVATE)
	@Column(unique = true)
	private String cf;

	@Setter(AccessLevel.PRIVATE)
	
	private LocalDate dataNascita;

	@ManyToOne @JoinColumn(name = "reparto")
	private Reparto reparto;

	// Children
	@Setter(AccessLevel.PRIVATE)
	@OneToMany(mappedBy = "utente", cascade = CascadeType.ALL)
	private List<NonConformita> segnalazioni;

	@Setter(AccessLevel.PRIVATE)
	@ManyToMany(cascade = CascadeType.ALL) @JoinTable(
		name = "UtenteAzione",
		joinColumns = @JoinColumn(name = "utente"),
		inverseJoinColumns = @JoinColumn(name = "azione")
	)
	private List<Azione> azioni;

	// Constructors
	public Utente(String user,  String psw, String nome, String cognome, String cf, LocalDate dataNascita) {
		this.user = user;
		this.psw = psw;
		this.nome = nome;
		this.cognome = cognome;
		this.cf = cf;
		this.dataNascita = dataNascita;
	}

	// Methods
	@Override
	public String toString() {
		return user;
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Utente o)
			return user.equals(o.user);
		return false;
	}

	@Override
	public int hashCode() {
		return System.identityHashCode(user);
	}

	// Inner
	public enum AutoritaUtente {
		UTENTE,
		SUPERVISORE,
		ADMIN
	}
}