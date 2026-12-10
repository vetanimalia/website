# AGENTS.md — Site VetAnimalia

Guide destiné aux agents de codage (et aux humains) qui interviennent sur ce dépôt.
À lire avant toute modification.

## 1. En bref

- Site vitrine **statique** de la Clinique Vétérinaire VetAnimalia (Évrecy, 14210).
- **HTML/CSS/JS natifs** : aucun framework, aucun bundler, aucun `package.json`, aucune étape de build.
- **20 pages HTML** en français, un seul fichier CSS global, quelques scripts inline.
- Publication sur **vetanimalia.com** (fichier `CNAME`, dépôt GitHub `vetanimalia/website`, branche `main`).
- Le contenu est rédigé en **français** : conserver le ton, les accents et la typographie française.

## 2. Lancer / prévisualiser

Aucune installation nécessaire. Servir le dossier à la racine :

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000/
```

Ne pas ouvrir les fichiers en `file://` : les chemins relatifs et l'iframe Google Maps doivent passer par un serveur.

Il n'y a **ni tests, ni lint, ni build**. La vérification est manuelle (voir § 12).

## 3. Carte du dépôt

```
.
├── index.html                     # Accueil
├── la-clinique.html               # Présentation de la clinique
├── equipe.html                    # Vétérinaires + auxiliaires
├── services.html                  # Grille des 11 services
├── contact.html                   # Coordonnées, horaires, plan Google Maps
├── conseils.html                  # Conseils par thème (ancres #chiot, #chaton…)
├── liens-utiles.html              # Liens externes
├── mentions-legales.html          # Mentions légales + médiation
├── politique-de-confidentialite.html
├── <service>.html                 # 11 fiches service (voir § 4)
├── assets/
│   ├── style.css                  # TOUT le style du site (tokens + composants)
│   ├── logo.png                   # Logo / favicon
│   ├── cap-icon.png               # Badge réseau CAPdouleur
│   └── CGF-2026.pdf               # Conditions générales (7,7 Mo)
├── images/                        # Toutes les photos, à plat, noms kebab-case
├── CNAME                          # vetanimalia.com — NE PAS SUPPRIMER
├── robots.txt                     # Autorise tout + lien vers le sitemap
├── sitemap.xml                    # Les 20 pages (à tenir à jour si ajout/suppression de page)
├── _config.yml                    # GitHub Pages : exclut les fichiers internes de la publication
├── TODO.md                        # Liste de travail interne (non publiée)
├── AGENTS.md                      # Ce guide (non publié)
└── README.md                      # Présentation courte du dépôt (non publié)
```

## 4. Pages service (11)

`medecine.html`, `chirurgie.html`, `laboratoire.html`, `imagerie.html`,
`nutrition.html`, `nac.html`, `pharmacie.html`, `hospitalisation.html`,
`geriatrie.html`, `dentisterie.html`, `douleur.html`.

Structure type d'une fiche service :

```html
<section class="page-hero">…eyebrow + h1 + p.sub…</section>
<section class="pad">
  <div class="wrap reveal">
    <img class="svc-hero-img" src="./images/…" alt="…">
    <div class="svc-article">…h2/p/ul…</div>
    <div class="svc-cta">…appel au rendez-vous…</div>
  </div>
</section>
<section class="related pad">…chips vers les autres services…</section>
<footer id="contact">…</footer>
```

## 5. Chrome commun : attention à la duplication

Chaque page contient **en dur** : la topbar, le header + menu, le footer et les scripts de fin de page.
Il n'y a pas d'inclusion serveur. Toute modification structurelle doit donc être **répliquée sur les 20 pages**.

Éléments à garder synchronisés :

- **Menu principal** : La clinique · L'équipe (dropdown) · Nos services (dropdown des 11 services) · Conseils (dropdown) · Contact.
- **Bouton « Prendre RDV en ligne »** (lien VetStoria, voir § 8).
- **Footer** : navigation, informations légales, coordonnées, horaires, réseaux sociaux.
- **Scripts de fin de page** : IntersectionObserver pour `.reveal` / `.soft-reveal` ; carrousel `[data-carousel]` uniquement sur `index.html` et `imagerie.html`.

Le footer est identique sur les 20 pages (lien relatif `mentions-legales.html`, année en dur). Seule différence : `mentions-legales.html` est indenté sur plusieurs lignes et son lien porte `aria-current="page"`.

Classe d'état du menu : ajouter `nav-active` sur le lien de la page courante. Sur un déclencheur de dropdown, **fusionner** dans l'attribut existant (`<a class="ddtrig nav-active" …>`), jamais un second attribut `class` (ignoré par le navigateur).
Correspondance : fiches service + `services.html` → « Nos services » ; `equipe.html` → « L'équipe » ; `conseils.html` → « Conseils » ; `la-clinique.html`, `contact.html` → leur lien. `index.html`, `liens-utiles.html`, `mentions-legales.html` et `politique-de-confidentialite.html` n'en ont pas.

## 6. Conventions HTML

- Toujours `<!DOCTYPE html>`, `<html lang="fr">`, `<meta charset="UTF-8">`, viewport.
- `<head>` : `<title>` unique et descriptif + `<meta name="description">` (les deux existent déjà partout).
- SEO : chaque page a un `<link rel="canonical">` (URL absolue `https://vetanimalia.com/<page>.html`, `/` pour l'accueil) et des balises Open Graph / Twitter reprenant le `<title>` et la description. Les mettre à jour si le titre ou la description changent ; ajouter la page dans `sitemap.xml` en cas de création.
- Polices Google : **Fraunces** (titres) + **Hanken Grotesk** (texte).
- Favicon et CSS : `assets/logo.png`, `assets/style.css?v=4`.
- Icônes : **SVG inline** (stroke 1.6–2), pas de bibliothèque d'icônes, pas d'emoji dans l'UI.
- Structure sémantique : `section` + `div.wrap` + classes de layout ; `reveal` pour l'apparition au scroll.
- Le HTML est volontairement compact (souvent sur une ligne). **Faire des éditions chirurgicales**, ne pas reformater un fichier entier.
- Liens internes en relatif (`services.html`, `./images/x.jpg`) ; liens externes en `target="_blank" rel="noopener"`.
- Les images de fond sont souvent posées en style inline `background-image:url('./images/…')` ; les images de contenu en `<img>` avec `alt` utile.

## 7. Conventions CSS

- Fichier unique : `assets/style.css`. Pas de préprocesseur, pas de CSS modules.
- Design tokens dans `:root` (ne pas coder les couleurs en dur) :
  - couleurs : `--cream #F4F1EA`, `--cream-deep #E8EEF3`, `--forest #1E4F76`, `--forest-2 #245D8A`, `--sage #5E8FB0`, `--sage-soft #AEC8DB`,
  - accent : `--acc #1F9E94`, `--acc-soft #5FC2B8`, `--acc-dark #178479`, `--acc-glow rgba(31,158,148,.55)`,
  - texte : `--ink #1A2A36`, `--muted #566875` ; trait : `--line rgba(30,79,118,.15)`,
  - ombres : `--shadow`, `--shadow-soft`.
- Nommage plat et court, proche du composant : `.hero`, `.svc-grid`, `.svc`, `.page-hero`, `.svc-article`, `.conseil-card`, `.asv-card`…
- Points de rupture utilisés : **980 px** (nav mobile), 900 px, 880 px, 760 px, 620 px, 560 px, 520 px. Tester au moins 980 px et 560 px.
- Ajouter les nouveaux styles dans la section logique existante (ne pas empiler un bloc en fin de fichier sans raison).
- **Après modification de `style.css`, incrémenter le cache-buster `?v=4` dans les 20 pages** (nouvelle valeur commune, ex. `?v=5`).
- `prefers-reduced-motion` : un bloc `@media(prefers-reduced-motion:reduce)` (après `.reveal.in`) neutralise `.reveal`, `.soft-reveal` et `.hero-anim` ; les carrousels ne défilent plus automatiquement. Toute nouvelle animation doit y être ajoutée.

## 8. Constantes à ne pas inventer

| Donnée | Valeur |
|---|---|
| Nom | Clinique Vétérinaire VetAnimalia — Évrecy |
| Adresse | 1 Rue des Cerisiers, 14210 Évrecy |
| Téléphone | `02 31 80 99 00` — `tel:0231809900` |
| Horaires complets | Lun–Ven 8h–12h15 / 13h30–19h · Sam 8h–12h / 13h30–18h |
| Réservation | `https://eudist.vetstoria.com/booking/5bf4348894b4a/eyJvX2JyX2lkIjoxOTV9/` |
| Facebook | `https://www.facebook.com/profile.php?id=61566347399217` |
| Instagram | `https://www.instagram.com/cliniqueveterinairevetanimalia/` |
| Domaine | `vetanimalia.com` |

Le lien VetStoria est répété dans le header, les CTA et le footer : utiliser **exactement** cette URL.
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

1. **Asset manquant** : `laboratoire.html` référence `./images/analyses.png`, absent du dossier.
2. Images lourdes : `lucille-1.jpg` ≈ 5,7 Mo, `chat-echo.jpg` ≈ 800 Ko ; `assets/CGF-2026.pdf` ≈ 7,7 Mo.
3. `alt` peu descriptifs : les 6 photos de `dentisterie.html` ont `alt="dentisterie"`.

Corrigé (déc. 2026) : double attribut `class` sur `nav-active`, cartes Nutrition/Hospitalisation non cliquables, `<h1>` absent d'`equipe.html`, footer incohérent, script `.reveal` absent de `mentions-legales.html`, `missing.txt` obsolète (supprimé), `README.md` réécrit, SEO (`sitemap.xml`, `robots.txt`, canonical, Open Graph), `prefers-reduced-motion`.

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
5. **Propager** toute modification du header/footer/menu aux 20 pages.
6. **Demander confirmation** avant toute suppression de page, de photo ou de contenu légal.
7. Si une information métier manque (tarif, horaire, lien), **ne pas l'inventer** : le signaler.
8. Après une modification visuelle, décrire brièvement ce qui a changé et sur quelles pages.
