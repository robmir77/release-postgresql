/* Giudizi report */

INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0e19742d-512a-4e22-88ae-51a25e521805'::uuid, 'SC', 'Scarso', '', 1);
INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('ad5f33f0-a0ca-4122-8845-b89f2b6c0d75'::uuid, 'DE', 'Debole', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto, che tuttavia risulta poco implementato e in ritardo rispetto alla candidatura approvata. Non sono indicate le motivazioni o, se indicate, non sono adeguate a motivare la scarsa implementazione del progetto. In generale le informazioni sono poco esaustive relativamente all’effettiva implementazione delle attività e dei risultati, anche parziali, raggiunti.', 2);
INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('0342def1-ba28-4480-9ef6-a59cf2d1da39'::uuid, 'SU', 'Sufficiente', 'Il Rapporto riporta le informazioni richieste e il quadro generale dello stato di avanzamento del progetto. Tuttavia in alcune sezioni, queste vengono riportate in maniera estremamente succinta o imprecisa. Informazioni chiare sono descritte con riguardo alle azioni di monitoraggio nonché di disseminazione e promozione del progetto oltre che alla collaborazione dei partner.', 3);
INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4082166c-4b9e-4fa6-b7cc-2fcee5f19251'::uuid, 'BU', 'Buono', 'Il Rapporto riporta in maniera chiara e organizzata lo stato dell’arte del progetto e descrive in modo dettagliato tutti gli aspetti rilevanti del progetto nel periodo di riferimento. La procedura di monitoraggio è descritta in modo soddisfacente così come la parte relativa all’impatto e alla disseminazione ed informazione.', 4);
INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('4e594414-0eb6-4f95-9b41-15a14894fff2'::uuid, 'MB', 'Molto buono', 'Il Rapporto descrive in modo più che soddisfacente le informazioni richieste giungendo ad un elevato grado di dettaglio. Il progetto è strutturato molto bene così come il sistema di monitoraggio e la sinergia tra i partner è elevata. Anche la parte sulla comunicazione e impatto è molto ben strutturata, dando una chiara evidenza delle attività realizzate e degli effetti intermedi del progetto.', 5);
INSERT INTO eplusop.ops_prg_rip_giudizio
(id, cd_giudizio, db_label, db_descrizione, db_ordinamento)
VALUES('51d8e448-eead-4fbd-8530-0a942a969009'::uuid, 'OT', 'Ottimo', 'Il Rapporto descrive in modo eccellente le informazioni richieste ed i risultati intermedi raggiunti grazie all’approccio estremamente logico e ben organizzato utilizzato. Il progetto è strutturato ottimamente, il sistema di monitoraggio è molto chiaro e realistico, così come la sinergia tra i partner, che è molto elevata. Allo stesso modo, la parte sulla comunicazione e impatto è molto ben strutturata, dando un’ottima descrizione delle attività realizzate e degli effetti intermedi del progetto.', 6);