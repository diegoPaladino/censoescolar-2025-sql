CREATE OR REPLACE VIEW public.vw_diff_alunos_2025_vs_plataforma AS
WITH au AS (
  SELECT
    upper(regexp_replace(btrim(nome_aluno), '\s+', ' ', 'g')) AS nome_norm,
    COUNT(*) AS au_qtd
  FROM public.alunos_unicos_2025
  WHERE NULLIF(btrim(nome_aluno), '') IS NOT NULL
  GROUP BY 1
),
pl AS (
  SELECT
    upper(regexp_replace(btrim(nome_aluno), '\s+', ' ', 'g')) AS nome_norm,
    COUNT(*) AS pl_qtd
  FROM public.censo_2025_plataforma_raw
  WHERE NULLIF(btrim(nome_aluno), '') IS NOT NULL
  GROUP BY 1
)
SELECT
  CASE
    WHEN au.nome_norm IS NULL THEN 'SO_PLATAFORMA'
    WHEN pl.nome_norm IS NULL THEN 'SO_ALUNOS_2025'
    ELSE 'EM_AMBOS'
  END AS status,
  COALESCE(au.nome_norm, pl.nome_norm) AS nome_norm,
  au.au_qtd,
  pl.pl_qtd
FROM au
FULL OUTER JOIN pl
  ON au.nome_norm = pl.nome_norm;