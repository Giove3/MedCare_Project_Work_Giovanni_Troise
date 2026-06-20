# MedCare - Project Work Giovanni Troise

MedCare è una applicazione full-stack API-based per la gestione digitale di servizi sanitari in una clinica privata polispecialistica fittizia, denominata **MedCare Clinic**.

Il progetto è stato predisposto per il Project Work Pegaso - L-31, Tema n. 1 "La digitalizzazione dell'impresa", Traccia n. 16.

## Moduli applicativi

- `portal`: frontend Angular;
- `profiling`: microservizio Spring Boot per utenti, ruoli, login e JWT;
- `prenotation`: microservizio Spring Boot per visite, slot e prenotazioni;
- `doc-repo`: microservizio Spring Boot e MongoDB per referti e documenti sanitari;
- `notification`: microservizio Spring Boot e MongoDB per logging e notifiche;
- `billing`: microservizio Spring Boot per dashboard economica e pagamenti.

## Dati progetto

- Studente: Giovanni Troise
- Titolo: MedCare: applicazione full-stack API-based per la gestione digitale di servizi sanitari
- Organizzazione: MedCare Clinic

## Requisiti locali

- Java 17;
- Maven;
- Node.js LTS e npm;
- MongoDB locale su `127.0.0.1:27017` per `doc-repo` e `notification`;
- SQL Server opzionale per l'esecuzione standard;
- Profilo demo H2 per l'esecuzione locale rapida di `profiling`, `prenotation` e `billing`.

## Avvio rapido con profilo demo H2

Per la demo locale e la produzione degli screenshot funzionali è disponibile il profilo `demo`, basato su database H2 in memoria. Questo evita la configurazione di SQL Server e mantiene comunque la compatibilità con la configurazione SQL Server presente nei file `application.properties`.

Avviare i microservizi principali con:

```powershell
cd profiling
mvn spring-boot:run -Dspring-boot.run.profiles=demo
```

```powershell
cd prenotation
mvn spring-boot:run -Dspring-boot.run.profiles=demo
```

```powershell
cd billing
mvn spring-boot:run -Dspring-boot.run.profiles=demo
```

Per Eclipse è possibile impostare nei VM arguments della Run Configuration:

```text
-Dspring.profiles.active=demo
```

Per i microservizi MongoDB:

```powershell
cd doc-repo
mvn spring-boot:run
```

```powershell
cd notification
mvn spring-boot:run -Dspring-boot.run.profiles=demo
```

## Porte applicative

| Componente | URL |
|---|---|
| Frontend Angular | `http://localhost:4200` |
| Profiling | `http://localhost:8080` |
| Prenotation | `http://localhost:8081` |
| Doc-repo | `http://localhost:8082` |
| Notification | `http://localhost:8083` |
| Billing | `http://localhost:8084` |

## Avvio frontend

```powershell
cd portal
npm install
npm run start -- --proxy-config proxy.conf.json
```

Aprire poi:

```text
http://localhost:4200
```

## Swagger UI

| Microservizio | Swagger |
|---|---|
| Profiling | `http://localhost:8080/swagger-ui.html` |
| Prenotation | `http://localhost:8081/swagger-ui.html` |
| Doc-repo | `http://localhost:8082/swagger-ui.html` |
| Notification | `http://localhost:8083/swagger-ui.html` |
| Billing | `http://localhost:8084/swagger-ui.html` |

## Credenziali demo

| Ruolo | Username | Password |
|---|---|---|
| Admin | `ADM1001` | `Medcare123!` |
| Medico cardiologia | `MED1001` | `Medcare123!` |
| Medico oculistica | `MED1002` | `Medcare123!` |
| Paziente | `PAT1001` | `Medcare123!` |

## Documentazione

Nel repository sono inclusi:

- `README.md`: istruzioni di avvio e configurazione;
- `OVERVIEW_FUNZIONALE.md`: descrizione funzionale dei moduli e dei flussi;
- `OVERVIEW_TECNICA.md`: panoramica tecnica dei microservizi e delle API;
- `data_setup/`: script di popolamento dati demo.

La relazione finale con screenshot e il materiale di consegna universitaria sono mantenuti separatamente dal repository pubblico.

## Note GitHub

Il repository non deve includere cartelle generate localmente come `target/`, `node_modules/`, `.metadata/`, `dist/` o cache IDE. Queste cartelle sono escluse tramite `.gitignore`.
