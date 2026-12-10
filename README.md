# Site VetAnimalia

Site vitrine de la Clinique Vétérinaire VetAnimalia — 1 Rue des Cerisiers, 14210 Évrecy.
Publié sur **https://vetanimalia.com** via GitHub Pages (branche `main`, fichier `CNAME`).

## Contenu

25 pages HTML statiques, en français :

- Accueil (diaporama), La clinique, L'équipe, Vétérinaires itinérants, Nos services, Contact ;
- 10 fiches services : médecine, chirurgie, dentisterie, douleur/mobilité/animal âgé, nutrition,
  imagerie, NAC, hospitalisation, laboratoire, médicaments/alimentation/soins ;
- 3 pages ASV : coachings, ateliers, éducation et comportement ;
- Conseils (2 articles), Liens utiles, mentions légales et politique de confidentialité.

Prise de rendez-vous : par téléphone ; en ligne via VetStoria pour les vaccins uniquement.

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
