# TODO — Site VetAnimalia

Liste de travail issue de la relecture d'`AGENTS.md`. Fichier interne, exclu de la publication (`_config.yml`).

## Bugs et contenu

- [x] **`nav-active` ignoré** : les liens « Nos services » et « L'équipe » ont deux attributs `class` (`<a class="ddtrig" href="…" class="nav-active">`). Le navigateur ignore le second : aucune page ne surligne correctement ces entrées. Corriger en `class="ddtrig nav-active"` sur toutes les pages concernées (fiches services, `conseils.html`, `liens-utiles.html`, `politique-de-confidentialite.html`, `services.html`, `equipe.html`…).
- [ ] **Asset manquant** : `laboratoire.html` référence `./images/analyses.png` (absent).
- [x] **`missing.txt` obsolète** : supprimé (l'image listée n'est plus référencée depuis `c45e174`).
- [x] **Cartes non cliquables** dans `services.html` : Nutrition et Hospitalisation (pas de `<a>`, seulement `<span class="more">`).
- [x] **`equipe.html`** : aucun `<h1>` (la page commence par un `<h2>`).
- [x] **Footer incohérent** : `index.html` pointe vers `mentions-legales.html`, les autres pages vers `https://vetanimalia.com/mentions-legales/`. `mentions-legales.html` utilise une variante avec `id="year"`.
- [x] **Script de révélation** : `IntersectionObserver` présent sur 19 pages sur 20. → C'était `mentions-legales.html` (sans élément `.reveal`, donc sans effet visible) ; script ajouté par cohérence.

## Documentation

- [x] **`AGENTS.md` § 7** : compléter les points de rupture (900, 620, 520 px en plus de 980, 880, 760, 560) et la liste des tokens `:root`.
- [x] **`AGENTS.md` § 3** : mentionner `_config.yml` et `TODO.md` dans l'arborescence.
- [x] **`AGENTS.md` § 11** : ajouter le bug `nav-active` (double attribut `class`).
- [x] **`README.md`** : réécrit (présentation, prévisualisation locale, renvoi vers `AGENTS.md`).

## SEO et accessibilité

- [x] Ajouter `sitemap.xml`, `robots.txt`, `rel="canonical"`, balises Open Graph / Twitter.
- [x] Gérer `prefers-reduced-motion` pour les animations `.reveal` et le carrousel.

## Assets

- [ ] Optimiser `images/lucille-1.jpg` (≈ 5,7 Mo) et les fichiers > 500 Ko. Accord donné ; nécessite un outil (`sudo apt install imagemagick`). Attention : `lucille-1.jpg` (4000×3000) a une orientation EXIF à appliquer avant de supprimer les métadonnées.
- [ ] `assets/CGF-2026.pdf` (≈ 7,7 Mo) : à compresser si possible, sans modifier le contenu légal.

## Git (à faire par l'utilisateur)

- [x] `_config.yml` et `TODO.md` sont suivis (commit `f11cbb3`).
