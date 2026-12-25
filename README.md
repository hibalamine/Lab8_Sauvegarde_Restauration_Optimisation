# Lab 8 — Sauvegarde, Restauration et Optimisation MySQL

## 1. Présentation

Ce laboratoire porte sur les techniques d'administration, de sauvegarde, de restauration et d'optimisation des performances d'une base de données MySQL.

**Réalisé par :** Hiba Lamine  
**Établissement :** ENS Marrakech  
**Filière :** Informatique — 2ème année  
**Année universitaire :** 2026-2027

## 2. Objectifs

- Réaliser des sauvegardes complètes et partielles.
- Compresser et vérifier les fichiers de sauvegarde.
- Restaurer une base de données.
- Automatiser les sauvegardes.
- Analyser les plans d'exécution avec EXPLAIN.
- Optimiser les requêtes à l'aide des index.
- Identifier les requêtes lentes.
- Comprendre la normalisation et la dénormalisation.
- Analyser les types de données et l'espace de stockage.

## 3. Environnement technique

| Outil | Utilisation |
|---|---|
| MySQL Server 8.0 | Gestion de la base de données |
| MySQL Shell | Exécution des scripts SQL |
| mysqldump | Sauvegarde des données |
| Git Bash | Scripts et compression |
| Windows Task Scheduler | Automatisation |
| Visual Studio Code | Édition des scripts |
| Git et GitHub | Gestion des versions |

## 4. Base de données

La base de données utilisée est `shop_db`.

Elle contient deux tables principales :

- `customers` : 6 clients.
- `orders` : 12 commandes.

Une relation de type un-à-plusieurs relie les clients à leurs commandes grâce à la clé étrangère `customer_id`.

## 5. Sauvegarde et restauration

Les opérations réalisées comprennent :

- Sauvegarde complète de la base.
- Sauvegarde optimisée avec mysqldump.
- Sauvegarde individuelle des tables.
- Sauvegarde de la structure uniquement.
- Sauvegarde des données uniquement.
- Compression des sauvegardes avec gzip.
- Restauration des données.
- Vérification de l'intégrité des fichiers compressés.

## 6. Automatisation

Un script Bash nommé `backup_mysql.sh` permet de générer automatiquement des sauvegardes compressées et horodatées.

Sous Windows, l'automatisation est réalisée avec Task Scheduler, en remplacement de cron sous Linux.

La tâche `Lab8_MySQL_Backup` est configurée pour une exécution quotidienne.

Le test manuel de la tâche a retourné le code 0, confirmant son exécution réussie et la création d'un fichier de sauvegarde.

## 7. Optimisation des performances

### 7.1. Analyse avec EXPLAIN

Les plans d'exécution sont analysés à travers les informations suivantes :

- Type d'accès.
- Index disponibles.
- Index sélectionné.
- Nombre estimé de lignes examinées.
- Informations supplémentaires.

### 7.2. Index simples, composites et couvrants

| Index | Colonnes |
|---|---|
| idx_orders_total | total |
| idx_orders_customer_status | customer_id, status |
| idx_orders_status_customer | status, customer_id, total |
| idx_orders_total_date | total, order_date |

Ces index permettent d'étudier l'optimisation des recherches, des filtres, des regroupements et des accès aux données.

### 7.3. GROUP BY et ORDER BY

Une requête d'agrégation calcule le montant total des commandes livrées pour chaque client.

Un index composite couvrant facilite le filtrage et le regroupement.

Le tri sur un résultat agrégé peut néanmoins nécessiter une opération de tri supplémentaire.

### 7.4. Slow Query Log

Le journal des requêtes lentes est utilisé pour identifier les requêtes dépassant un seuil d'exécution.

Une requête utilisant SLEEP(2) permet de simuler une exécution lente.

La configuration initiale du serveur est restaurée après les tests.

### 7.5. Normalisation et dénormalisation

La structure normalisée sépare les informations des clients et des commandes.

Une dénormalisation expérimentale est réalisée en ajoutant la colonne `customer_name` à la table `orders`.

Cette modification permet de récupérer le nom du client sans jointure, mais nécessite une gestion supplémentaire de la cohérence des données.

### 7.6. Types de données

Les types de données, les longueurs des chaînes, les montants, les statuts et l'espace de stockage sont analysés afin d'identifier les possibilités d'optimisation.

## 8. Scripts principaux

| Fichier | Description |
|---|---|
| lab8_sauvegardes.sh | Sauvegardes MySQL |
| lab8_restauration.sh | Restauration |
| backup_mysql.sh | Sauvegarde automatique |
| lab8_explain.sql | Analyse des requêtes |
| lab8_index.sql | Index simples et composites |
| lab8_group_by_order_by.sql | Optimisation des agrégations |
| lab8_covering_index.sql | Index couvrants |
| lab8_slow_query_log.sql | Journal des requêtes lentes |
| lab8_normalisation.sql | Normalisation et dénormalisation |
| lab8_types_donnees.sql | Analyse des types de données |
| backups/ | Fichiers de sauvegarde |
| screenshots/ | Captures des manipulations |

## 9. Sauvegarde finale

La version finale de la base de données optimisée est sauvegardée dans les fichiers suivants :

- `backups/shop_db_final_optimized.sql`
- `backups/shop_db_final_optimized.sql.gz`

L'intégrité du fichier compressé est vérifiée avec gzip.

## 10. Limites et bonnes pratiques

- Les données utilisées sont fictives.
- La petite taille de la base ne permet pas de mesurer des gains de performance significatifs.
- Les index accélèrent certaines lectures, mais occupent de l'espace et peuvent augmenter le coût des écritures.
- Une sauvegarde doit être régulièrement testée par restauration.
- Les mots de passe ne doivent jamais être publiés dans un dépôt Git.
- Les scripts de modification du schéma doivent être exécutés dans l'ordre prévu.

## 11. Conclusion

Ce laboratoire a permis de mettre en pratique les principales techniques de sauvegarde, de restauration, d'automatisation et d'optimisation d'une base de données MySQL.

Les manipulations réalisées illustrent l'importance de la sécurité, de l'intégrité, de la disponibilité des données et de l'analyse des performances dans l'administration des bases de données.