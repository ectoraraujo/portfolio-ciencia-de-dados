-- Pergunta: quanto do catálogo nunca foi vendido?
-- Usa: LEFT JOIN + IS NULL
-- O LEFT JOIN mantém todas as faixas. Quando a faixa nunca foi vendida,
-- as colunas da venda vêm vazias (NULL).

SELECT
    g.Name                                                       AS genero,
    COUNT(DISTINCT t.TrackId)                                    AS faixas_no_catalogo,
    COUNT(DISTINCT CASE WHEN il.TrackId IS NULL
                        THEN t.TrackId END)                      AS nunca_vendidas,
    ROUND(100.0 * COUNT(DISTINCT CASE WHEN il.TrackId IS NULL
                                      THEN t.TrackId END)
          / COUNT(DISTINCT t.TrackId), 1)                        AS pct_parado
FROM Track            AS t
JOIN Genre            AS g  ON g.GenreId  = t.GenreId
LEFT JOIN InvoiceLine AS il ON il.TrackId = t.TrackId
GROUP BY g.GenreId, g.Name
HAVING COUNT(DISTINCT t.TrackId) >= 50       -- só estilos com catálogo relevante
ORDER BY nunca_vendidas DESC;
