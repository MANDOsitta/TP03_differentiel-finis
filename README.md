# TP03 – Différences finies avec Scilab (MN2, 2iE)

## Membres et contributions
| Membre | Contribution principale | Ligne de code / résultat que le membre sait justifier |
|---|---|---|
| MANDO Sitta (20240796) | poisson1d + convergence Q1-Q4 | `b(1) = b(1) + alpha` : la valeur du bord gauche passe dans le second membre. Résultat : ordre p = 2,0013  |
| NIKIEMA Lamini (20240588) | chaleurFTCS + stabilité Q5-Q9 | Unouveau(2:N) = U(2:N) + r*(...) : un tableau séparé pour que tous les points utilisent les anciennes valeurs. Résultat : pour r = 0,597, G19 = -1,373, donc instable |
| BELEM Sita Safiatou Hani (20240195) | ondes1d + Q11-Q14 | 0.5*nu^2*(...) dans le premier pas : facteur 1/2 dû à la vitesse initiale nulle. Résultat : pour nu = 1,081, lambda = 2,217, donc instable |

## Version et relance
- Scilab : 6.1.1
- Placer tous les fichiers dans le même dossier, puis dans la console :
```scilab
exec("TP_03_Differences_finies_depart.sce", -1)
```
Le script affiche les tests et produit les fichiers `.csv` et `.png` ci-dessous.

## Contenu
- `TP_03_Q1_Q14.sce` : `poisson1d`, `chaleurFTCS`, `ondes1d` complétées, tests et expériences (Q1 à Q14).
- `q3_convergence.csv`, `q7_profils.csv`, `q8_normes_1.csv` (r=0,4), `q8_normes_2.csv` (r=0,6, **instable**), `q9_convergence_ftcs.csv`
- `q12_convergence_ondes.csv`, `q12_profils_mode.csv`, `q13_*.csv`, `q14_normes_nu1.csv` (stable), `q14_normes_nu2.csv` (**instable**), `q14_courants.csv`
- Figures : `fig1_poisson.png` (Poisson), `fig2_stabilite.png` (normes FTCS), `fig3_profils.png` (profils de diffusion), `fig4_convergence_ondes.png`, `fig5_mode.png`, `fig6_impulsion.png`, `fig7_stabilite_ondes.png`
- Les calculs instables (r = 0,597 en chaleur ; ν = 1,081 en ondes) sont **conservés volontairement** comme contre-exemples.

## Fonctions reprises du CM
Aucune fonction du CM n'a été reprise. Les fonctions poisson1d, chaleurFTCS et ondes1d ont été écrites en complétant le fichier de départ fourni dans le sujet. Les fichiers CM03_* n'ont servi que de référence pour comparer nos résultats.
Les expériences du CM ont été lancées séparément (`CM03_experiences_Scilab.sce`, `CM03_ondes_experiences.sce`) pour comparaison.

## Vérifications faites indépendamment
- Système Poisson N=4 résolu à la main : (7/16, 3/4, 15/16).
- Centre après un pas FTCS (N=4, r=0,4) : 0,765685 ; test à la main simultanée / en place.
- Centre ondes (N=4, T=0,2, ν=0,8) : 0,81254834.
- Solutions exactes (polynômes, sin(πx), e^(−π²t) sin(πx), cos(πt) sin(πx), d'Alembert).
- Recalcul des erreurs, ordres et amplifications avec un programme Python indépendant.

## Aide reçue (déclaration)
nous avons utilisé l'assistant Claude (Anthropic). Il nous a aidés à :
- expliquer les méthodes (différences finies, FTCS, schéma des ondes, stabilité) ;
- écrire le code des fonctions poisson1d, chaleurFTCS et ondes1d, ainsi que les scripts de test et de tracé ;
- préparer les tableaux, le README et le brouillon de la conclusion.

