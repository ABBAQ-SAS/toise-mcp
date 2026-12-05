# TOISE — MCP server for French land & commercial real estate

Remote MCP server: `https://mcp.toiseai.com/mcp` (Streamable HTTP). Official MCP registry: `com.toiseai/toise`. This repository holds the public listing only; the service is hosted by ABBAQ.

## Overview (English)

**Name:** TOISE — French land & commercial real estate

**Tagline:** One address. The whole deal.

**Short description (≤ 160 chars):**
French land & commercial real estate: zoning (PLU), owners, DVF sales, permits, developer appraisal. 80 MCP tools on sourced, dated public data.


**Long description:**

TOISE is the land platform for commercial real estate in France: find, qualify, price and track a deal — for developers, retail networks, investors, banks and local authorities. The remote MCP server brings 80 tools (74 read-only, 6 write) and 419 functions into your AI: Claude, ChatGPT, Cursor, LobeChat or any Streamable HTTP agent.

Every answer carries its source and vintage (cadastre, DGFiP legal-entity property files, national urban-planning portal, DVF transactions, Sitadel permits, ADEME energy certificates, Géorisques, SIRENE, BODACC…). Missing data is reported as "unavailable", never as zero or a guess.

Beyond a free parcel / DVF / zoning / EPC / risk MCP, TOISE covers the whole deal:

- **Reach the decision-maker**: legal-entity owner (18.4 million parcels, 2.7 million owning companies), group and subsidiaries, directors, BODACC legal notices.
- **Read the zoning rules for real**: the local plan (PLU) regulation quoted page by page (height, footprint, setbacks, parking), no invented assumptions.
- **Structure the deal**: developer appraisal, investment and operating business plans, land negotiation, land assembly, teaser.
- **Conversion potential**: office-to-residential, repurposing, brownfields, use scenarios.
- **Retail & networks**: catchment area, site selection, cannibalisation, store network.
- **Banks & investors**: credit audit, deal verification, second opinion, data room.
- **Deal sourcing**: multi-criteria screening, market listings, sale signals.
- **Asset tracking**: portfolio, rent roll, deadlines, parcel watchlists and exports (Excel, PDF, CSV).

**Access:** basic tools work without an account, free of charge. Free account, no card required (Discovery plan). Plans: Solo €25 excl. VAT/month, Team €149 excl. VAT/month, Enterprise on quote from €12,000 excl. VAT/year. Auth via OAuth (the client opens the sign-in page) or API key header `Authorization: Bearer toise_sk_…`.

**Category:** Business Services (fallback: Information Retrieval)

**Tags:** real-estate, commercial-real-estate, land, france, cadastre, zoning, urban-planning, plu, dvf, property-owners, sirene, bodacc, developer-appraisal, epc, building-permits, open-data, proptech, foncier, immobilier, urbanisme

## Install / Installation

Sans compte, ou avec OAuth (le client ouvre la connexion TOISE) :

```json
{
  "mcpServers": {
    "toise": {
      "type": "streamable-http",
      "url": "https://mcp.toiseai.com/mcp"
    }
  }
}
```

Avec une clé API (agents sans navigateur ; clé sur https://toiseai.com/compte.html) :

```json
{
  "mcpServers": {
    "toise": {
      "type": "streamable-http",
      "url": "https://mcp.toiseai.com/mcp",
      "headers": { "Authorization": "Bearer toise_sk_VOTRE_CLE" }
    }
  }
}
```

Claude Code : `claude mcp add --transport http toise https://mcp.toiseai.com/mcp`
Claude.ai / Claude Desktop : Réglages → Connecteurs → Ajouter un connecteur personnalisé → `https://mcp.toiseai.com/mcp`.
Clients en stdio seulement : `npx -y mcp-remote https://mcp.toiseai.com/mcp`.

## Example prompts / Exemples

1. « Que peut-on construire sur la parcelle 75112000AB0042 ? Cite le règlement du PLU page par page. » — *What can be built on this parcel? Quote the zoning regulation page by page.*
2. « Qui possède l'entrepôt au 12 rue de la Gare à Gennevilliers, à quel groupe appartient-il et y a-t-il des annonces BODACC récentes ? » — *Who owns this warehouse, which group is it part of, any recent BODACC notices?*
3. « Fais le bilan promoteur d'un programme de 40 logements sur ce terrain, avec charge foncière admissible. » — *Run a developer appraisal for 40 homes on this plot, with the maximum land price.*
4. « Ces bureaux de 3 000 m² à Lyon 3e sont-ils transformables en logements ? Contraintes, scénarios, chiffrage. » — *Can this 3,000 sq m office in Lyon be converted to housing? Constraints, scenarios, costs.*
5. « Crible les terrains de plus de 5 000 m² en zone d'activité détenus par des sociétés dans le Val-d'Oise et exporte la liste en Excel. » — *Screen 5,000+ sq m plots in business zones owned by companies in Val-d'Oise and export to Excel.*

## Outils phares / Key tools

| Outil | FR | EN |
|---|---|---|
| `toise_dossier_adresse` | Dossier complet d'une adresse en un appel | Full address file in one call |
| `toise_reglement_plu` | Règlement du PLU cité page par page | Zoning regulation quoted page by page |
| `toise_urbanisme` / `toise_zonage_commune` | Zonage, servitudes, droits à construire | Zoning, easements, building rights |
| `toise_proprietaire` / `toise_owner_intelligence` | Propriétaire personne morale et son patrimoine | Legal-entity owner and holdings |
| `toise_groupe` / `toise_societe` / `toise_bodacc` | Groupe, dirigeants, annonces légales | Group, directors, legal notices |
| `toise_dvf_historique` | Ventes réellement enregistrées | Recorded sales (DVF) |
| `toise_permis` / `toise_dpe` / `toise_risques` | Permis, DPE, risques | Permits, EPCs, hazards |
| `toise_bilan_operation` | Bilan promoteur | Developer appraisal |
| `toise_bp_investissement` / `toise_bp_exploitation` | Business plans | Business plans |
| `toise_potentiel_transformation` / `toise_etude_reconversion` | Potentiel de transformation | Conversion potential |
| `toise_land_assembly` / `toise_negociation_fonciere` | Remembrement, négociation | Land assembly, negotiation |
| `toise_zone_chalandise` / `toise_implantation` | Chalandise, implantation | Catchment, site selection |
| `toise_audit_bancaire` / `toise_deal_verify` | Audit bancaire, vérification de dossier | Credit audit, deal check |
| `toise_criblage` / `toise_signaux_sourcing` | Criblage, signaux de vente | Screening, sale signals |
| `toise_portefeuille` / `toise_suivis` | Portefeuille, suivi des parcelles | Portfolio, watchlists |
| `toise_export` | Exports Excel, PDF, CSV | Excel, PDF, CSV exports |
| `toise_fonctions` / `toise_executer` | Accès aux 419 fonctions | Access to all 419 functions |

## Liens / Links

- Site : https://toiseai.com
- Connecteur (doc d'installation) : https://toiseai.com/connecteur.html
- Confidentialité / Privacy : https://toiseai.com/confidentialite.html
- CGU / Terms : https://toiseai.com/cgu.html
- Mentions légales : https://toiseai.com/mentions-legales.html
- Pour les IA : https://toiseai.com/llms.txt — https://toiseai.com/agents/toise.md
- Registre officiel MCP : `com.toiseai/toise` (v1.4.0)
- Serveur MCP : https://mcp.toiseai.com/mcp (Streamable HTTP)


---

## Présentation (français)

**Nom :** TOISE — plateforme foncière (France)

**Slogan :** Une adresse. Toute l'opération.

**Description courte (≤ 160 car.) :**
Foncier et immobilier d'entreprise en France : PLU, propriétaires, DVF, permis, bilan promoteur. 80 outils MCP, données publiques sourcées et datées.

**Description longue :**

TOISE est la plateforme foncière de l'immobilier d'entreprise : trouver, analyser, chiffrer et suivre une opération — pour promoteurs, enseignes et réseaux, investisseurs, banques et collectivités. Le serveur MCP distant met 80 outils (74 en lecture seule, 6 en écriture) et 419 fonctions dans votre IA : Claude, ChatGPT, Cursor, LobeChat ou tout agent compatible Streamable HTTP.

Toutes les réponses portent leur source et leur millésime (cadastre, fichiers des locaux et parcelles des personnes morales, Géoportail de l'urbanisme, DVF, Sitadel, DPE de l'ADEME, Géorisques, SIRENE, BODACC…). Une donnée absente est déclarée « indisponible », jamais remplacée par zéro ou par une estimation.

Au-delà d'un MCP gratuit parcelle / DVF / zonage / DPE / risques, TOISE couvre toute l'opération :

- **Remonter au décideur** : propriétaire personne morale (18,4 millions de parcelles, 2,7 millions de sociétés propriétaires), groupe et filiales, dirigeants et mandats, annonces BODACC.
- **Lire le PLU pour de vrai** : le règlement de la zone cité page par page (hauteur, emprise, retraits, stationnement), sans hypothèse inventée.
- **Monter l'opération** : bilan promoteur, business plan d'investissement et d'exploitation, négociation foncière, remembrement de parcelles, teaser.
- **Potentiel de transformation** : bureaux en logements, reconversion, friches, scénarios d'usage.
- **Commerce et réseaux** : zone de chalandise, implantation, cannibalisation, réseau d'enseigne.
- **Banques et investisseurs** : audit bancaire, vérification de dossier, second avis, data room.
- **Trouver des affaires** : criblage multicritère, annonces du marché, signaux de vente.
- **Suivre ses biens** : portefeuille, état locatif, échéances, suivi des parcelles et exports (Excel, PDF, CSV).

**Accès :** sans compte, les outils de base sont utilisables gratuitement. Compte gratuit sans carte bancaire (offre Découverte). Offres : Solo 25 € HT/mois, Équipe 149 € HT/mois, Entreprise sur devis dès 12 000 € HT/an. Authentification OAuth (le client ouvre la page de connexion) ou clé API en en-tête `Authorization: Bearer toise_sk_…`.

**Catégorie :** Business Services (repli : Information Retrieval)

**Tags :** foncier, immobilier, immobilier-entreprise, cadastre, plu, urbanisme, dvf, proprietaires, sirene, bodacc, promotion-immobiliere, bilan-promoteur, dpe, permis-de-construire, france, open-data, real-estate, commercial-real-estate, land, zoning, proptech

**Éditeur :** ABBAQ (TOISE) — https://toiseai.com

