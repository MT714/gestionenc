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
				.usersByUsernameQuery("SELECT user, psw, abilitato FROM Utenti WHERE user = ?")
				.authoritiesByUsernameQuery("SELECT user, autorita FROM Utenti WHERE user = ?");
	}

	@Override
	protected void configure(HttpSecurity http) throws Exception {
		final String SUPERVISORE = "SUPERVISORE";
		final String ADMIN = "ADMIN";
		http.authorizeRequests()
				.antMatchers("/azioni/listaReparto").hasAuthority(SUPERVISORE)
				.antMatchers("/azioni/listaAzienda").hasAuthority(ADMIN)
				.antMatchers("/azioni/nuovaAP").hasAuthority(ADMIN)
				.antMatchers("/azioni/*/*").hasAnyAuthority(SUPERVISORE, ADMIN)

				.antMatchers("/nonConformita/reclama").hasAuthority(SUPERVISORE)
				.antMatchers("/nonConformita/visualizzaNCReparto").hasAuthority(SUPERVISORE)
				.antMatchers("/nonConformita/visualizzaNCAzienda").hasAuthority(ADMIN)
				.antMatchers("/nonConformita/*/*").hasAnyAuthority(SUPERVISORE, ADMIN)

				.antMatchers("/utenti/**").hasAnyAuthority(SUPERVISORE, ADMIN)

				.anyRequest().authenticated()

				.and().formLogin()
				.defaultSuccessUrl("/menu")

				.and().logout()
				.logoutRequestMatcher(new AntPathRequestMatcher("/logout"));
	}

	@Bean
	public PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}
}
