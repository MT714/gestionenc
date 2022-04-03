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
import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter @Setter
@NoArgsConstructor(access = AccessLevel.PACKAGE)
@Entity @Table(name = "Utenti")
public class Utente implements Serializable {
	// Fields
	@Id @Size(min = 5, max = 30)
	private String user;

	@NotNull @Size(min = 60, max = 60)
	private String psw;

	@NotNull @Enumerated(EnumType.STRING)
	private AutoritaUtente autorita = AutoritaUtente.UTENTE;

	private boolean abilitato = true;

	@NotBlank @Email @Size(max = 50)
	private String email;

	@NotBlank @Size(max = 30)
	private String nome;

	@NotBlank @Size(max = 30)
	private String cognome;

	@Setter(AccessLevel.PRIVATE)
	@Column(unique = true)
	@NotNull @Size(min = 16, max = 16)
	private String cf;

	@Setter(AccessLevel.PRIVATE)
	@NotNull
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
		joinColumns = 
			{@JoinColumn(name = "utente")},
		inverseJoinColumns = {@JoinColumn(name = "azione")}
		
	)
	private List<Azione> azioni;

	// Constructors
	public Utente(@Size(min = 5, max = 30) String user, @NotNull @Size(min = 60, max = 60) String psw,
			@NotBlank @Size(max = 30) String nome, @NotBlank @Size(max = 30) String cognome,
			@NotNull @Size(min = 16, max = 16) String cf, @NotNull LocalDate dataNascita) {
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