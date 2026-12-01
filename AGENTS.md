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
├── README.md                      # Notes historiques (partiellement obsolète)
└── missing.txt                    # Liste d'assets manquants (voir § 11)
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

Le footer est identique sur 18 pages ; `index.html` et `mentions-legales.html` ont des variantes (voir § 11).

Classe d'état du menu : ajouter `class="nav-active"` sur le lien de la page courante.
`index.html` n'en a pas (logo = accueil).

## 6. Conventions HTML

- Toujours `<!DOCTYPE html>`, `<html lang="fr">`, `<meta charset="UTF-8">`, viewport.
- `<head>` : `<title>` unique et descriptif + `<meta name="description">` (les deux existent déjà partout).
- Polices Google : **Fraunces** (titres) + **Hanken Grotesk** (texte).
- Favicon et CSS : `assets/logo.png`, `assets/style.css?v=3`.
- Icônes : **SVG inline** (stroke 1.6–2), pas de bibliothèque d'icônes, pas d'emoji dans l'UI.
- Structure sémantique : `section` + `div.wrap` + classes de layout ; `reveal` pour l'apparition au scroll.
- Le HTML est volontairement compact (souvent sur une ligne). **Faire des éditions chirurgicales**, ne pas reformater un fichier entier.
- Liens internes en relatif (`services.html`, `./images/x.jpg`) ; liens externes en `target="_blank" rel="noopener"`.
- Les images de fond sont souvent posées en style inline `background-image:url('./images/…')` ; les images de contenu en `<img>` avec `alt` utile.

## 7. Conventions CSS

- Fichier unique : `assets/style.css`. Pas de préprocesseur, pas de CSS modules.
- Design tokens dans `:root` (ne pas coder les couleurs en dur) :
  - `--cream #F4F1EA`, `--forest #1E4F76`, `--forest-2 #245D8A`, `--sage #5E8FB0`,
  - `--acc #1F9E94`, `--acc-dark #178479`, `--ink #1A2A36`, `--muted #566875`.
- Nommage plat et court, proche du composant : `.hero`, `.svc-grid`, `.svc`, `.page-hero`, `.svc-article`, `.conseil-card`, `.asv-card`…
- Points de rupture utilisés : **980 px** (nav mobile), 880 px, 760 px, 560 px. Tester au moins 980 px et 560 px.
- Ajouter les nouveaux styles dans la section logique existante (ne pas empiler un bloc en fin de fichier sans raison).
- **Après modification de `style.css`, incrémenter le cache-buster `?v=3` dans les 20 pages** (nouvelle valeur commune, ex. `?v=4`).
- Respecter `prefers-reduced-motion` si vous ajoutez de nouvelles animations (non géré aujourd'hui).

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

À corriger en priorité si la tâche s'y prête :

1. **Asset manquant** : `laboratoire.html` référence `./images/analyses.png`, absent du dossier.
2. `missing.txt` liste `./images/service-dentisterie-accueil.jpg`, lui aussi absent ; le fichier semble obsolète (les photos `dentisterie-1…6` existent).
3. `services.html` : les cartes **Nutrition** et **Hospitalisation** ne sont pas cliquables (titre sans `<a>`, `<span class="more">`), contrairement aux autres.
4. `nav-active` erroné : `conseils.html`, `liens-utiles.html` et `politique-de-confidentialite.html` surlignent « Nos services ».
5. `equipe.html` n'a **aucun `<h1>`** (la page commence par un `<h2>`).
6. Footer incohérent : `index.html` pointe vers `mentions-legales.html`, les autres pages vers `https://vetanimalia.com/mentions-legales/` ; `mentions-legales.html` utilise une variante avec `id="year"`.
7. `README.md` est obsolète (annonce 16 pages et un work-in-progress ; le site en compte 20).
8. Absence de `sitemap.xml`, `robots.txt`, `rel="canonical"` et balises Open Graph / Twitter.
9. Aucune gestion de `prefers-reduced-motion` pour les animations `.reveal` / carrousels.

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
