# Simulation de la perte de données sur 15 ans (Chaîne de Markov)

afr <- 0.0124   # taux de panne annuel (1,24 % d'après Backblaze)
annees <- 15    # durée de la simulation

# Fonction pour calculer le risque selon la vitesse de réparation (mu)
calculer_risque <- function(mu) {
  # Matrice 4x4 pour les 4 états :
  # 1 = aucune panne, 2 = 1 panne, 3 = 2 pannes, 4 = perte totale (3 pannes)
  M <- matrix(0, nrow = 4, ncol = 4)
  
  M[1, 1] <- 1 - afr
  M[1, 2] <- afr
  
  M[2, 1] <- mu
  M[2, 2] <- 1 - mu - afr
  M[2, 3] <- afr
  
  M[3, 2] <- mu
  M[3, 3] <- 1 - mu - afr
  M[3, 4] <- afr
  
  M[4, 4] <- 1   # une fois en perte totale, on y reste
  
  etat <- c(1, 0, 0, 0)   # au début (année 0), tout est sain
  risque <- numeric(annees)
  
  # Calcul année par année
  for (t in 1:annees) {
    etat <- etat %*% M
    risque[t] <- etat[4] * 100   # on garde le résultat en %
  }
  
  return(risque)
}

# On lance les deux cas : budget normal (80 %) et austérité (10 %)
courbe_normale <- calculer_risque(0.80)
courbe_austerite <- calculer_risque(0.10)

# Affichage des résultats à 15 ans
print(round(courbe_normale[15], 5))
print(round(courbe_austerite[15], 5))

# Création du graphique avec les deux courbes
plot(
  1:annees,
  courbe_austerite,
  type = "b",
  col = "red",
  lty = 2,
  pch = 19,
  ylim = c(0, 0.055),
  xlab = "Années",
  ylab = "Risque cumulé de perte (%)",
  main = "Impact du budget sur le risque de perte à 15 ans"
)

# Ajout de la courbe du budget normal
lines(
  1:annees,
  courbe_normale,
  type = "b",
  col = "blue",
  lty = 1,
  pch = 15
)

grid()

# Légende
legend(
  "topleft",
  legend = c("Austérité (mu = 10%)", "Budget normal (mu = 80%)"),
  col = c("red", "blue"),
  lty = c(2, 1),
  pch = c(19, 15)
)

# Valeurs finales affichées sur le graphe
text(14, 0.047, "0.04416%", col = "red")
text(14, 0.001, "0.00362%", col = "blue")
