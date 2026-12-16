UPDATE eplusop.ops_chk_mtd_campo
SET vl_regex='^\d{11}$', ds_error_message='Codice fiscale non valido. Per le organizzazioni sono richieste 11 cifre numeriche.'
WHERE id='b1938559-0c20-4143-9871-d140782da6c9'::uuid;