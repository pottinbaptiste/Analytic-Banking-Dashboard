# Analytic-Banking-Dashboard
Système complet de monitoring bancaire : de la base de données PostgreSQL à la visualisation Power BI.

Ce projet est une étude de cas complète simulant un environnement bancaire réel. L'objectif était de construire un écosystème de données permettant de passer de données brutes non structurées (SQL) à des insights décisionnels (Power BI) pour les gestionnaires de comptes et les directeurs d'agences.

🎯 Objectifs Métiers
Analyser le comportement de consommation : Identifier les principales catégories de dépenses des clients.
Mesurer la santé financière : Calculer dynamiquement le taux d'épargne par rapport aux revenus.
Stratégie Banque Privée : Identifier les clients à haut potentiel (VIP) et les plus gros déposants.
Optimisation UX : Créer une interface de navigation fluide et moderne pour les analystes.

⚙️ Stack Technique
Back-end : PostgreSQL (Modélisation de 3 tables relationnelles : Clients, Comptes, Transactions).
Analyse : Power BI (Moteur DAX pour les mesures de ratios et de tendances).
Visualisation : Design Dark Mode avec navigation intégrée.

🛠️ Ce que j'ai réalisé
Ingénierie des données : Création du schéma de base de données et insertion de données simulées cohérentes avec les flux bancaires.

Calculs DAX Avancés :
  - Taux Epargne : Mesure robuste ignorant les filtres de comptes pour obtenir une vision globale.
  - Top Clients : Classement dynamique basé sur les dépôts cumulés.
  - Design de Dashboard : Utilisation de graphiques en ruban (Ribbon Charts) pour suivre la hiérarchie des dépenses et de jauges pour les indicateurs de performance (KPI).

📂 Contenu du dépôt
1/ Script de création de la base de données.
2/ Le rapport Power BI complet.
3/ Vidéo & images montrant l'interactivité du dashboard.
