<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Editorial, website and PDF work stream, brief, 27 December 2026 (record)

This file keeps, as received, the card « K7PL, rédactionnel de la spec, site web et PDF », which opens the
work stream on 27 December 2026. The author shared it on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no
decision. It was prepared for the author by a third-party assistant, as the author reports; its author is
not recorded here.

[The synthesis](editorial-site-pdf-synthesis-2026-12-27.md) corrects two of its points: there are 80
qualified statements, plus 4 blocks of the legacy form, not 84; and #350 already pins `verso-blueprint`
on Lean 4.36.0, so only `verso-run` stays set aside. It is kept for the two targets the synthesis does not
treat: a first statement linked to a Lean declaration with a status computed from the code, and
visualisers that read traces extracted from Lean, never semantics re-implemented in JavaScript.

---

# K7PL, rédactionnel de la spec, site web et PDF

Chantier Muse, ouvert le 27 décembre 2026. Répartition : ChatGPT sur PR #350 et #352, fusion #352 avant #350 ; Claude sur PR #335 et revues systématiques de thèse ; Muse sur ce chantier, sans recouvrement. Échange DeepSeek Verso vérifié sur pièces : direction juste, diagnostic en retard, aucune recommandation applicable telle quelle, ProofVisualization supprimée par #350 avec Paperproof, site et PDF déjà validés en CI.

Ambitions servies : spécification irréprochable et inattaquable, lecture diagonale, écart spec-preuve fermé plutôt que décoré. État réel : 84 énoncés qualifiés, aucun established, aucun lean-proof, aucun formalArtifact, Blueprint graphe plat sans arête uses, 245 labels non typés sans politique de renommage, 2 programmes .k7 exécutés, DOI Zenodo provenance non prouvée, 14 figures avec alt et description.

Livrable visé : identifiants stables typés et ancres gouvernées, premier branchement énoncé vers déclaration Lean avec statut calculé depuis le code, graphe d'obligations généré jamais édité, lecture par state et evidence, audit accessibilité, provenance DOI par run complet, corpus d'exemples exécutés en CI, visualiseurs automates et acteurs lecteurs de traces extraites, jamais sémantique réimplémentée en JavaScript. verso-run et Blueprint courant écartés en dépendance à l'épinglage 4.36.0, essai épinglé avant adoption. Séquence compatible #352 puis #350.

Invariants : style spec, voix unique, aucun gras, paragraphe une ligne, pas de tirets quadratins, éviter il faut, proscrire il suffit de, aucun standard abaissé, arbitrages d'auteur en choix contrastés, ancrage robuste étiqueté fait, inférence, choix d'auteur, rien appliqué au dépôt sans feu vert de Cyprien.

Prochaines actions envisageables : un, arbitrer premier énoncé branché vers Lean et niveau d'évidence visé ; deux, politique d'identifiants et renommage des 245 labels ; trois, graphe d'obligations généré et lecture diagonale ; quatre, audit accessibilité et provenance DOI.
