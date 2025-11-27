### Diagramme

erDiagram

    % Realtion BAR -> QUARTIER (1,1)-(0,N)
    QUARTIER ||--o{ BAR : contient 
    
    % Relation N,N entre BAR et BIERE via PRIX
    BAR ||--|{ PRIX : propose
    BIERE ||--|{ PRIX : est_propose_a

    QUARTIER {
        INT id_quartier PK ("clé primaire, identifie chaque quartier")
        VARCHAR nom_quartier
    }

    BAR {
        INT id_bar PK ("clé primaire, identifie chaque bar")
        VARCHAR nom_bar
        VARCHAR adresse
        INT id_quartier FK "Localisation du bar" ("clé étrangère, lien vers la PK de quartier")
    }

    BIERE {
        INT id_biere PK ("clé primaire, identifie chaque bière")
        VARCHAR nom_biere
        VARCHAR type_biere
        FLOAT degres_alcool
        VARCHAR categorie
    }
    PRIX {
        INT id_bar FK PK ("référence la PK de bar, indique quel bar propose le prix")
        INT id_biere FK PK ("référence la PK de bière, indique de quelle bière il s'agit")
        FLOAT prix_vente "Le prix en euros"
    }

### Tableau

| Elément | Entités/Tables | Attributs (PK/FK) | Relations/Verbes | Cardinaltités |
|---|---|---|---|---|
| **Quartier** | QUARTIER | id_quartier (PK), nom_quartier | Contient le BAR | (0,N) côté BAR |
| **Bar** | BAR | id_bar (PK), nom_bar, adresse, id_quartier (FK) | Est dans le QUARTIER et propose des PRIX | (1,1) côté QUARTIER et (0,N) côté PRIX |
| **Bière** | BIERE | id_biere (PK), nom_biere, type_biere, degres_alcool, categorie | Est porposée à des PRIX | (0,N) côté PRIX |
| **Prix** | PRIX | id_bar (FK, PK), id_biere (FK, PK), prix_vente | Concerne le BAR et la BIERE | (1,1) côté BAR et (1,1) côté BIERE |
