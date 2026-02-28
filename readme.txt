Ideal estruture of directory

censo-2025-sql/
  docs/
    processo.md
    regras_negocio.md
  sql/
    00_staging/        -- cargas/limpeza (raw -> normalizado)
    01_views/          -- views oficiais (ex: alunos_unicos)
    02_diffs/          -- comparações (plataforma vs base interna)
    03_exports/        -- queries que viram CSV pra ação
    04_validations/    -- contagens e checagens