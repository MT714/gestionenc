# GestioneNC

Gestionale web per registrare e seguire le non conformità aziendali. Ogni segnalazione è associata a un lotto di prodotto. L’applicazione permette di aggiornare lo stato della non conformità, registrare l’esito dell’analisi e seguire le azioni correttive, preventive e di verifica fino alla conclusione.

## Funzionalità

| Ruolo | Attività principali |
| --- | --- |
| Utente | Inserisce segnalazioni, consulta le proprie segnalazioni e vede le azioni assegnate. |
| Supervisore | Consulta le non conformità e le azioni del reparto, inserisce reclami e assegna azioni. |
| Amministratore | Consulta le non conformità, le azioni e gli utenti a livello aziendale e crea azioni preventive. |

## Avvio in locale

Servono **JDK 17** e un server **MySQL** con il relativo client. Il Maven Wrapper incluso scarica Maven 3.8.4 al primo utilizzo. Esegui i comandi dalla radice del repository.

### 1. Prepara il database

Crea un database locale dedicato e importa [GestioneNC.sql](GestioneNC.sql) con un account MySQL che abbia i permessi necessari. Lo script ricrea le tabelle e le popola con dati di esempio. Ogni nuova importazione cancella i dati presenti in quelle tabelle.

```sh
mysql -u nome_utente_mysql -p -e 'CREATE DATABASE GestioneNC CHARACTER SET utf8mb4;'
mysql --default-character-set=utf8mb4 -u nome_utente_mysql -p GestioneNC < GestioneNC.sql
```

### 2. Configura e avvia l’applicazione

Imposta le variabili di ambiente con le credenziali dell’account MySQL che userà l’applicazione. Se MySQL usa un host o una porta diversi, aggiorna l’URL JDBC.

```sh
export SPRING_DATASOURCE_URL='jdbc:mysql://localhost:3306/GestioneNC'
export SPRING_DATASOURCE_USERNAME='nome_utente_mysql'
export SPRING_DATASOURCE_PASSWORD='password_mysql'
sh ./mvnw spring-boot:run
```

Su Windows, imposta le stesse variabili di ambiente e avvia Maven con `.\mvnw.cmd spring-boot:run`.

Apri [http://localhost:8080](http://localhost:8080) e accedi con un account abilitato nella tabella `Utenti`. Se non conosci la password di un account di esempio, imposta nella colonna `psw` di quell’account l’hash BCrypt di una password scelta per il test locale.

## Build e test

Con il database configurato come sopra, `sh ./mvnw test` esegue i test e `sh ./mvnw package` genera il WAR `target/gestionenc-1.0.0.war`. Puoi avviare il WAR con `java -jar target/gestionenc-1.0.0.war` usando le stesse variabili di ambiente.

## Struttura del progetto

- [src/main/java/pcto/gruppo4/gestionenc](src/main/java/pcto/gruppo4/gestionenc) contiene il codice Java con Spring Boot 2.6.4, Spring MVC, Spring Security e Spring Data JPA.
- [src/main/webapp/WEB-INF/jsp](src/main/webapp/WEB-INF/jsp) contiene le viste JSP. CSS, JavaScript e altri asset si trovano in [src/main/resources/static](src/main/resources/static).
- [application.properties](src/main/resources/application.properties) contiene la configurazione di Spring e del datasource MySQL.
