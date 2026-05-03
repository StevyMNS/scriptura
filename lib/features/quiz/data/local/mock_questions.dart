import '../../domain/question.dart';
import '../question_model.dart';

const mockQuestions = <QuestionModel>[
  QuestionModel(
    id: 'q001',
    type: QuestionType.whoAmI,
    question: 'J\'ai conduit le peuple hors d\'Egypte. Qui suis-je ?',
    hints: [
      'J\'ai grandi chez Pharaon.',
      'Dieu m\'a appele au buisson ardent.',
      'Mon frere etait Aaron.'
    ],
    answer: 'Moise',
    acceptedAnswers: ['Moses'],
    verseReference: 'Exode 3:10',
    fullVerse:
        'Maintenant, va, je t\'enverrai aupres de Pharaon, et tu feras sortir d\'Egypte mon peuple.',
    explanation:
        'Moise est appele par Dieu pour liberer Israel de l\'esclavage.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q002',
    type: QuestionType.completeVerse,
    question: 'Complete : "L\'Eternel est mon berger : je ne manquerai de..."',
    hints: [
      'Ce verset ouvre le Psaume 23.',
      'Il parle de provision.',
      'Un seul mot est attendu.'
    ],
    answer: 'rien',
    acceptedAnswers: ['de rien'],
    verseReference: 'Psaume 23:1',
    fullVerse: 'L\'Eternel est mon berger: je ne manquerai de rien.',
    explanation:
        'Le psaume exprime la confiance totale dans la conduite de Dieu.',
    category: 'Psaumes',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q003',
    type: QuestionType.trueFalse,
    question:
        'Paul etait l\'un des douze apotres choisis par Jesus pendant son ministere terrestre.',
    hints: [
      'Il a rencontre Christ apres la resurrection.',
      'Il s\'appelait d\'abord Saul.',
      'Il n\'etait pas membre des Douze.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non', 'false'],
    verseReference: 'Actes 9:3-6',
    fullVerse:
        'Saul rencontre le Seigneur sur le chemin de Damas et recoit son appel.',
    explanation:
        'Paul est apotre, mais son appel vient apres la resurrection de Jesus.',
    category: 'Nouveau Testament',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q004',
    type: QuestionType.whoAmI,
    question: 'J\'ai tue Goliath avec une fronde. Qui suis-je ?',
    hints: [
      'J\'etais berger.',
      'Je suis devenu roi d\'Israel.',
      'J\'ai ecrit plusieurs psaumes.'
    ],
    answer: 'David',
    acceptedAnswers: [],
    verseReference: '1 Samuel 17:49',
    fullVerse:
        'David mit la main dans sa gibeciere, prit une pierre, et la lanca avec sa fronde.',
    explanation: 'David vainc Goliath par la foi avant de devenir roi.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q005',
    type: QuestionType.completeVerse,
    question:
        'Complete : "Car Dieu a tant aime le monde qu\'il a donne son Fils..."',
    hints: [
      'Reference connue : Jean 3:16.',
      'Le mot qualifie Jesus comme unique.',
      'La reponse commence par u.'
    ],
    answer: 'unique',
    acceptedAnswers: ['fils unique'],
    verseReference: 'Jean 3:16',
    fullVerse: 'Car Dieu a tant aime le monde qu\'il a donne son Fils unique.',
    explanation: 'Ce verset resume l\'amour de Dieu manifeste en Jesus-Christ.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q006',
    type: QuestionType.whoAmI,
    question: 'J\'ai construit une arche avant le deluge. Qui suis-je ?',
    hints: [
      'Dieu m\'a averti d\'un jugement.',
      'Ma famille fut sauvee.',
      'Un arc-en-ciel suit mon histoire.'
    ],
    answer: 'Noe',
    acceptedAnswers: ['Noah'],
    verseReference: 'Genese 6:14',
    fullVerse: 'Fais-toi une arche de bois de gopher.',
    explanation: 'Noe obeit a Dieu et prepare l\'arche avant le deluge.',
    category: 'Genese',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q007',
    type: QuestionType.trueFalse,
    question: 'Jonas a d\'abord accepte avec joie d\'aller a Ninive.',
    hints: [
      'Il prend une autre direction.',
      'Il monte dans un navire.',
      'Il fuit loin de la mission recue.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non'],
    verseReference: 'Jonas 1:3',
    fullVerse:
        'Jonas se leva pour s\'enfuir a Tarsis, loin de la face de l\'Eternel.',
    explanation: 'Jonas refuse d\'abord l\'appel de Dieu et fuit vers Tarsis.',
    category: 'Prophetes',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q008',
    type: QuestionType.completeVerse,
    question: 'Complete : "Je puis tout par celui qui me..."',
    hints: [
      'Lettre de Paul.',
      'Le mot parle de force interieure.',
      'Philippiens 4:13.'
    ],
    answer: 'fortifie',
    acceptedAnswers: ['me fortifie'],
    verseReference: 'Philippiens 4:13',
    fullVerse: 'Je puis tout par celui qui me fortifie.',
    explanation:
        'Paul parle de la force recue de Christ dans toutes les situations.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q009',
    type: QuestionType.whoAmI,
    question: 'J\'ai interprete les songes de Pharaon en Egypte. Qui suis-je ?',
    hints: [
      'Mes freres m\'ont vendu.',
      'J\'avais une tunique particuliere.',
      'Je suis devenu gouverneur.'
    ],
    answer: 'Joseph',
    acceptedAnswers: [],
    verseReference: 'Genese 41:39-40',
    fullVerse:
        'Dieu t\'a fait connaitre toutes ces choses; il n\'y a personne qui soit aussi intelligent et aussi sage que toi.',
    explanation: 'Joseph interprete les songes et Dieu l\'eleve en Egypte.',
    category: 'Genese',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q010',
    type: QuestionType.trueFalse,
    question: 'Jesus est ne a Nazareth.',
    hints: [
      'Nazareth est liee a son enfance.',
      'La naissance a lieu dans une autre ville.',
      'La ville est Bethleem.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non'],
    verseReference: 'Matthieu 2:1',
    fullVerse: 'Jesus etant ne a Bethleem en Judee, au temps du roi Herode.',
    explanation: 'Jesus grandit a Nazareth, mais il nait a Bethleem.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q011',
    type: QuestionType.whoAmI,
    question:
        'J\'ai marche sur l\'eau vers Jesus, puis j\'ai eu peur. Qui suis-je ?',
    hints: [
      'Je suis disciple.',
      'Je parle souvent vite.',
      'Jesus m\'appelle aussi Pierre.'
    ],
    answer: 'Pierre',
    acceptedAnswers: ['Simon Pierre', 'Peter'],
    verseReference: 'Matthieu 14:29-30',
    fullVerse:
        'Pierre sortit de la barque, et marcha sur les eaux, pour aller vers Jesus.',
    explanation:
        'Pierre marche par la foi, puis commence a couler quand il regarde au vent.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q012',
    type: QuestionType.completeVerse,
    question: 'Complete : "Au commencement, Dieu crea les..."',
    hints: [
      'Premier verset de la Bible.',
      'Deux elements sont cites.',
      'Ciel et terre.'
    ],
    answer: 'cieux et la terre',
    acceptedAnswers: ['les cieux et la terre', 'ciel et terre'],
    verseReference: 'Genese 1:1',
    fullVerse: 'Au commencement, Dieu crea les cieux et la terre.',
    explanation: 'La Bible commence par Dieu comme Createur de toutes choses.',
    category: 'Genese',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q013',
    type: QuestionType.trueFalse,
    question: 'Ruth etait une Moabite.',
    hints: [
      'Elle suit Naomi.',
      'Elle quitte son peuple.',
      'Son histoire mene a la lignee de David.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui', 'true'],
    verseReference: 'Ruth 1:22',
    fullVerse: 'Naomi revint, et avec elle Ruth la Moabite, sa belle-fille.',
    explanation:
        'Ruth, etrangere, entre par la foi dans l\'histoire du peuple de Dieu.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q014',
    type: QuestionType.whoAmI,
    question:
        'Dieu m\'a donne une grande sagesse et j\'ai construit le temple. Qui suis-je ?',
    hints: [
      'Je suis fils de David.',
      'J\'ai rendu un jugement celebre.',
      'Mon nom commence par S.'
    ],
    answer: 'Salomon',
    acceptedAnswers: ['Solomon'],
    verseReference: '1 Rois 3:12',
    fullVerse: 'Je te donne un coeur sage et intelligent.',
    explanation: 'Salomon recoit la sagesse de Dieu et construit le temple.',
    category: 'Rois',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q015',
    type: QuestionType.completeVerse,
    question: 'Complete : "Ta parole est une lampe a mes pieds, et une..."',
    hints: [
      'Psaume 119.',
      'La parole guide le chemin.',
      'Le mot attendu est lumiere.'
    ],
    answer: 'lumiere',
    acceptedAnswers: ['lumiere sur mon sentier'],
    verseReference: 'Psaume 119:105',
    fullVerse:
        'Ta parole est une lampe a mes pieds, et une lumiere sur mon sentier.',
    explanation: 'La Parole de Dieu guide les choix et la marche du croyant.',
    category: 'Psaumes',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q016',
    type: QuestionType.trueFalse,
    question: 'Daniel a ete jete dans une fournaise ardente.',
    hints: [
      'La fournaise concerne trois amis.',
      'Daniel a plutot connu une fosse.',
      'Il s\'agit des lions.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non'],
    verseReference: 'Daniel 6:16',
    fullVerse:
        'Alors le roi donna l\'ordre qu\'on amenat Daniel, et qu\'on le jetat dans la fosse aux lions.',
    explanation:
        'Daniel est jete dans la fosse aux lions; ses amis sont jetes dans la fournaise.',
    category: 'Prophetes',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q017',
    type: QuestionType.whoAmI,
    question: 'J\'ai baptise Jesus dans le Jourdain. Qui suis-je ?',
    hints: [
      'Je prechais dans le desert.',
      'Je preparais le chemin du Seigneur.',
      'Je suis appele le Baptiste.'
    ],
    answer: 'Jean Baptiste',
    acceptedAnswers: ['Jean le Baptiste', 'John the Baptist'],
    verseReference: 'Matthieu 3:13',
    fullVerse:
        'Alors Jesus vint de la Galilee au Jourdain vers Jean, pour etre baptise par lui.',
    explanation: 'Jean Baptiste annonce la venue de Jesus et le baptise.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q018',
    type: QuestionType.completeVerse,
    question:
        'Complete : "Heureux ceux qui procurent la paix, car ils seront appeles..."',
    hints: ['Beatitudes.', 'Ils recoivent un titre familial.', 'Fils de Dieu.'],
    answer: 'fils de Dieu',
    acceptedAnswers: ['enfants de Dieu'],
    verseReference: 'Matthieu 5:9',
    fullVerse:
        'Heureux ceux qui procurent la paix, car ils seront appeles fils de Dieu.',
    explanation:
        'La paix fait partie du caractere visible des enfants de Dieu.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q019',
    type: QuestionType.trueFalse,
    question: 'Abraham s\'appelait d\'abord Abram.',
    hints: [
      'Dieu change son nom.',
      'Son nouveau nom parle d\'une multitude.',
      'Le changement est en Genese 17.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Genese 17:5',
    fullVerse: 'On ne t\'appellera plus Abram; mais ton nom sera Abraham.',
    explanation: 'Dieu donne a Abram le nom Abraham, pere d\'une multitude.',
    category: 'Genese',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q020',
    type: QuestionType.whoAmI,
    question:
        'J\'ai demande a voir Jesus et je suis monte dans un sycomore. Qui suis-je ?',
    hints: [
      'J\'etais collecteur d\'impots.',
      'J\'etais de petite taille.',
      'Jesus est venu dans ma maison.'
    ],
    answer: 'Zachee',
    acceptedAnswers: ['Zacchee', 'Zacchaeus'],
    verseReference: 'Luc 19:4-5',
    fullVerse: 'Il courut en avant, et monta sur un sycomore pour le voir.',
    explanation:
        'Zachee cherche Jesus, puis sa vie change apres cette rencontre.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q021',
    type: QuestionType.completeVerse,
    question:
        'Complete : "Cherchez premierement le royaume et la justice de Dieu; et toutes ces choses vous seront..."',
    hints: [
      'Sermon sur la montagne.',
      'Il s\'agit de recevoir en plus.',
      'Le mot attendu est donnees.'
    ],
    answer: 'donnees par-dessus',
    acceptedAnswers: ['donnees', 'donnees par dessus'],
    verseReference: 'Matthieu 6:33',
    fullVerse:
        'Cherchez premierement le royaume et la justice de Dieu; et toutes ces choses vous seront donnees par-dessus.',
    explanation:
        'Jesus invite a prioriser Dieu avant les inquietudes materielles.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q022',
    type: QuestionType.trueFalse,
    question: 'Le fruit de l\'Esprit inclut la patience.',
    hints: [
      'La liste est dans Galates.',
      'Elle inclut amour, joie et paix.',
      'La patience y figure aussi.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Galates 5:22',
    fullVerse:
        'Le fruit de l\'Esprit, c\'est l\'amour, la joie, la paix, la patience...',
    explanation: 'La patience fait partie du fruit produit par l\'Esprit.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q023',
    type: QuestionType.whoAmI,
    question: 'J\'ai trahi Jesus pour trente pieces d\'argent. Qui suis-je ?',
    hints: [
      'Je faisais partie des Douze.',
      'J\'ai donne un signe par un baiser.',
      'Mon nom commence par J.'
    ],
    answer: 'Judas',
    acceptedAnswers: ['Judas Iscariot'],
    verseReference: 'Matthieu 26:14-15',
    fullVerse: 'Ils lui payerent trente pieces d\'argent.',
    explanation: 'Judas livre Jesus aux principaux sacrificateurs.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q024',
    type: QuestionType.completeVerse,
    question: 'Complete : "L\'amour est patient, il est plein de..."',
    hints: [
      '1 Corinthiens 13.',
      'Le mot parle de bonte.',
      'La reponse est bonte.'
    ],
    answer: 'bonte',
    acceptedAnswers: ['bonté'],
    verseReference: '1 Corinthiens 13:4',
    fullVerse: 'L\'amour est patient, il est plein de bonte.',
    explanation: 'Paul decrit un amour concret, patient et bienveillant.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q025',
    type: QuestionType.trueFalse,
    question:
        'Marie de Magdala fut parmi les premieres personnes a voir Jesus ressuscite.',
    hints: [
      'Elle va au tombeau.',
      'Elle annonce la nouvelle aux disciples.',
      'Jean 20 raconte cette rencontre.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Jean 20:18',
    fullVerse:
        'Marie de Magdala alla annoncer aux disciples qu\'elle avait vu le Seigneur.',
    explanation: 'Marie de Magdala temoigne de la resurrection aux disciples.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q026',
    type: QuestionType.whoAmI,
    question: 'J\'ai reconstruit les murailles de Jerusalem. Qui suis-je ?',
    hints: [
      'J\'etais echanson du roi.',
      'J\'ai prie avant d\'agir.',
      'Mon livre porte mon nom.'
    ],
    answer: 'Nehemie',
    acceptedAnswers: ['Nehemiah'],
    verseReference: 'Nehemie 2:17',
    fullVerse: 'Venez, rebâtissons la muraille de Jerusalem.',
    explanation:
        'Nehemie conduit la reconstruction avec priere, courage et organisation.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q027',
    type: QuestionType.completeVerse,
    question: 'Complete : "Demandez, et l\'on vous..."',
    hints: [
      'Jesus enseigne la priere.',
      'Trois verbes suivent.',
      'La premiere promesse est recevoir.'
    ],
    answer: 'donnera',
    acceptedAnswers: ['vous donnera'],
    verseReference: 'Matthieu 7:7',
    fullVerse: 'Demandez, et l\'on vous donnera; cherchez, et vous trouverez.',
    explanation: 'Jesus encourage une priere confiante et perseverante.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q028',
    type: QuestionType.trueFalse,
    question:
        'Esther est devenue reine et a joue un role dans la delivrance de son peuple.',
    hints: [
      'Elle est juive.',
      'Mardochee l\'accompagne.',
      'Son courage sauve son peuple.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Esther 4:14',
    fullVerse:
        'Et qui sait si ce n\'est pas pour un temps comme celui-ci que tu es parvenue a la royaute ?',
    explanation: 'Esther intervient courageusement pour proteger son peuple.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q029',
    type: QuestionType.whoAmI,
    question:
        'J\'ai renie Jesus trois fois avant le chant du coq. Qui suis-je ?',
    hints: [
      'Je suis disciple.',
      'Jesus m\'avait averti.',
      'J\'ai pleure amerement.'
    ],
    answer: 'Pierre',
    acceptedAnswers: ['Simon Pierre'],
    verseReference: 'Luc 22:61-62',
    fullVerse: 'Pierre se souvint de la parole que le Seigneur lui avait dite.',
    explanation: 'Pierre renie Jesus, mais il sera restaure ensuite.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q030',
    type: QuestionType.completeVerse,
    question: 'Complete : "Le juste vivra par la..."',
    hints: [
      'Expression reprise dans le Nouveau Testament.',
      'Elle parle de confiance.',
      'La reponse est foi.'
    ],
    answer: 'foi',
    acceptedAnswers: ['la foi'],
    verseReference: 'Habacuc 2:4',
    fullVerse: 'Le juste vivra par sa foi.',
    explanation: 'La vie du juste repose sur la foi et la confiance en Dieu.',
    category: 'Prophetes',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q031',
    type: QuestionType.trueFalse,
    question: 'Le premier miracle de Jesus a eu lieu a Cana.',
    hints: [
      'Il se passe pendant des noces.',
      'L\'eau devient vin.',
      'Jean 2 le rapporte.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Jean 2:11',
    fullVerse:
        'Tel fut, a Cana en Galilee, le premier des miracles que fit Jesus.',
    explanation: 'A Cana, Jesus manifeste sa gloire par son premier signe.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q032',
    type: QuestionType.whoAmI,
    question: 'J\'ai ete avale par un grand poisson. Qui suis-je ?',
    hints: [
      'Je suis prophete.',
      'Je fuyais Ninive.',
      'J\'ai prie depuis le ventre du poisson.'
    ],
    answer: 'Jonas',
    acceptedAnswers: ['Jonah'],
    verseReference: 'Jonas 1:17',
    fullVerse: 'L\'Eternel fit venir un grand poisson pour engloutir Jonas.',
    explanation: 'Jonas apprend que l\'appel de Dieu ne se fuit pas.',
    category: 'Prophetes',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q033',
    type: QuestionType.completeVerse,
    question:
        'Complete : "Jesus lui dit: Je suis le chemin, la verite, et la..."',
    hints: [
      'Jean 14:6.',
      'Troisieme mot apres chemin et verite.',
      'La reponse est vie.'
    ],
    answer: 'vie',
    acceptedAnswers: ['la vie'],
    verseReference: 'Jean 14:6',
    fullVerse: 'Je suis le chemin, la verite, et la vie.',
    explanation: 'Jesus se presente comme l\'unique chemin vers le Pere.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q034',
    type: QuestionType.trueFalse,
    question: 'Les dix commandements ont ete donnes a Moise.',
    hints: [
      'La scene se passe au Sinai.',
      'Des tables de pierre sont mentionnees.',
      'Moise recoit la loi.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Exode 31:18',
    fullVerse:
        'Dieu donna a Moise les deux tables du temoignage, tables de pierre.',
    explanation: 'Moise recoit les commandements pour le peuple d\'Israel.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q035',
    type: QuestionType.whoAmI,
    question:
        'J\'ai demande la sagesse a Dieu au lieu de richesses. Qui suis-je ?',
    hints: [
      'Je suis roi.',
      'Je suis fils de David.',
      'Dieu m\'accorde aussi richesse et gloire.'
    ],
    answer: 'Salomon',
    acceptedAnswers: ['Solomon'],
    verseReference: '1 Rois 3:9',
    fullVerse:
        'Accorde donc a ton serviteur un coeur intelligent pour juger ton peuple.',
    explanation: 'Salomon demande un coeur sage pour conduire le peuple.',
    category: 'Rois',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q036',
    type: QuestionType.completeVerse,
    question: 'Complete : "Soyez toujours..."',
    hints: [
      'Courte exhortation de Paul.',
      'Elle parle d\'une attitude de joie.',
      '1 Thessaloniciens 5:16.'
    ],
    answer: 'joyeux',
    acceptedAnswers: ['dans la joie'],
    verseReference: '1 Thessaloniciens 5:16',
    fullVerse: 'Soyez toujours joyeux.',
    explanation: 'Paul appelle les croyants a une joie constante en Dieu.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q037',
    type: QuestionType.trueFalse,
    question:
        'Gedeon a vaincu avec une grande armee de plusieurs milliers d\'hommes.',
    hints: [
      'Dieu reduit son armee.',
      'Le nombre final est tres petit.',
      'Ils sont 300.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non'],
    verseReference: 'Juges 7:7',
    fullVerse:
        'C\'est par les trois cents hommes qui ont lape que je vous sauverai.',
    explanation:
        'Dieu reduit l\'armee de Gedeon pour montrer que la victoire vient de lui.',
    category: 'Juges',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q038',
    type: QuestionType.whoAmI,
    question:
        'Je suis devenue reine de Perse et j\'ai intercédé pour mon peuple. Qui suis-je ?',
    hints: [
      'Je suis orpheline elevee par Mardochee.',
      'Mon nom hebreu est Hadassa.',
      'Mon histoire est associee a Pourim.'
    ],
    answer: 'Esther',
    acceptedAnswers: ['Hadassa'],
    verseReference: 'Esther 2:7',
    fullVerse: 'Il elevait Hadassa, qui est Esther, fille de son oncle.',
    explanation:
        'Esther devient reine et agit avec courage pour proteger son peuple.',
    category: 'Ancien Testament',
    difficulty: QuestionDifficulty.hard,
  ),
  QuestionModel(
    id: 'q039',
    type: QuestionType.completeVerse,
    question: 'Complete : "Que tout ce qui respire loue..."',
    hints: [
      'Dernier psaume.',
      'Formule de louange.',
      'La reponse est l\'Eternel.'
    ],
    answer: 'l\'Eternel',
    acceptedAnswers: ['Eternel', 'le Seigneur'],
    verseReference: 'Psaume 150:6',
    fullVerse: 'Que tout ce qui respire loue l\'Eternel! Louez l\'Eternel!',
    explanation:
        'Le livre des Psaumes se conclut par un appel universel a la louange.',
    category: 'Psaumes',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q040',
    type: QuestionType.trueFalse,
    question:
        'Lazare etait mort depuis quatre jours lorsque Jesus l\'a ressuscite.',
    hints: [
      'Marthe parle de l\'odeur.',
      'Le delai souligne le miracle.',
      'Jean 11 le precise.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Jean 11:39',
    fullVerse: 'Seigneur, il sent deja, car il y a quatre jours qu\'il est la.',
    explanation:
        'La resurrection de Lazare manifeste la puissance de Jesus sur la mort.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q041',
    type: QuestionType.whoAmI,
    question: 'J\'ai dit : "Me voici, envoie-moi". Qui suis-je ?',
    hints: [
      'Je suis prophete.',
      'J\'ai une vision du trone de Dieu.',
      'Mon livre est majeur.'
    ],
    answer: 'Esaie',
    acceptedAnswers: ['Isaie', 'Isaiah'],
    verseReference: 'Esaie 6:8',
    fullVerse: 'Me voici, envoie-moi.',
    explanation:
        'Esaie repond a l\'appel de Dieu apres une vision de sa saintete.',
    category: 'Prophetes',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q042',
    type: QuestionType.completeVerse,
    question: 'Complete : "Dieu est amour."',
    hints: [
      'Ce verset est dans une epitre de Jean.',
      'La phrase est tres courte.',
      'La reponse complete est deja visible.'
    ],
    answer: 'Dieu est amour',
    acceptedAnswers: ['amour'],
    verseReference: '1 Jean 4:8',
    fullVerse: 'Celui qui n\'aime pas n\'a pas connu Dieu, car Dieu est amour.',
    explanation: 'Jean relie la connaissance de Dieu a l\'amour vecu.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q043',
    type: QuestionType.trueFalse,
    question:
        'Jesus a nourri cinq mille hommes avec cinq pains et deux poissons.',
    hints: [
      'Il reste des paniers.',
      'Les disciples distribuent.',
      'Le chiffre cinq revient deux fois.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Matthieu 14:17-21',
    fullVerse: 'Nous n\'avons ici que cinq pains et deux poissons.',
    explanation: 'Jesus multiplie le peu disponible pour nourrir la foule.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q044',
    type: QuestionType.whoAmI,
    question:
        'J\'ai lutte avec Dieu pendant la nuit et mon nom est devenu Israel. Qui suis-je ?',
    hints: [
      'Je suis fils d\'Isaac.',
      'Mon frere est Esau.',
      'Mon ancien nom commence par J.'
    ],
    answer: 'Jacob',
    acceptedAnswers: ['Israel'],
    verseReference: 'Genese 32:28',
    fullVerse: 'Ton nom ne sera plus Jacob, mais tu seras appele Israel.',
    explanation:
        'Jacob recoit le nom Israel apres une rencontre decisive avec Dieu.',
    category: 'Genese',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q045',
    type: QuestionType.completeVerse,
    question:
        'Complete : "La foi est une ferme assurance des choses qu\'on..."',
    hints: [
      'Hebreux 11.',
      'La foi regarde ce qui n\'est pas encore visible.',
      'Le mot attendu est espere.'
    ],
    answer: 'espere',
    acceptedAnswers: ['qu\'on espere'],
    verseReference: 'Hebreux 11:1',
    fullVerse:
        'La foi est une ferme assurance des choses qu\'on espere, une demonstration de celles qu\'on ne voit pas.',
    explanation:
        'Hebreux definit la foi comme confiance dans les promesses de Dieu.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q046',
    type: QuestionType.trueFalse,
    question: 'Le livre des Actes raconte seulement la vie de Moise.',
    hints: [
      'Il appartient au Nouveau Testament.',
      'Il suit l\'Evangile de Luc.',
      'Il raconte l\'Eglise naissante.'
    ],
    answer: 'faux',
    acceptedAnswers: ['non'],
    verseReference: 'Actes 1:8',
    fullVerse:
        'Vous serez mes temoins a Jerusalem, dans toute la Judee, dans la Samarie, et jusqu\'aux extremites de la terre.',
    explanation:
        'Actes raconte l\'expansion du temoignage chretien apres l\'ascension de Jesus.',
    category: 'Nouveau Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q047',
    type: QuestionType.whoAmI,
    question:
        'J\'ai lave mes mains devant la foule lors du proces de Jesus. Qui suis-je ?',
    hints: [
      'Je suis gouverneur romain.',
      'Je questionne Jesus.',
      'Mon nom est associe a la condamnation.'
    ],
    answer: 'Pilate',
    acceptedAnswers: ['Ponce Pilate', 'Pontius Pilate'],
    verseReference: 'Matthieu 27:24',
    fullVerse:
        'Pilate prit de l\'eau, se lava les mains en presence de la foule.',
    explanation:
        'Pilate tente de se degager de responsabilite tout en livrant Jesus.',
    category: 'Evangiles',
    difficulty: QuestionDifficulty.medium,
  ),
  QuestionModel(
    id: 'q048',
    type: QuestionType.completeVerse,
    question: 'Complete : "Priez sans..."',
    hints: [
      'Exhortation tres courte.',
      'Elle suit "Soyez toujours joyeux".',
      'Le mot attendu est cesse.'
    ],
    answer: 'cesse',
    acceptedAnswers: ['sans cesse'],
    verseReference: '1 Thessaloniciens 5:17',
    fullVerse: 'Priez sans cesse.',
    explanation: 'Paul encourage une vie tournee continuellement vers Dieu.',
    category: 'Epîtres',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q049',
    type: QuestionType.trueFalse,
    question: 'Apocalypse est le dernier livre de la Bible.',
    hints: [
      'Il contient des visions.',
      'Jean en est l\'auteur traditionnel.',
      'Il termine le canon biblique.'
    ],
    answer: 'vrai',
    acceptedAnswers: ['oui'],
    verseReference: 'Apocalypse 22:20',
    fullVerse: 'Oui, je viens bientot. Amen! Viens, Seigneur Jesus!',
    explanation:
        'L\'Apocalypse clot la Bible avec l\'esperance du retour de Christ.',
    category: 'Nouveau Testament',
    difficulty: QuestionDifficulty.easy,
  ),
  QuestionModel(
    id: 'q050',
    type: QuestionType.whoAmI,
    question:
        'J\'ai accompagne Paul dans plusieurs voyages missionnaires. Qui suis-je ?',
    hints: [
      'Mon nom signifie fils d\'encouragement.',
      'J\'ai soutenu Paul apres sa conversion.',
      'Je suis associe a Antioche.'
    ],
    answer: 'Barnabas',
    acceptedAnswers: ['Barnabé'],
    verseReference: 'Actes 11:25-26',
    fullVerse: 'Barnabas se rendit ensuite a Tarse, pour chercher Saul.',
    explanation:
        'Barnabas encourage, accompagne et sert dans l\'expansion de l\'Evangile.',
    category: 'Actes',
    difficulty: QuestionDifficulty.medium,
  ),
];
