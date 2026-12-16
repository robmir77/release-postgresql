-- ============================================================
-- Release SQL - Emendamenti
-- Rotte backend
-- Compatibile con PostgreSQL 12.4
-- ============================================================

-- Eliminazione allegati delle variazioni Emendamenti
INSERT INTO eplusop.rol_mtd_pfl_routes
(
    id,
    pt_route,
    tp_route,
    tp_is_entry_point,
    id_function,
    tp_logical_deletion,
    nt_notes,
    fl_unprotected
)
VALUES
(
    'b8f2a1c4-6d3e-4f5a-9c7b-1e2d3f4a5b6c'::uuid,
    '/api/emendamenti/variazioni/attachments/delete/*',
    'BACKEND',
    'NO',
    'be73f16c-dcd7-4abe-82bc-bd30d1979aec'::uuid,
    'NO',
    NULL,
    'NO'
)
ON CONFLICT (id) DO NOTHING;
