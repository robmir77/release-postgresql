# Emendamenti - Esempi API

## Esempi Completi di Body API

### Esempio 1: Creazione Variazione Cambio Denominazione

**Request: GET /api/emendamenti/variazioni/get/2024-1-IT01-KA121-HE-000001**

```json
{
  "projectCode": "2024-1-IT01-KA121-HE-000001",
  "statoEmendamento": "BOZZA",
  "idRegistroEmendamento": "a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d",
  "projectCodePropagabili": ["2024-1-IT01-KA121-HE-000002", "2024-1-IT01-KA121-HE-000003"],
  "projectCodePropagabiliSaved": [],
  "categorie": [
    {
      "idGruppo": "g1",
      "cdGruppo": "EME_RV_CAMBIO_DENOMINAZIONE",
      "dlGruppo": "Cambio Denominazione",
      "flPropagabileMultiProgetto": "YES",
      "ntHtmlInfo": "<p>Informazioni sul cambio denominazione</p>",
      "sezioni": [
        {
          "idSezione": "s1",
          "cdSezione": "EME_RV_DATI_ORG_DENOMINAZIONE",
          "dlDescrizione": "Dati Organizzazione",
          "nrOrdine": 10,
          "flAttiva": "YES",
          "flDuplicabile": "NO",
          "campi": [
            {
              "idCampo": "c1",
              "cdCampo": "EME_RV_CDO_NUOVA_DENOMINAZIONE",
              "dlLabel": "Nuova denominazione",
              "tpDato": "TEXT",
              "flObbligatorio": "YES",
              "nrOrdine": 10,
              "vlValore": null,
              "vlValoreIniziale": "Vecchia Denominazione SRL"
            },
            {
              "idCampo": "c2",
              "cdCampo": "EME_RV_CDO_CO_ACCORPAMENTO_ENTI",
              "dlLabel": "Accorpamento di 2 enti",
              "tpDato": "SELECT_QUERY",
              "flObbligatorio": "YES",
              "nrOrdine": 20,
              "opzioni": [
                {"value": "YES", "label": "Si"},
                {"value": "NO", "label": "No"}
              ],
              "vlValore": null,
              "vlValoreIniziale": null
            },
            {
              "idCampo": "c3",
              "cdCampo": "EME_RV_CDO_CD_OID_DA_MANTENERE",
              "dlLabel": "OID da mantenere",
              "tpDato": "HIDDEN_TEXT",
              "flObbligatorio": "NO",
              "nrOrdine": 30,
              "vlValore": "99999999",
              "vlValoreIniziale": null,
              "flVisibileCondizionale": true
            }
          ]
        }
      ]
    }
  ]
}
```

### Esempio 2: Submit Variazione con Propagazione

**Request: POST /api/emendamenti/variazioni/submit**

```json
{
  "idRegistroEmendamento": "a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d",
  "projectCode": "2024-1-IT01-KA121-HE-000001",
  "valori": [
    {
      "idCampo": "c1",
      "vlValore": "Nuova Denominazione 2024 SRL"
    },
    {
      "idCampo": "c2",
      "vlValore": "YES"
    },
    {
      "idCampo": "c3",
      "vlValore": "99999999"
    }
  ],
  "projectCodeSelezionati": ["2024-1-IT01-KA121-HE-000002"]
}
```

**Response:**

```json
{
  "esito": "OK",
  "idEmendamento": "e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t",
  "stato": "INVIATA",
  "tipoEmendamento": "BILAT_FIRMA_DG",
  "numeroEmendamento": null,
  "propagazioniCreate": 1
}
```

### Esempio 3: Valutazione Emendamento

**Request: GET /api/emendamenti/valutazioni/get/e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t**

```json
{
  "projectCode": "2024-1-IT01-KA121-HE-000001",
  "idRegistroEmendamento": "e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t",
  "projectCodePropagabili": ["2024-1-IT01-KA121-HE-000002"],
  "idRegistroEmendamentiPropagabili": ["p1q2r3s4-t5u6-4v7w-8x9y-0z1a2b3c4d5e"],
  "stato": "IN_COMPILAZIONE",
  "valori": [
    {
      "idValore": "v1",
      "idIst": "e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t",
      "idCampo": "c1",
      "cdCampo": "EME_RV_CDO_NUOVA_DENOMINAZIONE",
      "dlLabel": "Nuova denominazione",
      "vlValore": "Nuova Denominazione 2024 SRL",
      "vlValoreIniziale": "Vecchia Denominazione SRL",
      "vlValoreVisualizzato": "Nuova Denominazione 2024 SRL",
      "vlValoreInizialeVisualizzato": "Vecchia Denominazione SRL",
      "esitoAn": null,
      "noteAn": null,
      "isEditable": true,
      "flDaVisualizzare": "YES"
    },
    {
      "idValore": "v2",
      "idIst": "e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t",
      "idCampo": "chk1",
      "cdCampo": "EME_CHK_DEN_DENOMINAZIONE_VALIDA",
      "dlLabel": "Denominazione valida",
      "vlValore": null,
      "vlValoreIniziale": null,
      "vlValoreVisualizzato": null,
      "vlValoreInizialeVisualizzato": null,
      "esitoAn": null,
      "noteAn": null,
      "isEditable": true,
      "flDaVisualizzare": "YES"
    }
  ]
}
```

### Esempio 4: Conferma Valutazioni con Propagazione

**Request: POST /api/emendamenti/valutazioni/conferma**

```json
{
  "idRegistroEmendamento": "e1f2g3h4-i5j6-4k7l-8m9n-0o1p2q3r4s5t",
  "variazioni": [
    {
      "idValore": "v1",
      "esitoAn": "CONFERMATA",
      "noteAn": "Denominazione corretta secondo visura camerale"
    }
  ],
  "checklist": [
    {
      "idValore": "v2",
      "esitoAn": "CONFERMATA",
      "noteAn": "Verificato"
    }
  ],
  "propagazioni": [
    {
      "cdProjectCode": "2024-1-IT01-KA121-HE-000002",
      "accettata": true,
      "idChkIst": "p1q2r3s4-t5u6-4v7w-8x9y-0z1a2b3c4d5e"
    }
  ]
}
```

**Response:**

```json
{
  "esito": "OK",
  "messaggio": "Valutazioni confermate con successo",
  "idEmendamentiCreati": [
    "f6g7h8i9-j0k1-4l2m-8n3o-0p4q5r6s7t8u"
  ],
  "statoChecklist": "COMPLETATA",
  "statoEmendamento": "DAFIRM"
}
```

## Endpoint REST API

### Endpoint di Query

- `GET /getAllProjectCallYear` - Ottieni gli anni di call dei progetti
- `GET /getAllRounds` - Ottieni i round
- `GET /getAllKAs` - Ottieni le Key Actions
- `GET /getAllSettori` - Ottieni i settori
- `GET /getSettoriUtente` - Ottieni i settori dell'utente
- `GET /getAllDecretiCalls` - Ottieni i decreti delle call
- `GET /getAllDecretiRounds` - Ottieni i decreti dei round
- `GET /getAllNatureGiuridiche` - Ottieni i tipi di natura giuridica
- `GET /getAllUtentiAN` - Ottieni gli utenti AN
- `GET /getAllStatiProgetto` - Ottieni gli stati dei progetti
- `GET /getAllGruppi` - Ottieni la lista dei gruppi di metadati (attivi, validi e con `cd_gruppo` LIKE 'EME_RV%')
- `GET /getAllSezioni` - Ottieni la lista delle sezioni di metadati (attive, valide e con `cd_sezione` LIKE 'EME_RV%')
- `GET /getAllCampi` - Ottieni la lista dei campi di metadati (attivi, validi e con `cd_campo` LIKE 'EME_RV%')
- `GET /getStatiEmendamenti` - Ottieni gli stati degli emendamenti
- `GET /getTipiEmendamenti` - Ottieni i tipi di emendamento
- `POST /progetti/find` - Trova lista progetti
- `POST /find` - Trova lista emendamenti
- `POST /findAn` - Trova emendamenti per AN
- `GET /progetto/getAN/{idEmendamento}` - Ottieni dettagli progetto per AN (filtra rappresentante legale e persona di contatto solo per organizzazione applicant 'APP')
- `GET /progetto/get/{projectCode}` - Ottieni dettagli progetto (filtra rappresentante legale e persona di contatto solo per organizzazione applicant 'APP')
- `GET /get/{idEmendamento}` - Ottieni dettagli emendamento

#### Endpoint metadati `getAll*`

`GET /getAllGruppi`, `GET /getAllSezioni` e `GET /getAllCampi` restituiscono le liste di metadati per popolare filtri e form:

- restituiscono solo record attivi (`fl_attiv* = 'YES'`) e in periodo di validità
- filtrati ai soli codici del dominio emendamenti: `cd_gruppo`/`cd_sezione`/`cd_campo` LIKE `'EME_RV%'`
- ordinamento alfabetico case-insensitive sul nome visualizzato
- etichette concatenate per garantire unicità:
  - sezioni: `dlDescrizione` = `{dl_gruppo} - {dl_descrizione}`
  - campi: `dlLabel` = `{dl_gruppo} - {dl_descrizione sezione} - {dl_label}`

#### Filtro per sezioni

Sia `POST /find` (body `ChkEmendamentiFilterModel`) sia `POST /findAn` (body `FindEmendamentiRequest`) accettano il campo opzionale `sezioni`: una lista di stringhe. Se la lista è assente o vuota nessun filtro viene applicato. Ogni valore viene confrontato con `cd_sezione` oppure `dl_descrizione` della sezione metadata: l'emendamento viene restituito se contiene almeno un valore (`ops_chk_ist_valore` → `ops_chk_mtd_campo` → `ops_chk_mtd_sezione`) corrispondente a uno degli elementi della lista.

```json
{
  "sezioni": ["EME_CHK_SEZ_PARERE_FINALE", "Verifica dati partner entrante"]
}
```

#### Flag propagazione multi progetto

Sia `POST /find` sia `POST /findAn` restituiscono in ogni elemento della lista il campo booleano `propagazioneMultiProgetto`: `true` se l'emendamento ha almeno una propagazione verso altri progetti (tabella `ops_chk_ist_propagazione`), `false` altrimenti.

#### Numero emendamento

`POST /find`, `POST /findAn` e `POST /variazioni/find` restituiscono in ogni elemento della lista (`FindEmendamentiResponseItem`) il campo `numeroEmendamento` (Integer, da `ops_prg_eme_emendamento.pg_progressivo_anno_emendamento`):

- `null` se il numero non è ancora stato assegnato (es. emendamento in BOZZA/INVIATA o tipo senza progressivo)
- valorizzato dopo l'assegnazione del numero (passaggio a DAFIRM/EMEND, compilazione checklist `EME_CHK_NUMERO_EMENDAMENTO` per BILAT_FIRMA_DG, import da URBI/PMM)

```json
{
  "codiceProgetto": "2021-1-IT02-KA121-SCH-000012027",
  "tipoEmendamento": "Firma DG",
  "numeroEmendamento": 6,
  "propagazioneMultiProgetto": false
}
```

### Endpoint di Workflow

- `POST /take-in-charge/{idEmendamento}` - Prendi in carico l'emendamento
- `POST /stato/{idEmendamento}` - Cambia stato dell'emendamento
- `POST /accept/{idEmendamento}` - Accetta emendamento
- `POST /reject/{idEmendamento}` - Rifiuta emendamento

### Endpoint Documenti

- `POST /downloadAllegato` - Scarica allegato
- `POST /anteprimaAllegato` - Anteprima allegato
- `GET /downloadEmendamento/{idEmendamento}` - Scarica emendamento
- `GET /allegati/get/{idEmendamento}` - Ottieni lista allegati
- `GET /emendamentoFile/get/{idEmendamento}` - Ottieni file emendamento
- `GET /anteprimaPdf/{idEmendamento}` - Anteprima PDF

### Endpoint Richieste di Integrazione

- `GET /request-integration/type/{idEmendamento}` - Ottieni tipo richiesta di integrazione
- `POST /request-integration/{idEmendamento}` - Invia richiesta di integrazione
- `POST /request-integration/preview/{idEmendamento}` - Anteprima richiesta di integrazione
- `POST /richieste/{idEmendamento}` - Ottieni richieste di integrazione
