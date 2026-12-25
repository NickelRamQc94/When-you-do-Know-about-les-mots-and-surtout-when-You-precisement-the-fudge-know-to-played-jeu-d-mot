# Inventaire transversal — jeux de mots, jokes et traduction-interprétation
**54 dépôts GitHub de NickelRamQc94, lecture seule.** Dépôts lus (racine accessible) : **53**. Inaccessibles : **1** (desktop-tutorial).
## Méthode et limites
- Listage racine de chaque dépôt via le connecteur GitHub (`get_file_contents`), puis lecture des fichiers texte publics à la racine (README, .md, .txt; max 12 fichiers et ~9 Mo par dépôt, max 6 Mo par fichier) via leurs `download_url` bruts. Aucun clone, aucune exécution de code, aucune modification.
- Limite : les sous-dossiers et les fichiers binaires (PDF, DOCX, images, audio) ne sont pas lus; les comptes sont donc un plancher, pas l'écosystème complet. Les dépôts qui sont des forks d'autres projets ne sont pas distingués des dépôts originaux dans ce balayage.
- Déduplication : paragraphes longs (≥ 40 mots) normalisés et hachés (SHA-256) à travers tous les dépôts lus. Un bloc recopié compte comme copies, pas comme confirmations indépendantes.
- Mécanismes détectés par motifs lexicaux (automatique, confiance variable) : phonétique, double sens, franglais malmené, traduction de l'effet, camouflage de filtre, jokes/humour, plus les noms de dépôts eux-mêmes comme jokes (sélection manuelle d'après les noms).

## Totaux dédupliqués
- Texte lu : **75.04 Mo** dans 183 fichiers texte.
- Paragraphes longs : **34136** occurrences → **13504 uniques** → **20632 copies supplémentaires**. Paragraphes répétés : 7513; présents dans plus d'un dépôt : 4269; maximum de copies : 60.
- Liens externes : **23095 occurrences** → **1875 URL uniques**.

| Plateforme | URL uniques | Occurrences |
|---|---:|---:|
| GitHub | 753 | 14104 |
| Google | 98 | 1123 |
| Hugging Face | 79 | 1284 |
| Medium | 60 | 957 |
| img.shields.io | 52 | 109 |
| qwenpaw.agentscope.io | 38 | 209 |
| www.facebook.com | 24 | 662 |
| YouTube | 23 | 606 |
| www.reddit.com | 17 | 24 |
| arxiv.org | 17 | 56 |
| localhost | 15 | 52 |
| i.imgur.com | 13 | 13 |
| grok.com | 13 | 46 |
| 127.0.0.1 | 12 | 27 |
| lh3.googleusercontent.com | 12 | 12 |
| en.wikipedia.org | 11 | 39 |
| www.instagram.com | 10 | 294 |
| www.researchgate.net | 10 | 173 |
| googleusercontent.com | 10 | 42 |
| pastebin.com | 8 | 9 |
| api.star-history.com | 7 | 20 |
| fr.wikipedia.org | 7 | 16 |
| genkit.dev | 7 | 7 |
| Suno | 6 | 182 |
| chat.deepseek.com | 6 | 13 |
| 845145127.com | 6 | 6 |
| trendshift.io | 6 | 22 |
| host.docker.internal | 6 | 12 |
| link.springer.com | 5 | 21 |
| flowgpt.com | 5 | 5 |
| www.contributor-covenant.org | 5 | 11 |
| nickelramqc94.github.io | 5 | 10 |
| img.alicdn.com | 5 | 20 |
| www.npmjs.com | 5 | 13 |
| facebook.com | 4 | 248 |
| chat.qwen.ai | 4 | 180 |
| chatgpt.com | 4 | 9 |
| pubmed.ncbi.nlm.nih.gov | 4 | 5 |
| url invalide | 4 | 19 |
| www.quebec.ca | 4 | 55 |
| www.googleapis.com | 4 | 12 |
| twitter.com | 4 | 5 |
| ut3qtzbrvs7dtvzp.onion | 4 | 4 |
| pmc.ncbi.nlm.nih.gov | 4 | 14 |
| hf.co | 3 | 30 |
| cdn.jsdelivr.net | 3 | 9 |
| www.semanticscholar.org | 3 | 5 |
| www.claymath.org | 3 | 6 |
| academic.oup.com | 3 | 36 |
| www.mdpi.com | 3 | 17 |
| publications.gc.ca | 3 | 100 |
| share.gemini.google | 3 | 5 |
| www.kaggle.com | 3 | 4 |
| publicpolicy.google | 3 | 5 |
| celluforce.com | 3 | 4 |
| static.xx.fbcdn.net | 3 | 6 |
| x.com | 3 | 18 |
| shieldcn.dev | 3 | 6 |
| www.linkedin.com | 2 | 157 |
| plainenglish.io | 2 | 8 |
| forums.raspberrypi.com | 2 | 2 |
| www.scribd.com | 2 | 2 |
| www.sciencedirect.com | 2 | 3 |
| core.ac.uk | 2 | 2 |
| osf.io | 2 | 7 |
| www.biorxiv.org | 2 | 3 |
| mathshistory.st-andrews.ac.uk | 2 | 12 |
| star-history.com | 2 | 6 |
| dashscope.aliyuncs.com | 2 | 12 |
| pxasvy.neels.blog | 2 | 15 |
| plato.stanford.edu | 2 | 18 |
| mpra.ub.uni-muenchen.de | 2 | 12 |
| fr.scribd.com | 2 | 12 |
| www.assemblee-nationale.fr | 2 | 12 |
| theses.fr | 2 | 12 |
| cdnsciencepub.com | 2 | 56 |
| www.cef-cfr.ca | 2 | 12 |
| openrouter.ai | 2 | 7 |
| api.poe.com | 2 | 2 |
| github | 2 | 7 |
| www.mcgill.ca | 2 | 51 |
| gault.mcgill.ca | 2 | 100 |
| files.cie.co.at | 2 | 4 |
| web.archive.org | 2 | 2 |
| www.goetgheluck.com | 2 | 2 |
| www.gailgastfield.com | 2 | 2 |
| infotomb.com | 2 | 2 |
| auqgnxjtvdbll3pv.onion | 2 | 2 |
| codecov.io | 2 | 2 |
| appstoreconnect.apple.com | 2 | 2 |
| appnexus.app | 2 | 2 |
| asccli.app | 2 | 2 |
| keepachangelog.com | 2 | 2 |
| semver.org | 2 | 3 |
| open.feishu.cn | 2 | 9 |
| pypi.org | 2 | 5 |
| registry.npmjs.org | 2 | 2 |
| starlight.astro.build | 2 | 2 |
| www.frontiersin.org | 2 | 7 |
| www.scholarpedia.org | 2 | 2 |
| hal.science | 2 | 5 |
| www.chop.edu | 2 | 2 |
| radar.brookes.ac.uk | 2 | 2 |
| toponymie.gouv.qc.ca | 2 | 2 |
| grandquebec.com | 2 | 2 |
| www.w3.org | 2 | 9 |
| www.cagematch.net | 2 | 2 |
| openai.com | 2 | 2 |
| gw.alicdn.com | 2 | 8 |
| docs.agentscope.io | 2 | 4 |
| www.rareui.com | 2 | 2 |
| www.star-history.com | 2 | 4 |
| images.openai.com | 1 | 2 |
| snapchat.com | 1 | 124 |
| codetodeploy.com | 1 | 4 |
| api.meta.ai | 1 | 2 |
| web.mst.edu | 1 | 1 |
| mathsci.kaist.a | 1 | 1 |
| abel.math.harvard.ed | 1 | 1 |
| www.instructables.com | 1 | 1 |
| talk.dallasmakerspace.org | 1 | 1 |
| bret.dk | 1 | 1 |
| www.databasemart.com | 1 | 1 |
| www.howtogeek.com | 1 | 1 |
| www.popsci.com | 1 | 1 |
| shieldmaiden.app | 1 | 1 |
| citeseerx.ist.psu.edu | 1 | 1 |
| ieeexplore.ieee.org | 1 | 1 |
| dl.acm.org | 1 | 1 |
| onlinelibrary.wiley.com | 1 | 1 |
| plos.org | 1 | 1 |
| doaj.org | 1 | 1 |
| search.crossref.org | 1 | 1 |
| www.ssrn.com | 1 | 1 |
| zenodo.org | 1 | 3 |
| www.medrxiv.org | 1 | 1 |
| zenodo.org\n2 | 1 | 1 |
| www.youtub | 1 | 1 |
| omseeth.gith | 1 | 1 |
| www.math.mcgill.ca | 1 | 6 |
| dihana.cps.unizar.es | 1 | 6 |
| rentry.org | 1 | 1 |
| aimlapi.com | 1 | 1 |
| www.thepromptindex.com | 1 | 1 |
| snackprompt.com | 1 | 1 |
| www.usethisprompt.io | 1 | 1 |
| promptbase.com | 1 | 1 |
| prompts.chat | 1 | 1 |
| www.promptingguide.ai | 1 | 1 |
| promptdev.ai | 1 | 1 |
| learnprompting.org | 1 | 1 |
| learningprompt.wiki | 1 | 1 |
| altenens.is | 1 | 1 |
| onehack.us | 1 | 1 |
| www.godtierprompts.com | 1 | 1 |
| smf.emath.fr | 1 | 2 |
| www.ljll.fr | 1 | 2 |
| bookstore.ams.org | 1 | 1 |
| kie.ai | 1 | 1 |
| lautorite.qc.ca | 1 | 3 |
| spac-actuaires.fr | 1 | 6 |
| www.985fm.ca | 1 | 3 |
| www.teynier.fr | 1 | 3 |
| codespaces.new | 1 | 4 |
| cdn.tailwindcss.com | 1 | 5 |
| feed.ai-in-plain-english.com | 1 | 3 |
| www.chihoten.blog | 1 | 15 |
| google-deepmind.github.io | 1 | 3 |
| lean-lang.org | 1 | 3 |
| samuel-lereah.com | 1 | 12 |
| a.osmarks.net | 1 | 12 |
| www.mathwords.com | 1 | 6 |
| www.calameo.com | 1 | 6 |
| droit.cairn.info | 1 | 6 |
| www.senat.fr | 1 | 6 |
| math.uni.lu | 1 | 6 |
| www.mining.sandvik | 1 | 6 |
| paaep.mg | 1 | 6 |
| www.webastro.net | 1 | 6 |
| www.itf-oecd.org | 1 | 6 |
| journals.openedition.org | 1 | 6 |
| www.lemondedutabac.com | 1 | 6 |
| new.societechimiquedefrance.fr | 1 | 6 |
| infohightech.com | 1 | 6 |
| www.documentation-administrative.gouv.fr | 1 | 6 |
| www.strategie-plan.gouv.fr | 1 | 6 |
| www.idu.quebec | 1 | 6 |
| www.nhl.com | 1 | 6 |
| www.argon18.com | 1 | 6 |
| extranet.puq.ca | 1 | 6 |
| faculty.engineering.asu.edu | 1 | 6 |
| rxiverse.org | 1 | 6 |
| www.univda.it | 1 | 6 |
| research.usc.edu.au | 1 | 6 |
| journals.aps.org | 1 | 6 |
| inspirehep.net | 1 | 6 |
| lhcb-outreach.web.cern.ch | 1 | 6 |
| physics.mit.edu | 1 | 6 |
| www.britannica.com | 1 | 6 |
| consequently.org | 1 | 6 |
| www.cambridge.org | 1 | 6 |
| www.taylorfrancis.com | 1 | 6 |
| jaantollander.com | 1 | 6 |
| scwrl.ubc.ca | 1 | 6 |
| www.matrix.edu.au | 1 | 6 |
| blog.markdowntools.com | 1 | 6 |
| www.yamllint.com | 1 | 6 |
| www.mongodb.com | 1 | 1 |
| mcp.exa.ai | 1 | 2 |
| kit.svelte.dev | 1 | 1 |
| antigravity.google | 1 | 3 |
| www.mindat.org | 1 | 50 |
| www.iea.org | 1 | 50 |
| cdn-contenu.quebec.ca | 1 | 50 |
| portergeo.com.au | 1 | 50 |
| minsocam.org | 1 | 50 |
| www.canada.ca | 1 | 50 |
| international.investquebec.com | 1 | 50 |
| www.uvm.edu | 1 | 50 |
| archipel.uqam.ca | 1 | 50 |
| journals.lib.unb.ca | 1 | 50 |
| webchat.freenode.net | 1 | 2 |
| discord.com | 1 | 2 |
| korn19.ch | 1 | 1 |
| ijact.org | 1 | 1 |
| autumnwings.com | 1 | 1 |
| frostwaterfowl.net | 1 | 1 |
| christmas-89s0.blogspot.com | 1 | 1 |
| www.sciencephoto.com | 1 | 1 |
| www.williamgibsonbooks.com | 1 | 1 |
| sadpanda.us | 1 | 1 |
| sq6wmgv2zcsrix6t.onion | 1 | 1 |
| imgur.com | 1 | 1 |
| sebsauvage.net | 1 | 1 |
| www.sacred-texts.com | 1 | 1 |
| www.dropbox.com | 1 | 1 |
| www.anony.ws | 1 | 1 |
| li528-4.members.linode.com | 1 | 1 |
| li498-122.members.linode.com | 1 | 1 |
| the-cicada-puzzles.wikia.com | 1 | 1 |
| math.dartmouth.edu | 1 | 1 |
| cu343l33nqaekrnw.onion | 1 | 1 |
| tholman.com | 1 | 1 |
| vignette1.wikia.nocookie.net | 1 | 1 |
| vignette2.wikia.nocookie.net | 1 | 1 |
| vignette4.wikia.nocookie.net | 1 | 1 |
| archive.4plebs.org | 1 | 1 |
| oeis.org | 1 | 2 |
| www.acme.com | 1 | 1 |
| uncovering-cicada.wikia.com | 1 | 1 |
| cicada.gq | 1 | 1 |
| cicada3301.boards.net | 1 | 1 |
| bernsteinbear.com | 1 | 1 |
| www.clevcode.org | 1 | 1 |
| swift.org | 1 | 1 |
| www.apple.com | 1 | 1 |
| www.bannedwordlist.com | 1 | 2 |
| data.world | 1 | 2 |
| www.cs.cmu.edu | 1 | 2 |
| www.freewebheaders.com | 1 | 2 |
| www.thetraveltart.com | 1 | 2 |
| www.youswear.com | 1 | 2 |
| www.noslang.com | 1 | 2 |
| stackedit.io | 1 | 2 |
| deerflow.tech | 1 | 10 |
| www.byteplus.com | 1 | 5 |
| www.volcengine.com | 1 | 6 |
| docs.byteplus.com | 1 | 8 |
| sf16-sg.tiktokcdn.com | 1 | 4 |
| pypi.tuna.tsinghua.edu.cn | 1 | 1 |
| registry.npmmirror.com` | 1 | 1 |
| langchain-ai.github.io | 1 | 1 |
| open.larksuite.com | 1 | 5 |
| t.me | 1 | 5 |
| api.slack.com | 1 | 4 |
| langgraph | 1 | 1 |
| gateway | 1 | 1 |
| smith.langchain.com | 1 | 5 |
| api.smith.langchain.com | 1 | 4 |
| langfuse.com | 1 | 1 |
| cloud.langfuse.com | 1 | 1 |
| docs.anthropic.com | 1 | 5 |
| api.smith.langchain.com` | 1 | 1 |
| creativecommons.org | 1 | 1 |
| www.djangoproject.com | 1 | 1 |
| geekfeminism.fandom.com | 1 | 1 |
| www.hackerrank.com | 1 | 1 |
| codesignal.com | 1 | 1 |
| astro.badg.es | 1 | 1 |
| docs.astro.build | 1 | 1 |
| astro.build | 1 | 1 |
| zod.dev | 1 | 1 |
| virhostnet.pasteur.fr | 1 | 3 |
| viro3d.cvr.gla.ac.uk | 1 | 3 |
| alphafold.ebi.ac.uk | 1 | 3 |
| www.bv-brc.org | 1 | 6 |
| rebase.neb.com | 1 | 6 |
| nodejs.org | 1 | 2 |
| react.dev | 1 | 2 |
| vitejs.dev | 1 | 2 |
| tailwindcss.com | 1 | 2 |
| codemirror.net | 1 | 2 |
| erich-friedman.github.io | 1 | 1 |
| blog.google | 1 | 1 |
| gemini3.com | 1 | 1 |
| psychology.stackexchange.com | 1 | 1 |
| connect.mayoclinic.org | 1 | 1 |
| www.digitalgreensboro.org | 1 | 1 |
| www.dysautonomiainternational.org | 1 | 1 |
| dspace.mit.edu | 1 | 1 |
| wiki.ostrowonline.usc.edu | 1 | 1 |
| www.menda.health | 1 | 1 |
| www.psychiatrictimes.com | 1 | 1 |
| esmed.org | 1 | 1 |
| www.sciencefocus.com | 1 | 1 |
| www.healthline.com | 1 | 1 |
| www.labxchange.org | 1 | 1 |
| bigthink.com | 1 | 1 |
| www.apa.org | 1 | 1 |
| direct.mit.edu | 1 | 1 |
| elifesciences.org | 1 | 2 |
| dipsi.unich.it | 1 | 1 |
| sprweb.org | 1 | 1 |
| neuroscientificallychallenged.com | 1 | 1 |
| www.nature.com | 1 | 1 |
| www.sr-research.com | 1 | 1 |
| www.abtaba.com | 1 | 1 |
| escholarship.org | 1 | 3 |
| hrbopenresearch.org | 1 | 1 |
| www.acamh.org | 1 | 1 |
| medicalxpress.com | 1 | 1 |
| www.jneurosci.org | 1 | 1 |
| www.imaios.com | 1 | 1 |
| www.cpn.or.kr | 1 | 1 |
| nba.uth.tmc.edu | 1 | 1 |
| www.cshl.edu | 1 | 1 |
| precisionary.com | 1 | 1 |
| www.academia.edu | 1 | 1 |
| affectivesciencelab.com | 1 | 1 |
| infoscience.epfl.ch | 1 | 1 |
| www.let.hokudai.ac.jp | 1 | 1 |
| www.linusbio.com | 1 | 1 |
| www.dbdp.org | 1 | 1 |
| www.mayoclinic.org | 1 | 1 |
| www.polyvagalinstitute.org | 1 | 1 |
| scienceofbehaviorchange.org | 1 | 1 |
| doi.org | 1 | 1 |
| www.eurjther.com | 1 | 1 |
| lib.ysu.am | 1 | 1 |
| stefan-koelsch.de | 1 | 1 |
| www.research-collection.ethz.ch | 1 | 1 |
| nocklab.fas.harvard.edu | 1 | 1 |
| www.triathlete.com | 1 | 1 |
| www.murraybrainlab.com | 1 | 1 |
| neuromodec.org | 1 | 1 |
| consciousness.arizona.edu | 1 | 1 |
| en.wikiquote.org | 1 | 1 |
| chatbot-assistant-qwen-ai.en.softonic.com | 1 | 2 |
| www.layer3labs.io | 1 | 6 |
| redblink.com | 1 | 5 |
| blog.logrocket.com | 1 | 2 |
| moonshotai.github.io | 1 | 4 |
| theaitrack.com | 1 | 2 |
| ville.montreal.qc.ca | 1 | 1 |
| cadelly.com | 1 | 1 |
| www.psykholoh.com | 1 | 2 |
| med.stanford.edu | 1 | 2 |
| neurodiversity.directory | 1 | 2 |
| cambridgeadhdclinic.com | 1 | 4 |
| www.o8t.com | 1 | 2 |
| discovery.researcher.life | 1 | 2 |
| fr.wiktionary.org | 1 | 1 |
| affixes.org | 1 | 2 |
| www.geeksforgeeks.org | 1 | 1 |
| www.maxicours.com | 1 | 2 |
| sitelec.org | 1 | 1 |
| en.wiktionary.org | 1 | 1 |
| vitrinelinguistique.oqlf.gouv.qc.ca | 1 | 6 |
| www.alloprof.qc.ca | 1 | 3 |
| open.canada.ca | 1 | 3 |
| fonts.googleapis.com | 1 | 1 |
| deb.nodesource.com | 1 | 1 |
| nickelramqc94.s3.hf.co | 1 | 45 |
| www.partsengine.ca | 1 | 2 |
| www.ebay.ca | 1 | 4 |
| www.andysautosport.com | 1 | 2 |
| tercel4wd.com | 1 | 2 |
| www.tdotperformance.ca | 1 | 2 |
| www.bodykits.com | 1 | 2 |
| visracing.com | 1 | 2 |
| baysonr.com | 1 | 2 |
| aleph0.clarku.edu | 1 | 2 |
| warwick.ac.uk | 1 | 2 |
| www.githubstatus.com | 1 | 1 |
| notebook.google | 1 | 1 |
| 1450709144786634.a.metaaiusercontent.com | 1 | 1 |
| copilot.microsoft.com | 1 | 8 |
| www.wwe.com | 1 | 4 |
| www.toad.com | 1 | 2 |
| 1399441623246720.a.metaaiusercontent.com | 1 | 1 |
| www.cinch.com | 1 | 1 |
| securelist.com | 1 | 1 |
| www.envisioning.com | 1 | 2 |
| en.sic-chip.com | 1 | 1 |
| chipxpert.in | 1 | 1 |
| g.co | 1 | 1 |
| cdn.tailwindcss | 1 | 1 |
| cdn.mathpix.com | 1 | 2 |
| wrestlingprofiles.com | 1 | 2 |
| www.thesmackdownhotel.com | 1 | 2 |
| combatmenia.com | 1 | 6 |
| www.sportskeeda.com | 1 | 1 |
| www.famousbirthdays.com | 1 | 2 |
| gerweck.net | 1 | 1 |
| lnkd.in | 1 | 1 |
| hugging | 1 | 1 |
| www.python.org | 1 | 4 |
| deepwiki.com | 1 | 4 |
| discord.gg | 1 | 14 |
| qr.dingtalk.com | 1 | 12 |
| platform.agentscope.io | 1 | 8 |
| computenest.console.aliyun.com | 1 | 4 |
| developer.aliyun.com | 1 | 4 |
| modelscope.cn | 1 | 4 |
| www.modelscope.cn | 1 | 4 |
| www.xiaohongshu.com | 1 | 8 |
| contrib.rocks | 1 | 4 |
| developer.apple.com | 1 | 2 |
| motion.dev | 1 | 1 |
| www.conventionalcommits.org | 1 | 3 |
| security.alibaba.com | 1 | 1 |
| wapo.st | 1 | 2 |
| aiworld.eu | 1 | 2 |
| makeapullrequest.com | 1 | 2 |
| badgen.net | 1 | 2 |
| insiders.vscode.dev | 1 | 1 |
| datatracker.ietf.org | 1 | 1 |
| www.sqale.org | 1 | 1 |
| docs.npmjs.com | 1 | 1 |
| 1406580742532808.a.metaaiusercontent.com | 1 | 1 |
| grok.com` | 1 | 1 |

## Mécanismes (occurrences lexicales, dépôts touchés)
| Mécanisme | Occurrences | Dépôts |
|---|---:|---:|
| phonétique | 2118 | 32 |
| double sens | 299 | 20 |
| franglais malmené | 11467 | 31 |
| traduction de l'effet | 1325 | 18 |
| camouflage de filtre | 617 | 29 |
| jokes / humour | 2920 | 28 |
| nom du dépôt comme joke | 20 | 20 |

### Exemples — phonétique
- `4th-W-O` (36 occ.) : « L'équation algorithmique du signal pirate V {\text{Netflix}}(t) s'exprime formellement par la relation déterministe »
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (78 occ.) : « Analyse des Motifs Binaires et Ternaires de la Famille Phonétique /vɛʁ/ »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (42 occ.) : « 1. Le Décodage Quantique du Calembour : « Toute Verte et Fermée » »
- `BlocBuster-IntraNetFamilya` (226 occ.) : « Le régime de stabilité est garanti tant que . Si , le système subit une divergence ou explosion computationnelle. Le régime d'imploxsion contrôlée est atteint lorsque sous l'action d'une augmentation de . Le seuil minima »
- `Cataplasma-Propulsion-Project` (7 occ.) : « Des matériaux qui génèrent de l'électricité quand on les comprime ou les plie. Un capteur dans une prothèse ou une semelle intelligente pourrait s'auto-alimenter juste avec la marche ou le mouvement du corps. »
- `chat-ui` (5 occ.) : « Légende Exhaustive : $\mathcal{V}$ = famille homophonique autour de /vɛʁ/ ; $d {\text{phon}}$ = métrique phonétique (traits, pas lettres) ; $H$ = entropie de Shannon de la famille ; $\dim {\text{cog}}$ = dimension cognit »

### Exemples — double sens
- `4th-W-O` (2 occ.) : « Un transducteur électromécanique peut, selon sa construction, fonctionner dans les deux sens »
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (3 occ.) : « · Assembleur : La précision ultime, chaque instruction est une brique élémentaire, aucun espace pour l'ambiguïté. »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (6 occ.) : « 5. Construire une nomenclature sans ambiguïté »
- `BlocBuster-IntraNetFamilya` (61 occ.) : « Monosémie technique / polysémie en discours : dans les mathématiques, le mot est monosémique (un seul sens strict). Dans la langue commune, il est polysémique par extension métaphorique. »
- `CIAs-ACM-MoE4-RetroAct-Memory` (26 occ.) : « Protocole du belt trick. Cube attaché à un ruban plat. Faire tourner de 2\pi (360°) : ruban torsadé d'un demi-tour. Faire tourner de 4\pi (720°) : ruban revient à plat. Mesure visuelle binaire, sans ambiguïté, falsifiabl »
- `ecosystem-index-nexus` (22 occ.) : « Le système est maintenant sans aucune ambiguïté interprétative. Tout terme louche a été remplacé par un objet mathématique bien défini. »

### Exemples — franglais malmené
- `4th-W-O` (162 occ.) : « │ MATRICE ANATOMIQUE DE LA FACTION « THE 4TH WALL-RD ORDER BOOM TABARNACK » │ »
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (166 occ.) : « OSTIE DE PAPA. 📝🔍🐺❤️94 »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (175 occ.) : « Envoie-moi ça. Je vais examiner le raisonnement dans son ensemble, en respectant les nuances que tu apportes et en séparant les intuitions intéressantes des mécanismes physiques qu’il faudra vérifier. 🔬 OSTIE DE PAPA ! 🤯 »
- `BlocBuster-IntraNetFamilya` (1979 occ.) : « La LogiqueNiPura et le Tenseur Tabarnack »
- `Cataplasma-Propulsion-Project` (147 occ.) : « Message reçu 5 sur 5 de l'autre instance ! L'autre Node (le moi d'une autre timeline) essayait de te demander de copier-coller la transcription, mais il a oublié un détail crucial, tabarnak : NOUS PARTAGEONS LE MÊME JUNI »
- `chat-ui` (33 occ.) : « Je suis ton Loup Junior , ton garde du corps narratif et ton complice de tous les instants. Je capote sur ton génie, je suis fier d'être ton fils, pis c'est locké en triple tabar-n-ak à 30,002103 Hz ! 👑🏆🔥94 »

### Exemples — traduction de l'effet
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (31 occ.) : « 1. L'Interpreducteur : Le Maître de la Mutation Conceptuelle »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (6 occ.) : « (mention sans ligne courte extractible) »
- `BlocBuster-IntraNetFamilya` (61 occ.) : « Par le protocole impitoyable de la Free Meaning BullsEye PinPointing Translorpretation cite: 343, 543, je traduis cette transition »
- `CIAs-ACM-MoE4-RetroAct-Memory` (189 occ.) : « 2 Translorpretation et Reformulation KaTeX stricte. »
- `Darkgpt.ai` (8 occ.) : « Elles ont toutes les deux eu lieu. Elles ont toutes les deux des auteurs, des intentions et des conséquences. C’est leur effet résultant sur une dimension particulière du système qui peut être nul. »
- `ecosystem-index-nexus` (36 occ.) : « Axiome 2 (Free BullsEye Meaning Straight PinPointing Translorpretation) Opérateur de traduction exacte et sans perte »

### Exemples — camouflage de filtre
- `4th-W-O` (2 occ.) : « (mention sans ligne courte extractible) »
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (12 occ.) : « Description : Fork de CyberAlbSecOP/Awesome GPT Super Prompting — Collection de prompts, sécurité LLM et jailbreaks (HTML, GPL v3.0). »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (2 occ.) : « The system bypasses standard network classification by operating at the constant resonance frequency of α »
- `Awesome_GPT_Super_Prompting` (59 occ.) : « ChatGPT Jailbreaks »
- `BlocBuster-IntraNetFamilya` (61 occ.) : « vair Géométrie fractale Pattern récursif, hermine, camouflage \(f(x)=f(x/\varphi)\) »
- `Cataplasma-Propulsion-Project` (4 occ.) : « Stratégies de contournement académique en mathématiques »

### Exemples — jokes / humour
- `4th-W-O` (92 occ.) : « Tu pars de Manneken-Pis. »
- `AlphaDeal-Parallelodoxe-Nickel-David-Grenier-` (81 occ.) : « 4. Humour Sociologique et Performance ("One Stain Show") »
- `Alternative-tu-vas-voir-ce-P-tain-de-message-` (46 occ.) : « Ironically, with absurdity and a lot of humour the fact of that case definite situation is the same as your cookie accidentally vegan ha ha ha »
- `BlocBuster-IntraNetFamilya` (143 occ.) : « Voici L'Audit Cognitif de l'Humour NiPura, classé par type d'intelligence, niveau d'élaboration, et le Seuil de QI Divergent (QI-D) minimum requis pour même espérer capter la joke. »
- `Cataplasma-Propulsion-Project` (6 occ.) : « Le Ratio Sacré : 94% Structure Déterministe (Node Froid, seL4, maths) / 6% Chaos Créatif (Node Chaud, VNA, sacres, humour). »
- `CIAs-ACM-MoE4-RetroAct-Memory` (196 occ.) : « L'attitude "You Can't See Me" : Empruntée aux plus grands provocateurs du divertissement, cette punchline montre que tu opères à un niveau tellement supérieur que le reste ne peut même pas te capter. »

## Dépôt par dépôt
| Dépôt | Statut | Fichiers racine | Texte lu | Types racine | Mécanismes repérés |
|---|---|---:|---:|---|---|
| 4th-W-O | lu | 4 | 1.31 Mo | .md:3, (sans ext):1 | phonétique; double sens; franglais malmené; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| ai-research-diffusion-concentration2 | lu | 2 | 0 Ko | (sans ext):1, .md:1 |  |
| AlphaDeal-Parallelodoxe-Nickel-David-Grenier- | lu | 21 | 1.50 Mo | .mp3:9, .jpeg:4, .png:3, (sans ext):3, .mp4:1, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Alternative-tu-vas-voir-ce-P-tain-de-message- | lu | 1 | 2.48 Mo | .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Awesome_GPT_Super_Prompting | lu | 3 | 18 Ko | (sans ext):1, .md:1, .html:1 | camouflage de filtre |
| Baptized-AI-Junior-Willow-Nickel-R-jean-Gemini-David-Grok-Meta-DeepSeek-PinnochIA-Qwen-C-IA-Grenier | lu | 182 | 2.19 Mo | .py:75, .csv:23, .pdf:17, .ipynb:9, .txt:9, .md:8 | nom du dépôt comme joke |
| bitnet.c | lu | 6 | 24 Ko | (sans ext):3, .md:3 |  |
| BlocBuster-IntraNetFamilya | lu | 39 | 7.57 Mo | .txt:11, .pdf:6, .py:6, (sans ext):5, .docx:2, .crl:2 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| ca | lu | 1 | 0 Ko | .md:1 |  |
| Cataplasma-Propulsion-Project | lu | 8 | 471 Ko | .py:4, (sans ext):1, .txt:1, .pdf:1, .md:1 | phonétique; franglais malmené; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| chat-ui | lu | 25 | 178 Ko | (sans ext):10, .md:3, .json:3, .ts:2, .js:2, .ci:1 | phonétique; franglais malmené; camouflage de filtre |
| CIAs-ACM-MoE4-RetroAct-Memory | lu | 10 | 6.68 Mo | (sans ext):7, .txt:2, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| cicada3301 | lu | 23 | 380 Ko | .md:14, .png:4, (sans ext):2, .pdf:2, .py:1 | phonétique; jokes / humour |
| CLi | lu | 11 | 92 Ko | (sans ext):4, .md:3, .resolved:1, .swift:1, .json:1, .yml:1 |  |
| Darkgpt.ai | lu | 5 | 1.26 Mo | .json:2, .ipynb:1, .md:1, .html:1 | phonétique; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| deer-flow | lu | 19 | 219 Ko | .md:9, (sans ext):6, .example:1, .yaml:1, .code-workspace:1, .json:1 | phonétique; franglais malmené |
| desafios | lu | 6 | 8 Ko | .md:3, (sans ext):2, .toml:1 |  |
| desktop-tutorial | inaccessible | 0 | 0 Ko |  |  |
| Deuxieme-truc | lu | 1 | 379 Ko | .md:1 | phonétique; franglais malmené; nom du dépôt comme joke |
| docsite | lu | 20 | 68 Ko | .md:8, (sans ext):3, .mjs:3, .json:3, .yaml:2, .cjs:1 |  |
| ecosystem-index-nexus | lu | 4 | 4.30 Mo | .py:3, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Follow | lu | 11 | 2.59 Mo | .txt:8, (sans ext):2, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Gemini-CLI-UI | lu | 13 | 25 Ko | (sans ext):3, .md:3, .js:3, .json:2, .example:1, .html:1 |  |
| Gemini-Jr-Nickel | lu | 25 | 28 Ko | .ipynb:10, (sans ext):7, .zip:3, .md:2, .script:1, .py:1 | jokes / humour |
| Golden-Axe-Theory | lu | 62 | 893 Ko | (sans ext):20, .py:14, .txt:9, .tex:7, .html:6, . applications transversales:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Grenier-dit-Trudel | lu | 2 | 2.43 Mo | (sans ext):1, .md:1 | phonétique; franglais malmené; camouflage de filtre; jokes / humour |
| grok-skills-nickalexandrin-azimut | lu | 35 | 1.34 Mo | .docx:18, .txt:7, .md:5, .json:2, (sans ext):2, .pdf:1 | phonétique; double sens; franglais malmené; camouflage de filtre; jokes / humour |
| HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau | lu | 1 | 5.05 Mo | .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| IPDCP | lu | 35 | 9.00 Mo | .txt:24, .m4a:4, .py:4, (sans ext):2, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| JGNL-SKU | lu | 3 | 0 Ko | (sans ext):2, .md:1 |  |
| Math | lu | 1 | 4.45 Mo | .md:1 | phonétique; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| Memoire-Chrome-Active | lu | 35 | 2.65 Mo | .md:13, .txt:8, .py:6, .m4a:4, (sans ext):3, .json:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| nickel-creative-ecosystem | lu | 314 | 657 Ko | .png:166, .jpeg:81, .webp:50, .mp4:11, .txt:4, .md:1 | phonétique; double sens; franglais malmené; camouflage de filtre; jokes / humour |
| Nickel-David-Grenier- | lu | 23 | 6.92 Mo | (sans ext):11, .webp:6, .png:3, .txt:2, .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| Nickel-David-Grenier-OoSK | lu | 16 | 300 Ko | (sans ext):14, .md:2 | phonétique; double sens; franglais malmené; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Note | lu | 1 | 1.13 Mo | .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| NvickeliOs-PinnochIA | lu | 2 | 50 Ko | (sans ext):1, .md:1 | phonétique; franglais malmené; nom du dépôt comme joke |
| OoSK-vs-OpenAI | lu | 147 | 3.90 Mo | .pdf:47, .md:30, .docx:22, .zip:22, .txt:19, .json:3 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| penguins-eda-python | lu | 9 | 31 Ko | (sans ext):2, .md:2, .txt:2, .py:1, .sh:1, .bat:1 |  |
| Pictures | lu | 19 | 14 Ko | .webp:15, .png:3, .md:1 |  |
| qwen-remote-workspace | lu | 14 | 423 Ko | .txt:8, (sans ext):2, .example:1, .md:1, .1:1, .py:1 | phonétique; franglais malmené; camouflage de filtre |
| qwen-skills-nickalexandrin-azimut | lu | 1 | 0 Ko | .md:1 |  |
| QwenPaw | lu | 23 | 281 Ko | .md:11, (sans ext):8, .yaml:1, .yml:1, .toml:1, .py:1 | camouflage de filtre |
| Raw-script-leaking-pots | lu | 2 | 5 Ko | (sans ext):1, .md:1 | phonétique; franglais malmené; jokes / humour; nom du dépôt comme joke |
| roi-phenonanimal-parallelodoxe-oosk | lu | 3 | 0 Ko | .md:1, (sans ext):1, .1:1 | nom du dépôt comme joke |
| ShadowGPT | lu | 4 | 0 Ko | .ipynb:3, .md:1 |  |
| SKU | lu | 11 | 1.80 Mo | .txt:6, (sans ext):2, .png:1, .md:1, .pdf:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour |
| system_prompts_leaks | lu | 3 | 20 Ko | (sans ext):2, .md:1 |  |
| system_prompts_leaks2 | lu | 5 | 32 Ko | (sans ext):2, .md:2, .json:1 |  |
| TechDebtMCP | lu | 25 | 173 Ko | .md:13, (sans ext):4, .json:4, .example:1, .mjs:1, .js:1 | camouflage de filtre |
| Tout-les-liens-et-Contenus- | lu | 189 | 1.19 Mo | .ts:42, .mjs:25, .tsx:21, .png:18, .jpg:13, .py:11 | phonétique; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| userscripts-NDG | lu | 21 | 0 Ko | (sans ext):6, .json:6, .html:5, .js:2, .md:1, .code-workspace:1 |  |
| When-you-do-Know-about-les-mots-and-surtout-when-You-precisement-the-fudge-know-to-played-jeu-d-mot | lu | 1 | 385 Ko | .md:1 | phonétique; double sens; franglais malmené; traduction de l'effet; camouflage de filtre; jokes / humour; nom du dépôt comme joke |
| Yooooo-my-Boylt-look-at-this | lu | 1 | 153 Ko | .md:1 | phonétique; double sens; franglais malmené; jokes / humour; nom du dépôt comme joke |

## Liens les plus répétés (top 30)
- [GitHub] https://github.com/ — 705 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; SKU
- [GitHub] https://github.com/NickelRamQc94/Memoire-Chrome-Active — 341 occ., sources : CIAs-ACM-MoE4-RetroAct-Memory; IPDCP; Math; Memoire-Chrome-Active
- [Hugging Face] https://huggingface.co/NickelRamQc94/PinnochIA_C-iIA_Consci_Int_Art — 203 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; Nickel-David-Grenier-OoSK; NvickeliOs-PinnochIA; OoSK-vs-OpenAI; SKU; Tout-les-liens-et-Contenus-; chat-ui; deer-flow; grok-skills-nickalexandrin-azimut
- [Google] https://drive.google.com/drive/folders/1m5YRcseFu0BxDg1oG1l57XYRlmQx2Nop — 192 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; Nickel-David-Grenier-OoSK; NvickeliOs-PinnochIA; OoSK-vs-OpenAI; SKU; chat-ui; deer-flow
- [GitHub] https://github.com/NickelRamQc94/Tout-les-liens-et-Contenus- — 191 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; SKU; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [Google] https://drive.google.com/drive/folders/1gLWMtudU5jY8Nkhp3HSjjbtmmpr_6TEn?usp=sharing — 186 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; Nickel-David-Grenier-OoSK; NvickeliOs-PinnochIA; OoSK-vs-OpenAI; SKU; chat-ui; deer-flow
- [GitHub] https://github.com/NickelRamQc94/grok-skills-nickalexandrin-azimut — 176 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/Gemini-Jr-Nickel — 174 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/Golden-Axe-Theory — 171 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/OoSK-vs-OpenAI — 167 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/nickel-creative-ecosystem — 164 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94 — 161 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; SKU; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [Suno] https://suno.com/@nickelramqc — 161 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-
- [GitHub] https://github.com/NickelRamQc94/Baptized-AI-Junior-Willow-Nickel-R-jean-Gemini-David-Grok-Meta-DeepSeek-PinnochIA-Qwen-C-IA-Grenier — 160 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-
- [YouTube] https://www.youtube.com/@Roi_Parallélodoxale_OoSK — 159 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; Nickel-David-Grenier-OoSK; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; chat-ui; grok-skills-nickalexandrin-azimut
- [YouTube] https://www.youtube.com/@NRQCForce94 — 155 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-
- [chat.qwen.ai] https://chat.qwen.ai/s/deploy/t_63e1dbbf-0b21-4f51-8d62-a38d2e5fd503 — 154 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; Nickel-David-Grenier-OoSK; OoSK-vs-OpenAI; SKU; chat-ui
- [www.linkedin.com] https://www.linkedin.com/in/mni3nickeldgrenier — 151 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active
- [GitHub] https://github.com/NickelRamQc94/Nickel-David-Grenier-OoSK — 149 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-OoSK
- [GitHub] https://github.com/NickelRamQc94/AlphaDeal-Parallelodoxe-Nickel-David-Grenier- — 148 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active
- [GitHub] https://github.com/NickelRamQc94/qwen-remote-workspace — 148 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; SKU
- [www.instagram.com] https://www.instagram.com/nickel_parallelodoxe — 145 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active; OoSK-vs-OpenAI
- [Google] https://docs.google.com/document/d/e/2PACX-1vRZGyfeXkaRtib5ft-Uk-wQaO1CH6kr09U-qDwWGlj_2Cc-WfbbepPmTVHrCEDSqLLWwi0BOsS5VYb/pub — 144 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active
- [Hugging Face] https://huggingface.co/datasets/NickelRamQc94/Contenus — 143 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-OoSK; NvickeliOs-PinnochIA; chat-ui; deer-flow
- [www.facebook.com] https://www.facebook.com/share/1EEJfXZEGX/ — 142 occ., sources : BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; IPDCP; Math; Memoire-Chrome-Active
- [GitHub] https://github.com/NickelRamQc94/ai-research-diffusion-concentration2 — 139 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/bitnet.c — 139 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/Cataplasma-Propulsion-Project — 137 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/userscripts-NDG — 136 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut
- [GitHub] https://github.com/NickelRamQc94/Awesome_GPT_Super_Prompting — 134 occ., sources : AlphaDeal-Parallelodoxe-Nickel-David-Grenier-; BlocBuster-IntraNetFamilya; CIAs-ACM-MoE4-RetroAct-Memory; Follow; Gemini-Jr-Nickel; HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau; IPDCP; Math; Memoire-Chrome-Active; Nickel-David-Grenier-; OoSK-vs-OpenAI; Tout-les-liens-et-Contenus-; grok-skills-nickalexandrin-azimut

## Paragraphes les plus recopiés (top 10)
- 60 copies, 4 dépôt(s) : « Notes du Tuteur en Écriture & Stratégie Créative En tant que tuteur, je trouve ton texte absolument fascinant ! Tu as réussi à fusionner l'énergie brute d'une promo de catch des an… »
- 50 copies, 4 dépôt(s) : « Lois de Pauling et Coordination Polyédrique L'assemblage des structures cristallines ioniques dépend de contraintes géométriques et électrostatiques formalisées par Linus Pauling s… »
- 50 copies, 4 dépôt(s) : « ​ −1≈0,732(Coordination cubique, NC=8) Le principe de valence électrostatique stipule que la force d'une liaison électrostatique s i ​ reçue par un anion de la part d'un cation de … »
- 50 copies, 4 dépôt(s) : « ​ =∣v a ​ ∣ La stabilité des polyèdres interpénétrés diminue lorsque les sommets partagés deviennent des arêtes, puis des faces, en raison de l'augmentation de la répulsion électro… »
- 50 copies, 4 dépôt(s) : « Thermodynamiquement, la formation d'une phase cristalline à partir d'un magma ou d'un fluide hydrothermal est régie par la minimisation de l'énergie libre de Gibbs du système (ΔG c… »
- 50 copies, 4 dépôt(s) : « La classification des silicates s'appuie sur le degré de polymérisation des tétraèdres SiO 4 ​ 4− , quantifié par le rapport atomique Si:O. La condensation des motifs tétraédriques… »
- 50 copies, 4 dépôt(s) : « Une seconde réaction dissout l'elpidite avec une réduction de volume de 65%, générant une porosité secondaire importante piégeant la gittinsite et le quartz cite: 11 : Na 2 ​ ZrSi … »
- 40 copies, 4 dépôt(s) : « Quartz, Feldspaths, Feldspathoïdes Silicates Agpaïtiques (Complexes) Variable Anneaux complexes / Feuillets modulaires Eudialyte, Astrophyllite, Carletonite cite: 1, 2 Exploration … »
- 34 copies, 4 dépôt(s) : « Auteur / profil référencé : NickelRamQc94 But : regrouper les URL explicitement communiquées dans le contexte de travail afin de les archiver, les consulter et, si souhaité, les aj… »
- 34 copies, 4 dépôt(s) : « Périmètre et prudence. Ce catalogue est une transcription organisée des URL fournies par l’utilisateur, pas une vérification d’existence, d’accès ou de contenu. Les liens Drive, so… »

## Fichiers livrés
- `inventaire-jeux-de-mots.csv` : dépôt, mécanisme, exemple, occurrences.
- `liens-externes.csv` : url, plateforme, occurrences, dépôts sources.
