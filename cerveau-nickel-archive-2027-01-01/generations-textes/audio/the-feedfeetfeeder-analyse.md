# The Feedfeetfeeder — transcription et analyse

Fichier analysé : `the-feedfeetfeeder-theme-song.mp3`
Durée mesurée : 176,7 secondes (2 min 57 s), MP3 stéréo 44,1 kHz, environ 188 kb/s.
Niveau global : moyenne −14,4 dB, pic maximal 0,0 dB (masterisé fort, prêt pour arène).
Silence final : à partir de 2:54,1 jusqu'à la fin du fichier (2,7 s de silence de queue).

## Transcription des paroles — honnêteté d'abord

Transcription faite localement avec faster-whisper (modèle small), en deux passes :
le helper officiel par chunks de 60 s, puis une passe directe sans filtre de silence.

**Résultat principal : la pièce est essentiellement instrumentale.** Aucune ligne
chantée claire et soutenue n'a été détectée sur les 2 min 57. La seule chose
vocale repérée par les deux passes se situe dans l'intro :

- **[0:16 – 0:23] (incertain)** — une voix ou un rire traité, entendu par le modèle
  comme quelque chose du genre « …is coming in! Ha ha ha ha ha! ». La première
  passe a transcrit « That freedom is coming in! », la deuxième « …the fate, fate,
  freedom is coming in! ». **Ce n'est pas fiable mot pour mot** : c'est très
  probablement un sample vocal déformé (annonce, rire de monstre, ou le nom du
  personnage passé dans des effets) que le modèle essaie de forcer en anglais.
  Je ne vais pas inventer la phrase exacte.

- Une deuxième passe sans filtre a aussi « entendu » une phrase répétée vers
  [1:00 – 1:10], mais avec une probabilité de non-parole élevée (0,58) et une
  confiance basse : c'est le comportement typique du modèle qui hallucine des
  paroles sur une texture instrumentale. **À considérer comme non réel** tant
  qu'une oreille humaine ne confirme pas un chant à cet endroit.

Conclusion paroles : theme song instrumentale avec, au plus, un sample vocal/rire
dans l'intro vers 0:16–0:23. Si Nickel sait qu'il y a des paroles chantées
quelque part, qu'il me dise où, et je re-transcrirai ce passage précis.

## Structure par timestamps (mesurée, énergie RMS par fenêtres de 0,5 s)

| Temps | Section | Énergie | Ce qui se passe |
|---|---|---|---|
| 0:00 – 0:10 | Intro sombre | ≈ −27 dB, très calme | Texture surtout dans les médiums (79 % de l'énergie entre 500 Hz et 2 kHz), presque pas de basse. Ambiance, attente, horloge. |
| 0:10 – 0:24 | Montée | −21 → −17 dB | La basse entre (11 % → 57 % de sub/basse). Montées nettes à 0:12,0 (+6,6 dB) et 0:16,5 (+4,5 dB). C'est là que se trouve le sample vocal/rire incertain (0:16–0:23). |
| 0:24 – 0:48 | Premier bloc fort | ≈ −13 dB | Drop à 0:24,0 (+6,5 dB). Basse dominante (57–63 %). Le riff principal est installé. |
| 0:48 – 1:10 | Breakdown + remontée | creux ≈ −22,5 dB à 0:50–1:00 | Chute à 0:48,5 (−5,2 dB), passage respirant où les médiums reviennent (36 % voix/mid à 0:50), puis remontée progressive 1:00 → 1:10. |
| 1:10 – 2:00 | Bloc principal, le plus fort | ≈ −12 dB soutenu | 50 secondes au maximum d'énergie. Pic absolu de la pièce à **1:36,5** (−10,7 dB RMS). C'est le cœur de la theme song. |
| 2:00 – 2:19 | Breakdown calme | ≈ −23 à −25,5 dB | Chute nette à 2:00,5 (−6,8 dB). La sub-basse disparaît presque (0,8–6 %), il reste une texture bas-médium (77–82 %). Moment de tension suspendue. |
| 2:19 – 2:40 | Final fort | retour ≈ −13 dB | Remontées à 2:19,0 (+5,8 dB) et surtout **2:23,0 (+8,5 dB, la plus grosse montée de la pièce)**. Dernier assaut, basse de retour à 60 %. |
| 2:40 – 2:54 | Outro | −22 → −46 dB | Décroissance régulière, la pièce s'éteint comme une horloge qui s'arrête. |
| 2:54 – 2:57 | Silence | — | Queue silencieuse du fichier. |

Lecture d'ensemble : intro d'ambiance de 10 s, montée de 14 s, premier riff,
respiration, bloc principal de 50 s, breakdown suspendu de 19 s, final de 21 s,
extinction. C'est une structure de theme song d'entrée classique et efficace :
elle donne un noir, une apparition, un riff qu'on peut marcher dessus, et un
deuxième souffle si l'entrée dure longtemps.

## Moments recommandés pour l'entrée du BogeySon

1. **Noir total, 0:00 – 0:10.** L'intro calme et sans basse, c'est la salle qui
   retient son souffle. Écran noir ou horloge seule, rien d'autre.
2. **Première apparition, 0:12.** La première vraie montée d'énergie (+6,6 dB).
   Silhouette dans la fumée mauve, ou les yeux blancs qui s'ouvrent.
3. **Révélation complète, 0:16 – 0:24.** Le sample vocal/rire (si c'est bien un
   rire ou une annonce) tombe pendant la montée ; le drop de 0:24,0 est le
   moment où il est pleinement visible, sablier levé, et commence à avancer.
4. **Glissade dans le ring, 0:48 ou 1:10.** Deux options : s'il arrive vite au
   ring, la fin du premier bloc fort (vers 0:45–0:48, juste avant le breakdown)
   donne une glissade sur la dernière vague du riff. Si l'entrée est plus
   théâtrale (danse vaudou sur la rampe pendant le breakdown 0:48–1:10), la
   glissade doit tomber sur le retour du bloc principal à **1:10** : c'est le
   moment le plus fort et le plus soutenu de la pièce.
5. **Pose avec le sablier, 1:36.** Le pic d'énergie absolu de la chanson.
   Sablier démesuré levé vers la caméra, poudre blanche qui vole, Booker T qui
   quitte la table. Si l'entrée est longue, deuxième chance au final : la montée
   de **2:23** (+8,5 dB) pour la pose finale avant la cloche, pendant que
   l'adversaire regarde le dernier grain tomber.
6. **Ne pas utiliser 2:40 – 2:57 pour l'action.** C'est l'extinction ; parfait
   pour un fondu vers les commentateurs ou un staredown silencieux, pas pour un
   gros spot.

Version courte d'arène suggérée si un jour il faut couper : 0:00 – 1:10
(intro, montée, riff, breakdown, retour du bloc principal) donne une entrée
complète en environ 70 secondes, avec la glissade à 1:10 comme point final.

## Limites de cette analyse

- Les paroles : voir plus haut, une seule zone vocale incertaine, le reste est
  instrumental selon deux passes de transcription indépendantes.
- Le tempo : une estimation automatique par autocorrélation n'a pas donné de
  résultat stable, je ne rapporte donc pas de BPM plutôt que d'en inventer un.
- Les descriptions de texture (basse, médiums, présence) viennent de mesures
  spectrales par bandes de fréquences, pas d'une écoute humaine ; elles disent
  où est l'énergie, pas quels instruments précis la produisent.
