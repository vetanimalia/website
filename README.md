# Site VetAnimalia

Site vitrine de la Clinique Vétérinaire VetAnimalia — 1 Rue des Cerisiers, 14210 Évrecy.
Publié sur **https://vetanimalia.com** via GitHub Pages (branche `main`, fichier `CNAME`).

## Contenu

20 pages HTML statiques, en français :

- Accueil, La clinique, L'équipe, Nos services, Conseils, Contact, Liens utiles ;
- 11 fiches services : médecine, chirurgie, laboratoire, imagerie, nutrition, NAC,
  pharmacie, hospitalisation, gériatrie, dentisterie, prise en charge de la douleur ;
- Mentions légales et politique de confidentialité.

Prise de rendez-vous en ligne via VetStoria.

## Technique

HTML/CSS/JS natifs : aucun framework, aucune dépendance, aucune étape de build.
Tout le style est dans `assets/style.css`, les photos dans `images/`.

## Prévisualiser en local

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000/
```

## Contribuer

Conventions, constantes (adresse, horaires, liens) et checklist avant publication :
voir [`AGENTS.md`](AGENTS.md). Travaux en cours : [`TODO.md`](TODO.md).
