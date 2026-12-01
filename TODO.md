# TODO — Site VetAnimalia

Liste de travail issue de la relecture d'`AGENTS.md`. Fichier interne, exclu de la publication (`_config.yml`).

## Bugs et contenu

- [ ] **`nav-active` ignoré** : les liens « Nos services » et « L'équipe » ont deux attributs `class` (`<a class="ddtrig" href="…" class="nav-active">`). Le navigateur ignore le second : aucune page ne surligne correctement ces entrées. Corriger en `class="ddtrig nav-active"` sur toutes les pages concernées (fiches services, `conseils.html`, `liens-utiles.html`, `politique-de-confidentialite.html`, `services.html`, `equipe.html`…).
- [ ] **Asset manquant** : `laboratoire.html` référence `./images/analyses.png` (absent).
- [ ] **`missing.txt` obsolète** : liste `./images/service-dentisterie-accueil.jpg` (absent, les photos `dentisterie-1…6` existent).
- [ ] **Cartes non cliquables** dans `services.html` : Nutrition et Hospitalisation (pas de `<a>`, seulement `<span class="more">`).
- [ ] **`equipe.html`** : aucun `<h1>` (la page commence par un `<h2>`).
- [ ] **Footer incohérent** : `index.html` pointe vers `mentions-legales.html`, les autres pages vers `https://vetanimalia.com/mentions-legales/`. `mentions-legales.html` utilise une variante avec `id="year"`.
- [ ] **Script de révélation** : `IntersectionObserver` présent sur 19 pages sur 20. Identifier la page qui l'omet.

## Documentation

- [ ] **`AGENTS.md` § 7** : compléter les points de rupture (900, 620, 520 px en plus de 980, 880, 760, 560) et la liste des tokens `:root`.
- [ ] **`AGENTS.md` § 3** : mentionner `_config.yml` et `TODO.md` dans l'arborescence.
- [ ] **`AGENTS.md` § 11** : ajouter le bug `nav-active` (double attribut `class`).
- [ ] **`README.md`** : obsolète (annonce 16 pages et un « work-in-progress »). À réécrire ou supprimer après accord.

## SEO et accessibilité

- [ ] Ajouter `sitemap.xml`, `robots.txt`, `rel="canonical"`, balises Open Graph / Twitter.
- [ ] Gérer `prefers-reduced-motion` pour les animations `.reveal` et le carrousel.

## Assets

- [ ] Optimiser `images/lucille-1.jpg` (≈ 5,7 Mo) et les fichiers > 500 Ko.
- [ ] `assets/CGF-2026.pdf` (≈ 7,7 Mo) : à compresser si possible, sans modifier le contenu légal.

## Git (à faire par l'utilisateur)

- [ ] `_config.yml` et `TODO.md` sont non suivis : décider de les ajouter (`git add`) puis de les committer.
