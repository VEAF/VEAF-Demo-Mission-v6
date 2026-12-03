-- guided-tour.lua — GÉNÉRÉ par tools/gen_tour.py depuis tour/steps.yaml : ne pas modifier à la main.
-- Menus F10 « Visite guidée » (fr) et « Guided tour » (en), au premier niveau : un sous-menu par chapitre, une commande
-- par étape. Une commande affiche le texte de l'étape au seul groupe qui la demande, avec la position
-- recalculée au moment du clic, et pose un repère F10 sur le lieu de l'étape.

demoTour = demoTour or {}
demoTour.chapters = {
  { key = "start", fr = [=[1. Prise en main]=], en = [=[1. Getting started]=] },
  { key = "ground", fr = [=[2. Zones de combat]=], en = [=[2. Combat zones]=] },
  { key = "air", fr = [=[3. Menace aérienne]=], en = [=[3. Air threats]=] },
  { key = "support", fr = [=[4. Soutien et logistique]=], en = [=[4. Support and logistics]=] },
}
demoTour.steps = {
  { n = 1, id = "welcome", chapter = "start", anchorKind = "none", anchorName = [=[]=],
    title = { fr = [=[Bienvenue]=], en = [=[Welcome]=] },
    text = { fr = [=[BIENVENUE

Cette mission montre chaque fonctionnalité des outils VEAF, une par étape. Chaque étape donne le lieu, ce qu'il faut faire et ce qu'on doit voir. Un repère est posé sur votre carte F10 quand vous ouvrez une étape.

À faire :
- Les menus VEAF sont dans F10 > Autre > VEAF ; ce menu a plusieurs pages (« Page suivante » en bas). La visite guidée et le menu « Démo : commandes » sont à part, directement dans F10 > Autre.
- Beaucoup de commandes se tapent dans un marqueur de la carte F10 : bouton « Ajouter un repère » de la barre du haut, clic sur la carte, tapez le texte, puis cliquez ailleurs pour valider.
- Slots : à Kutaisi, des slots classiques moteur chaud (A-10C II, F-16C, F/A-18C, UH-1H, Mi-8, AH-64D, CH-47F), et des slots dynamiques sur les quatre bases bleues en multijoueur ; sur les porte-avions, F/A-18C et F-14B.

Ce qu'on doit voir : Le menu VEAF, ses sous-menus, et dans chaque avion les préréglages radio et les points de navigation injectés par le build.]=],
             en = [=[WELCOME

This mission shows every feature of the VEAF tools, one per step. Each step gives the place, what to do and what you should see. A mark is placed on your F10 map when you open a step.

What to do :
- VEAF menus are under F10 > Other > VEAF; that menu has several pages ("Next page" at the bottom). The guided tour and the "Demo: commands" menu are separate, directly under F10 > Other.
- Many commands are typed into an F10 map marker: "Add mark" button in the top bar, click on the map, type the text, then click elsewhere to validate.
- Slots: classic hot-start slots at Kutaisi (A-10C II, F-16C, F/A-18C, UH-1H, Mi-8, AH-64D, CH-47F), dynamic slots on the four blue bases in multiplayer; F/A-18C and F-14B on the carriers.

What you should see : The VEAF menu and its submenus, and in every aircraft the radio presets and waypoints injected by the build.]=] } },
  { n = 2, id = "kneeboard", chapter = "start", anchorKind = "none", anchorName = [=[]=],
    title = { fr = [=[La planchette : presets radio et mire]=], en = [=[The kneeboard: radio presets and test pattern]=] },
    text = { fr = [=[LA PLANCHETTE : PRESETS RADIO ET MIRE

Le build ajoute à chaque avion une page de planchette avec ses presets radio : un bloc par radio, titré avec le poste du cockpit, puis le canal, le nom et la fréquence. Une page de mire, commune à tous, sert à remettre la fenêtre de la planchette aux bonnes proportions : DCS étire chaque page à la taille de la fenêtre.

À faire :
- Prenez un slot A-10C II à Kutaisi et ouvrez la planchette : RShift+K (touche par défaut de DCS).
- Tournez les pages avec ] (suivante) et [ (précédente) jusqu'à la page « Réglage de la planchette ».
- Si ses cercles ne sont pas ronds, redimensionnez la fenêtre de la planchette jusqu'à ce qu'ils le soient, puis revenez à la page « A-10C II ».

Ce qu'on doit voir : La page « A-10C II » montre trois blocs, « 1. UHF/VHF · ARC-210 », « 2. UHF AM · ARC-164 » et « 3. VHF FM · ARC-186 », lisibles sans déformation ; les cercles de la mire sont ronds.]=],
             en = [=[THE KNEEBOARD: RADIO PRESETS AND TEST PATTERN

The build adds to every aircraft a kneeboard page with its radio presets: one block per radio, titled with the cockpit set, then the channel, the name and the frequency. A test pattern page, shared by all, puts the kneeboard window back to the right shape: DCS stretches every page to the size of the window.

What to do :
- Take an A-10C II slot at Kutaisi and open the kneeboard: RShift+K (DCS default key).
- Flip pages with ] (next) and [ (previous) until the "Kneeboard setup" page.
- If its circles are not round, resize the kneeboard window until they are, then go back to the "A-10C II" page.

What you should see : The "A-10C II" page shows three blocks, "1. UHF/VHF · ARC-210", "2. UHF AM · ARC-164" and "3. VHF FM · ARC-186", readable without distortion; the test pattern's circles are round.]=] } },
  { n = 3, id = "kneeboard-briefing", chapter = "start", anchorKind = "none", anchorName = [=[]=],
    title = { fr = [=[Le briefing dans la planchette]=], en = [=[The briefing on the kneeboard]=] },
    text = { fr = [=[LE BRIEFING DANS LA PLANCHETTE

Le briefing de la mission (action build_mission_briefing des outils VEAF) ajoute aussi ses pages à la planchette de chaque avion, dessinées au format portrait de la page : la carte de situation, un zoom par objectif, une carte de vol et les coordonnées des cibles.

À faire :
- Prenez un slot A-10C II à Kutaisi et ouvrez la planchette : RShift+K (touche par défaut de DCS).
- Tournez les pages avec ] (suivante) après la page « Réglage de la planchette ».
- Recommencez dans un autre type d'avion, par exemple un F-16C à Kutaisi.

Ce qu'on doit voir : Après la mire : la carte de situation (01-briefing-overview.jpg), un zoom par objectif (02-briefing-objective-…), la « Carte de vol » (chaque point, le cap et la distance de sa branche, le relief le plus haut dessus, les radios), puis les « Coordonnées cibles » (nom, coordonnées, altitude). Les numéros de canal de la carte de vol sont des slots DCS : sur l'AJS-37, ce ne sont pas les numéros de groupe du cockpit (limitation connue briefing-channels-are-dcs-slots).]=],
             en = [=[THE BRIEFING ON THE KNEEBOARD

The mission briefing (the VEAF tools' build_mission_briefing action) also adds its pages to every aircraft's kneeboard, drawn for the page's portrait shape: the situation map, one zoom per objective, a flight card and the target coordinates.

What to do :
- Take an A-10C II slot at Kutaisi and open the kneeboard: RShift+K (DCS default key).
- Flip pages with ] (next) after the "Kneeboard setup" page.
- Do it again in another aircraft type, for example an F-16C at Kutaisi.

What you should see : After the test pattern: the situation map (01-briefing-overview.jpg), one zoom per objective (02-briefing-objective-…), the "Flight card" (each waypoint, the heading and distance of its leg, the highest ground on it, the radios), then the "Target coordinates" (name, coordinates, elevation). The channel numbers on the flight card are DCS slots: on the AJS-37 they are not the cockpit's Group numbers (known limitation briefing-channels-are-dcs-slots).]=] } },
  { n = 4, id = "sandbox", chapter = "start", anchorKind = "zone", anchorName = [=[Bac a sable]=],
    title = { fr = [=[Bac à sable : les commandes de marqueur]=], en = [=[Sandbox: marker commands]=] },
    text = { fr = [=[BAC À SABLE : LES COMMANDES DE MARQUEUR

Le bac à sable, au sud de Kutaisi (point nommé ALPHA), sert à essayer les commandes qu'on tape dans un marqueur F10 : faire apparaître des unités, un convoi, de la fumée, un FARP, et tout effacer.

À faire :
- -sa8 : une batterie SA-8 (alias livré ; tous les alias sont listés dans la page « Alias » de la documentation).
- -armor : un groupe blindé tiré au sort ; -armor, size 4, defense 0 pour le régler.
- _spawn unit, name T-80UD, hdg 270 : un char isolé, cap 270.
- -convoy, dest ALPHA : un convoi qui rejoint le point nommé ALPHA par la route (posez le marqueur à quelques km).
- -point BRAVO : crée votre propre point nommé (alias de _name point BRAVO), réutilisable dans -convoy, dest BRAVO.
- -smoke : une fumée blanche (-smoke, color red pour du rouge) ; -farp : un FARP complet avec son décor.
- -boum : une explosion de 500 kg ; -menage : détruit tout dans un rayon de 2 km (deux raccourcis propres à cette mission).
- F10 › VEAF › APPARITION › Page suivante › Mes spawns › [votre nom] : retire ce que VOS marqueurs ont fait apparaître, tout d'un coup (« Tout retirer ») ou marqueur par marqueur (-sa8 14:32).

Ce qu'on doit voir : Chaque commande répond par un message et fait apparaître ce qu'elle annonce à l'emplacement du marqueur ; le marqueur disparaît une fois la commande exécutée.]=],
             en = [=[SANDBOX: MARKER COMMANDS

The sandbox, south of Kutaisi (named point ALPHA), is where you try the commands typed into an F10 marker: spawn units, a convoy, smoke, a FARP, and wipe it all.

What to do :
- -sa8: an SA-8 battery (shipped alias; every alias is listed on the 'Aliases' page of the documentation).
- -armor: a random armour group; -armor, size 4, defense 0 to tune it.
- _spawn unit, name T-80UD, hdg 270: a single tank, heading 270.
- -convoy, dest ALPHA: a convoy that drives by road to the named point ALPHA (place the marker a few km away).
- -point BRAVO: creates your own named point (alias of _name point BRAVO), usable in -convoy, dest BRAVO.
- -smoke: white smoke (-smoke, color red for red); -farp: a complete FARP with its props.
- -boum: a 500 kg explosion; -menage: destroys everything within 2 km (two shortcuts defined by this mission).
- F10 › VEAF › SPAWN › Next page › My spawns › [your name]: removes what YOUR markers spawned, all at once ("Remove all") or one marker at a time (-sa8 14:32).

What you should see : Each command answers with a message and spawns what it announces at the marker; the marker disappears once the command has run.]=] } },
  { n = 5, id = "generated", chapter = "start", anchorKind = "zone", anchorName = [=[Bac a sable]=],
    title = { fr = [=[Missions générées : CAS et transport]=], en = [=[Generated missions: CAS and transport]=] },
    text = { fr = [=[MISSIONS GÉNÉRÉES : CAS ET TRANSPORT

Deux commandes fabriquent une mission complète là où vous posez le marqueur : un appui aérien rapproché (CAS) ou un transport héliporté.

À faire :
- _cas (ou _cas, size 3, defense 2) dans un marqueur du bac à sable : un groupe ennemi apparaît dans la zone, à trouver et détruire.
- Menu F10 > Autre > VEAF > MISSION CAS : informations sur la cible, fumée, éclairage, passer l'objectif.
- _transport, from ALPHA dans un marqueur posé près du FARP Khoni (à plus de 15 km d'ALPHA) : des caisses à prendre à ALPHA et à livrer au marqueur.
- Menu F10 > Autre > VEAF > MISSION DE TRANSPORT : position de la zone de livraison, fumée.

Ce qu'on doit voir : Un menu propre à la mission générée, et un message quand l'objectif est atteint.]=],
             en = [=[GENERATED MISSIONS: CAS AND TRANSPORT

Two commands build a complete mission where you place the marker: a close air support (CAS) task or a helicopter transport task.

What to do :
- _cas (or _cas, size 3, defense 2) in a sandbox marker: an enemy group appears in the area, to find and destroy.
- F10 > Other > VEAF > CAS MISSION: target information, smoke, illumination, skip the target.
- _transport, from ALPHA in a marker near FARP Khoni (more than 15 km from ALPHA): cargo to pick up at ALPHA and deliver at the marker.
- F10 > Other > VEAF > TRANSPORT MISSION: drop zone position, smoke.

What you should see : A menu specific to the generated mission, and a message when the objective is met.]=] } },
  { n = 6, id = "training", chapter = "ground", anchorKind = "zone", anchorName = [=[combatZone_Khoni_Easy]=],
    title = { fr = [=[Entraînement de Khoni : trois niveaux]=], en = [=[Khoni training range: three levels]=] },
    text = { fr = [=[ENTRAÎNEMENT DE KHONI : TROIS NIVEAUX

Une zone d'entraînement en trois niveaux posés sur le même cercle. Chaque niveau inclut le précédent : le moyen fait apparaître les cibles du facile en plus des siennes, le difficile celles du moyen.

À faire :
- Menu F10 > Autre > VEAF > ZONES DE COMBAT > Entraînement Khoni > Khoni - facile > Activer la zone.
- Détruisez les camions, puis désactivez et passez au niveau moyen, puis au difficile.
- Infos de la zone, fumée et fusée éclairante dans le même menu. Les infos donnent la position de la zone (coordonnées, bullseye), l'élévation du sol en son centre (ligne ÉLÉVATION, en ft et en m) et la météo.

Ce qu'on doit voir : Facile : huit camions. Moyen : les camions, une compagnie blindée et deux pièces de DCA tirées parmi quatre (jamais les mêmes d'une fois sur l'autre). Difficile : en plus, un bataillon blindé et deux systèmes courte portée tirés au sort.]=],
             en = [=[KHONI TRAINING RANGE: THREE LEVELS

A training range in three levels on the same circle. Each level includes the one below: medium also spawns the easy targets, hard also spawns the medium ones.

What to do :
- F10 > Other > VEAF > COMBAT ZONES > Khoni training > Khoni - easy > Activate zone.
- Destroy the trucks, then deactivate and move on to medium, then hard.
- Zone info, smoke and illumination flare are in the same menu. The info gives the zone position (coordinates, bullseye), the ground elevation at its centre (ELEVATION line, in ft and m) and the weather.

What you should see : Easy: eight trucks. Medium: the trucks, an armour company and two AAA pieces drawn among four (never the same twice). Hard: on top, an armour battalion and two short-range systems drawn at random.]=] } },
  { n = 7, id = "front", chapter = "ground", anchorKind = "zone", anchorName = [=[combatZone_Gali]=],
    title = { fr = [=[Front de Gali, et le drone JTAC]=], en = [=[Gali front, and the JTAC drone]=] },
    text = { fr = [=[FRONT DE GALI, ET LE DRONE JTAC

Une vraie zone de combat sur le front de l'Inguri. Son contenu est décrit par des unités-porteuses qui portent une commande (#command) : la zone fait apparaître à leur place un groupe blindé tiré au sort parmi deux, une batterie d'artillerie, une DCA et des MANPADS. Le drone Reaper 1 orbite au-dessus et désigne les blindés au laser.

À faire :
- Menu F10 > Autre > VEAF > ZONES DE COMBAT > Front de Gali > +Activer la zone.
- Le JTAC : code laser 1511, radio 35.55 FM ; menu F10 > Autre > CTLD > JTAC pour la cible en cours.
- Le drone est relançable depuis F10 > Autre > VEAF > MOYENS > Reaper 1 (MQ-9, JTAC).

Ce qu'on doit voir : Un seul des deux groupes blindés apparaît ; le drone annonce sa cible et la désigne au code 1511.]=],
             en = [=[GALI FRONT, AND THE JTAC DRONE

A real combat zone on the Inguri front. Its content is described by carrier units holding a command (#command): the zone spawns in their place one armour group drawn among two, an artillery battery, air defence and MANPADS. The Reaper 1 drone orbits above and lases the armour.

What to do :
- F10 > Other > VEAF > COMBAT ZONES > Gali front > +Activate zone.
- The JTAC: laser code 1511, radio 35.55 FM; F10 > Other > CTLD > JTAC for the current target.
- The drone can be respawned from F10 > Other > VEAF > ASSETS > Reaper 1 (MQ-9, JTAC).

What you should see : Only one of the two armour groups appears; the drone announces its target and lases it on code 1511.]=] } },
  { n = 8, id = "iads", chapter = "ground", anchorKind = "zone", anchorName = [=[combatZone_Ochamchire_SAM]=],
    title = { fr = [=[Défense aérienne intégrée (Skynet)]=], en = [=[Integrated air defence (Skynet)]=] },
    text = { fr = [=[DÉFENSE AÉRIENNE INTÉGRÉE (SKYNET)

Le réseau de défense aérienne rouge : un radar d'alerte, un SA-11 et un SA-15 permanents près de Gudauta (posés par #veafInterpreter), plus le SA-6 d'Ochamchire, une zone de combat active dès le démarrage qui rejoint le réseau. Les batteries gardent leur radar éteint et ne l'allument que quand le réseau le leur demande. Les unités au sol rouges servent de guetteurs : elles voient les avions et relaient l'alerte.

À faire :
- Approchez Ochamchire par le sud-est, à basse altitude puis en montant : regardez quand votre RWR s'allume.
- L'état de l'IADS rouge (sites, radars allumés) : F10 > Autre > SKYNET IADS COALITION: RED.
- Le réseau rouge dessiné sur la carte (sites allumés ou éteints, quel radar couvre quel site) : F10 > Autre > SKYNET IADS COALITION: RED > Map - Show/hide, puis rouvrez la carte F10. Le dessin est visible des deux camps.
- La vue des guetteurs est propre à chaque camp : F10 > Autre > VEAF > RÉSEAU DE GUETTEURS > Afficher la vue des guetteurs montre les guetteurs de VOTRE camp. Pour voir le réseau rouge, prenez le slot game master rouge de la mission de test (rouvrez la carte F10 après le clic).

Ce qu'on doit voir : Le SA-6 n'émet pas tant que le réseau ne vous a pas détecté, puis s'allume ; le menu SKYNET IADS COALITION: RED montre quel site émet.]=],
             en = [=[INTEGRATED AIR DEFENCE (SKYNET)

The red air defence network: an early-warning radar, a permanent SA-11 and SA-15 near Gudauta (placed by #veafInterpreter), plus the Ochamchire SA-6, a combat zone active from the start that joins the network. Batteries keep their radar off until the network tells them to light up. Red ground units act as spotters: they see aircraft and relay the alert.

What to do :
- Approach Ochamchire from the south-east, low then climbing: watch when your RWR lights up.
- Red IADS status (sites, radars on): F10 > Other > SKYNET IADS COALITION: RED.
- The red network drawn on the map (sites live or dark, which radar covers which site): F10 > Other > SKYNET IADS COALITION: RED > Map - Show/hide, then reopen the F10 map. Both sides see the drawing.
- The spotter view belongs to each side: F10 > Other > VEAF > SPOTTER NETWORK > Show the spotter view shows YOUR side's spotters. To see the red network, take the red game master slot of the test mission (reopen the F10 map after clicking).

What you should see : The SA-6 stays silent until the network has detected you, then lights up; the SKYNET IADS COALITION: RED menu shows which site is emitting.]=] } },
  { n = 9, id = "chained", chapter = "ground", anchorKind = "zone", anchorName = [=[combatZone_Ochamchire_Port]=],
    title = { fr = [=[Mission chaînée : le port d'Ochamchire]=], en = [=[Chained mission: Ochamchire port]=] },
    text = { fr = [=[MISSION CHAÎNÉE : LE PORT D'OCHAMCHIRE

Deux zones enchaînées : la seconde n'existe pas tant que la première n'est pas terminée. D'abord le dépôt du port, puis, une minute après sa destruction, les cargos et leur corvette en rade (lutte antinavire).

À faire :
- Menu F10 > Autre > VEAF > ZONES DE COMBAT > Port d'Ochamchire - 1 : dépôt > +Activer la zone.
- Détruisez les camions et la ZU-23, puis attendez une minute.

Ce qu'on doit voir : La zone 1 se termine, et les navires apparaissent au large sans qu'aucun menu ne les ait activés. Attention : le cercle de la QRA de Soukhoumi couvre Ochamchire.]=],
             en = [=[CHAINED MISSION: OCHAMCHIRE PORT

Two chained zones: the second does not exist until the first is complete. First the port depot, then, one minute after it is destroyed, the cargo ships and their corvette at anchor (anti-ship).

What to do :
- F10 > Other > VEAF > COMBAT ZONES > Ochamchire port - 1: depot > +Activate zone.
- Destroy the trucks and the ZU-23, then wait one minute.

What you should see : Zone 1 completes, and the ships appear offshore without any menu activating them. Beware: the Sukhumi QRA circle covers Ochamchire.]=] } },
  { n = 10, id = "operation", chapter = "ground", anchorKind = "zone", anchorName = [=[Op_Tkvarcheli]=],
    title = { fr = [=[Opération Tkvarcheli : tâches et dépendances]=], en = [=[Operation Tkvarcheli: tasks and dependencies]=] },
    text = { fr = [=[OPÉRATION TKVARCHELI : TÂCHES ET DÉPENDANCES

Une opération regroupe plusieurs zones en tâches : le radar et le dépôt d'abord, puis le poste de commandement, qui n'est donné comme objectif qu'une fois les deux premiers détruits. Toutes les unités apparaissent à l'activation : la dépendance ordonne les objectifs, pas l'apparition.

À faire :
- Menu F10 > Autre > VEAF > ZONES DE COMBAT > Opération Tkvarcheli > +Activer la zone : les trois tâches apparaissent ensemble.
- Le même menu donne la tâche en cours ; détruisez le radar 1L13 et le dépôt (statiques), puis le PC.

Ce qu'on doit voir : Les tâches passent de « en cours » à « terminée » ; quand les trois sont faites, le message « L'opération … est terminée ».]=],
             en = [=[OPERATION TKVARCHELI: TASKS AND DEPENDENCIES

An operation groups several zones as tasks: the radar and the depot first, then the command post, given as an objective only once the first two are destroyed. All units spawn on activation: the dependency orders the objectives, not the spawning.

What to do :
- F10 > Other > VEAF > COMBAT ZONES > Operation Tkvarcheli > +Activate zone: the three tasks appear together.
- The same menu gives the current task; destroy the 1L13 radar and the depot (statics), then the command post.

What you should see : Tasks move from "in progress" to "done"; when all three are done, the message "Operation … is over".]=] } },
  { n = 11, id = "convoy", chapter = "ground", anchorKind = "zone", anchorName = [=[combatZone_Convoy]=],
    title = { fr = [=[Convoi en mouvement]=], en = [=[Moving convoy]=] },
    text = { fr = [=[CONVOI EN MOUVEMENT

Un convoi logistique, cinq camions et sa Shilka, qui fait la navette entre Ochamchire et Gali : une cible qui bouge.

À faire :
- Menu F10 > Autre > VEAF > ZONES DE COMBAT > Convoi d'Ochamchire > +Activer la zone.
- Infos de la zone : la position du convoi au moment de la demande.

Ce qu'on doit voir : Le convoi roule vers Gali, puis revient, en boucle.]=],
             en = [=[MOVING CONVOY

A logistics convoy, five trucks and their Shilka, shuttling between Ochamchire and Gali: a moving target.

What to do :
- F10 > Other > VEAF > COMBAT ZONES > Ochamchire convoy > +Activate zone.
- Zone info: the convoy position when you ask.

What you should see : The convoy drives to Gali, then comes back, in a loop.]=] } },
  { n = 12, id = "convoy-ambush", chapter = "ground", anchorKind = "zone", anchorName = [=[Embuscade]=],
    title = { fr = [=[Convoi sous le feu]=], en = [=[Convoy under fire]=] },
    text = { fr = [=[CONVOI SOUS LE FEU

Un convoi que vous lancez vers une embuscade de trois blindés rouges, à l'est de Kutaisi. Livré à DCS, il y mourrait sans tirer ; piloté par VEAF, il guette, se scinde, appelle l'appui aérien et se replie.

À faire :
- Posez un marqueur dans la zone « Embuscade » avec -convoy, dest EMBUSCADE, side blue : le convoi prend la route vers l'est.
- Suivez-le sur la carte F10 ; l'embuscade attend à 400 m de la route, 2,8 km plus loin.
- Au contact, lisez son compte rendu, ouvert par son indicatif (Mule, Bison…) : « Bison, contact avant, 1 ennemi à 2290 m au 059, on engage le combat » ; un marqueur F10 le montre tant que le contact dure.
- Assez fort, il va au contact, détruit l'embuscade, va rechercher ses camions et reprend la route tout seul.
- Trop faible, il appelle l'appui aérien (*troops in contact*), marque l'ennemi d'un fumigène rouge et lui-même d'un vert, se replie et tient la position : _gc <indicatif>, resume le fait repartir. L'appel et les fumigènes sont pour les pilotes : sans pilote bleu connecté, il se replie sans rien dire.

Ce qu'on doit voir : Avant le premier tir, les camions partent seuls (groupe « unarmed »), les véhicules armés vont au contact ou se replient s'ils sont trop faibles ; l'appel à l'aide ne vient que du repli, et seulement si des pilotes bleus sont connectés.]=],
             en = [=[CONVOY UNDER FIRE

A convoy you send toward an ambush of three red armoured vehicles, east of Kutaisi. Left to DCS, it would die there without firing; driven by VEAF, it watches, splits, calls for air support and falls back.

What to do :
- Drop a marker in the 'Embuscade' zone with -convoy, dest EMBUSCADE, side blue: the convoy takes the road east.
- Follow it on the F10 map; the ambush waits 400 m off the road, 2.8 km further on.
- At contact, read its report, opened by its callsign (Mule, Bison…): 'Bison, contact ahead, 1 enemy at 2290 m bearing 059, engaging'; an F10 marker shows it while the contact lasts.
- Strong enough, it closes in, destroys the ambush, fetches its trucks and drives on by itself.
- Outgunned, it calls for air support (*troops in contact*), marks the enemy with a red smoke and itself with a green one, falls back and holds: _gc <callsign>, resume sends it on its way. The call and the smokes are for the pilots: with no blue pilot connected, it falls back without a word.

What you should see : Before the first shot, the trucks leave on their own (the 'unarmed' group), the armed vehicles close in, or fall back when outgunned; the call for help only comes with a fall back, and only when blue pilots are connected.]=] } },
  { n = 13, id = "qra", chapter = "air", anchorKind = "zone", anchorName = [=[QRA-Soukhoumi]=],
    title = { fr = [=[QRA de Soukhoumi]=], en = [=[Sukhumi QRA]=] },
    text = { fr = [=[QRA DE SOUKHOUMI

Une alerte en vol (QRA) défend Soukhoumi dans un cercle de 40 km, qui couvre Ochamchire. Elle répond à la menace : un intrus fait décoller une paire tirée au sort entre MiG-29S et Su-27 ; trois intrus ou plus, deux paires parmi Su-30, MiG-31 et MiG-29S. Trois joueurs bleus en CAP comptent comme trois intrus (étape suivante, niveau d'opposition). Elle ne réagit pas aux hélicoptères. Les chasseurs décollent de la piste de Soukhoumi, puis montent à leur patrouille.

À faire :
- Entrez dans le cercle (dessiné en tirets sur la carte F10 : une limite de détection, pas un terrain) avec un avion : la QRA décolle 60 s plus tard.
- Menu F10 > Autre > Démo : commandes > Arrêter / Démarrer la QRA de Soukhoumi (menu déclaré en YAML).

Ce qu'on doit voir : Un message annonce le décollage ; les chasseurs roulent sur la piste de Soukhoumi, décollent et viennent vers vous. Une fois la QRA détruite, elle se réarme 5 minutes après que le cercle s'est vidé d'intrus.]=],
             en = [=[SUKHUMI QRA

A quick reaction alert (QRA) defends Sukhumi within a 40 km circle that covers Ochamchire. It answers the threat: one intruder scrambles a pair drawn between MiG-29S and Su-27; three or more, two pairs among Su-30, MiG-31 and MiG-29S. Three blue players on CAP count as three intruders (next step, the opposition level). It ignores helicopters. The fighters take off from Sukhumi's runway, then climb to their patrol.

What to do :
- Enter the circle (dashed on the F10 map: a detection boundary, not ground) in an aircraft: the QRA scrambles 60 s later.
- F10 > Other > Demo: commands > Stop / Start the Sukhumi QRA (a menu declared in YAML).

What you should see : A message announces the scramble; the fighters roll on Sukhumi's runway, take off and come at you. Once destroyed, the QRA rearms 5 minutes after the circle is clear of intruders.]=] } },
  { n = 14, id = "opposition", chapter = "air", anchorKind = "none", anchorName = [=[]=],
    title = { fr = [=[Niveau d'opposition]=], en = [=[Opposition level]=] },
    text = { fr = [=[NIVEAU D'OPPOSITION

La chasse rouge se dimensionne au nombre de joueurs : la mission porte un niveau, le nombre d'avions bleus pour lequel l'opposition est réglée, qui suit ici les joueurs en CAP : ceux qui volent avec un missile air-air à guidage radar (Fox 1 ou Fox 3), lu sur ce qu'ils emportent — pas les hélicos ni l'attaque au sol. La QRA de Soukhoumi prend le palier du plus grand de ce niveau et des intrus dans son cercle ; les CAP à la demande offrent une taille automatique, une patrouille pour deux joueurs.

À faire :
- Menu F10 > Autre > VEAF > OPPOSITION > Niveau actuel : le niveau et son mode.
- Menu F10 > Autre > VEAF > OPPOSITION > Niveau > +4 joueur(s) en CAP : le niveau passe à 4 et ne suit plus les joueurs ; OPPOSITION > Mode > +suit les joueurs en vol armés air-air le refait suivre.
- Menu F10 > Autre > VEAF > OPPOSITION > Niveau > +0 avion : plus aucune chasse rouge ne décolle de Soukhoumi, jusqu'à ce qu'on remonte le niveau.
- Ou par marqueur : _opposition 4, _opposition 0, _opposition air_to_air.
- Menu F10 > Autre > VEAF > MISSIONS > CAP MiG-29S Gudauta FL250 > Good > Taille auto (niveau d'opposition).

Ce qu'on doit voir : Chaque changement de niveau est annoncé à tous. Au niveau 4, un seul intrus dans le cercle de Soukhoumi fait décoller deux paires, et « Taille auto » active la CAP en scale 2. Un pilote qui réarme en missiles air-air compte dès qu'il redécolle ; quand un joueur en CAP atterrit ou se déconnecte, le niveau ne baisse qu'après 5 minutes. À « 0 avion », Niveau actuel annonce « aucune chasse adverse (fixe) » et la QRA reste au sol quoi qu'il entre dans son cercle ; un niveau qui descend tout seul à 0 (personne en CAP) laisse la QRA répondre aux intrus.]=],
             en = [=[OPPOSITION LEVEL

The red fighters scale with the number of players: the mission carries a level, the number of blue aircraft the opposition is sized for, which here follows the players on CAP: those flying with a radar-guided air-to-air missile (Fox 1 or Fox 3), read from what they carry — not the helicopters nor the ground attack. The Sukhumi QRA takes the tier of the bigger of that level and the intruders in its circle; the on-demand CAPs offer an automatic size, one patrol per two players.

What to do :
- F10 > Other > VEAF > OPPOSITION > Current level: the level and its mode.
- F10 > Other > VEAF > OPPOSITION > Level > +4 player(s) on CAP: the level goes to 4 and stops following the players; OPPOSITION > Mode > +follows the players airborne armed for air-to-air makes it follow again.
- F10 > Other > VEAF > OPPOSITION > Level > +0 aircraft: no red fighter takes off from Sukhumi any more, until the level is raised.
- Or by marker: _opposition 4, _opposition 0, _opposition air_to_air.
- F10 > Other > VEAF > MISSIONS > CAP MiG-29S Gudauta FL250 > Good > Auto scale (opposition level).

What you should see : Every change of level is announced to all. At level 4, a single intruder in the Sukhumi circle scrambles two pairs, and "Auto scale" activates the CAP at scale 2. A pilot who rearms with air-to-air missiles counts as soon as he is airborne again; when a player on CAP lands or leaves, the level drops only after 5 minutes. At "0 aircraft", Current level says "no enemy fighters (fixed)" and the QRA stays on the ground whatever enters its circle; a level that falls to 0 by itself (nobody on CAP) lets the QRA answer the intruders.]=] } },
  { n = 15, id = "cap", chapter = "air", anchorKind = "airbase", anchorName = [=[Gudauta]=],
    title = { fr = [=[CAP à la demande et raid sur Senaki]=], en = [=[On-demand CAP and the Senaki raid]=] },
    text = { fr = [=[CAP À LA DEMANDE ET RAID SUR SENAKI

Des patrouilles rouges qu'on fait apparaître depuis le menu, de menaces différentes (MiG-29S Fox 3, Su-27 Fox 1, MiG-31), et une mission scénarisée : deux Su-24M escortés par deux MiG-29S partent bombarder Senaki.

À faire :
- Menu F10 > Autre > VEAF > MISSIONS > CAP MiG-29S Gudauta FL250 > Good > scale 1 > Activer la mission ; même menu pour le niveau Excellent et la taille scale 2.
- Menu F10 > Autre > VEAF > MISSIONS > Raid sur Senaki > Good > scale 1 > Activer la mission, puis interceptez les bombardiers.
- Ou par marqueur : -airstart Raid-Senaki/Good/1, -airstop Raid-Senaki/Good/1 (nom, niveau, taille).

Ce qu'on doit voir : La patrouille apparaît en vol sur son hippodrome et engage ce qui entre à portée ; le raid vole vers Senaki et bombarde la base s'il n'est pas intercepté.]=],
             en = [=[ON-DEMAND CAP AND THE SENAKI RAID

Red patrols you spawn from the menu, each a different threat (MiG-29S Fox 3, Su-27 Fox 1, MiG-31), and a scripted mission: two Su-24M escorted by two MiG-29S head out to bomb Senaki.

What to do :
- F10 > Other > VEAF > MISSIONS > CAP MiG-29S Gudauta FL250 > Good > scale 1 > Activate mission; same menu for the Excellent level and scale 2.
- F10 > Other > VEAF > MISSIONS > Senaki raid > Good > scale 1 > Activate mission, then intercept the bombers.
- Or by marker: -airstart Raid-Senaki/Good/1, -airstop Raid-Senaki/Good/1 (name, level, size).

What you should see : The patrol spawns airborne on its race-track and engages what comes in range; the raid flies to Senaki and bombs the base unless intercepted.]=] } },
  { n = 16, id = "airwaves", chapter = "air", anchorKind = "zone", anchorName = [=[Arene BVR]=],
    title = { fr = [=[Arène BVR (vagues aériennes)]=], en = [=[BVR arena (air waves)]=] },
    text = { fr = [=[ARÈNE BVR (VAGUES AÉRIENNES)

Une arène au large de Poti : dès qu'un avion bleu y entre, des vagues de chasseurs rouges arrivent l'une après l'autre, de plus en plus dures (MiG-29S seul, deux Su-27, deux Su-30).

À faire :
- Entrez dans le cercle de l'arène (dessiné sur la carte F10), entre 1 000 et 40 000 ft.
- Pour recommencer : F10 > Autre > Démo : commandes > Relancer l'arène BVR.

Ce qu'on doit voir : Message de début, puis une vague ; la suivante arrive une minute après la destruction de la précédente. Si vous mourez, l'arène se réinitialise.]=],
             en = [=[BVR ARENA (AIR WAVES)

An arena off Poti: as soon as a blue aircraft enters, waves of red fighters come one after another, harder each time (a single MiG-29S, two Su-27, two Su-30).

What to do :
- Enter the arena circle (drawn on the F10 map), between 1,000 and 40,000 ft.
- To start over: F10 > Other > Demo: commands > Reset the BVR arena.

What you should see : A start message, then a wave; the next comes one minute after the previous is destroyed. If you die, the arena resets.]=] } },
  { n = 17, id = "sanctuary", chapter = "air", anchorKind = "zone", anchorName = [=[Sanctuaire Gudauta]=],
    title = { fr = [=[Sanctuaire rouge de Gudauta]=], en = [=[Gudauta red sanctuary]=] },
    text = { fr = [=[SANCTUAIRE ROUGE DE GUDAUTA

Un sanctuaire protège une zone pour un camp : un pilote adverse qui y entre est averti, puis une défense apparaît, puis il est abattu. Celui-ci protège Gudauta (15 km) côté rouge ; il détruit aussi les missiles tirés sur les unités qui s'y trouvent.

À faire :
- Entrez dans le cercle de Gudauta avec un avion bleu et restez-y.

Ce qu'on doit voir : Avertissement après 10 s, défense déployée à 60 s, avion abattu à 120 s.]=],
             en = [=[GUDAUTA RED SANCTUARY

A sanctuary protects an area for one side: an enemy pilot who enters is warned, then defences spawn, then the aircraft is shot down. This one protects Gudauta (15 km) for red; it also destroys missiles fired at units inside it.

What to do :
- Fly into the Gudauta circle in a blue aircraft and stay.

What you should see : Warning after 10 s, defences deployed at 60 s, aircraft shot down at 120 s.]=] } },
  { n = 18, id = "assets", chapter = "support", anchorKind = "group", anchorName = [=[Texaco 1]=],
    title = { fr = [=[Ravitailleurs, AWACS et escorte]=], en = [=[Tankers, AWACS and escort]=] },
    text = { fr = [=[RAVITAILLEURS, AWACS ET ESCORTE

Deux ravitailleurs (Texaco 1 à perche, Arco 1 à panier) et un AWACS (Overlord 1) escorté par deux F-15C. Le menu MOYENS les relance et donne leurs informations ; une commande de marqueur déplace un ravitailleur.

À faire :
- Texaco 1 : TACAN 52Y, 292.0 AM, FL200 ; Arco 1 : TACAN 51Y, 291.0 AM, FL180 ; Overlord 1 : 286.0 AM.
- Menu F10 > Autre > VEAF > MOYENS > Overlord 1 (E-3A) > Réapparition de Overlord 1 (E-3A) : l'AWACS et son escorte réapparaissent ensemble.
- Marqueur _move tanker, name Texaco 1, alt 22000 posé où vous voulez l'hippodrome.

Ce qu'on doit voir : Les ravitailleurs répondent sur leur fréquence et leur TACAN ; après un _move tanker, Texaco 1 rejoint sa nouvelle orbite.]=],
             en = [=[TANKERS, AWACS AND ESCORT

Two tankers (Texaco 1 boom, Arco 1 drogue) and an AWACS (Overlord 1) escorted by two F-15C. The ASSETS menu respawns them and gives their details; a marker command moves a tanker.

What to do :
- Texaco 1: TACAN 52Y, 292.0 AM, FL200; Arco 1: TACAN 51Y, 291.0 AM, FL180; Overlord 1: 286.0 AM.
- F10 > Other > VEAF > ASSETS > Overlord 1 (E-3A) > Respawn Overlord 1 (E-3A): the AWACS and its escort respawn together.
- Marker _move tanker, name Texaco 1, alt 22000 where you want the race-track.

What you should see : Tankers answer on their frequency and TACAN; after a _move tanker, Texaco 1 flies to its new orbit.]=] } },
  { n = 19, id = "escort", chapter = "support", anchorKind = "none", anchorName = [=[]=],
    title = { fr = [=[Escorte à la demande]=], en = [=[Escort on demand]=] },
    text = { fr = [=[ESCORTE À LA DEMANDE

Un pilote d'avion bleu fait venir une escorte de chasse depuis le menu : un F-15C apparaît près de lui et le couvre. Quand l'escorte ne peut pas venir, le menu dit pourquoi.

À faire :
- En vol dans un avion bleu, Menu F10 > Autre > VEAF > APPARITION > +Escorte-moi (fox3) : un F-15C Fox 3 ; +Escorte-moi (fox2) pour un Fox 2.
- Pour voir un refus, posez près de votre avion un marqueur -escort introuvable : aucun modèle ne porte ce nom.
- Dans un hélicoptère, le même menu refuse : seul un avion peut être escorté.

Ce qu'on doit voir : « Une escorte … part couvrir … », et le F-15C se place à vos côtés ; un refus s'affiche à l'écran avec sa raison, au lieu de rien.]=],
             en = [=[ESCORT ON DEMAND

A blue airplane pilot calls a fighter escort from the menu: an F-15C appears near them and covers them. When the escort cannot come, the menu says why.

What to do :
- Airborne in a blue airplane, F10 > Other > VEAF > SPAWN > +Escort me (fox3): a Fox 3 F-15C; +Escort me (fox2) for a Fox 2.
- To see a refusal, drop a marker -escort introuvable near your aircraft: no template carries that name.
- In a helicopter, the same menu refuses: only an airplane can be escorted.

What you should see : 'An escort … is on its way to cover …', and the F-15C joins you; a refusal shows on screen with its reason, instead of nothing.]=] } },
  { n = 20, id = "helos", chapter = "support", anchorKind = "group", anchorName = [=[FARP Khoni]=],
    title = { fr = [=[Hélicoptères : FARP, CTLD, CSAR]=], en = [=[Helicopters: FARP, CTLD, CSAR]=] },
    text = { fr = [=[HÉLICOPTÈRES : FARP, CTLD, CSAR

Le FARP Khoni réarme et ravitaille les hélicoptères ; son dépôt de munitions est un point de chargement CTLD (troupes et caisses). Un pilote abattu peut être créé à la demande, à aller chercher en hélicoptère (CSAR).

À faire :
- Décollez de Kutaisi en UH-1H, Mi-8 ou CH-47F et posez-vous au FARP Khoni (127.5 AM).
- Menu F10 > Autre > CTLD : charger des troupes, demander une caisse, puis les déposer ailleurs.
- Menu F10 > Autre > Démo : commandes > Créer un pilote abattu près de Khoni, puis Menu F10 > Autre > CSAR > List Active CSAR pour sa balise et sa position ; le CH-47F a ce menu CSAR comme l'UH-1H et le Mi-8.

Ce qu'on doit voir : Le FARP ravitaille et réarme ; CTLD charge les troupes ; le pilote abattu émet une balise et se laisse embarquer.]=],
             en = [=[HELICOPTERS: FARP, CTLD, CSAR

FARP Khoni rearms and refuels helicopters; its ammo dump is a CTLD loading point (troops and crates). A downed pilot can be created on demand, to be rescued by helicopter (CSAR).

What to do :
- Take off from Kutaisi in a UH-1H, Mi-8 or CH-47F and land at FARP Khoni (127.5 AM).
- F10 > Other > CTLD: load troops, request a crate, then drop them elsewhere.
- F10 > Other > Demo: commands > Create a downed pilot near Khoni, then F10 > Other > CSAR > List Active CSAR for its beacon and position; the CH-47F has this CSAR menu, like the UH-1H and the Mi-8.

What you should see : The FARP refuels and rearms; CTLD loads the troops; the downed pilot transmits a beacon and boards.]=] } },
  { n = 21, id = "airfields", chapter = "support", anchorKind = "airbase", anchorName = [=[Kutaisi]=],
    title = { fr = [=[Aérodromes : caisses et troupes CTLD]=], en = [=[Airfields: CTLD crates and troops]=] },
    text = { fr = [=[AÉRODROMES : CAISSES ET TROUPES CTLD

Chaque aérodrome tenu est, pour son camp, une zone logistique CTLD (caisses) et une zone d'embarquement de troupes, dans un cercle vert de 250 m dessiné sur la carte F10. Le cercle suit le propriétaire du terrain : il s'éteint quand le terrain est pris et revient pour le nouveau camp après deux minutes d'occupation au sol.

À faire :
- Carte F10 : le cercle vert autour de Kutaisi (et de Senaki, Kobuleti, Batumi).
- En UH-1H ou Mi-8 à Kutaisi, posez-vous dans le cercle : Menu F10 > Autre > CTLD, embarquez des troupes, puis demandez une caisse.
- Débarquez les troupes hors du cercle pour les déployer ; débarquées dans le cercle, elles rentrent à la base.

Ce qu'on doit voir : Les troupes embarquent et la caisse apparaît près de l'hélicoptère, sans FARP ni dépôt : l'aérodrome suffit.]=],
             en = [=[AIRFIELDS: CTLD CRATES AND TROOPS

Every airfield held is, for its side, a CTLD logistic zone (crates) and a troop pickup zone, inside a 250 m green circle drawn on the F10 map. The circle follows the field's owner: it goes dark when the field is taken and comes back for the new side after two minutes of occupation on the ground.

What to do :
- F10 map: the green circle around Kutaisi (and Senaki, Kobuleti, Batumi).
- In a UH-1H or Mi-8 at Kutaisi, land inside the circle: F10 > Other > CTLD, board troops, then request a crate.
- Unload the troops outside the circle to deploy them; unloaded inside it, they go back to base.

What you should see : The troops board and the crate appears near the helicopter, with no FARP or depot: the airfield is enough.]=] } },
  { n = 22, id = "fatcow", chapter = "support", anchorKind = "airbase", anchorName = [=[Kutaisi]=],
    title = { fr = [=[Fat Cow : la FARP du CH-47F]=], en = [=[Fat Cow: the CH-47F's FARP]=] },
    text = { fr = [=[FAT COW : LA FARP DU CH-47F

Un CH-47F charge des réservoirs de carburant et des munitions dans une zone logistique CTLD, se pose où il veut et ouvre une FARP : les hélicoptères s'y ravitaillent et s'y réarment. Le stock de la FARP est ce que le CH-47F transporte, ni plus ni moins ; il baisse à chaque plein. Seul, un pilote d'AH-64D ou de Ka-50 peut aussi faire venir une Fat Cow pilotée par l'IA.

À faire :
- Prenez le slot CH-47F de Kutaisi et posez-vous dans le cercle vert de l'aérodrome (zone logistique CTLD, 1,6 km au nord-nord-est de la place du CH-47F).
- Menu F10 > Autre > CTLD > Fat Cow > Charger > 40 Hellfire (25 laser, 15 radar), 2400 obus : deux réservoirs et les caisses de munitions passent en soute.
- Posez-vous loin de toute base, là où la FARP doit servir, puis Menu F10 > Autre > CTLD > Fat Cow > Déployer la FARP Fat Cow.
- En AH-64D (slot de Kutaisi), posez-vous à côté du CH-47F et demandez le plein et le réarmement à l'équipe au sol (menu radio, F8).
- Seul en AH-64D : Menu F10 > Autre > CTLD > Fat Cow > Demander une Fat Cow > un chargement ; le CH-47F IA rejoint la patrouille, et Atterris ici le fait se poser à côté de vous.

Ce qu'on doit voir : Le message « FARP Fat Cow ouverte » donne le stock ; des caisses et quelques soldats apparaissent autour du CH-47F ; l'AH-64D fait le plein et reçoit ses Hellfire, et Menu F10 > Autre > CTLD > Fat Cow > Stock de la Fat Cow montre le stock qui a baissé.]=],
             en = [=[FAT COW: THE CH-47F'S FARP

A CH-47F loads fuel tanks and ammunition in a CTLD logistic zone, lands wherever it wants and opens a FARP where helicopters refuel and rearm. The FARP's stock is what the CH-47F carries, no more; it goes down with every refuel. Flying alone, an AH-64D or Ka-50 pilot can also call in an AI-flown Fat Cow.

What to do :
- Take the CH-47F slot at Kutaisi and land inside the airfield's green circle (CTLD logistic zone, 1.6 km north-north-east of the CH-47F's spot).
- F10 > Other > CTLD > Fat Cow > Load > 40 Hellfires (25 laser, 15 radar), 2400 rounds: two fuel tanks and the ammunition crates go into the hold.
- Land away from any base, where the FARP is needed, then F10 > Other > CTLD > Fat Cow > Deploy the Fat Cow FARP.
- In an AH-64D (Kutaisi slot), land next to the CH-47F and ask the ground crew for fuel and weapons (radio menu, F8).
- Alone in an AH-64D: F10 > Other > CTLD > Fat Cow > Request a Fat Cow > a loadout; the AI CH-47F joins the flight, and Land here sets it down next to you.

What you should see : The "Fat Cow FARP open" message gives the stock; crates and a few soldiers appear around the CH-47F; the AH-64D refuels and gets its Hellfires, and F10 > Other > CTLD > Fat Cow > Fat Cow stock shows the stock gone down.]=] } },
  { n = 23, id = "carrier", chapter = "support", anchorKind = "group", anchorName = [=[CSG-74 Stennis]=],
    title = { fr = [=[Porte-avions Stennis et Roosevelt]=], en = [=[Stennis and Roosevelt carriers]=] },
    text = { fr = [=[PORTE-AVIONS STENNIS ET ROOSEVELT

Deux porte-avions au large de Batumi, chacun avec son ravitailleur S-3B et son hélicoptère de sauvetage. Le menu OPS PORTE-AVIONS met le navire face au vent pour les opérations aériennes.

À faire :
- Stennis : TACAN 74X STN, ICLS 4, Link 4 336.0, tour 274.0 AM. Roosevelt : TACAN 71X TDR, ICLS 1, Link 4 337.0, tour 271.0 AM.
- Menu F10 > Autre > VEAF > OPS PORTE-AVIONS > OPS PORTE-AVIONS - BLEU > CSG-74 Stennis > +Démarrer les opérations aériennes pour 45 minutes.
- Slots de pont : Stennis F/A-18C, Roosevelt F-14B.

Ce qu'on doit voir : Le porte-avions vire face au vent, accélère, et le menu donne le cap de récupération ; le S-3B ravitaille.]=],
             en = [=[STENNIS AND ROOSEVELT CARRIERS

Two carriers off Batumi, each with its S-3B tanker and rescue helicopter. The CARRIER OPS menu turns the ship into the wind for air operations.

What to do :
- Stennis: TACAN 74X STN, ICLS 4, Link 4 336.0, tower 274.0 AM. Roosevelt: TACAN 71X TDR, ICLS 1, Link 4 337.0, tower 271.0 AM.
- F10 > Other > VEAF > CARRIER OPS > CARRIER OPS - BLUE > CSG-74 Stennis > +Start carrier air operations for 45 minutes.
- Deck slots: Stennis F/A-18C, Roosevelt F-14B.

What you should see : The carrier turns into the wind, speeds up, and the menu gives the recovery course; the S-3B refuels.]=] } },
  { n = 24, id = "weather", chapter = "support", anchorKind = "airbase", anchorName = [=[Kutaisi]=],
    title = { fr = [=[Météo, ATC et assistance cockpit]=], en = [=[Weather, ATC and cockpit assistance]=] },
    text = { fr = [=[MÉTÉO, ATC ET ASSISTANCE COCKPIT

Un message d'accueil à la prise de slot (base, piste en service, météo), un menu météo et ATC, et pour le F-16C une checklist de démarrage pas à pas. Sur un serveur VEAF, la météo suit la METAR réelle de Kutaisi (UGKO).

À faire :
- Prenez un slot à Kutaisi : lisez le message d'accueil.
- Menu F10 > Autre > VEAF > MÉTÉO ET ATC > Météo sur le point le plus proche ; dans le même menu, ATC de la base la plus proche.
- En F-16C à Kutaisi : F10 > Autre > VEAF > ASSISTANCE > Démarrage à froid ; ensuite, à la racine du menu VEAF : ASSISTANCE : VALIDER L'ÉTAPE / PASSER L'ÉTAPE.
- Dans la variante soir-pluie : MÉTÉO ET ATC > ATC de la base la plus proche, à Kutaisi ; lisez le vent, puis la ligne « Vent max 0-2000 ft ».

Ce qu'on doit voir : Le message d'accueil donne la piste en service ; la checklist coche les étapes déjà faites. Dans la variante soir-pluie, l'ATIS de Kutaisi annonce le vent du METAR (14 kt, en magnétique), arrondi au nœud, puis le vent le plus fort sous 2 000 ft et sa hauteur : ce qu'un hélico rencontre en montant, bien plus que le vent au sol.]=],
             en = [=[WEATHER, ATC AND COCKPIT ASSISTANCE

A welcome message when you take a slot (base, runway in use, weather), a weather and ATC menu, and for the F-16C a step-by-step start-up checklist. On a VEAF server, the weather follows Kutaisi's real METAR (UGKO).

What to do :
- Take a slot at Kutaisi: read the welcome message.
- F10 > Other > VEAF > WEATHER AND ATC > Weather on closest point; in the same menu, ATC on closest airbase.
- In the F-16C at Kutaisi: F10 > Other > VEAF > ASSISTANCE > Cold start; then, at the root of the VEAF menu: ASSISTANCE: CONFIRM THE STEP / ASSISTANCE: SKIP THE STEP.
- In the evening-rain variant: WEATHER AND ATC > ATC on closest airbase, at Kutaisi; read the wind, then the line 'Max wind 0-2000 ft'.

What you should see : The welcome message gives the runway in use; the checklist ticks the steps already done. In the evening-rain variant, Kutaisi's ATIS gives the METAR's wind (14 kt, magnetic), rounded to the knot, then the strongest wind under 2,000 ft and its height: what a helicopter meets as it climbs, far more than the surface wind.]=] } },
}

-- ── Code de la visite (tools/guided-tour-runtime.lua, recopié tel quel par gen_tour.py) ───────────

demoTour.MESSAGE_DURATION = 60
demoTour.marks = {}        -- groupId -> id du repère F10 posé pour ce groupe
demoTour.nextMarkId = 7700000

local TXT = {
  fr = { where = "Où : %s, à %d nm de vous au %03d.", whereNoPlayer = "Où : %s.", nowhere = "Où : partout.",
         unknown = "Où : lieu introuvable (%s).", root = "Visite guidée", summary = "00. Sommaire",
         summaryText = "VISITE GUIDÉE\n\nChoisissez un chapitre, puis une étape : son texte s'affiche une minute et un repère est posé sur votre carte F10.\n\n" },
  en = { where = "Where: %s, %d nm from you, bearing %03d.", whereNoPlayer = "Where: %s.", nowhere = "Where: anywhere.",
         unknown = "Where: place not found (%s).", root = "Guided tour", summary = "00. Summary",
         summaryText = "GUIDED TOUR\n\nPick a chapter, then a step: its text shows for one minute and a mark is placed on your F10 map.\n\n" },
}

--- La langue du build : mission.language de mission.yaml (profils FR / EN), écrite par le build dans
--- veaf.config.language. Une mission = une langue, menus et messages compris.
demoTour.lang = (veaf and veaf.config and veaf.config.language == "en") and "en" or "fr"

--- Position (vec3) du lieu d'une étape, lue au moment du clic : les navires et les avions bougent.
function demoTour.anchorPoint(step)
  local kind, name = step.anchorKind, step.anchorName
  if kind == "zone" then
    local zone = trigger.misc.getZone(name)
    return zone and zone.point
  elseif kind == "group" then
    local group = Group.getByName(name)
    if group and group:isExist() and group:getUnit(1) then
      return group:getUnit(1):getPoint()
    end
    local static = StaticObject.getByName(name)
    if static and static:isExist() then
      return static:getPoint()
    end
    -- un héliport (FARP) se trouve aussi comme Airbase
    local airbase = Airbase.getByName(name)
    if airbase then
      return airbase:getPoint()
    end
  elseif kind == "airbase" then
    local airbase = Airbase.getByName(name)
    return airbase and airbase:getPoint()
  end
  return nil
end

local function bearingAndRangeNm(from, to)
  local dx, dz = to.x - from.x, to.z - from.z
  local brg = math.floor(math.deg(math.atan2(dz, dx)) + 0.5) % 360
  return brg, math.floor(math.sqrt(dx * dx + dz * dz) / 1852 + 0.5)
end

local function bullseyeText(point)
  local bull = coalition.getMainRefPoint(coalition.side.BLUE)
  local brg, range = bearingAndRangeNm(bull, point)
  return string.format("BULLSEYE %03d/%d", brg, range)
end

function demoTour.whereText(step, lang, unit)
  local t = TXT[lang]
  if step.anchorKind == "none" then
    return t.nowhere
  end
  local point = demoTour.anchorPoint(step)
  if not point then
    return string.format(t.unknown, step.anchorName)
  end
  if unit and unit:isExist() then
    local brg, range = bearingAndRangeNm(unit:getPoint(), point)
    return string.format(t.where, bullseyeText(point), range, brg)
  end
  return string.format(t.whereNoPlayer, bullseyeText(point))
end

-- ── Menus : posés directement avec missionCommands, au premier niveau de F10 > Autre ─────────────
-- Hors de veafRadio, pour deux raisons : la visite doit se voir au premier niveau (à côté de VEAF et
-- CTLD), et chaque commande porte elle-même son groupe et sa langue — aucun paramètre n'est ajouté
-- ou réécrit entre le menu et la fonction.

local function firstAliveUnit(groupName)
  local group = Group.getByName(groupName)
  if group and group:isExist() then
    for _, unit in ipairs(group:getUnits()) do
      if unit:isExist() then
        return unit
      end
    end
  end
  return nil
end

--- Commande d'une étape : args = { group = <nom du groupe>, groupId = <id>, n = <étape>, lang = "fr" | "en" }.
function demoTour.show(args)
  local step, lang = demoTour.steps[args.n], args.lang
  local unit = firstAliveUnit(args.group)
  local text = step.text[lang] .. "\n\n" .. demoTour.whereText(step, lang, unit)
  trigger.action.outTextForGroup(args.groupId, text, demoTour.MESSAGE_DURATION)
  if demoTour.marks[args.groupId] then
    trigger.action.removeMark(demoTour.marks[args.groupId])
    demoTour.marks[args.groupId] = nil
  end
  local point = demoTour.anchorPoint(step)
  if point then
    demoTour.nextMarkId = demoTour.nextMarkId + 1
    trigger.action.markToGroup(demoTour.nextMarkId, string.format("%02d. %s", step.n, step.title[lang]), point, args.groupId, true)
    demoTour.marks[args.groupId] = demoTour.nextMarkId
  end
end

function demoTour.showSummary(args)
  local lang = args.lang
  local lines = { TXT[lang].summaryText }
  for _, chapter in ipairs(demoTour.chapters) do
    table.insert(lines, chapter[lang])
    for _, step in ipairs(demoTour.steps) do
      if step.chapter == chapter.key then
        table.insert(lines, string.format("   %02d. %s", step.n, step.title[lang]))
      end
    end
  end
  trigger.action.outTextForGroup(args.groupId, table.concat(lines, "\n"), demoTour.MESSAGE_DURATION)
end

demoTour.groupMenus = {}   -- groupId -> { chemins de premier niveau posés pour ce groupe }

--- Pose (ou repose) les deux menus de la visite pour un groupe de joueurs.
function demoTour.addMenusForGroup(group)
  local groupId, groupName = group:getID(), group:getName()
  for _, path in ipairs(demoTour.groupMenus[groupId] or {}) do
    missionCommands.removeItemForGroup(groupId, path)
  end
  local paths = {}
  for _, lang in ipairs({ demoTour.lang }) do
    local root = missionCommands.addSubMenuForGroup(groupId, TXT[lang].root)
    table.insert(paths, root)
    missionCommands.addCommandForGroup(groupId, TXT[lang].summary, root, demoTour.showSummary,
      { group = groupName, groupId = groupId, lang = lang })
    for _, chapter in ipairs(demoTour.chapters) do
      local menu = missionCommands.addSubMenuForGroup(groupId, chapter[lang], root)
      for _, step in ipairs(demoTour.steps) do
        if step.chapter == chapter.key then
          missionCommands.addCommandForGroup(groupId, string.format("%02d. %s", step.n, step.title[lang]), menu,
            demoTour.show, { group = groupName, groupId = groupId, n = step.n, lang = lang })
        end
      end
    end
  end
  demoTour.groupMenus[groupId] = paths
end

local function isPlayerUnit(unit)
  return unit and unit.getPlayerName and unit:getPlayerName() ~= nil
end

demoTour.eventHandler = {}
function demoTour.eventHandler:onEvent(event)
  if (event.id == world.event.S_EVENT_BIRTH or event.id == world.event.S_EVENT_PLAYER_ENTER_UNIT)
    and isPlayerUnit(event.initiator) and event.initiator.getGroup then
    local ok, err = pcall(demoTour.addMenusForGroup, event.initiator:getGroup())
    if not ok then
      env.error("demoTour: " .. tostring(err))
    end
  end
end

function demoTour.buildMenus()
  -- Visite : par groupe de joueurs, à chaque arrivée dans un appareil (slots classiques et dynamiques).
  world.addEventHandler(demoTour.eventHandler)
  for _, side in ipairs({ coalition.side.BLUE, coalition.side.RED }) do
    for _, category in ipairs({ Group.Category.AIRPLANE, Group.Category.HELICOPTER }) do
      for _, group in ipairs(coalition.getGroups(side, category)) do
        local unit = group:getUnit(1)
        if isPlayerUnit(unit) then
          demoTour.addMenusForGroup(group)
        end
      end
    end
  end
  env.info(string.format("demoTour: %d étapes, langue %s, menus au premier niveau", #demoTour.steps, demoTour.lang))
end

demoTour.buildMenus()
