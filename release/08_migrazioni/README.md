# Migrazioni non automatiche

Questa cartella raccoglie interventi storici che non devono essere eseguiti automaticamente dal master.

Prima di aggiungere una migrazione:
- identificare esattamente le righe interessate;
- verificare le dipendenze e gli eventuali dati operativi;
- predisporre query di pre-check e post-check;
- documentare la reversibilità o l'impossibilità di rollback;
- provarla sulla replica Docker.

In particolare, i DELETE storici su `ops_chk_ist_valore` e le migrazioni di emendamenti pregressi restano esclusi dal rilascio standard.
