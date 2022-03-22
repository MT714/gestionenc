package pcto.gruppo4.gestionenc.config;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

@Configuration
@EnableWebSecurity
public class SecurityConfigurer extends WebSecurityConfigurerAdapter {
	@Autowired
	private DataSource dataSource;

	@Override
	protected void configure(AuthenticationManagerBuilder auth) throws Exception {
		auth.jdbcAuthentication().passwordEncoder(passwordEncoder())
				.dataSource(dataSource)
				.usersByUsernameQuery("SELECT user, psw, abilitato FROM Utente WHERE user = ?")
				.authoritiesByUsernameQuery("SELECT user, autorita FROM Utente WHERE user = ?");
	}

	@Override
	protected void configure(HttpSecurity http) throws Exception {
		final String SUPERVISORE = "SUPERVISORE";
		final String ADMIN = "ADMIN";
		http.authorizeRequests()
				.antMatchers("/azioniCorrettive/visualizza").authenticated()
				.antMatchers("/nonConformita/esegui").authenticated()
				.antMatchers("/nonConformita/visualizza").authenticated()
				.antMatchers("/azioniCorrettive/modifica").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/azioniCorrettive/visualizzaACRep").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/nonConformita/eseguiNCRep").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/nonConformita/modifica").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/nonConformita/visualizzaNCRep").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/azioniCorrettive/assegna").hasAnyAuthority(SUPERVISORE, ADMIN)
				.antMatchers("/utenti/visualizza").hasAnyAuthority(SUPERVISORE, ADMIN)
				.and().formLogin().permitAll()
				.defaultSuccessUrl("/menu")
				.and().logout().permitAll()
				.logoutRequestMatcher(new AntPathRequestMatcher("/logout"));
	}

	@Bean
	public PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}
}
