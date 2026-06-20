# MedCare Portal

Frontend Angular dell'applicazione MedCare.

## Funzioni principali

- home page informativa;
- login con token JWT;
- registrazione paziente;
- dashboard differenziate per paziente, medico e amministratore;
- prenotazione visite;
- consultazione referti;
- agenda medico;
- caricamento referti e anamnesi digitale;
- dashboard economica amministrativa.

## Avvio locale

```powershell
npm install
npm run start -- --proxy-config proxy.conf.json
```

URL locale: `http://localhost:4200`.

Il file `proxy.conf.json` instrada le chiamate verso i microservizi backend in esecuzione sulle porte 8080, 8081, 8082 e 8084.

## Build

```powershell
npm run build
```
