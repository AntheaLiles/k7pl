<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Measured performance of the three original axes, 27 December 2026 (record)

This file keeps, as received, the card « K7PL, performance mesurée des trois axes d'origine », which opens
the measured-performance work stream on 27 December 2026. The author shared it on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository.

Two of its points are reversed by the later notes, which put thresholds and languages last. It is the
only record of the first list of comparison languages (Rust, OCaml with modes, Erlang, Koka).

---

# K7PL, performance mesurée des trois axes d'origine

Chantier Muse, ouvert le 27 décembre 2026. Répartition : ChatGPT sur PR #350 et #352, fusion #352 avant #350 ; Claude sur PR #335 et revues systématiques de thèse ; Muse sur ce chantier, sans recouvrement.

Ambitions servies : performance parallèle bas niveau, matériel et natif ; sûreté mémoire sans GC ni comptage de références ; résilience par exécution durable et isolation. Vérification formelle comme moyen, pas comme axe. Constat de départ : aucun benchmark, aucun cas chiffré, aucune mesure falsifiante, alors que l'audit PR #352 montre des revendications ramenées au démontrable. Des seuils écrits avant protègent les ambitions de la dérive silencieuse.

Livrable visé : protocole de mesure, programmes étalons discriminants par axe, langages de comparaison, Rust, OCaml modes, Erlang, Koka selon l'axe, mesures, seuils écrits avant, conditions de falsification, coût de possession du protocole. Aucun code de PR, protocole en attente du noyau, applicable dès qu'un fragment exécutable existe.

Invariants : aucun standard abaissé, distinction exécution, vérification bornée, preuve, arbitrages d'auteur en choix contrastés, décisions attachées aux artefacts, ancrage robuste étiqueté fait, inférence, choix d'auteur, rien appliqué au dépôt sans feu vert de Cyprien.

Prochaines actions envisageables : un, arbitrer seuils acceptables par axe et langages de comparaison ; deux, inventaire des cas discriminants par axe, parallélisme, mémoire, reprise après panne ; trois, protocole v1 avec mesures et falsification ; quatre, revue hostile du protocole avant tout étalon codé.
