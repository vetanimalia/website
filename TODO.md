# TODO — Site VetAnimalia

Liste de travail issue de la relecture d'`AGENTS.md`. Fichier interne, exclu de la publication (`_config.yml`).

## Bugs et contenu

- [x] **`nav-active` ignoré** : les liens « Nos services » et « L'équipe » ont deux attributs `class` (`<a class="ddtrig" href="…" class="nav-active">`). Le navigateur ignore le second : aucune page ne surligne correctement ces entrées. Corriger en `class="ddtrig nav-active"` sur toutes les pages concernées (fiches services, `conseils.html`, `liens-utiles.html`, `politique-de-confidentialite.html`, `services.html`, `equipe.html`…).
- [x] **Asset manquant** : `laboratoire.html` référençait `./images/analyses.png` (page refaite, plus de référence).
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

## Refonte déc. 2026 (maquettes de l'export) — reste à faire

À fournir par la clinique (Anneso) :
- [ ] **Avant mise en ligne** : accord écrit de MP Labo (schémas dent saine / dent malade de `conseil-hygiene-bucco-dentaire-chien.html`) ; accord du Dr Lasseron et de Plasmide (`veterinaires-itinerants.html`, cartes « Vétérinaires itinérants » de l'accueil et de Services, mentions sur Chirurgie/Imagerie/Équipe). À défaut, retirer ces éléments avant publication.
- [ ] Photo de groupe de l'équipe (emplacement commenté dans `equipe.html`).
- [ ] Photos manquantes (emplacements retirés des galeries) : NAC (limage dentaire, vaccination d'un lapin), coachings (massage, medical training), atelier « Les urgences », éducation (Aurélie avec un chiot, avec un chien adulte), accueil et pharmacie (`pharmacie.html`).
- [ ] N° d'Ordre des Drs Lemoine, Bastin, Leguay et de la société ; couverture géographique de la RCP Allianz (commentaires « À COMPLÉTER » dans `mentions-legales.html`).
- [ ] Année du DIE apiculture du Dr Lemoine ; autres tarifs d'éducation ; dates des ateliers 2027 ; logo HD.
- [ ] Mentions légales § 8 : l'adresse `administratif@vetanimalia.fr` y est présentée comme adresse d'échanges, alors qu'elle est réservée au RGPD (décision du 7/12). Texte légal : à modifier seulement sur demande.

Technique :
- [ ] **1er janvier 2027** : publier `CGF-2027.pdf` (dans `vetanimalia-export-projet/export-projet/projet/`) en `assets/CGF-2027.pdf`, remplacer `CGF-2026.pdf` par `CGF-2027.pdf` dans le footer des 25 pages et sur `contact.html`, puis supprimer l'ancien fichier (avec accord).
- [ ] Images non utilisées dans `images/` depuis la refonte (anciennes photos, portraits 2023, `services-pharmacie.jpg` montrant une ancienne ASV, `lucille-1.jpg` 5,7 Mo…) : supprimer après accord.
- [ ] Google Search Console : déclarer `sitemap.xml` ; tester le JSON-LD (accueil, contact) avec l'outil de test des résultats enrichis.
- [ ] Mars 2027 : nouvelle ASV (équipe, CGF). Juillet 2027 : départ de Muriel (voir doc des étapes ; elle reste sur la frise).
