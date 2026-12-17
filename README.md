# TP03 – Différences finies avec Scilab (MN2, 2iE)

## Membres et contributions
| Membre | Contribution principale | Ligne de code / résultat que le membre sait justifier |
|---|---|---|
| [NOM 1] | [ex. poisson1d + convergence Q1-Q4] | [ex. `b(1)=b(1)+alpha`] |
| [NOM 2] | [ex. chaleurFTCS + stabilité Q5-Q9] | [ex. tableau `Unouveau`] |
| [NOM 3] | [ex. ondes1d + Q11-Q14] | [ex. facteur 0.5 du premier pas] |

## Version et relance
- Scilab : [6.1.1]
- Placer tous les fichiers dans le même dossier, puis dans la console :
```scilab
cd("CHEMIN_DU_DOSSIER")
exec("TP_03_Q1_Q14.sce", -1)
```
Le script affiche les tests et produit les fichiers `.csv` et `.png` ci-dessous.

## Contenu
- `TP_03_Q1_Q14.sce` : `poisson1d`, `chaleurFTCS`, `ondes1d` complétées, tests et expériences (Q1 à Q14).
- `q3_convergence.csv`, `q7_profils.csv`, `q8_normes_1.csv` (r=0,4), `q8_normes_2.csv` (r=0,6, **instable**), `q9_convergence_ftcs.csv`
- `q12_convergence_ondes.csv`, `q12_profils_mode.csv`, `q13_*.csv`, `q14_normes_nu1.csv` (stable), `q14_normes_nu2.csv` (**instable**), `q14_courants.csv`
- Figures : `fig1_poisson.png` (Poisson), `fig2_stabilite.png` (normes FTCS), `fig3_profils.png` (profils de diffusion), `fig4_convergence_ondes.png`, `fig5_mode.png`, `fig6_impulsion.png`, `fig7_stabilite_ondes.png`
- Les calculs instables (r = 0,597 en chaleur ; ν = 1,081 en ondes) sont **conservés volontairement** comme contre-exemples.

## Fonctions reprises du CM
[Indiquer ici toute fonction reprise de `CM03_fonctions_Scilab.sci`, la modification apportée et le test indépendant. Si rien n'est repris : « Aucune fonction du CM n'a été reprise ; les fonctions ont été écrites dans le fichier de départ. »]
Les expériences du CM ont été lancées séparément (`CM03_experiences_Scilab.sce`, `CM03_ondes_experiences.sce`) pour comparaison.

## Aide reçue (déclaration)
Un assistant d'IA (Claude, Anthropic) a aidé à écrire le code de `poisson1d`, de la mise à jour de `chaleurFTCS`, de `ondes1d` et des scripts de test, et à expliquer les méthodes. [Compléter avec toute autre aide.]

## Vérifications faites indépendamment
- Système Poisson N=4 résolu à la main : (7/16, 3/4, 15/16).
- Centre après un pas FTCS (N=4, r=0,4) : 0,765685 ; test à la main simultanée / en place.
- Centre ondes (N=4, T=0,2, ν=0,8) : 0,81254834.
- Solutions exactes (polynômes, sin(πx), e^(−π²t) sin(πx), cos(πt) sin(πx), d'Alembert).
- Recalcul des erreurs, ordres et amplifications avec un programme Python indépendant.
- [Compléter : ce que le groupe a vérifié lui-même.]
