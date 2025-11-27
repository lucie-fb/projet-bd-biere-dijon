Dans le cadre de cette exercice, nous observons qu'il y a plusieurs entités qui structurent la base de données. 

### Entités principales

- les **quartiers**, représentant les différentes zones de Dijon, constitués d'un nom unique pour chacun d'eux
- les **bars**, décrits par un nom, une adresse et un quartier
- les **bières**, représentées par un nom, un type, un degré d'alcool et une catégorie
- le **prix**, il relie les bars et les bières, associe une bière à un bar en précisant le tarif

### Relations entre les entités

Les entités sont reliées entre elles par des relations logiques.
Chaque **quartiers** regroupe plusieurs **bars**, cela représente une relation 1-N -> un quartier peut avoir plusieurs bars mais un bar appartient à un seul quartier.

Les **bars** et les **bières** ont une relation N-N -> un bar à plusieurs bières et une bière peut être vendu dans plusieurs bars.
Cette relation est représentée par l'entité **prix** qui permet de préciser le tarif d'une bière dans un bar donné.

### Règles métiers

- Chaque **bar** appartient à un seul **quartiers**.
- Une **bière** peut exister indépendamment d'un bar mais, malgré tout, elle n'a un prix que lorsqu'elle est proposée dans un bar.
- Le **prix** doit être strictement positif.
- Un **bar** ne peut pas avoir deux prix différents pour la même bière.

### Attributs importants

Chaque entité est définie par un ensemble d'attributs qui sont essentiels pour identifier et décrire les données clairement.
- **Quartiers** : identifiant (`id_quartier`), nom (`nom_quartier`)
- **Bars** : identifiant (`id_bar`), nom (`nom_bar`), adresse (`adresse`) et référence au quartier (`id_quartier`)
- **Bières** : identifiant (`id_biere`), nom (`nom_biere`), un type, un degré d'alcool (`degre`), catégorie (`categorie`)
- **Prix**: identifiant (`id_prix`), référence au bar (`id_bar`), référence à la bière (`id_biere`), montant (`montant`)