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

- [x] Images > 500 Ko : les anciennes (dont `lucille-1.jpg`) sont supprimées ; les images du site viennent des maquettes, déjà réduites.
- [x] `assets/CGF-2026.pdf` : remplacé par `CGF-2027.pdf` (4,3 Mo), plus à compresser.

## Git (à faire par l'utilisateur)

- [x] `_config.yml` et `TODO.md` sont suivis (commit `f11cbb3`).

## Refonte déc. 2026 (maquettes de l'export) — reste à faire

À fournir par la clinique (Anneso) :
- [ ] **Avant mise en ligne** : accord écrit de MP Labo (schémas dent saine / dent malade de `conseil-hygiene-bucco-dentaire-chien.html`). À défaut, retirer les schémas avant publication.
- [x] Accord du Dr Lasseron et de Plasmide (page `veterinaires-itinerants.html`) : obtenu (10/12/2026).
- [ ] Photo de groupe de l'équipe (emplacement commenté dans `equipe.html`).
- [ ] Photos manquantes (emplacements retirés des galeries) : NAC (limage dentaire, vaccination d'un lapin), coachings (massage, medical training), atelier « Les urgences », éducation (Aurélie avec un chiot, avec un chien adulte), accueil et pharmacie (`pharmacie.html`).
- [ ] N° d'Ordre des Drs Lemoine, Bastin, Leguay et de la société ; couverture géographique de la RCP Allianz (commentaires « À COMPLÉTER » dans `mentions-legales.html`).
- [x] Année du DIE apiculture du Dr Lemoine : 2015 (ajoutée sur Équipe et Dentisterie).
- [ ] Autres tarifs d'éducation ; dates des ateliers 2027 ; logo HD.
- [x] Mentions légales § 8 et politique de confidentialité : `administratif@vetanimalia.fr` présentée comme réservée aux données personnelles, pas une adresse de contact (10/12/2026).

Technique :
- [x] CGF 2027 mises en ligne en avance : `assets/CGF-2027.pdf`, liens du footer (25 pages) et de `contact.html` mis à jour (10/12/2026).
- [x] `assets/CGF-2026.pdf` supprimé (10/12/2026).
- [x] 43 images non utilisées supprimées de `images/` (10/12/2026).
- [ ] (Plus tard) Google Search Console : déclarer `sitemap.xml` ; tester le JSON-LD (accueil, contact) avec l'outil de test des résultats enrichis.
- [ ] (Plus tard) Mars 2027 : nouvelle ASV (équipe, CGF). Juillet 2027 : départ de Muriel (voir doc des étapes ; elle reste sur la frise).
