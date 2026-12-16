# simulation-markov-stockage

Ce dépôt contient mon script R et le graphique de ma simulation sur le risque de perte de données à long terme.

## Fichiers
- code_markov.R : script R de la simulation par chaîne de Markov sur 15 ans.
- graphe_avec_les_deux_courbes.PNG : graphique comparant un budget normal et un budget d'austérité.

## Paramètres du modèle
- Taux de panne annuel (AFR) : 1,24 % (données Backblaze)
- Taux de réparation annuel : 80 % (budget normal) et 10 % (austérité)
- Durée : 15 ans
- 4 états : 0 panne, 1 panne, 2 pannes, perte totale (3 pannes)

## Résultats à 15 ans
- Budget normal (80 %) : 0,00362 % de risque cumulé
- Austérité (10 %) : 0,04416 % de risque cumulé

## Sources principales
- Backblaze Drive Stats (Q1 2026)
- David Rosenthal (DSHR Blog)
- Digital Preservation Handbook (DPC)
