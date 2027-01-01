# AGENTS.md — Site VetAnimalia

Guide destiné aux agents de codage (et aux humains) qui interviennent sur ce dépôt.
À lire avant toute modification.

## 1. En bref

- Site vitrine **statique** de la Clinique Vétérinaire VetAnimalia (Évrecy, 14210).
- **HTML/CSS/JS natifs** : aucun framework, aucun bundler, aucun `package.json`, aucune étape de build.
- **25 pages HTML** en français (+ `geriatrie.html`, simple page de redirection), un seul fichier CSS global, quelques scripts inline.
- Refonte de décembre 2026 : contenu repris des maquettes validées par la clinique (dossier d'export `vetanimalia-export-projet/`, **interne, à ne pas publier**). Les règles éditoriales de la clinique sont dans `vetanimalia-export-projet/export-projet/decisions-et-regles.md` : elles priment sur ce guide pour le contenu.
- Publication sur **vetanimalia.com** (fichier `CNAME`, dépôt GitHub `vetanimalia/website`, branche `main`).
- Le contenu est rédigé en **français** : conserver le ton, les accents et la typographie française.

## 2. Lancer / prévisualiser

Aucune installation nécessaire. Servir le dossier à la racine :

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000/
```

Ne pas ouvrir les fichiers en `file://` : les chemins relatifs et le plan Google Maps doivent passer par un serveur.

Plan Google Maps (`index.html`, `contact.html`) : bloc `[data-map-src]` + bouton « Afficher le plan » ; l'iframe n'est créée qu'au clic (script en fin de page), pour ne pas déposer de cookies Google sans consentement (décision du 13/12/2026). Ne pas remettre d'iframe chargée d'office.

Il n'y a **ni tests, ni lint, ni build**. La vérification est manuelle (voir § 12).

## 3. Carte du dépôt

```
.
├── index.html                     # Accueil
├── la-clinique.html               # Présentation, frise « Notre histoire », 4 engagements, galerie
├── equipe.html                    # Vétérinaires (#veterinaires) + ASV (#auxiliaires), fiches repliables
├── veterinaires-itinerants.html   # Dr Lasseron, Plasmide
├── services.html                  # Grille des 12 cartes services
├── <service>.html                 # 10 fiches service + 3 pages ASV (voir § 4)
├── conseils.html                  # Articles publiés + liens utiles
├── conseil-hygiene-bucco-dentaire-chien.html, conseil-therapie-laser.html   # articles
├── liens-utiles.html              # Liens externes
├── contact.html                   # Horaires (#horaires), urgences (#urgence), plan, infos pratiques
├── mentions-legales.html          # Mentions légales + médiation
├── politique-de-confidentialite.html
├── geriatrie.html                 # Redirection vers douleur.html (ancienne URL)
├── assets/
│   ├── style.css                  # TOUT le style du site (tokens + composants)
│   ├── logo.png                   # Logo / favicon
│   ├── cap-icon.png               # Badge réseau CAPdouleur
│   └── CGF-2027.pdf               # Conditions générales en vigueur (lien footer + contact)
├── documents/                     # PDF à télécharger (bilans pré-opératoires, questionnaires nutrition)
├── images/                        # Toutes les photos, à plat, noms kebab-case
├── CNAME                          # vetanimalia.com — NE PAS SUPPRIMER
├── robots.txt                     # Autorise tout + lien vers le sitemap
├── sitemap.xml                    # Les 25 pages (à tenir à jour si ajout/suppression de page)
├── _config.yml                    # GitHub Pages : exclut les fichiers internes de la publication
├── TODO.md                        # Liste de travail interne (non publiée)
├── AGENTS.md                      # Ce guide (non publié)
└── README.md                      # Présentation courte du dépôt (non publié)
```

## 4. Pages service

Ordre partout (menu, accueil, page Services) : Médecine, Chirurgie, Dentisterie, Douleur/mobilité, Nutrition, Imagerie, NAC, Hospitalisation, Laboratoire, Médicaments, Ateliers & coachings, Vétérinaires itinérants.

- Fiches vétérinaires/services (versions « complètes » des maquettes, toutes les cartes ouvertes dans l'ordre de la maquette, avec le bandeau bleu « L'essentiel » des versions allégées sous le hero (seulement sur Chirurgie, Dentisterie, Douleur, Nutrition, Imagerie et NAC ; retiré de Médecine, Laboratoire, Hospitalisation et Médicaments, où il faisait doublon), puis le bloc repliable « Bon à savoir » ; décision du 11/12/2026) : `medecine.html`, `chirurgie.html`, `dentisterie.html` (Dr Lemoine), `douleur.html` (Drs Marette et Lalande ; `geriatrie.html` y redirige), `nutrition.html` (Dr Bastin), `imagerie.html`, `nac.html` (Dr Leguay), `hospitalisation.html`, `laboratoire.html`, `pharmacie.html` (« Médicaments, alimentation & soins » : URL conservée).
- Pages ASV : `coachings.html`, `ateliers.html`, `education-comportement-chien.html`.

Structure type d'une fiche (contenu dans `<main class="mq pg-xxx">`, voir § 7) :

```html
<nav class="m-crumb">Accueil › Services › …</nav>
<div class="m-hero">…h1, texte, vétérinaire référente, photo…</div>
<div class="m-ess">L'essentiel : Pour qui ? … Avec qui ? (sans bouton d’appel dans les pages service)</div>
<div class="m-grid">…toutes les cartes de la version complète, ouvertes…</div>
<div class="m-plus">Bon à savoir : <details class="m-acc">…</details></div>
<div class="m-links">Voir aussi…</div>
<div class="m-photos">galerie</div>
<div class="m-cta">Prendre rendez-vous</div>
```

Chaque fiche existe aussi en version « complète » dans les maquettes : toute modification de texte doit être reportée dans les maquettes (voir `decisions-et-regles.md`).

## 5. Chrome commun : attention à la duplication

Chaque page contient **en dur** : la topbar, le header + menu, le footer et les scripts de fin de page.
Il n'y a pas d'inclusion serveur. Toute modification structurelle doit donc être **répliquée sur les 25 pages** (pas `geriatrie.html`).

Éléments à garder synchronisés :

- **Menu principal** : La clinique · L'équipe (dropdown : vétérinaires, auxiliaires, itinérants) · Nos services (dropdown : 10 fiches + coachings, ateliers, éducation, itinérants) · Conseils (dropdown : articles publiés, liens utiles) · Contact.
- **Bouton d'en-tête** : le numéro de téléphone (`tel:+33231809900`), pas de lien VetStoria (voir § 8).
- **Topbar** : adresse + horaires courts (« Lun–Ven 8h–12h15 / 13h30–19h · Sam 8h–12h (après-midi : consultations urgentes uniquement) · Dim. et fériés : urgences patients 8h–18h ») + téléphone.
- **Footer** : navigation, informations légales, coordonnées, horaires, réseaux sociaux.
- **Scripts de fin de page** : IntersectionObserver pour `.reveal` / `.soft-reveal` ; carrousel `[data-carousel]` (diaporama) uniquement sur `index.html`.

Le footer est identique sur les 25 pages (lien relatif `mentions-legales.html`, année en dur). Seule différence : `mentions-legales.html` est indenté sur plusieurs lignes et son lien porte `aria-current="page"`.

Classe d'état du menu : ajouter `nav-active` sur le lien de la page courante. Sur un déclencheur de dropdown, **fusionner** dans l'attribut existant (`<a class="ddtrig nav-active" …>`), jamais un second attribut `class` (ignoré par le navigateur).
Correspondance : fiches service, pages ASV + `services.html` → « Nos services » ; `equipe.html`, `veterinaires-itinerants.html` → « L'équipe » ; `conseils.html`, articles, `liens-utiles.html` → « Conseils » ; `la-clinique.html`, `contact.html` → leur lien. `index.html`, `mentions-legales.html` et `politique-de-confidentialite.html` n'en ont pas.

## 6. Conventions HTML

- Toujours `<!DOCTYPE html>`, `<html lang="fr">`, `<meta charset="UTF-8">`, viewport.
- `<head>` : `<title>` unique et descriptif + `<meta name="description">` (les deux existent déjà partout).
- SEO : chaque page a un `<link rel="canonical">` (URL absolue `https://vetanimalia.com/<page>.html`, `/` pour l'accueil) et des balises Open Graph / Twitter reprenant le `<title>` et la description. Les mettre à jour si le titre ou la description changent ; ajouter la page dans `sitemap.xml` en cas de création.
- `index.html` contient la balise `google-site-verification` (Google Search Console) : ne pas la supprimer.
- Données structurées JSON-LD dans le `<head>` : `VeterinaryCare` (accueil, contact), `BreadcrumbList` (pages avec fil d'Ariane, à garder identique au fil visible), `Article` (pages `conseil-*.html` : mettre à jour `dateModified` quand le texte de l'article change).
- Polices : **polices système uniquement**, aucun appel à Google Fonts (décision du 13/12/2026, pour ne pas transmettre l'adresse IP des visiteurs à Google). Titres : `Georgia,'Iowan Old Style','Palatino Linotype',serif` (Georgia = police des documents imprimés) ; texte : `system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif`. Remplace Fraunces et Hanken Grotesk (décision du 10/12/2026).
- Favicon et CSS : `assets/logo.png`, `assets/style.css?v=22`.
- Icônes : **SVG inline** (stroke 1.6–2), pas de bibliothèque d'icônes, pas d'emoji dans l'UI.
- Structure sémantique : `section` + `div.wrap` + classes de layout ; `reveal` pour l'apparition au scroll.
- Le HTML est volontairement compact (souvent sur une ligne). **Faire des éditions chirurgicales**, ne pas reformater un fichier entier.
- Liens internes en relatif (`services.html`, `./images/x.jpg`) ; liens externes en `target="_blank" rel="noopener"`.
- Les images de fond sont souvent posées en style inline `background-image:url('./images/…')` ; les images de contenu en `<img>` avec `alt` utile.

## 7. Conventions CSS

- Fichier unique : `assets/style.css`. Pas de préprocesseur, pas de CSS modules.
- Design tokens dans `:root` (ne pas coder les couleurs en dur) :
  - couleurs : `--cream #F4F1EA`, `--cream-deep #E8EEF3`, `--forest #1f4e79` (bleu de la charte), `--forest-2 #245D8A`, `--sage #5E8FB0`, `--sage-soft #AEC8DB`,
  - accent : `--acc #1a9a8a` (vert de la charte), `--acc-soft #5FC2B8`, `--acc-dark #157f72`, `--acc-glow rgba(26,154,138,.55)`,
  - texte : `--ink #1A2A36`, `--muted #566875` ; trait : `--line rgba(31,78,121,.15)`,
  - charte de la clinique : bleu `#1f4e79`, vert `#1a9a8a`, fond d'encadré `#eef8f6`, titres Georgia sur le site comme sur les documents imprimés.
  - ombres : `--shadow`, `--shadow-soft`.
- Nommage plat et court, proche du composant : `.hero`, `.svc-grid`, `.svc`, `.page-hero`, `.svc-article`, `.conseil-card`, `.asv-card`…
- Points de rupture utilisés : **980 px** (nav mobile), 900 px, 880 px, 760 px, 620 px, 560 px, 520 px. Tester au moins 980 px et 560 px.
- Ajouter les nouveaux styles dans la section logique existante (ne pas empiler un bloc en fin de fichier sans raison).
- **Après modification de `style.css`, incrémenter le cache-buster `?v=6` dans les 25 pages** (nouvelle valeur commune, ex. `?v=7`).
- **Section « PAGES ISSUES DES MAQUETTES »** (fin de `style.css`) : le contenu des pages refondues est dans `<main class="mq pg-xxx">`, avec des classes préfixées `m-` (pour ne pas entrer en conflit avec les composants historiques). Les règles `.pg-xxx …` sont propres à une page, `:is(.pg-a,.pg-b) …` sont communes à plusieurs pages ; la sous-section « tablette et mobile » (900 px, 560 px) adapte ces pages. Pour une nouvelle page du même type, réutiliser les classes `m-` existantes et ajouter son `pg-xxx` aux sélecteurs `:is(…)` utiles. Beaucoup de styles sont aussi en attributs `style` inline (repris tels quels des maquettes).
- Les anciennes classes (`.page-hero`, `.svc-article`…) restent utilisées par `mentions-legales.html` et `politique-de-confidentialite.html`.
- `prefers-reduced-motion` : un bloc `@media(prefers-reduced-motion:reduce)` (après `.reveal.in`) neutralise `.reveal`, `.soft-reveal` et `.hero-anim` ; les carrousels ne défilent plus automatiquement. Toute nouvelle animation doit y être ajoutée.

## 8. Constantes à ne pas inventer

| Donnée | Valeur |
|---|---|
| Nom | Clinique Vétérinaire VetAnimalia — Évrecy |
| Adresse | 1 Rue des Cerisiers, 14210 Évrecy |
| Téléphone | `02 31 80 99 00` — `tel:0231809900` |
| Horaires complets | Lun–Ven 8h–12h15 / 13h30–19h · Sam 8h–12h / 13h30–18h (après-midi : consultations urgentes uniquement) · Dim. et fériés : urgences patients 8h–18h · nuit : Alvetys |
| Réservation en ligne (**vaccins uniquement**) | `https://eudist.vetstoria.com/booking/5bf4348894b4a/eyJvX2JyX2lkIjoxOTV9/` |
| E-mail de contact | `contactclient@vetanimalia.fr` (`administratif@vetanimalia.fr` = RGPD uniquement) |
| Facebook | `https://www.facebook.com/profile.php?id=61566347399217` |
| Instagram | `https://www.instagram.com/cliniqueveterinairevetanimalia/` |
| Domaine | `vetanimalia.com` |

Le lien VetStoria (libellé « Rendez-vous vaccin en ligne ») n'apparaît **que sur `index.html`, `contact.html` et `medecine.html`** (et dans le JSON-LD) : partout ailleurs, bouton « Appeler la clinique » (`tel:+33231809900`). Utiliser **exactement** cette URL.
Ne pas ajouter de formulaire de contact : le site renvoie vers le téléphone et VetStoria.

## 9. Images et assets

- Dossier `images/` **à plat**, noms descriptifs en kebab-case (`service-chirurgie-accueil.jpg`).
- Formats : JPG/PNG. Éviter les fichiers > 500 Ko ; plusieurs assets dépassent 1 Mo (`lucille-1.jpg` ≈ 5,7 Mo, `CGF-2026.pdf` ≈ 7,7 Mo) : optimiser si l'occasion se présente.
- Toujours renseigner un `alt` en français, descriptif (pas de « image »).
- Vérifier que chaque chemin référencé existe (voir § 12).

## 10. Contenu et ton

- Français soigné, vouvoiement, ton rassurant et professionnel de clinique vétérinaire.
- Ne pas promettre de délais, de tarifs ou de disponibilités non vérifiés.
- Rappeler que les consultations sont **sur rendez-vous** et que des créneaux urgences existent.
- Garder les mentions « clinique indépendante » et « membre du réseau CAPdouleur ».
- Ne pas modifier les textes légaux (mentions, confidentialité, CGF) sans demande explicite.

## 11. Problèmes connus / dette technique

À corriger en priorité si la tâche s'y prête (suivi détaillé dans `TODO.md`) :

1. Éléments à fournir par la clinique (photos manquantes, n° d'Ordre, accord MP Labo…) : voir `TODO.md`.
2. CSS : section historique en partie inutilisée depuis la refonte (anciens composants de page d'accueil et fiches services).

Corrigé (déc. 2026) : double attribut `class` sur `nav-active`, cartes non cliquables, `<h1>` d'`equipe.html`, footer incohérent, SEO, `prefers-reduced-motion`, image `analyses.png` manquante et `alt` de la page dentisterie (pages refaites).

## 12. Checklist avant de committer

- [ ] La page s'ouvre sans erreur via `python3 -m http.server`.
- [ ] Tous les liens internes et chemins d'images existent :
      ```bash
      grep -oh 'src="\./[^"]*"\|url(\./[^)]*)' *.html \
        | sed 's/src="//;s/url(//;s/["\)]//g' | sort -u \
        | while read f; do [ -f "$f" ] || echo "MISSING: $f"; done
      ```
- [ ] Le header, le footer et les scripts sont cohérents sur les pages touchées.
- [ ] `nav-active` est correct.
- [ ] `?v=` du CSS incrémenté si `style.css` a changé.
- [ ] Vocabulaire : jamais « spécialiste / spécialisé(e) / spécialité » pour un vétérinaire ou un acte (sauf « auxiliaires spécialisées vétérinaires ») ; aucune marque ni dose de médicament.
- [ ] Rendu vérifié en desktop et en mobile (≤ 980 px, ≤ 560 px).
- [ ] Aucun accent cassé, encodage UTF-8 conservé.
- [ ] `CNAME` intact.

## 13. Git

> **⛔ INTERDICTION ABSOLUE — opérations Git en écriture**
>
> Les agents **n'exécutent jamais** d'opération Git qui modifie le dépôt, l'index, les branches,
> les tags, l'historique ou le dépôt distant. **Seul l'utilisateur est autorisé à le faire.**
>
> Sont notamment interdits : `git commit`, `git push`, `git pull`, `git fetch` (avec mise à jour
> des refs), `git merge`, `git rebase`, `git reset`, `git revert`, `git cherry-pick`, `git stash`,
> `git checkout` / `git switch` (changement d'état), `git branch` (création/suppression/renommage),
> `git tag`, `git remote add/remove/set-url`, `git clean`, `git rm`, `git mv`, `git gc`, `git prune`,
> ainsi que toute suppression de branche, de tag, de commit ou de fichier suivis.
>
> Les commandes **en lecture seule** restent autorisées : `git status`, `git diff`, `git log`,
> `git show`, `git branch --list`, `git remote -v`, `git blame`.
>
> Si une opération d'écriture semble nécessaire, **proposer la commande à l'utilisateur et attendre
> son accord explicite** ; ne jamais la lancer soi-même.
>
> **Exception : fichiers créés et non suivis (`??` dans `git status`).** Après création d'un tel fichier,
> l'agent **demande à l'utilisateur** s'il faut l'ajouter au dépôt. Seulement avec son accord explicite,
> il exécute `git add <chemin_du_fichier>` (chemin explicite, jamais `git add .` ni `git add -A`).
> Le commit reste réservé à l'utilisateur.

- Branche de travail : `main` (publication directe). Éviter les commits fourre-tout.
- Style de message observé, à conserver : minuscule, court, préfixé par la page ou le thème.
  Exemples : `dentisterie: photos changed, added`, `footer: mediation added`, `legal: text changed`.
- Un commit = une intention (une page, un correctif, un lot de photos).
- Ne jamais committer de secrets, de fichiers temporaires ou de sauvegardes `*.bak`.

## 14. Règles pour les agents

1. **Ne jamais exécuter d'opération Git en écriture** (commit, push, pull, merge, rebase, reset, branch, tag, rm, clean…) : seul l'utilisateur y est autorisé. En lecture seule uniquement (`status`, `diff`, `log`, `show`). Seule exception : `git add <fichier>` pour un fichier créé et non suivi, après avoir demandé et obtenu l'accord explicite de l'utilisateur (voir § 13).
2. **Lire d'abord** la page concernée et `assets/style.css` avant d'éditer ; s'aligner sur l'existant.
3. **Ne pas introduire** de framework, de build, de dépendance npm ou de refonte non demandée.
4. **Modifier le minimum de lignes** ; ne pas reformater le HTML compact.
5. **Propager** toute modification du header/footer/menu aux 25 pages.
6. **Demander confirmation** avant toute suppression de page, de photo ou de contenu légal.
7. Si une information métier manque (tarif, horaire, lien), **ne pas l'inventer** : le signaler.
8. Après une modification visuelle, décrire brièvement ce qui a changé et sur quelles pages.
