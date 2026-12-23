# IP Changer — Vodafone Wi-Fi 6 Station RHG3006

Progetto Android (Java) di prova per leggere l'IP pubblico e richiedere alla Vodafone Station una **riconnessione della fibra**, senza inviare il comando di riavvio del router.

## Stato del progetto

Questa è una prima versione sorgente, non ancora collaudata sul router dell'utente. Il codice si basa sul protocollo pubblico implementato dal progetto open source `aiovodafone` per i router Sercomm. La compatibilità reale dipende dal firmware installato sulla Station.

L'app esegue un controllo preventivo: legge `fiber_ready` da `data/statussupportstatus.json`. Invia `fiber_reconnect=1` soltanto quando il valore è `1`. Non invia `restart_device=1`.

## Cosa fa

- rileva il gateway Wi-Fi del telefono come indirizzo predefinito del router;
- permette di modificare manualmente l'indirizzo, l'utente e la password router;
- mostra l'IP pubblico usando `https://api.ipify.org`;
- prova ad autenticarsi localmente sulla Station;
- controlla se la funzione di riconnessione fibra risulta disponibile;
- dopo il comando attende fino a 150 secondi e confronta l'IP prima/dopo.

La password router non viene salvata in SharedPreferences o inviata a un server dell'app. Viene usata nella comunicazione locale con il router. Per leggere l'IP pubblico, l'app contatta `api.ipify.org`.

## Requisiti per compilare

- Android Studio recente;
- Android SDK Platform 35;
- JDK 17;
- telefono Android collegato alla rete Wi-Fi della Vodafone Station.

## Come creare l'APK

1. Estrai la cartella `IPChanger_RHG3006` sul PC.
2. Apri Android Studio e scegli **Open**.
3. Seleziona la cartella `IPChanger_RHG3006` (quella che contiene `settings.gradle`).
4. Apri **Tools > SDK Manager** e installa **Android SDK Platform 35** e gli strumenti di build suggeriti.
5. In alternativa alla sincronizzazione dall'IDE, esegui `BUILD_APK_WINDOWS.bat` dalla cartella del progetto: lo script scarica Gradle 8.9 dal sito ufficiale e compila l'APK usando l'SDK Android installato.
6. L'APK di debug sarà creato in `app/build/outputs/apk/debug/app-debug.apk`.

## Primo test consigliato

1. Collega il telefono al Wi-Fi di casa (non usare la rete mobile).
2. Apri l'app e verifica l'indirizzo router rilevato. Di norma è il gateway mostrato dal telefono.
3. Inserisci il nome utente e la **password del router** stampata sull'etichetta della Station. Non è la password Wi-Fi.
4. Premi **Verifica compatibilità**. Questo test non interrompe la connessione.
5. Procedi con **Cambia IP pubblico** solo se il test dichiara che `fiber_ready = 1`.

## Avvertenze

- La riconnessione fibra interrompe temporaneamente Internet per tutti i dispositivi collegati; il Wi-Fi della Station dovrebbe rimanere attivo.
- Il comando non garantisce un IP differente: Vodafone può assegnare nuovamente lo stesso indirizzo.
- Non premere il tasto fisico RESET e non cambiare impostazioni WAN.
- Se il test non trova `fiber_ready = 1`, l'app non invia il comando. In quel caso serve verificare il firmware e la risposta della Station prima di procedere.
- L'accesso HTTP locale è abilitato nell'app perché l'interfaccia della Station usa HTTP in rete locale. Installa l'APK soltanto su un telefono personale e proteggi il telefono con blocco schermo.

## Riferimenti tecnici

- Home Assistant Vodafone Station: https://www.home-assistant.io/integrations/vodafone_station
- Implementazione Sercomm `aiovodafone`: https://github.com/chemelli74/aiovodafone
- Guida Vodafone RHG3006: https://guides.vodafone.com/pdf-viewer.aspx?gid=514358169&src=%2F~%2Fmedia%2FFiles%2FV%2Fvodafone%2Fdevice-guides%2Fdata%2Fvodafone-wi-fi-6-station-rhg3006-qsg-italian.pdf
