## 1. Prix moyen de la bière par quartier

```sql

SELECT 
    nom_quartier.q AS nom_quartier,
    ROUND(AVG(prix.p), 2) AS prix_moyen_biere
FROM prix p
JOIN bar b ON id_bar.b = id.b
JOIN bar b ON b.id_quartier = id.q
GROUP BY nom_quartier.q
ORDER BY prix_moyen_biere DESC;

```
## 2. Bars vendant l'IPA la moins chère

```sql

SELECT 
    nom.b AS nom_bar,
    nom.bi AS nom_biere_ipa
    prix.p
FROM prix p
JOIN bar b ON id_bar.p = id.b
WHERE type.bi = 'IPA'
ORDER BY prix.p ASC
LIMIT 1;

```

## 3. Bières vendues dans >= 5 bars

```sql

SELECT
    nom.bi AS nom_biere,
    type.bi
    COUNT(p.id_bar) AS nombre_de_bars
FROM prix p
JOIN biere bi ON id_biere.p = id.bi
GROUP BY nom.bi, type.bi 
HAVING COUNT(id_bar.p) >= 5
ORDER BY nombre_de_bars DESC;

```

## 4. Bars sans bière à moins de 6€

```sql

SELECT 
    nom.b AS nom_bar
    nom_quartier.q
FROM bar b
JOIN quartier q ON id_quartier.b = id.q
WHERE id.b NOT IN (
    SELECT id_bar
    FROM prix
    WHERE prix < 6.00 )
ORDER BY nom.b;

```

## 5. Top bar avec panier moyen maximum

```sql

SELECT
    nom.b AS nom_bar,
    nom_quartier.q,
    ROUND(AVG(prix.p), 2) AS panier_moyen
FROM prix p
JOIN bar b ON id_bar.p = id.b
JOIN quartier q ON id_quartier.b = id.q
GROUP BY nom.b, nom_quartier.q
ORDER BY panier_moyen DESC
LIMIT 1;

```
