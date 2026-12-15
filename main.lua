local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

local ICONS = {
	["a-arrow-down"] = 92867583610071,
	["a-arrow-up"] = 132318504999733,
	["a-large-small"] = 111491496660216,
	["accessibility"] = 114029945302017,
	["activity"] = 94212016861936,
	["air-vent"] = 81517226012329,
	["airplay"] = 115020759309179,
	["alarm-clock-check"] = 76437352099157,
	["alarm-clock-minus"] = 77364179863205,
	["alarm-clock-off"] = 97904885874823,
	["alarm-clock-plus"] = 80468822979214,
	["alarm-clock"] = 126259032907535,
	["alarm-smoke"] = 96965448419685,
	["album"] = 127358331163602,
	["align-center-horizontal"] = 81570549209434,
	["align-center-vertical"] = 118470463752466,
	["align-end-horizontal"] = 139502909745427,
	["align-end-vertical"] = 96528869059554,
	["align-horizontal-distribute-center"] = 97220086126656,
	["align-horizontal-distribute-end"] = 106128590702022,
	["align-horizontal-distribute-start"] = 76074660002997,
	["align-horizontal-justify-center"] = 75732302772427,
	["align-horizontal-justify-end"] = 129167626402283,
	["align-horizontal-justify-start"] = 130161830325281,
	["align-horizontal-space-around"] = 91646106782950,
	["align-horizontal-space-between"] = 103886093046990,
	["align-start-horizontal"] = 125674804697729,
	["align-start-vertical"] = 105020230154823,
	["align-vertical-distribute-center"] = 93791183635525,
	["align-vertical-distribute-end"] = 139354223511433,
	["align-vertical-distribute-start"] = 74961997822126,
	["align-vertical-justify-center"] = 134754696166569,
	["align-vertical-justify-end"] = 92569381441969,
	["align-vertical-justify-start"] = 99692844572718,
	["align-vertical-space-around"] = 96206012459190,
	["align-vertical-space-between"] = 124998077349706,
	["ambulance"] = 78599995190651,
	["ampersand"] = 75272915739209,
	["ampersands"] = 126947193455996,
	["amphora"] = 137370389604364,
	["anchor"] = 92181172123618,
	["angry"] = 74237056000103,
	["annoyed"] = 80064369052011,
	["antenna"] = 99628923540956,
	["anvil"] = 100203029845919,
	["aperture"] = 83396154449972,
	["app-window-mac"] = 79587216113811,
	["app-window"] = 93142176757189,
	["apple"] = 104349242902442,
	["archive-restore"] = 78956681942188,
	["archive-x"] = 75830115088395,
	["archive"] = 122180020814574,
	["armchair"] = 105384358373973,
	["arrow-big-down-dash"] = 137987229582002,
	["arrow-big-down"] = 81081164158885,
	["arrow-big-left-dash"] = 97827621354677,
	["arrow-big-left"] = 85973092492641,
	["arrow-big-right-dash"] = 117825834972403,
	["arrow-big-right"] = 82960676755590,
	["arrow-big-up-dash"] = 99260194327483,
	["arrow-big-up"] = 93136954756149,
	["arrow-down-0-1"] = 120961896217875,
	["arrow-down-1-0"] = 93474255891850,
	["arrow-down-a-z"] = 99554596207900,
	["arrow-down-from-line"] = 132045845807798,
	["arrow-down-left"] = 102899325237364,
	["arrow-down-narrow-wide"] = 129105261655061,
	["arrow-down-right"] = 123109928624974,
	["arrow-down-to-dot"] = 101675355931221,
	["arrow-down-to-line"] = 87050478931254,
	["arrow-down-up"] = 85780258549577,
	["arrow-down-wide-narrow"] = 88461733425991,
	["arrow-down-z-a"] = 76115279362232,
	["arrow-down"] = 98764963621439,
	["arrow-left-from-line"] = 87857914437603,
	["arrow-left-right"] = 131324733048447,
	["arrow-left-to-line"] = 118645136026970,
	["arrow-left"] = 102531941843733,
	["arrow-right-from-line"] = 74073639809355,
	["arrow-right-left"] = 77015754304300,
	["arrow-right-to-line"] = 78632510329852,
	["arrow-right"] = 113692007244654,
	["arrow-up-0-1"] = 105257823943016,
	["arrow-up-1-0"] = 134175521693798,
	["arrow-up-a-z"] = 77763416595160,
	["arrow-up-down"] = 81019887641527,
	["arrow-up-from-dot"] = 124408496673275,
	["arrow-up-from-line"] = 95777664626453,
	["arrow-up-left"] = 123490598231261,
	["arrow-up-narrow-wide"] = 73006024672636,
	["arrow-up-right"] = 129280608535523,
	["arrow-up-to-line"] = 108818207813537,
	["arrow-up-wide-narrow"] = 87437426951568,
	["arrow-up-z-a"] = 107546173611884,
	["arrow-up"] = 89282378235317,
	["arrows-up-from-line"] = 133710016938621,
	["asterisk"] = 88552752106723,
	["at-sign"] = 79059152889146,
	["atom"] = 73167696981648,
	["audio-lines"] = 70930641819242,
	["audio-waveform"] = 86462036665209,
	["award"] = 132740088158419,
	["axe"] = 132405197863294,
	["axis-3d"] = 122438676546804,
	["baby"] = 93472926933440,
	["backpack"] = 140420225386018,
	["badge-alert"] = 101829200081951,
	["badge-cent"] = 133345018873154,
	["badge-check"] = 76078495178149,
	["badge-dollar-sign"] = 127139803581141,
	["badge-euro"] = 120016477674659,
	["badge-indian-rupee"] = 75659682309981,
	["badge-info"] = 131995373201472,
	["badge-japanese-yen"] = 99081574588615,
	["badge-minus"] = 140321561183881,
	["badge-percent"] = 121359224294885,
	["badge-plus"] = 100325578561866,
	["badge-pound-sterling"] = 119688217279444,
	["badge-question-mark"] = 121464963737502,
	["badge-russian-ruble"] = 108839463659864,
	["badge-swiss-franc"] = 91447608372740,
	["badge-turkish-lira"] = 137839965873529,
	["badge-x"] = 122931434733842,
	["badge"] = 116620312917084,
	["baggage-claim"] = 86922213051957,
	["ban"] = 90767043015246,
	["banana"] = 140713420056179,
	["bandage"] = 129660129590770,
	["banknote-arrow-down"] = 139366449345199,
	["banknote-arrow-up"] = 133758343082529,
	["banknote-x"] = 95348701438065,
	["banknote"] = 104840231536668,
	["barcode"] = 118473018143689,
	["barrel"] = 130647115622774,
	["baseline"] = 124677132511270,
	["bath"] = 76031400297942,
	["battery-charging"] = 80139357470047,
	["battery-full"] = 70906718268972,
	["battery-low"] = 139659256984314,
	["battery-medium"] = 105934079398915,
	["battery-plus"] = 91931341486966,
	["battery-warning"] = 115230083817257,
	["battery"] = 70765800346189,
	["beaker"] = 80902539995520,
	["bean-off"] = 98164436608714,
	["bean"] = 89491967076869,
	["bed-double"] = 73820193212911,
	["bed-single"] = 113423940880634,
	["bed"] = 97726529032925,
	["beef"] = 105850162318915,
	["beer-off"] = 120333134736361,
	["beer"] = 116404978807744,
	["bell-dot"] = 93161277118810,
	["bell-electric"] = 100277767266983,
	["bell-minus"] = 126334890449727,
	["bell-off"] = 78560046118930,
	["bell-plus"] = 77014333795836,
	["bell-ring"] = 94612128913941,
	["bell"] = 97392696311902,
	["between-horizontal-end"] = 81602774794322,
	["between-horizontal-start"] = 76112384929846,
	["between-vertical-end"] = 72817612571631,
	["between-vertical-start"] = 85278312190301,
	["biceps-flexed"] = 82004462003936,
	["bike"] = 102930322246035,
	["binary"] = 91751953950088,
	["binoculars"] = 101460003267896,
	["biohazard"] = 95956532900432,
	["bird"] = 132284145117371,
	["birdhouse"] = 83999157401433,
	["bitcoin"] = 95459240442938,
	["blend"] = 111679612185257,
	["blinds"] = 71164165283925,
	["blocks"] = 72212693357737,
	["bluetooth-connected"] = 96315134002985,
	["bluetooth-off"] = 80600044218117,
	["bluetooth-searching"] = 100673019606426,
	["bluetooth"] = 90506573139443,
	["bold"] = 116141470019166,
	["bolt"] = 102881251417484,
	["bomb"] = 139223800924636,
	["bone"] = 111242153474115,
	["book-a"] = 104067275658465,
	["book-alert"] = 124159928044853,
	["book-audio"] = 109208148317037,
	["book-check"] = 115999656081696,
	["book-copy"] = 108543407492005,
	["book-dashed"] = 127430784795958,
	["book-down"] = 101011730128222,
	["book-headphones"] = 108670200799574,
	["book-heart"] = 112788845135284,
	["book-image"] = 80808285757226,
	["book-key"] = 116024426170705,
	["book-lock"] = 118765061220571,
	["book-marked"] = 73211024251780,
	["book-minus"] = 112724962046282,
	["book-open-check"] = 130848362492667,
	["book-open-text"] = 100629528672195,
	["book-open"] = 129845326810392,
	["book-plus"] = 140267785051233,
	["book-text"] = 94011772484232,
	["book-type"] = 97817304725443,
	["book-up-2"] = 130161620853665,
	["book-up"] = 98640174079190,
	["book-user"] = 128489189240523,
	["book-x"] = 118754548186537,
	["book"] = 125383279695672,
	["bookmark-check"] = 93940443347986,
	["bookmark-minus"] = 96807096039910,
	["bookmark-plus"] = 121469724491615,
	["bookmark-x"] = 112272342584706,
	["bookmark"] = 121093149326239,
	["boom-box"] = 99901322535868,
	["bot-message-square"] = 96145330292478,
	["bot-off"] = 140417690560013,
	["bot"] = 80451686744860,
	["bottle-wine"] = 131675403196921,
	["bow-arrow"] = 124089655150375,
	["box"] = 101768155599700,
	["boxes"] = 136372617578355,
	["braces"] = 117761094704041,
	["brackets"] = 74368995728099,
	["brain-circuit"] = 70547962410202,
	["brain-cog"] = 132039205501538,
	["brain"] = 92424107303177,
	["brick-wall-fire"] = 92980588705520,
	["brick-wall-shield"] = 75954432775071,
	["brick-wall"] = 112878522258821,
	["briefcase-business"] = 129135125207283,
	["briefcase-conveyor-belt"] = 108665725653714,
	["briefcase-medical"] = 119917756334087,
	["briefcase"] = 96754188164225,
	["bring-to-front"] = 132975903553748,
	["brush-cleaning"] = 71728977448805,
	["brush"] = 127035535799640,
	["bubbles"] = 106183424168227,
	["bug-off"] = 88020025049245,
	["bug-play"] = 80107955888092,
	["bug"] = 83626408925438,
	["building-2"] = 77873775611951,
	["building"] = 110616258983082,
	["bus-front"] = 89863432456045,
	["bus"] = 133798469717463,
	["cable-car"] = 128643682205596,
	["cable"] = 128449944504901,
	["cake-slice"] = 136769828413242,
	["cake"] = 103131590503275,
	["calculator"] = 74915716529646,
	["calendar-1"] = 98458364171044,
	["calendar-arrow-down"] = 108415736543437,
	["calendar-arrow-up"] = 70574654109118,
	["calendar-check-2"] = 120231170248276,
	["calendar-check"] = 71551019465748,
	["calendar-clock"] = 119132152594595,
	["calendar-cog"] = 122402172360287,
	["calendar-days"] = 99072017568595,
	["calendar-fold"] = 117368871270394,
	["calendar-heart"] = 88839008103676,
	["calendar-minus-2"] = 98846170279891,
	["calendar-minus"] = 137354318924383,
	["calendar-off"] = 109726151749217,
	["calendar-plus-2"] = 112264562093883,
	["calendar-plus"] = 125266115249843,
	["calendar-range"] = 103641849247576,
	["calendar-search"] = 92010083223634,
	["calendar-sync"] = 78082218499697,
	["calendar-x-2"] = 107518051061147,
	["calendar-x"] = 106703374806500,
	["calendar"] = 114792700814035,
	["camera-off"] = 81057636835256,
	["camera"] = 79950339943067,
	["candy-cane"] = 71689468772492,
	["candy-off"] = 110232752314832,
	["candy"] = 107812129154678,
	["cannabis"] = 98792006538601,
	["captions-off"] = 105223545364193,
	["captions"] = 104960225031445,
	["car-front"] = 87380942739063,
	["car-taxi-front"] = 122455403384057,
	["car"] = 121065933462582,
	["caravan"] = 120070979471783,
	["card-sim"] = 134490550095771,
	["carrot"] = 119118221444304,
	["case-lower"] = 129303130603241,
	["case-sensitive"] = 125410273293056,
	["case-upper"] = 111633433531325,
	["cassette-tape"] = 137065788934157,
	["cast"] = 98202245922071,
	["castle"] = 119275077187784,
	["cat"] = 124252153404931,
	["cctv"] = 99979894766624,
	["chart-area"] = 123446436762366,
	["chart-bar-big"] = 72336824986044,
	["chart-bar-decreasing"] = 107217459044963,
	["chart-bar-increasing"] = 88268905998571,
	["chart-bar-stacked"] = 98478751113024,
	["chart-bar"] = 105389816384108,
	["chart-candlestick"] = 125676898615697,
	["chart-column-big"] = 98598733210787,
	["chart-column-decreasing"] = 73586137373563,
	["chart-column-increasing"] = 120421615068601,
	["chart-column-stacked"] = 86031449675105,
	["chart-column"] = 97915995538580,
	["chart-gantt"] = 88811660555940,
	["chart-line"] = 101833156055618,
	["chart-network"] = 104027882693561,
	["chart-no-axes-column-decreasing"] = 123371717192542,
	["chart-no-axes-column-increasing"] = 140383830943049,
	["chart-no-axes-column"] = 94078751170351,
	["chart-no-axes-combined"] = 121424233161912,
	["chart-no-axes-gantt"] = 131936541106368,
	["chart-pie"] = 113412261630136,
	["chart-scatter"] = 108217585014571,
	["chart-spline"] = 90307460742494,
	["check-check"] = 95183312173858,
	["check-line"] = 115122343485290,
	["check"] = 93898873302694,
	["chef-hat"] = 121744015002573,
	["cherry"] = 139519182403183,
	["chess-bishop"] = 121701705580238,
	["chess-king"] = 90885687223462,
	["chess-knight"] = 96467707042169,
	["chess-pawn"] = 111318574652751,
	["chess-queen"] = 98304702099749,
	["chess-rook"] = 76223925830262,
	["chevron-down"] = 134243273101015,
	["chevron-first"] = 105243363790238,
	["chevron-last"] = 89268452603731,
	["chevron-left"] = 73780377692148,
	["chevron-right"] = 92473583511724,
	["chevron-up"] = 122444883127455,
	["chevrons-down-up"] = 139404716013205,
	["chevrons-down"] = 100524612205956,
	["chevrons-left-right-ellipsis"] = 125035817741526,
	["chevrons-left-right"] = 87910685945204,
	["chevrons-left"] = 82617201744347,
	["chevrons-right-left"] = 87149546686569,
	["chevrons-right"] = 139121276490483,
	["chevrons-up-down"] = 131833120209646,
	["chevrons-up"] = 100467452364672,
	["chromium"] = 128165143739006,
	["church"] = 113714744350666,
	["cigarette-off"] = 77797883078452,
	["circle-alert"] = 83898160590116,
	["circle-arrow-down"] = 95901860261344,
	["circle-arrow-left"] = 102148876968988,
	["circle-arrow-out-down-left"] = 140598097856694,
	["circle-arrow-out-down-right"] = 119952801379305,
	["circle-arrow-out-up-left"] = 132858212688303,
	["circle-arrow-out-up-right"] = 81783743753173,
	["circle-arrow-right"] = 70786767999559,
	["circle-arrow-up"] = 84395128546494,
	["circle-check-big"] = 93202927221730,
	["circle-check"] = 85262178816537,
	["circle-chevron-down"] = 137069490345718,
	["circle-chevron-left"] = 130250009740827,
	["circle-chevron-right"] = 125943696958495,
	["circle-chevron-up"] = 111223574026321,
	["circle-dashed"] = 126799443883746,
	["circle-divide"] = 106398997754208,
	["circle-dollar-sign"] = 91106238890387,
	["circle-dot-dashed"] = 111451232827180,
	["circle-dot"] = 82947033619201,
	["circle-ellipsis"] = 91687150884779,
	["circle-equal"] = 95133963751438,
	["circle-fading-arrow-up"] = 104648212910336,
	["circle-fading-plus"] = 91847890443490,
	["circle-gauge"] = 108157549473765,
	["circle-minus"] = 133556159576809,
	["circle-off"] = 97923456918886,
	["circle-parking-off"] = 128369410981252,
	["circle-parking"] = 124034962915196,
	["circle-pause"] = 139337739700879,
	["circle-percent"] = 133311912860256,
	["circle-play"] = 120408917249739,
	["circle-plus"] = 113157136350384,
	["circle-pound-sterling"] = 105476153083828,
	["circle-power"] = 140676030155098,
	["circle-question-mark"] = 97516698664325,
	["circle-slash-2"] = 136766902186549,
	["circle-slash"] = 125206439913049,
	["circle-small"] = 73685402843600,
	["circle-star"] = 120318414957104,
	["circle-stop"] = 87400503942659,
	["circle-user-round"] = 95489465399880,
	["circle-user"] = 136220511671311,
	["circle-x"] = 76821953846248,
	["circle"] = 130359823580534,
	["circuit-board"] = 107695264369312,
	["citrus"] = 139018222976433,
	["clapperboard"] = 132660667070200,
	["clipboard-check"] = 92649798577170,
	["clipboard-clock"] = 123957515687745,
	["clipboard-copy"] = 125851897718493,
	["clipboard-list"] = 96460215958908,
	["clipboard-minus"] = 107968008485671,
	["clipboard-paste"] = 74382068849983,
	["clipboard-pen-line"] = 77711589791615,
	["clipboard-pen"] = 75290966822953,
	["clipboard-plus"] = 134285318675662,
	["clipboard-type"] = 89949374318028,
	["clipboard-x"] = 102222456890103,
	["clipboard"] = 89601995828423,
	["clock-1"] = 129363225422045,
	["clock-10"] = 104332695855541,
	["clock-11"] = 119023205186105,
	["clock-12"] = 117789618723068,
	["clock-2"] = 134710777209413,
	["clock-3"] = 136385631189327,
	["clock-4"] = 121808839832144,
	["clock-5"] = 85082019959457,
	["clock-6"] = 71009733505593,
	["clock-7"] = 103111188546225,
	["clock-8"] = 110059272125337,
	["clock-9"] = 77610027126437,
	["clock-alert"] = 97157344465162,
	["clock-arrow-down"] = 92349314416042,
	["clock-arrow-up"] = 111484286332629,
	["clock-check"] = 85231630218857,
	["clock-fading"] = 93205297285245,
	["clock-plus"] = 93367709263150,
	["clock"] = 121808839832144,
	["closed-caption"] = 99832644030788,
	["cloud-alert"] = 91967273658626,
	["cloud-check"] = 97318598202432,
	["cloud-cog"] = 96497764065749,
	["cloud-download"] = 121435581993566,
	["cloud-drizzle"] = 139525315752605,
	["cloud-fog"] = 76650233148776,
	["cloud-hail"] = 72320462748242,
	["cloud-lightning"] = 133517088924849,
	["cloud-moon-rain"] = 127667837827018,
	["cloud-moon"] = 71938114737914,
	["cloud-off"] = 131907154501444,
	["cloud-rain-wind"] = 107414583736721,
	["cloud-rain"] = 105547081967408,
	["cloud-snow"] = 72307126270226,
	["cloud-sun-rain"] = 99041604425705,
	["cloud-sun"] = 86114208148727,
	["cloud-upload"] = 93307473217005,
	["cloud"] = 121226497050352,
	["cloudy"] = 105360479023346,
	["clover"] = 74925550436750,
	["club"] = 108490365816628,
	["code-xml"] = 130150477351734,
	["code"] = 107380207681249,
	["codepen"] = 135643965971885,
	["codesandbox"] = 106911852964823,
	["coffee"] = 106864403231093,
	["cog"] = 116544501716299,
	["coins"] = 116510979641930,
	["columns-2"] = 113004100221850,
	["columns-3-cog"] = 121589691981064,
	["columns-3"] = 115223357399375,
	["columns-4"] = 130807991968419,
	["combine"] = 79908476334048,
	["command"] = 93648221906330,
	["compass"] = 115123411028382,
	["component"] = 110027788875080,
	["computer"] = 77480056459407,
	["concierge-bell"] = 140384259310436,
	["cone"] = 97759550688437,
	["construction"] = 106539489968173,
	["contact-round"] = 71907624112229,
	["contact"] = 75868297719012,
	["container"] = 91507237573499,
	["contrast"] = 112796643981497,
	["cookie"] = 73159504540002,
	["cooking-pot"] = 94959783129799,
	["copy-check"] = 91177247988892,
	["copy-minus"] = 109524509933035,
	["copy-plus"] = 113618379616952,
	["copy-slash"] = 93805787810390,
	["copy-x"] = 106557557978061,
	["copy"] = 78979572434545,
	["copyleft"] = 78559055698593,
	["copyright"] = 129433635747111,
	["corner-down-left"] = 90473561177832,
	["corner-down-right"] = 86512767702085,
	["corner-left-down"] = 139876989150630,
	["corner-left-up"] = 126228268096099,
	["corner-right-down"] = 89237035551302,
	["corner-right-up"] = 112851237026705,
	["corner-up-left"] = 84669279763024,
	["corner-up-right"] = 115099889693145,
	["cpu"] = 77549309870247,
	["creative-commons"] = 90408210735312,
	["credit-card"] = 99163352872346,
	["croissant"] = 130710485559420,
	["crop"] = 116344601101413,
	["cross"] = 101833377863588,
	["crosshair"] = 134242818164054,
	["crown"] = 127843403295538,
	["cuboid"] = 75618807946111,
	["cup-soda"] = 121098640829562,
	["currency"] = 90551250119972,
	["cylinder"] = 90569677179169,
	["dam"] = 76874486231393,
	["database-backup"] = 103403210984699,
	["database-zap"] = 131199921258418,
	["database"] = 126791525623846,
	["decimals-arrow-left"] = 120198500638749,
	["decimals-arrow-right"] = 118263047146797,
	["delete"] = 126279426372342,
	["dessert"] = 71508133278830,
	["diameter"] = 97429051503783,
	["diamond-minus"] = 128989071438290,
	["diamond-percent"] = 107717860105959,
	["diamond-plus"] = 134701163723675,
	["diamond"] = 105846996304890,
	["dice-1"] = 112650149591038,
	["dice-2"] = 112278274566793,
	["dice-3"] = 118526270626312,
	["dice-4"] = 113365650364004,
	["dice-5"] = 72768312430593,
	["dice-6"] = 85376239182543,
	["dices"] = 81268120302865,
	["diff"] = 135052708609715,
	["disc-2"] = 91419420404185,
	["disc-3"] = 135470554736048,
	["disc-album"] = 74693460404344,
	["disc"] = 101908120120777,
	["divide"] = 136678191878278,
	["dna-off"] = 89612426361540,
	["dna"] = 74007982981741,
	["dock"] = 121997427160252,
	["dog"] = 71920105558570,
	["dollar-sign"] = 127320961224019,
	["donut"] = 72204922742657,
	["door-closed-locked"] = 74027613267551,
	["door-closed"] = 136249099949073,
	["door-open"] = 91306356501736,
	["dot"] = 137321056643916,
	["download"] = 134814648082393,
	["drafting-compass"] = 99701976182841,
	["drama"] = 110297795801577,
	["dribbble"] = 80231809663849,
	["drill"] = 108644821412796,
	["drone"] = 117299095794783,
	["droplet-off"] = 119365002225172,
	["droplet"] = 100597455015098,
	["droplets"] = 140111846025180,
	["drum"] = 136979060344890,
	["drumstick"] = 104662462521709,
	["dumbbell"] = 80277236776212,
	["ear-off"] = 87421916192807,
	["ear"] = 121894949934209,
	["earth-lock"] = 88814147073745,
	["earth"] = 76231597751076,
	["eclipse"] = 114829622118222,
	["egg-fried"] = 90622538210545,
	["egg-off"] = 92288321309285,
	["egg"] = 117851493400222,
	["ellipsis-vertical"] = 117978708573781,
	["ellipsis"] = 140019550645825,
	["equal-approximately"] = 105382689698323,
	["equal-not"] = 76864449458032,
	["equal"] = 123467780715624,
	["eraser"] = 133957773112410,
	["ethernet-port"] = 75391715149314,
	["euro"] = 72229646524456,
	["ev-charger"] = 97906158859623,
	["expand"] = 137492887754537,
	["external-link"] = 129331830773832,
	["eye-closed"] = 111063268625789,
	["eye-off"] = 135928786788378,
	["eye"] = 100033680381365,
	["facebook"] = 72098528632192,
	["factory"] = 102170024318039,
	["fan"] = 78391400440696,
	["fast-forward"] = 121615540167909,
	["feather"] = 91872927606406,
	["fence"] = 123451565578029,
	["ferris-wheel"] = 79729205796176,
	["figma"] = 134182122852301,
	["file-archive"] = 77018106869967,
	["file-axis-3d"] = 133912328009885,
	["file-badge"] = 74564895394477,
	["file-box"] = 119264004071690,
	["file-braces-corner"] = 77253337986109,
	["file-braces"] = 95314128621234,
	["file-chart-column-increasing"] = 134449481172067,
	["file-chart-column"] = 82048481252560,
	["file-chart-line"] = 71954360551345,
	["file-chart-pie"] = 81072193564497,
	["file-check-corner"] = 76295552859171,
	["file-check"] = 82604001452455,
	["file-clock"] = 102325208830990,
	["file-code-corner"] = 78293841184371,
	["file-code"] = 130978036895504,
	["file-cog"] = 101385347151368,
	["file-diff"] = 96147216772241,
	["file-digit"] = 89220220354580,
	["file-down"] = 120650154178290,
	["file-exclamation-point"] = 102821865889635,
	["file-headphone"] = 100533735901986,
	["file-heart"] = 132214916401696,
	["file-image"] = 123334057511782,
	["file-input"] = 124728604166044,
	["file-key"] = 118790255921100,
	["file-lock"] = 72170228691242,
	["file-minus-corner"] = 119263271735124,
	["file-minus"] = 111014798459222,
	["file-music"] = 134948051536671,
	["file-output"] = 92146832572911,
	["file-pen-line"] = 104622936345006,
	["file-pen"] = 79556179730240,
	["file-play"] = 89006821567838,
	["file-plus-corner"] = 76544604043974,
	["file-plus"] = 78881710800060,
	["file-question-mark"] = 127617422859576,
	["file-scan"] = 129480105228213,
	["file-search-corner"] = 90974165234008,
	["file-search"] = 97780235974933,
	["file-signal"] = 122070252538165,
	["file-sliders"] = 85787771732439,
	["file-spreadsheet"] = 134501869359270,
	["file-stack"] = 138929929862605,
	["file-symlink"] = 91865722036510,
	["file-terminal"] = 116757454755476,
	["file-text"] = 90496405707281,
	["file-type-corner"] = 124902230275209,
	["file-type"] = 115272552799361,
	["file-up"] = 131173039312748,
	["file-user"] = 99552018455009,
	["file-video-camera"] = 81719056173960,
	["file-volume"] = 111264764438958,
	["file-x-corner"] = 87554136773609,
	["file-x"] = 107333775515154,
	["file"] = 74748492079329,
	["files"] = 102806336233202,
	["film"] = 120978945609706,
	["fingerprint"] = 112173305232811,
	["fire-extinguisher"] = 111643493006960,
	["fish-off"] = 89756724887508,
	["fish-symbol"] = 118475177681618,
	["fish"] = 124360663785796,
	["flag-off"] = 112944528856799,
	["flag-triangle-left"] = 88045221285272,
	["flag-triangle-right"] = 108292480304566,
	["flag"] = 78183383236196,
	["flame-kindling"] = 139728976917928,
	["flame"] = 98218034436456,
	["flashlight-off"] = 79780362871740,
	["flashlight"] = 100286985600444,
	["flask-conical-off"] = 112597970025298,
	["flask-conical"] = 128406680901165,
	["flask-round"] = 127508287324940,
	["flip-horizontal-2"] = 103726993598186,
	["flip-horizontal"] = 122937530107837,
	["flip-vertical-2"] = 103836358956328,
	["flip-vertical"] = 108003917346888,
	["flower-2"] = 72934574245145,
	["flower"] = 86129438272762,
	["focus"] = 87493973153317,
	["fold-horizontal"] = 92835712442240,
	["fold-vertical"] = 108873727253656,
	["folder-archive"] = 97312009460206,
	["folder-check"] = 128492920904557,
	["folder-clock"] = 111964836738545,
	["folder-closed"] = 118286209350843,
	["folder-code"] = 70624096349370,
	["folder-cog"] = 85299519462846,
	["folder-dot"] = 138687772725278,
	["folder-down"] = 118044108459225,
	["folder-git-2"] = 101394054141166,
	["folder-git"] = 121885778095158,
	["folder-heart"] = 79104747211105,
	["folder-input"] = 90699920697871,
	["folder-kanban"] = 78313285104072,
	["folder-key"] = 85270407596791,
	["folder-lock"] = 119201572260567,
	["folder-minus"] = 85648718999010,
	["folder-open-dot"] = 74741494767354,
	["folder-open"] = 76018996254888,
	["folder-output"] = 101532447937612,
	["folder-pen"] = 112770491173911,
	["folder-plus"] = 91865663406119,
	["folder-root"] = 103333751154693,
	["folder-search-2"] = 71276453442655,
	["folder-search"] = 110568075123861,
	["folder-symlink"] = 127485747227189,
	["folder-sync"] = 91544602659796,
	["folder-tree"] = 85577554337861,
	["folder-up"] = 72008269765857,
	["folder-x"] = 91699618247635,
	["folder"] = 80846616596607,
	["folders"] = 110351216219061,
	["footprints"] = 139192589041315,
	["forklift"] = 72030930983101,
	["forward"] = 97545944739523,
	["frame"] = 109080612832751,
	["framer"] = 108384807262391,
	["frown"] = 124407301067982,
	["fuel"] = 106447647274511,
	["fullscreen"] = 77793665526178,
	["funnel-plus"] = 100780233821928,
	["funnel-x"] = 70984385812555,
	["funnel"] = 108829540827529,
	["gallery-horizontal-end"] = 74672430161161,
	["gallery-horizontal"] = 80004001442122,
	["gallery-thumbnails"] = 136219289862706,
	["gallery-vertical-end"] = 106461402088317,
	["gallery-vertical"] = 119299431466725,
	["gamepad-2"] = 92483947987410,
	["gamepad-directional"] = 84342305212226,
	["gamepad"] = 121607283959010,
	["gauge"] = 110273524101447,
	["gavel"] = 78952298198456,
	["gem"] = 112904952151156,
	["georgian-lari"] = 98084432591687,
	["ghost"] = 113822048130017,
	["gift"] = 109855212076373,
	["git-branch-minus"] = 97385010649411,
	["git-branch-plus"] = 125944221134316,
	["git-branch"] = 90490195516649,
	["git-commit-horizontal"] = 133646041800147,
	["git-commit-vertical"] = 122098032990350,
	["git-compare-arrows"] = 84874426520216,
	["git-compare"] = 91945124438792,
	["git-fork"] = 89954992404765,
	["git-graph"] = 86166832019304,
	["git-merge"] = 131833355158059,
	["git-pull-request-arrow"] = 94507974577439,
	["git-pull-request-closed"] = 78070600389091,
	["git-pull-request-create-arrow"] = 127422677061091,
	["git-pull-request-create"] = 105929577383926,
	["git-pull-request-draft"] = 76173459869943,
	["git-pull-request"] = 138463010991471,
	["github"] = 120349554354380,
	["gitlab"] = 114054627192933,
	["glass-water"] = 115526102400988,
	["glasses"] = 87936407455373,
	["globe-lock"] = 134065526704402,
	["globe"] = 114238209622913,
	["goal"] = 120517954878160,
	["gpu"] = 95577823614219,
	["graduation-cap"] = 93771896340220,
	["grape"] = 134760640415561,
	["grid-2x2-check"] = 138468840220821,
	["grid-2x2-plus"] = 91811610580247,
	["grid-2x2-x"] = 72407303981388,
	["grid-2x2"] = 99050491897640,
	["grid-3x2"] = 95528684210010,
	["grid-3x3"] = 70419024781206,
	["grip-horizontal"] = 136255899715930,
	["grip-vertical"] = 137183678565296,
	["grip"] = 109058783556768,
	["group"] = 107643418926671,
	["guitar"] = 75915531867926,
	["ham"] = 74465607934635,
	["hamburger"] = 93086916815495,
	["hammer"] = 83545120140895,
	["hand-coins"] = 126990543175462,
	["hand-fist"] = 83341608917591,
	["hand-grab"] = 88867162163985,
	["hand-heart"] = 117507367668412,
	["hand-helping"] = 89897738419446,
	["hand-metal"] = 113619498548713,
	["hand-platter"] = 88594727743168,
	["hand"] = 130703864968637,
	["handbag"] = 135675846264061,
	["handshake"] = 78442115255814,
	["hard-drive-download"] = 73913801230614,
	["hard-drive-upload"] = 85762133615118,
	["hard-drive"] = 88183305858463,
	["hard-hat"] = 128050846767382,
	["hash"] = 82890331678520,
	["hat-glasses"] = 101165538224815,
	["haze"] = 108857561768901,
	["hdmi-port"] = 103693661037020,
	["heading-1"] = 118129315662110,
	["heading-2"] = 110209069670094,
	["heading-3"] = 90267885237062,
	["heading-4"] = 129625620307602,
	["heading-5"] = 120386663181267,
	["heading-6"] = 90959079775093,
	["heading"] = 129254312067735,
	["headphone-off"] = 85038251615641,
	["headphones"] = 118833729589183,
	["headset"] = 129269236787694,
	["heart-crack"] = 110987638564119,
	["heart-handshake"] = 111483078692002,
	["heart-minus"] = 96827380163326,
	["heart-off"] = 89748414415617,
	["heart-plus"] = 94877796283249,
	["heart-pulse"] = 129352925579546,
	["heart"] = 116559368303288,
	["heater"] = 140478466880916,
	["helicopter"] = 111557171735930,
	["hexagon"] = 127592089339199,
	["highlighter"] = 77411555641113,
	["history"] = 123980022019922,
	["hop-off"] = 103386036934034,
	["hop"] = 82778923997672,
	["hospital"] = 105868763850707,
	["hotel"] = 132283390859718,
	["hourglass"] = 86160434939203,
	["house-heart"] = 136054771868597,
	["house-plug"] = 71438263712075,
	["house-plus"] = 118495165208309,
	["house-wifi"] = 126495519725698,
	["house"] = 98755624629571,
	["ice-cream-bowl"] = 124867218454386,
	["ice-cream-cone"] = 90751397288639,
	["id-card-lanyard"] = 90761480469224,
	["id-card"] = 75354294622640,
	["image-down"] = 78972295741235,
	["image-minus"] = 101066016918565,
	["image-off"] = 81934811700938,
	["image-play"] = 129501806784210,
	["image-plus"] = 70391970623917,
	["image-up"] = 126610009605241,
	["image-upscale"] = 106963545024679,
	["images"] = 79350649395557,
	["import"] = 116545008906029,
	["inbox"] = 112591360302868,
	["indian-rupee"] = 113038778381805,
	["infinity"] = 98083086936965,
	["info"] = 124560466474914,
	["inspection-panel"] = 70905313146088,
	["instagram"] = 119864798614855,
	["italic"] = 96220378864282,
	["iteration-ccw"] = 140221832794083,
	["iteration-cw"] = 95534489554662,
	["japanese-yen"] = 106362863465813,
	["joystick"] = 99416790224739,
	["kanban"] = 125934100055431,
	["kayak"] = 136107544609389,
	["key-round"] = 83619031955390,
	["key-square"] = 94621420033649,
	["key"] = 96510194465420,
	["keyboard-music"] = 121058541758636,
	["keyboard-off"] = 92466375369772,
	["keyboard"] = 121474456068237,
	["lamp-ceiling"] = 80032758469141,
	["lamp-desk"] = 85290686983238,
	["lamp-floor"] = 104585881375892,
	["lamp-wall-down"] = 91271394132073,
	["lamp-wall-up"] = 132141464337445,
	["lamp"] = 110730830653382,
	["land-plot"] = 96449039620294,
	["landmark"] = 76885079756393,
	["languages"] = 90816903776498,
	["laptop-minimal-check"] = 114352019833865,
	["laptop-minimal"] = 136705765566068,
	["laptop"] = 111387063244975,
	["lasso-select"] = 105609719912753,
	["lasso"] = 121072936884007,
	["laugh"] = 104491311361166,
	["layers-2"] = 70536710516357,
	["layers"] = 81973586053257,
	["layout-dashboard"] = 139929981863901,
	["layout-grid"] = 81344910161871,
	["layout-list"] = 87462136296578,
	["layout-panel-left"] = 125092469751491,
	["layout-panel-top"] = 91943941515944,
	["layout-template"] = 115564446417985,
	["leaf"] = 119951075637174,
	["leafy-green"] = 105146290493154,
	["lectern"] = 106166425183862,
	["library-big"] = 106794530191412,
	["library"] = 114334671982047,
	["life-buoy"] = 81168450671956,
	["ligature"] = 111397873269411,
	["lightbulb-off"] = 83795722296178,
	["lightbulb"] = 103871245626488,
	["line-squiggle"] = 109555164424447,
	["link-2-off"] = 76885956296867,
	["link-2"] = 86072351557466,
	["link"] = 131607023382430,
	["linkedin"] = 132842789255788,
	["list-check"] = 72374358471156,
	["list-checks"] = 99809353635593,
	["list-chevrons-down-up"] = 137409641500711,
	["list-chevrons-up-down"] = 81825351389084,
	["list-collapse"] = 124505247702401,
	["list-end"] = 77650610048119,
	["list-filter-plus"] = 96385120752336,
	["list-filter"] = 103321376129527,
	["list-indent-decrease"] = 137879979228193,
	["list-indent-increase"] = 79051053161201,
	["list-minus"] = 138507965142671,
	["list-music"] = 126380635781840,
	["list-ordered"] = 83212528113913,
	["list-plus"] = 112384738137814,
	["list-restart"] = 91703153577421,
	["list-start"] = 84828348299727,
	["list-todo"] = 132980603752108,
	["list-tree"] = 97685396239010,
	["list-video"] = 93648525452489,
	["list-x"] = 113025303988861,
	["list"] = 113179976918783,
	["loader-circle"] = 116535712789945,
	["loader-pinwheel"] = 108513357940900,
	["loader"] = 78408734580845,
	["locate-fixed"] = 137367361548433,
	["locate-off"] = 73729216338137,
	["locate"] = 84467676590391,
	["lock-keyhole-open"] = 110863509313073,
	["lock-keyhole"] = 78672912777756,
	["lock-open"] = 93597915325122,
	["lock"] = 134724289526879,
	["log-in"] = 103768533135201,
	["log-out"] = 84895399304975,
	["logs"] = 89772091251787,
	["lollipop"] = 84681611583044,
	["luggage"] = 76619236486400,
	["magnet"] = 135162361226972,
	["mail-check"] = 86921536259917,
	["mail-minus"] = 81989813236553,
	["mail-open"] = 122785416858638,
	["mail-plus"] = 104886401588341,
	["mail-question-mark"] = 126540170949819,
	["mail-search"] = 135616173775287,
	["mail-warning"] = 81495303676089,
	["mail-x"] = 74607841705644,
	["mail"] = 103945161245599,
	["mailbox"] = 82765503320335,
	["mails"] = 90673453450080,
	["map-minus"] = 129525760577747,
	["map-pin-check-inside"] = 107130529843809,
	["map-pin-check"] = 118110914690154,
	["map-pin-house"] = 80546885029816,
	["map-pin-minus-inside"] = 79005529692964,
	["map-pin-minus"] = 74518762643623,
	["map-pin-off"] = 82474689391020,
	["map-pin-pen"] = 113515395277504,
	["map-pin-plus-inside"] = 134639656514430,
	["map-pin-plus"] = 91875228967029,
	["map-pin-x-inside"] = 126235934252379,
	["map-pin-x"] = 101085273547316,
	["map-pin"] = 84279202219901,
	["map-pinned"] = 103963788475034,
	["map-plus"] = 129388826743495,
	["map"] = 95107167260947,
	["mars-stroke"] = 131973193186828,
	["mars"] = 111287112372511,
	["martini"] = 82977695401058,
	["maximize-2"] = 73085922906397,
	["maximize"] = 76045941763188,
	["medal"] = 79016002264450,
	["megaphone-off"] = 124280774193935,
	["megaphone"] = 118759541854879,
	["meh"] = 132197867028557,
	["memory-stick"] = 93212591343119,
	["menu"] = 77021539815611,
	["merge"] = 126201866476775,
	["message-circle-code"] = 112865244991651,
	["message-circle-dashed"] = 81525157881897,
	["message-circle-heart"] = 101990756073677,
	["message-circle-more"] = 92856823884663,
	["message-circle-off"] = 134955643890328,
	["message-circle-plus"] = 106562979649273,
	["message-circle-question-mark"] = 107700302759934,
	["message-circle-reply"] = 137071749508334,
	["message-circle-warning"] = 119020096067894,
	["message-circle-x"] = 126843387725536,
	["message-circle"] = 127255077587058,
	["message-square-code"] = 110968863152123,
	["message-square-dashed"] = 107653455516238,
	["message-square-diff"] = 75472190472625,
	["message-square-dot"] = 127806382463916,
	["message-square-heart"] = 75612811742074,
	["message-square-lock"] = 81268215619563,
	["message-square-more"] = 120139782405970,
	["message-square-off"] = 99961019005789,
	["message-square-plus"] = 76934450256199,
	["message-square-quote"] = 116670768629340,
	["message-square-reply"] = 130985622754637,
	["message-square-share"] = 131017005324026,
	["message-square-text"] = 94899503194205,
	["message-square-warning"] = 138432903962261,
	["message-square-x"] = 137285463279462,
	["message-square"] = 83881670383280,
	["messages-square"] = 97532166733358,
	["mic-off"] = 82123034444822,
	["mic-vocal"] = 99082286164362,
	["mic"] = 89640799126523,
	["microchip"] = 73937907669903,
	["microscope"] = 116875530102782,
	["microwave"] = 108411735353008,
	["milestone"] = 101618292325920,
	["milk-off"] = 72388480962742,
	["milk"] = 96221903896918,
	["minimize-2"] = 116269596042539,
	["minimize"] = 121304296213645,
	["minus"] = 118026365011536,
	["monitor-check"] = 86651948439229,
	["monitor-cloud"] = 85931096038318,
	["monitor-cog"] = 94345128715799,
	["monitor-dot"] = 130394010063680,
	["monitor-down"] = 97466933743423,
	["monitor-off"] = 74395526657953,
	["monitor-pause"] = 76002184067562,
	["monitor-play"] = 133018824306217,
	["monitor-smartphone"] = 84335680433378,
	["monitor-speaker"] = 81744810060380,
	["monitor-stop"] = 98708958984757,
	["monitor-up"] = 96035360858377,
	["monitor-x"] = 126265210441423,
	["monitor"] = 72664649203050,
	["moon-star"] = 82782200506348,
	["moon"] = 83380517901735,
	["motorbike"] = 94580787368233,
	["mountain-snow"] = 105315495740588,
	["mountain"] = 73269957566415,
	["mouse-off"] = 75267871697595,
	["mouse-pointer-2-off"] = 104701076865632,
	["mouse-pointer-2"] = 117093892862228,
	["mouse-pointer-ban"] = 106849413057133,
	["mouse-pointer-click"] = 107150227368485,
	["mouse-pointer"] = 72322454962935,
	["mouse"] = 73096068864710,
	["move-3d"] = 103365982054003,
	["move-diagonal-2"] = 117298577948096,
	["move-diagonal"] = 101433481954184,
	["move-down-left"] = 102819433534567,
	["move-down-right"] = 101479760041877,
	["move-down"] = 70510115135583,
	["move-horizontal"] = 88513523439149,
	["move-left"] = 137614740247980,
	["move-right"] = 132455779472989,
	["move-up-left"] = 139079815540148,
	["move-up-right"] = 105885140592646,
	["move-up"] = 84505444262658,
	["move-vertical"] = 86234730730899,
	["move"] = 116138709011735,
	["music-2"] = 134397426600888,
	["music-3"] = 94466120066498,
	["music-4"] = 132459323665838,
	["music"] = 113343203848535,
	["navigation-2-off"] = 116569611780763,
	["navigation-2"] = 81889066747907,
	["navigation-off"] = 87003270290777,
	["navigation"] = 79308213542922,
	["network"] = 127410729922644,
	["newspaper"] = 123479530460544,
	["nfc"] = 76822396542242,
	["non-binary"] = 78442360386235,
	["notebook-pen"] = 140380614761023,
	["notebook-tabs"] = 127371085570083,
	["notebook-text"] = 93061585217270,
	["notebook"] = 136132108664987,
	["notepad-text-dashed"] = 135793446376219,
	["notepad-text"] = 93404682958966,
	["nut-off"] = 78795397311573,
	["nut"] = 127146410705656,
	["octagon-alert"] = 140438367956051,
	["octagon-minus"] = 74720436795421,
	["octagon-pause"] = 103161463909039,
	["octagon-x"] = 90498161006311,
	["octagon"] = 120803515514852,
	["omega"] = 70414080018786,
	["option"] = 100776883894054,
	["orbit"] = 108926136860562,
	["origami"] = 136020626667101,
	["package-2"] = 70394974762575,
	["package-check"] = 102374216055130,
	["package-minus"] = 114492858789692,
	["package-open"] = 132890233237818,
	["package-plus"] = 129261988138366,
	["package-search"] = 95465120894145,
	["package-x"] = 70818501607442,
	["package"] = 97261141732706,
	["paint-bucket"] = 124275586663284,
	["paint-roller"] = 115248074358348,
	["paintbrush-vertical"] = 105151296591292,
	["paintbrush"] = 125572663700289,
	["palette"] = 86350350950064,
	["panda"] = 132509022802512,
	["panel-bottom-close"] = 74287004071159,
	["panel-bottom-dashed"] = 131084651621603,
	["panel-bottom-open"] = 107768659586540,
	["panel-bottom"] = 132127145048511,
	["panel-left-close"] = 126579818823552,
	["panel-left-dashed"] = 75536606374585,
	["panel-left-open"] = 111075816195767,
	["panel-left-right-dashed"] = 110100707973959,
	["panel-left"] = 97419752870313,
	["panel-right-close"] = 139528655524132,
	["panel-right-dashed"] = 94959793877311,
	["panel-right-open"] = 118114419142794,
	["panel-right"] = 116365035443156,
	["panel-top-bottom-dashed"] = 134737235653344,
	["panel-top-close"] = 83578325777808,
	["panel-top-dashed"] = 70522913169237,
	["panel-top-open"] = 137959875507454,
	["panel-top"] = 75838479462875,
	["panels-left-bottom"] = 72996856149149,
	["panels-right-bottom"] = 90659068960726,
	["panels-top-left"] = 79858853850600,
	["paperclip"] = 92088291163453,
	["parentheses"] = 78950955173096,
	["parking-meter"] = 84652733960568,
	["party-popper"] = 111626795712193,
	["pause"] = 74873705394436,
	["paw-print"] = 112218825427601,
	["pc-case"] = 122978648019101,
	["pen-line"] = 109108135755303,
	["pen-off"] = 84807123119438,
	["pen-tool"] = 106145404953445,
	["pen"] = 72037878096321,
	["pencil-line"] = 88392917053533,
	["pencil-off"] = 103330927652832,
	["pencil-ruler"] = 110120288284597,
	["pencil"] = 137986121120732,
	["pentagon"] = 79184802179890,
	["percent"] = 130155041032013,
	["person-standing"] = 125020872044147,
	["philippine-peso"] = 91173798254675,
	["phone-call"] = 70555587592860,
	["phone-forwarded"] = 113269614319737,
	["phone-incoming"] = 82863576359288,
	["phone-missed"] = 130156165198376,
	["phone-off"] = 133318623553383,
	["phone-outgoing"] = 104576478735825,
	["phone"] = 128804946640049,
	["pi"] = 74936036243146,
	["piano"] = 85008880789520,
	["pickaxe"] = 105888023317688,
	["picture-in-picture-2"] = 112803319544468,
	["picture-in-picture"] = 80579597835123,
	["piggy-bank"] = 79498575790721,
	["pilcrow-left"] = 103803000849583,
	["pilcrow-right"] = 104881733911870,
	["pilcrow"] = 139512780392871,
	["pill-bottle"] = 118394692404597,
	["pill"] = 73280534813448,
	["pin-off"] = 127696372451750,
	["pin"] = 120978111007514,
	["pipette"] = 133167932934404,
	["pizza"] = 126964453193501,
	["plane-landing"] = 122555692211889,
	["plane-takeoff"] = 117179478829575,
	["plane"] = 126985561580989,
	["play"] = 135609604299893,
	["plug-2"] = 97912386476366,
	["plug-zap"] = 74506269884055,
	["plug"] = 99782373064495,
	["plus"] = 111774323017047,
	["pocket-knife"] = 134075428063965,
	["pocket"] = 136686762542964,
	["podcast"] = 109577075549215,
	["pointer-off"] = 95488389312794,
	["pointer"] = 92615117311099,
	["popcorn"] = 139446511232750,
	["popsicle"] = 112696318077073,
	["pound-sterling"] = 127482649469130,
	["power-off"] = 118768311012214,
	["power"] = 96479131758775,
	["presentation"] = 106134583757890,
	["printer-check"] = 130273549443689,
	["printer"] = 76080649734247,
	["projector"] = 103281856385283,
	["proportions"] = 130046855997237,
	["puzzle"] = 136837798892463,
	["pyramid"] = 107811442374127,
	["qr-code"] = 105329945723350,
	["quote"] = 103271711590001,
	["rabbit"] = 98580518804206,
	["radar"] = 138528222906635,
	["radiation"] = 104499586848433,
	["radical"] = 132758286926047,
	["radio-receiver"] = 129598303378835,
	["radio-tower"] = 93958663130054,
	["radio"] = 85611589536956,
	["radius"] = 89814505307129,
	["rail-symbol"] = 134295386306962,
	["rainbow"] = 132488862841895,
	["rat"] = 127400975953159,
	["ratio"] = 126369423897295,
	["receipt-cent"] = 91557573925201,
	["receipt-euro"] = 94015722210295,
	["receipt-indian-rupee"] = 89718170439990,
	["receipt-japanese-yen"] = 132472560758851,
	["receipt-pound-sterling"] = 73934967569625,
	["receipt-russian-ruble"] = 105164576936853,
	["receipt-swiss-franc"] = 72503668620116,
	["receipt-text"] = 138483536013737,
	["receipt-turkish-lira"] = 91950765836342,
	["receipt"] = 77877895901792,
	["rectangle-circle"] = 100642423153903,
	["rectangle-ellipsis"] = 112919953980965,
	["rectangle-goggles"] = 98605436666727,
	["rectangle-horizontal"] = 90224199814966,
	["rectangle-vertical"] = 117277050590967,
	["recycle"] = 140417023381961,
	["redo-2"] = 70451039017914,
	["redo-dot"] = 94252981719732,
	["redo"] = 116150342119054,
	["refresh-ccw-dot"] = 106702246753270,
	["refresh-ccw"] = 117913330389477,
	["refresh-cw-off"] = 140179498843054,
	["refresh-cw"] = 138133190015277,
	["refrigerator"] = 102614042652753,
	["regex"] = 100727200791841,
	["remove-formatting"] = 112833162022628,
	["repeat-1"] = 130144534857095,
	["repeat-2"] = 85927537182704,
	["repeat"] = 121886242955173,
	["replace-all"] = 127862728198635,
	["replace"] = 128404082279430,
	["reply-all"] = 71723137343562,
	["reply"] = 109788633497028,
	["rewind"] = 95205297521988,
	["ribbon"] = 94265331526851,
	["rocket"] = 87412317685854,
	["rocking-chair"] = 110420269495360,
	["roller-coaster"] = 112426178972099,
	["rose"] = 126336840238769,
	["rotate-3d"] = 76300551576392,
	["rotate-ccw-key"] = 74976035240976,
	["rotate-ccw-square"] = 90515853170424,
	["rotate-ccw"] = 110116685948665,
	["rotate-cw-square"] = 77095448159303,
	["rotate-cw"] = 84183336178654,
	["route-off"] = 106350402024079,
	["route"] = 89968303228953,
	["router"] = 102130331994471,
	["rows-2"] = 112556185960101,
	["rows-3"] = 117215586961375,
	["rows-4"] = 125646021959055,
	["rss"] = 131789058984793,
	["ruler-dimension-line"] = 70673861371412,
	["ruler"] = 81432445547423,
	["russian-ruble"] = 126357936542156,
	["sailboat"] = 87110567187540,
	["salad"] = 128864507821603,
	["sandwich"] = 104573187458917,
	["satellite-dish"] = 136742443888305,
	["satellite"] = 134967053164645,
	["saudi-riyal"] = 102282769104635,
	["save-all"] = 116946975799440,
	["save-off"] = 87085435778560,
	["save"] = 126116963775616,
	["scale-3d"] = 72414199620352,
	["scale"] = 108203682317477,
	["scaling"] = 122360365318466,
	["scan-barcode"] = 96889457154761,
	["scan-eye"] = 99244790601968,
	["scan-face"] = 109959345069668,
	["scan-heart"] = 106280819776142,
	["scan-line"] = 126544908146540,
	["scan-qr-code"] = 105409149549927,
	["scan-search"] = 80009010551347,
	["scan-text"] = 73702396787766,
	["scan"] = 123104789658180,
	["school"] = 76351530290068,
	["scissors-line-dashed"] = 122237447974173,
	["scissors"] = 118665510911274,
	["screen-share-off"] = 107677572669805,
	["screen-share"] = 85137895705653,
	["scroll-text"] = 97321022666868,
	["scroll"] = 74072101474951,
	["search-check"] = 75442076191356,
	["search-code"] = 117114794592802,
	["search-slash"] = 96483932261041,
	["search-x"] = 137319957522951,
	["search"] = 121018724060431,
	["section"] = 91732188298948,
	["send-horizontal"] = 111734392411664,
	["send-to-back"] = 75340312862253,
	["send"] = 127751956873796,
	["separator-horizontal"] = 84864453699927,
	["separator-vertical"] = 84031801478581,
	["server-cog"] = 138470287250966,
	["server-crash"] = 132810618000212,
	["server-off"] = 114048751507723,
	["server"] = 92188766517878,
	["settings-2"] = 135684703553372,
	["settings"] = 80758916183665,
	["shapes"] = 129989433311409,
	["share-2"] = 71210767962065,
	["share"] = 87340985053299,
	["sheet"] = 134902122480171,
	["shell"] = 140212943563599,
	["shield-alert"] = 114995877719925,
	["shield-ban"] = 108765041044649,
	["shield-check"] = 87354736164608,
	["shield-ellipsis"] = 114794739892123,
	["shield-half"] = 117842634172647,
	["shield-minus"] = 89965059528921,
	["shield-off"] = 133426959132690,
	["shield-plus"] = 100664857995498,
	["shield-question-mark"] = 135722075265150,
	["shield-user"] = 124832775645347,
	["shield-x"] = 73370117343811,
	["shield"] = 110987169760162,
	["ship-wheel"] = 130797795829448,
	["ship"] = 83995100553930,
	["shirt"] = 106579555405966,
	["shopping-bag"] = 71885477293226,
	["shopping-basket"] = 138646411956433,
	["shopping-cart"] = 128420521375441,
	["shovel"] = 102465000512056,
	["shower-head"] = 75884944024117,
	["shredder"] = 122125164414463,
	["shrimp"] = 102625900815307,
	["shrink"] = 90953687918880,
	["shrub"] = 127326280714343,
	["shuffle"] = 132382786975101,
	["sigma"] = 126884244870899,
	["signal-high"] = 130436670012270,
	["signal-low"] = 73674683500458,
	["signal-medium"] = 125003021367019,
	["signal-zero"] = 130045332414754,
	["signal"] = 78424889355261,
	["signature"] = 114402748013000,
	["signpost-big"] = 115780185675001,
	["signpost"] = 106584743791433,
	["siren"] = 134210267818039,
	["skip-back"] = 70466132711334,
	["skip-forward"] = 124844823753990,
	["skull"] = 137726256442333,
	["slack"] = 96089719516736,
	["slash"] = 117792185664263,
	["slice"] = 95810504278179,
	["sliders-horizontal"] = 85538382643347,
	["sliders-vertical"] = 101190569086853,
	["smartphone-charging"] = 102837532613995,
	["smartphone-nfc"] = 82326425754446,
	["smartphone"] = 96623008834511,
	["smile-plus"] = 131981881472144,
	["smile"] = 105880397565283,
	["snail"] = 70904536548363,
	["snowflake"] = 101235206534566,
	["soap-dispenser-droplet"] = 77258480479465,
	["sofa"] = 114427687218324,
	["solar-panel"] = 132448188047921,
	["soup"] = 115092551871618,
	["space"] = 87072088914178,
	["spade"] = 131444449466462,
	["sparkle"] = 111044800239623,
	["sparkles"] = 138635884129147,
	["speaker"] = 96227183003618,
	["speech"] = 87013139446349,
	["spell-check-2"] = 81556731785534,
	["spell-check"] = 91913483031334,
	["spline-pointer"] = 84842840956804,
	["spline"] = 129406685807412,
	["split"] = 105112438805988,
	["spool"] = 124541981347743,
	["spotlight"] = 77571742539344,
	["spray-can"] = 128372039366326,
	["sprout"] = 100091687832508,
	["square-activity"] = 89496630185293,
	["square-arrow-down-left"] = 108194680296901,
	["square-arrow-down-right"] = 99403846801050,
	["square-arrow-down"] = 135962519626588,
	["square-arrow-left"] = 111671474549238,
	["square-arrow-out-down-left"] = 125714881756353,
	["square-arrow-out-down-right"] = 89971003001390,
	["square-arrow-out-up-left"] = 103759986579087,
	["square-arrow-out-up-right"] = 91221896066807,
	["square-arrow-right"] = 113920471701361,
	["square-arrow-up-left"] = 112424670290693,
	["square-arrow-up-right"] = 76602291406940,
	["square-arrow-up"] = 106998604646718,
	["square-asterisk"] = 89186832353625,
	["square-bottom-dashed-scissors"] = 79076980104803,
	["square-chart-gantt"] = 104034017316411,
	["square-check-big"] = 115320390907184,
	["square-check"] = 134682053539509,
	["square-chevron-down"] = 91032307924592,
	["square-chevron-left"] = 73143404829510,
	["square-chevron-right"] = 90612077729930,
	["square-chevron-up"] = 85565910197337,
	["square-code"] = 81604576616881,
	["square-dashed-bottom-code"] = 100354801563230,
	["square-dashed-bottom"] = 101102319625624,
	["square-dashed-kanban"] = 90388067649847,
	["square-dashed-mouse-pointer"] = 121016142178467,
	["square-dashed-top-solid"] = 117157577548540,
	["square-dashed"] = 136905537847606,
	["square-divide"] = 99894657101970,
	["square-dot"] = 116613421354866,
	["square-equal"] = 110283363706707,
	["square-function"] = 86075219551088,
	["square-kanban"] = 114537101260131,
	["square-library"] = 73810931222081,
	["square-m"] = 117662700410577,
	["square-menu"] = 104067089444415,
	["square-minus"] = 116764432015770,
	["square-mouse-pointer"] = 76141850603920,
	["square-parking-off"] = 100857293535141,
	["square-parking"] = 133116656122387,
	["square-pause"] = 86608552787615,
	["square-pen"] = 120239476110475,
	["square-percent"] = 87111930314567,
	["square-pi"] = 75383328781618,
	["square-pilcrow"] = 131854284699367,
	["square-play"] = 108186325238481,
	["square-plus"] = 114713264461873,
	["square-power"] = 129240437805187,
	["square-radical"] = 132645931868292,
	["square-round-corner"] = 104592745113567,
	["square-scissors"] = 110601255612411,
	["square-sigma"] = 113231244246816,
	["square-slash"] = 105477013908757,
	["square-split-horizontal"] = 76095370148660,
	["square-split-vertical"] = 88589192032058,
	["square-square"] = 136555087357875,
	["square-stack"] = 100463396619394,
	["square-star"] = 94506958703720,
	["square-stop"] = 80018708472943,
	["square-terminal"] = 83969264476798,
	["square-user-round"] = 86484997229302,
	["square-user"] = 70771214183445,
	["square-x"] = 125136183850190,
	["square"] = 86304921356806,
	["squares-exclude"] = 102345385822324,
	["squares-intersect"] = 120869602570119,
	["squares-subtract"] = 131484650948795,
	["squares-unite"] = 96673080107843,
	["squircle-dashed"] = 129936702532522,
	["squircle"] = 82426632573807,
	["squirrel"] = 112864252085343,
	["stamp"] = 92370779813368,
	["star-half"] = 117449275562979,
	["star-off"] = 75742832732503,
	["star"] = 136141469398409,
	["step-back"] = 108672750005121,
	["step-forward"] = 126131872136145,
	["stethoscope"] = 122331031702148,
	["sticker"] = 79938203791608,
	["sticky-note"] = 111894074643919,
	["store"] = 90338129673705,
	["stretch-horizontal"] = 87665042192343,
	["stretch-vertical"] = 95265463417122,
	["strikethrough"] = 103417324549613,
	["subscript"] = 74553514785183,
	["sun-dim"] = 129141645592715,
	["sun-medium"] = 130278807964710,
	["sun-moon"] = 75752898854559,
	["sun-snow"] = 112791898014579,
	["sun"] = 110150589884127,
	["sunrise"] = 134705665494098,
	["sunset"] = 75904872203588,
	["superscript"] = 96887696590118,
	["swatch-book"] = 126786244872453,
	["swiss-franc"] = 113497920041625,
	["switch-camera"] = 76841154349737,
	["sword"] = 124448418211665,
	["swords"] = 81872698913435,
	["syringe"] = 123891270479254,
	["table-2"] = 95751552281545,
	["table-cells-merge"] = 95363715175258,
	["table-cells-split"] = 114799086088649,
	["table-columns-split"] = 111011625447949,
	["table-of-contents"] = 135044763275414,
	["table-properties"] = 125062886015372,
	["table-rows-split"] = 96443733673997,
	["table"] = 109109148250737,
	["tablet-smartphone"] = 133680859813404,
	["tablet"] = 128403991264386,
	["tablets"] = 80835787970735,
	["tag"] = 129104970103940,
	["tags"] = 107179263080798,
	["tally-1"] = 115301298241643,
	["tally-2"] = 110363186864027,
	["tally-3"] = 97655344572540,
	["tally-4"] = 102633494371890,
	["tally-5"] = 88031817475886,
	["tangent"] = 123263132981724,
	["target"] = 87563802520297,
	["telescope"] = 91755049143647,
	["tent-tree"] = 76698322463977,
	["tent"] = 109779587826330,
	["terminal"] = 106783148545356,
	["test-tube-diagonal"] = 75662704378840,
	["test-tube"] = 98801015650164,
	["test-tubes"] = 92555361447433,
	["text-align-center"] = 84051028246390,
	["text-align-end"] = 130041738343555,
	["text-align-justify"] = 80279880143030,
	["text-align-start"] = 134489585487649,
	["text-cursor-input"] = 107551944047171,
	["text-cursor"] = 115984654447300,
	["text-initial"] = 129458097472087,
	["text-quote"] = 139278366448736,
	["text-search"] = 92345384671606,
	["text-select"] = 117087320884956,
	["text-wrap"] = 114804318314018,
	["theater"] = 108558145549163,
	["thermometer-snowflake"] = 121876188028425,
	["thermometer-sun"] = 106693240074310,
	["thermometer"] = 106546011492311,
	["thumbs-down"] = 87794009914015,
	["thumbs-up"] = 111137070767020,
	["ticket-check"] = 105428777212507,
	["ticket-minus"] = 78966299769328,
	["ticket-percent"] = 80834774406405,
	["ticket-plus"] = 110086734392189,
	["ticket-slash"] = 89045681172265,
	["ticket-x"] = 88674114109926,
	["ticket"] = 126527071492145,
	["tickets-plane"] = 100367018248695,
	["tickets"] = 135268612687833,
	["timer-off"] = 110916370767271,
	["timer-reset"] = 110052125369932,
	["timer"] = 85473888890506,
	["toggle-left"] = 85887872573050,
	["toggle-right"] = 90411952142550,
	["toilet"] = 80930782432931,
	["tool-case"] = 87533537832522,
	["tornado"] = 88358291515768,
	["torus"] = 70855707283051,
	["touchpad-off"] = 78784008075456,
	["touchpad"] = 74882354908014,
	["tower-control"] = 95937619060532,
	["toy-brick"] = 86293483924633,
	["tractor"] = 103376704722051,
	["traffic-cone"] = 74110220470369,
	["train-front-tunnel"] = 105194827005114,
	["train-front"] = 125237934215370,
	["train-track"] = 77451032453723,
	["tram-front"] = 93315182364998,
	["transgender"] = 135530817673639,
	["trash-2"] = 109843431391323,
	["trash"] = 106723740584310,
	["tree-deciduous"] = 123124389219004,
	["tree-palm"] = 103846705893963,
	["tree-pine"] = 124662547202594,
	["trees"] = 121203841375919,
	["trello"] = 130987241149527,
	["trending-down"] = 139309232226438,
	["trending-up-down"] = 85083293981691,
	["trending-up"] = 81819858538839,
	["triangle-alert"] = 125920361880643,
	["triangle-dashed"] = 124324079103935,
	["triangle-right"] = 116930791412791,
	["triangle"] = 126330486745540,
	["trophy"] = 131545003268773,
	["truck-electric"] = 111873446387359,
	["truck"] = 86662707764771,
	["turkish-lira"] = 114589876174070,
	["turntable"] = 129870346487856,
	["turtle"] = 118295081560334,
	["tv-minimal-play"] = 99201833426972,
	["tv-minimal"] = 100382201729427,
	["tv"] = 135687724791776,
	["twitch"] = 71383308134888,
	["twitter"] = 88791703276842,
	["type-outline"] = 80108627791690,
	["type"] = 133543553793564,
	["umbrella-off"] = 72395143739955,
	["umbrella"] = 127502210274589,
	["underline"] = 123709229216544,
	["undo-2"] = 113885292059932,
	["undo-dot"] = 132055277744844,
	["undo"] = 111258459077271,
	["unfold-horizontal"] = 117128358526398,
	["unfold-vertical"] = 116593025265499,
	["ungroup"] = 106674800451003,
	["university"] = 84652528263642,
	["unlink-2"] = 128131898892572,
	["unlink"] = 139835795227752,
	["unplug"] = 90171381619874,
	["upload"] = 138212042425501,
	["usb"] = 117230058949613,
	["user-check"] = 81775205032725,
	["user-cog"] = 92795491530865,
	["user-lock"] = 78892639693821,
	["user-minus"] = 126976941957511,
	["user-pen"] = 87445472574836,
	["user-plus"] = 118514469915884,
	["user-round-check"] = 118794737621941,
	["user-round-cog"] = 78239503290053,
	["user-round-minus"] = 98944176636447,
	["user-round-pen"] = 108155244324878,
	["user-round-plus"] = 113301899567470,
	["user-round-search"] = 71565774381870,
	["user-round-x"] = 122367980560930,
	["user-round"] = 136485052187963,
	["user-search"] = 101335649828115,
	["user-star"] = 98777846316000,
	["user-x"] = 139748155894754,
	["user"] = 81589895647169,
	["users-round"] = 103005444008339,
	["users"] = 115398113982385,
	["utensils-crossed"] = 109520762270383,
	["utensils"] = 139952569804235,
	["utility-pole"] = 101965541238242,
	["variable"] = 104743088438151,
	["vault"] = 108049164599845,
	["vector-square"] = 86713728565344,
	["vegan"] = 119489190688082,
	["venetian-mask"] = 102636443033920,
	["venus-and-mars"] = 120227752103771,
	["venus"] = 82891342220859,
	["vibrate-off"] = 113446447326246,
	["vibrate"] = 108330910738733,
	["video-off"] = 132239189859305,
	["video"] = 107587444636945,
	["videotape"] = 114816894323398,
	["view"] = 118717253976805,
	["voicemail"] = 134313454010227,
	["volleyball"] = 83889351124153,
	["volume-1"] = 98514588731639,
	["volume-2"] = 89344380902620,
	["volume-off"] = 103047478058767,
	["volume-x"] = 139252359189540,
	["volume"] = 103236289817396,
	["vote"] = 89409762851246,
	["wallet-cards"] = 129728715308337,
	["wallet-minimal"] = 137800448816116,
	["wallet"] = 132331555762628,
	["wallpaper"] = 74682121235494,
	["wand-sparkles"] = 82546429942392,
	["wand"] = 114580617777835,
	["warehouse"] = 78388887451080,
	["washing-machine"] = 104194127573858,
	["watch"] = 130544621618405,
	["waves-ladder"] = 101808619355514,
	["waves"] = 96340135183647,
	["waypoints"] = 102450133666017,
	["webcam"] = 104148487911129,
	["webhook-off"] = 96370548093471,
	["webhook"] = 112812457747322,
	["weight"] = 103860559844854,
	["wheat-off"] = 133294844612307,
	["wheat"] = 85261952080359,
	["whole-word"] = 90111083954485,
	["wifi-cog"] = 110500263326209,
	["wifi-high"] = 81954601342139,
	["wifi-low"] = 138217335635913,
	["wifi-off"] = 74113634330106,
	["wifi-pen"] = 91290205064712,
	["wifi-sync"] = 84043971055177,
	["wifi-zero"] = 124286465246123,
	["wifi"] = 104669375183960,
	["wind-arrow-down"] = 127753987414870,
	["wind"] = 114551690399915,
	["wine-off"] = 108294164302317,
	["wine"] = 115743721332829,
	["workflow"] = 99186544029189,
	["worm"] = 115752311548091,
	["wrench"] = 112148279212860,
	["x"] = 110786993356448,
	["youtube"] = 123663668456341,
	["zap-off"] = 81385483183652,
	["zap"] = 130551565616516,
	["zoom-in"] = 127956924984803,
	["zoom-out"] = 108334162607319,
	["balloon"] = 97489111621526,
	["beef-off"] = 99869959725200,
	["book-search"] = 132585409504950,
	["calendars"] = 130944763042289,
	["cannabis-off"] = 101938500363812,
	["cctv-off"] = 75925370187295,
	["cigarette"] = 137149549886852,
	["circle-pile"] = 116353155251541,
	["cloud-backup"] = 111649579696132,
	["cloud-sync"] = 79393911188593,
	["database-search"] = 92017137080138,
	["ellipse"] = 71559658267482,
	["fingerprint-pattern"] = 80934710831288,
	["fishing-hook"] = 121038780855899,
	["fishing-rod"] = 71754848048049,
	["form"] = 72999643971000,
	["git-merge-conflict"] = 85677801675703,
	["globe-off"] = 77775243585824,
	["globe-x"] = 109268097029296,
	["hd"] = 71682790698278,
	["image"] = 112751259236831,
	["layers-plus"] = 77587765623057,
	["lens-concave"] = 94819631937027,
	["lens-convex"] = 74736504195474,
	["line-dot-right-horizontal"] = 104718593155221,
	["line-style"] = 90176717785772,
	["map-pin-search"] = 89065012915078,
	["message-circle-check"] = 132772297689418,
	["message-square-check"] = 125789987055668,
	["metronome"] = 101991829345965,
	["mirror-rectangular"] = 109046769760336,
	["mirror-round"] = 121534049429097,
	["mouse-left"] = 99144293708743,
	["mouse-right"] = 88331710212594,
	["printer-x"] = 103002721801548,
	["radio-off"] = 80359258046586,
	["road"] = 120251329173530,
	["scooter"] = 100035452787934,
	["search-alert"] = 127597984617505,
	["shelving-unit"] = 80116568514793,
	["shield-cog-corner"] = 111694066132698,
	["shield-cog"] = 129235695057857,
	["sport-shoe"] = 120495992692630,
	["square-arrow-right-enter"] = 138867831495334,
	["square-arrow-right-exit"] = 133688575845430,
	["square-centerline-dashed-horizontal"] = 77780104374341,
	["square-centerline-dashed-vertical"] = 107878435803525,
	["stone"] = 135161057497830,
	["toolbox"] = 85341033903792,
	["towel-rack"] = 125223915620991,
	["user-key"] = 105403041782190,
	["user-round-key"] = 124547549008939,
	["van"] = 122066377022942,
	["waves-arrow-down"] = 129215220911792,
	["waves-arrow-up"] = 102314705716217,
	["weight-tilde"] = 112081212176951,
	["x-line-top"] = 140592656289509,
	["zodiac-aquarius"] = 74560047770362,
	["zodiac-aries"] = 73255859670234,
	["zodiac-cancer"] = 131985162532947,
	["zodiac-capricorn"] = 97859568140652,
	["zodiac-gemini"] = 80997588122992,
	["zodiac-leo"] = 75509406718106,
	["zodiac-libra"] = 113222735060218,
	["zodiac-ophiuchus"] = 129180108892480,
	["zodiac-pisces"] = 95845819440327,
	["zodiac-sagittarius"] = 82651026742181,
	["zodiac-scorpio"] = 113640924054631,
	["zodiac-taurus"] = 123053219704400,
	["zodiac-virgo"] = 99462994613661,
}

local NOTIFY_POSITIONS = { "Bottom Right", "Bottom Left", "Top Right", "Top Left" }
local NOTIFY_SOUNDS = {
	Ping = "rbxasset://sounds/electronicpingshort.wav",
	Click = "rbxasset://sounds/clickfast.wav",
	Switch = "rbxasset://sounds/switch.wav",
	Button = "rbxasset://sounds/button.wav",
	Bass = "rbxasset://sounds/bass.wav",
	Snap = "rbxasset://sounds/snap.mp3",
	Oof = "rbxasset://sounds/uuhhh.mp3",
	Victory = "rbxasset://sounds/victory.wav",
}
local UI_SOUNDS = {
	Open = { "rbxasset://sounds/switch.wav", 1.25, 0.6 },
	Close = { "rbxasset://sounds/switch.wav", 0.8, 0.6 },
	Click = { "rbxasset://sounds/button.wav", 1, 0.5 },
	On = { "rbxasset://sounds/clickfast.wav", 1.3, 0.5 },
	Off = { "rbxasset://sounds/clickfast.wav", 0.8, 0.5 },
	Tab = { "rbxasset://sounds/clickfast.wav", 1, 0.35 },
	Panel = { "rbxasset://sounds/button.wav", 1.4, 0.4 },
}
local BUILTIN_SOUND_ORDER = { "Ping", "Click", "Switch", "Button", "Bass", "Snap", "Oof", "Victory" }
local TweenService = game:GetService("TweenService")

local hex = Color3.fromHex
local THEME_KEYS = { "Background", "Text", "Muted", "Slider", "Toggle", "Dialog" }
local THEME_NAMES = { "Dark", "Liquid Glass", "Catppuccin", "Tokyo Night", "Dracula", "Nord", "Rose Pine", "Custom" }

local function palette(background, textColor, muted, toggle, slider, dialog)
	return {
		Background = hex(background), Text = hex(textColor), Muted = hex(muted), Toggle = hex(toggle),
		Slider = hex(slider), Dialog = hex(dialog), Rim = 0.88, Sheen = 1, Glow = 0.45, Glass = false,
	}
end

local Themes = {
	["Dark"] = palette("101010", "FFFFFF", "a1a1aa", "33C759", "0091FF", "1a1a1a"),
	["Liquid Glass"] = palette("0b0b0d", "FFFFFF", "d4d4d8", "34d399", "d4d4d8", "1c1c1f"),
	["Catppuccin"] = palette("1e1e2e", "cdd6f4", "a6adc8", "a6e3a1", "cba6f7", "313244"),
	["Tokyo Night"] = palette("1a1b26", "c0caf5", "7982a9", "9ece6a", "7aa2f7", "24283b"),
	["Dracula"] = palette("282a36", "f8f8f2", "9ea8c7", "50fa7b", "bd93f9", "343746"),
	["Nord"] = palette("2e3440", "eceff4", "aab4c5", "a3be8c", "88c0d0", "3b4252"),
	["Rose Pine"] = palette("191724", "e0def4", "908caa", "9ccfd8", "ebbcba", "26233a"),
}
local glass = Themes["Liquid Glass"]
glass.Rim, glass.Sheen, glass.Glow, glass.Glass = 0.1, 0.88, 0.78, true
Themes.Custom = table.clone(Themes.Dark)
local WHITE = Color3.new(1, 1, 1)

local function tween(o, props, t, style, direction)
	local tw = TweenService:Create(o, TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function isPress(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

local function isMove(i)
	return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
end

local function call(fn, ...)
	if fn then task.spawn(fn, ...) end
end

local Library = {}

function Library:CreateWindow(config)
	config = config or {}
	local env = typeof(getgenv) == "function" and getgenv() or _G
	local root = tostring(config.Folder or "NovaUI"):gsub("[^%w%-_ ]", "")
	if root == "" then root = "NovaUI" end
	local envKey = "NovaWindow_" .. root
	local THEME_FILE = root .. "/theme.json"
	local DEFAULT_THEME_FILE = root .. "/default_theme.txt"
	local SOUND_FOLDER = root .. "/sounds"
	local configFolder = root .. "/configs"
	if env[envKey] then
		pcall(function() env[envKey]:Destroy(true) end)
		env[envKey] = nil
	end

	local saved = false
	pcall(function()
		if not (isfile and isfile(THEME_FILE)) then return end
		local data = HttpService:JSONDecode(readfile(THEME_FILE))
		Themes.Custom = table.clone(data.Glass and Themes["Liquid Glass"] or Themes.Dark)
		for _, key in ipairs(THEME_KEYS) do
			Themes.Custom[key] = hex(data[key])
		end
		saved = true
	end)

	local defaultTheme
	pcall(function()
		if isfile and isfile(DEFAULT_THEME_FILE) then defaultTheme = readfile(DEFAULT_THEME_FILE) end
	end)

	local Window, connections, tabs = {}, {}, {}
	local cleanups = {}
	local activeCount = 0
	local hudBackgrounds, islands = {}, {}
	local themeListeners = {}
	local themeName = Themes[config.Theme] and config.Theme or Themes[defaultTheme] and defaultTheme or saved and "Custom" or "Dark"
	local bindings, redraws = {}, {}

	local function theme()
		return Themes[themeName]
	end

	local function paint(obj, prop, key)
		if key == "White" then
			obj[prop] = WHITE
			return
		end
		obj[prop] = theme()[key]
		table.insert(bindings, { obj, prop, key })
	end

	local function connect(signal, fn)
		local c = signal:Connect(fn)
		table.insert(connections, c)
	end

	local function create(class, props, parent)
		local i = Instance.new(class)
		if i:IsA("GuiObject") then i.BorderSizePixel = 0 end
		for k, v in pairs(props or {}) do i[k] = v end
		i.Parent = parent
		return i
	end

	local function corner(parent, radius)
		return create("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
	end

	local function squircle(parent, radius, key, transparency, props, clickable)
		local f = create(clickable and "TextButton" or "Frame", { BackgroundTransparency = transparency or 0 }, parent)
		if clickable then
			f.AutoButtonColor = false
			f.Text = ""
		end
		for k, v in pairs(props or {}) do f[k] = v end
		corner(f, radius)
		paint(f, "BackgroundColor3", key)
		return f
	end

	local function outline(parent, radius, transparency)
		return create("UIStroke", {
			Color = WHITE, Transparency = transparency or 0.9, Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, parent)
	end

	local function text(parent, value, size, props, key)
		local t = create("TextLabel", {
			BackgroundTransparency = 1, Text = value, TextSize = size,
			Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		for k, v in pairs(props or {}) do t[k] = v end
		paint(t, "TextColor3", key or "Text")
		return t
	end

	local function icon(parent, name, size, props, key, fallback)
		local id = ICONS[name]
		if not id then
			return text(parent, fallback or "", size, props, key)
		end
		local i = create("ImageLabel", { BackgroundTransparency = 1, Image = "rbxassetid://" .. id }, parent)
		for k, v in pairs(props or {}) do
			if k ~= "TextXAlignment" then i[k] = v end
		end
		paint(i, "ImageColor3", key or "Text")
		return i
	end

	local function centered(size, x, y)
		return {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(x.Scale, x.Offset, y.Scale, y.Offset),
			Size = UDim2.fromOffset(size, size), TextXAlignment = Enum.TextXAlignment.Center,
		}
	end

	local uiSoundsOn, uiVolume = config.UISounds ~= false, 0.5
	local uiSounds = {}
	local function playUI(kind)
		if not uiSoundsOn then return end
		local def = UI_SOUNDS[kind]
		if not def then return end
		local snd = uiSounds[kind]
		if not snd then
			snd = create("Sound", { Name = root .. "UI" .. kind, SoundId = def[1], PlaybackSpeed = def[2] }, SoundService)
			uiSounds[kind] = snd
		end
		snd.Volume = def[3] * uiVolume * 2
		SoundService:PlayLocalSound(snd)
	end

	function Window:SetUISounds(on)
		uiSoundsOn = on == true
	end

	function Window:SetUIVolume(volume)
		uiVolume = math.clamp(volume, 0, 1)
	end

	local function drag(handle, start, move, stop)
		local active, origin
		connect(handle.InputBegan, function(i)
			if isPress(i) then
				active, origin = true, i.Position
				start(i.Position)
			end
		end)
		connect(UIS.InputChanged, function(i)
			if active and isMove(i) then move(i.Position, i.Position - origin) end
		end)
		connect(UIS.InputEnded, function(i)
			if active and isPress(i) then
				active = false
				if stop then stop() end
			end
		end)
	end

	local parent = typeof(gethui) == "function" and gethui()
		or Players.LocalPlayer:WaitForChild("PlayerGui")
	local old = parent:FindFirstChild(root)
	if old then old:Destroy() end
	local gui = create("ScreenGui", {
		Name = root, ResetOnSpawn = false, IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
	}, parent)

	local W, H = 600, 430
	local main = create("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1, Active = true, GroupTransparency = 1,
	}, gui)
	local background = squircle(main, 26, "Background", 0, { Size = UDim2.fromScale(1, 1) })
	corner(main, 26)
	local sheen = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BackgroundTransparency = theme().Sheen }, main)
	corner(sheen, 26)
	create("UIGradient", {
		Rotation = 70,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.85), NumberSequenceKeypoint.new(1, 0.4),
		}),
	}, sheen)
	local gloss = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, Visible = theme().Glass }, main)
	corner(gloss, 26)
	create("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.1, 0.9), NumberSequenceKeypoint.new(0.35, 0.97),
			NumberSequenceKeypoint.new(0.8, 0.99), NumberSequenceKeypoint.new(1, 0.9),
		}),
	}, gloss)
	local rim = outline(main, 26, theme().Rim)
	local rimGradient = create("UIGradient", {
		Enabled = theme().Glass,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.92), NumberSequenceKeypoint.new(0.5, 0.05),
			NumberSequenceKeypoint.new(0.75, 0.92), NumberSequenceKeypoint.new(1, 0),
		}),
	}, rim)
	TweenService:Create(rimGradient, TweenInfo.new(9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()

	local scale = create("UIScale", {}, main)
	local function fitValue()
		local v = gui.AbsoluteSize
		if v.X > 0 then return math.min(1, (v.X - 24) / W, (v.Y - 24) / H) end
		return 1
	end
	connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function() scale.Scale = fitValue() end)

	local top = create("Frame", { Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1, Active = true }, main)
	text(top, config.Title or "Nova Hub", 18, {
		Position = UDim2.fromOffset(20, 11), Size = UDim2.new(1, -120, 0, 20), Font = Enum.Font.BuilderSansBold,
	})
	text(top, config.Author or "", 13, {
		Position = UDim2.fromOffset(20, 31), Size = UDim2.new(1, -120, 0, 16),
	}, "Muted")

	local function spring(obj, stiffness, damping)
		local anchor = obj.Position
		local position, velocity, goal = Vector2.zero, Vector2.zero, nil
		local function apply()
			obj.Position = UDim2.new(anchor.X.Scale, position.X, anchor.Y.Scale, position.Y)
		end
		connect(RunService.RenderStepped, function(dt)
			if not goal then return end
			local steps = math.clamp(math.ceil(dt * 240), 1, 16)
			local h = dt / steps
			for _ = 1, steps do
				velocity += ((goal - position) * stiffness - velocity * damping) * h
				position += velocity * h
			end
			if (goal - position).Magnitude < 0.05 and velocity.Magnitude < 0.5 then
				position, velocity = goal, Vector2.zero
				apply()
				goal = nil
				return
			end
			apply()
		end)
		return {
			to = function(v) goal = v end,
			snap = function(v)
				position, velocity, goal = v, Vector2.zero, nil
				apply()
			end,
			get = function() return position end,
		}
	end

	local mainSpring = spring(main, 625, 50)
	local start
	drag(top, function()
		start = mainSpring.get()
	end, function(_, d)
		mainSpring.to(start + Vector2.new(d.X, d.Y))
	end)

	local function topButton(name, symbol, offset)
		local b = squircle(top, 10, "White", 1, {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, offset, 0.5, 0), Size = UDim2.fromOffset(32, 32),
		}, true)
		local s = create("UIScale", {}, b)
		icon(b, name, 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Muted", symbol)
		connect(b.MouseEnter, function()
			tween(b, { BackgroundTransparency = 0.88 })
			tween(s, { Scale = 1.12 }, 0.3, Enum.EasingStyle.Back)
		end)
		connect(b.MouseLeave, function()
			tween(b, { BackgroundTransparency = 1 })
			tween(s, { Scale = 1 })
		end)
		return b
	end
	local closeButton, minButton = topButton("x", "×", -28), topButton("minus", "–", -64)

	local function scroller(position, size, pad, gap)
		local s = create("ScrollingFrame", {
			Position = position, Size = size, BackgroundTransparency = 1, ScrollBarThickness = 0,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, main)
		create("UIPadding", {
			PaddingLeft = UDim.new(0, pad), PaddingRight = UDim.new(0, pad),
			PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, pad),
		}, s)
		create("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, s)
		return s
	end

	local side = scroller(UDim2.fromOffset(0, 58), UDim2.new(0, 170, 1, -62), 10, 4)
	local current

	local popups = {}
	local catcher = create("TextButton", {
		Position = UDim2.fromOffset(0, 58), Size = UDim2.new(1, 0, 1, -58),
		BackgroundTransparency = 1, Text = "", ZIndex = 19, Visible = false,
	}, main)
	local function closePopup(level)
		local anyOpen = false
		for _, item in ipairs(popups) do
			if item.level >= (level or 1) then item.close() end
			anyOpen = anyOpen or item.open
		end
		catcher.Visible = anyOpen
	end
	connect(catcher.Activated, function() closePopup(1) end)

	local function popup(button, title, width, level, edge)
		local item = { level = level, open = false, offset = Vector2.zero }
		local panel = create("CanvasGroup", {
			Size = UDim2.fromOffset(width, 100), ZIndex = 20 + level, Visible = false, GroupTransparency = 1,
		}, gui)
		paint(panel, "BackgroundColor3", "Dialog")
		corner(panel, 16)
		local border = outline(panel, 16, 0.82)
		local panelScale = create("UIScale", {}, panel)
		local sink = create("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 0 }, panel)
		connect(sink.Activated, function() closePopup(level + 1) end)
		text(panel, title, 14, {
			Position = UDim2.fromOffset(14, 10), Size = UDim2.new(1, -28, 0, 18), Font = Enum.Font.BuilderSansBold,
		})
		local handle = create("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "" }, panel)
		local holder = create("ScrollingFrame", {
			Position = UDim2.fromOffset(8, 34), Size = UDim2.new(1, -16, 1, -42), BackgroundTransparency = 1,
			ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, panel)
		local layout = create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, holder)
		item.holder, item.frame = holder, panel

		local function geometry()
			local k = math.max(scale.Scale, 0.01)
			local h = math.clamp(layout.AbsoluteContentSize.Y / math.max(panelScale.Scale, 0.01) + 44, 60, 320)
			local view, origin = gui.AbsoluteSize, gui.AbsolutePosition
			local x = edge.AbsolutePosition.X + edge.AbsoluteSize.X - origin.X + 8
			if x + width * k > view.X - 8 then
				x = math.max(button.AbsolutePosition.X - origin.X - width * k - 8, 8)
			end
			local y = math.clamp(button.AbsolutePosition.Y - origin.Y - 6, 8, math.max(view.Y - h * k - 8, 8))
			return UDim2.fromOffset(x + item.offset.X, y + item.offset.Y), UDim2.fromOffset(width, h)
		end
		connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			if item.open then
				local position, size = geometry()
				tween(panel, { Position = position, Size = size }, 0.35)
			end
		end)

		local dragFrom
		drag(handle, function()
			dragFrom = item.offset
		end, function(_, d)
			item.offset = dragFrom + Vector2.new(d.X, d.Y)
			panel.Position = (geometry())
		end)

		function item.follow()
			if not item.open then return end
			local at = edge.AbsolutePosition
			if at ~= item.at then
				item.at = at
				panel.Position = geometry()
			end
		end

		function item.close()
			if not item.open then return end
			item.open = false
			tween(border, { Transparency = 1 }, 0.07)
			if item.onToggle then item.onToggle(false) end
			tween(panel, { GroupTransparency = 1, Position = panel.Position - UDim2.fromOffset(18, 0) }, 0.25)
			task.delay(0.25, function()
				if not item.open then panel.Visible = false end
			end)
		end

		function item.show()
			closePopup(level)
			item.offset = Vector2.zero
			item.open = true
			catcher.Visible = true
			if item.onToggle then item.onToggle(true) end
			holder.CanvasPosition = Vector2.zero
			panelScale.Scale = scale.Scale
			panel.Visible = true
			border.Transparency = 1
			tween(border, { Transparency = 0.82 }, 0.35)
			item.at = edge.AbsolutePosition
			local position, size = geometry()
			panel.Size = size
			panel.Position = position - UDim2.fromOffset(28, 0)
			panelScale.Scale = scale.Scale * 0.95
			tween(panel, { Position = position, GroupTransparency = 0 }, 0.45)
			tween(panelScale, { Scale = scale.Scale }, 0.45)
		end

		table.insert(popups, item)
		return item
	end

	connect(RunService.RenderStepped, function()
		for _, item in ipairs(popups) do item.follow() end
	end)

	local flags, flagOrder = {}, {}
	local function register(o, path, get, set, late)
		if o.Flag == false then return end
		local key = o.Flag or (path .. "/" .. tostring(o.Title))
		local base, n = key, 1
		while flags[key] do
			n += 1
			key = base .. "#" .. n
		end
		flags[key] = { get = get, set = set, late = late }
		table.insert(flagOrder, key)
	end

	local function select(tab)
		if current == tab then return end
		current = tab
		for _, t in ipairs(tabs) do
			local on = t == tab
			t.page.Visible = on
			tween(t.button, { BackgroundTransparency = on and 0.88 or 1 })
			tween(t.label, { TextTransparency = on and 0 or 0.45, Position = UDim2.fromOffset(t.x + (on and 4 or 0), 0) }, 0.3)
		end
		tab.page.Position = UDim2.fromOffset(132, 58)
		tween(tab.page, { Position = UDim2.fromOffset(170, 58) }, 0.4)
		for i, s in ipairs(tab.cards) do
			s.Scale = 0.9
			task.delay((i - 1) * 0.035, tween, s, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
		end
	end

	function Window:Tab(info)
		local Tab = {}
		local page = scroller(UDim2.fromOffset(170, 58), UDim2.new(1, -174, 1, -62), 10, 7)
		page.Visible = false

		local tabButton = squircle(side, 12, "White", 1, { Size = UDim2.new(1, 0, 0, 36), LayoutOrder = #tabs }, true)
		local labelX = 12
		if info.Icon then
			labelX = 38
			icon(tabButton, info.Icon, 17, centered(17, UDim.new(0, 23), UDim.new(0.5, 0)))
		end
		local tabLabel = text(tabButton, info.Title, 15, {
			Position = UDim2.fromOffset(labelX, 0), Size = UDim2.new(1, -labelX - 8, 1, 0), TextTransparency = 0.45,
		})
		local entry = { page = page, button = tabButton, label = tabLabel, cards = {}, x = labelX }
		table.insert(tabs, entry)
		connect(tabButton.Activated, function()
			playUI("Tab")
			select(entry)
		end)

		local function build(Target, container, cards, level, edge, path)
		local order = 0
		local target = container

		local function card(o, rightSpace, extra)
			order += 1
			local head = o.Desc and 56 or 44
			local c = squircle(target, 16, "White", 0.94, {
				Size = UDim2.new(1, 0, 0, head + (extra or 0)), LayoutOrder = order, ClipsDescendants = true,
			})
			local s = create("UIScale", {}, c)
			table.insert(cards, s)
			outline(c, 16, 0.93)
			local x = 14
			if o.Icon then
				x = 44
				icon(c, o.Icon, 18, centered(18, UDim.new(0, 23), UDim.new(0, head / 2)))
			end
			text(c, o.Title, 15, { Position = UDim2.fromOffset(x, o.Desc and 10 or 12), Size = UDim2.new(1, -x - 14 - rightSpace, 0, 20) })
			if o.Desc then
				text(c, o.Desc, 13, { Position = UDim2.fromOffset(x, 30), Size = UDim2.new(1, -x - 14 - rightSpace, 0, 16) }, "Muted")
			end
			return c, head, s
		end

		local function hit(c, height, s)
			local b = create("TextButton", { Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1, Text = "" }, c)
			connect(b.MouseEnter, function() tween(c, { BackgroundTransparency = 0.89 }) end)
			connect(b.MouseLeave, function()
				tween(c, { BackgroundTransparency = 0.94 })
				tween(s, { Scale = 1 })
			end)
			connect(b.MouseButton1Down, function() tween(s, { Scale = 0.97 }, 0.1) end)
			connect(b.MouseButton1Up, function() tween(s, { Scale = 1 }, 0.35, Enum.EasingStyle.Back) end)
			return b
		end

		function Target:Section(o)
			local open = o.Open ~= false
			order += 1
			local header = create("TextButton", {
				Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", LayoutOrder = order,
			}, container)
			text(header, o.Title, 17, { Size = UDim2.new(1, -30, 1, 0), Font = Enum.Font.BuilderSansBold })
			local at = centered(16, UDim.new(1, -16), UDim.new(0.5, 0))
			local down = icon(header, "chevron-down", 16, at, "Muted", "v")
			local right = icon(header, "chevron-right", 16, at, "Muted", ">")

			order += 1
			local wrapper = create("Frame", {
				Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = order,
			}, container)
			local body = create("Frame", {
				Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, 0), BackgroundTransparency = 1,
			}, wrapper)
			local gap = 7
			create("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, body)

			local function height()
				local total = 0
				for _, child in ipairs(body:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible then
						total += child.Size.Y.Offset + gap
					end
				end
				return math.max(total - gap, 0) + 2
			end
			local animating = 0
			local function follow()
				if open and animating == 0 then
					wrapper.Size = UDim2.new(1, 0, 0, height())
				end
			end
			connect(body.ChildAdded, function(child)
				if not child:IsA("GuiObject") then return end
				connect(child:GetPropertyChangedSignal("Size"), follow)
				follow()
			end)
			connect(body.ChildRemoved, follow)

			local function setOpen(v, instant)
				open = v
				down.Visible, right.Visible = open, not open
				animating += 1
				local mine = animating
				if open then wrapper.Visible = true end
				local goal = UDim2.new(1, 0, 0, open and height() or 0)
				if instant then
					wrapper.Size = goal
				else
					tween(wrapper, { Size = goal }, 0.35)
				end
				task.delay(instant and 0 or 0.36, function()
					if mine ~= animating then return end
					animating = 0
					if open then follow() else wrapper.Visible = false end
				end)
			end
			connect(header.Activated, function()
				playUI("Click")
				setOpen(not open)
			end)
			setOpen(open, true)
			target = body

			local api = {}
			function api:SetOpen(v)
				setOpen(v == true)
			end
			return api
		end

		function Target:Button(o)
			local c, head, s = card(o, 30)
			local arrow = icon(c, "chevron-right", 18, {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(18, 18),
			}, "Muted", "›")
			local b = hit(c, head, s)
			connect(b.MouseEnter, function() tween(arrow, { Position = UDim2.new(1, -9, 0.5, 0) }) end)
			connect(b.MouseLeave, function() tween(arrow, { Position = UDim2.new(1, -14, 0.5, 0) }) end)
			connect(b.Activated, function()
				playUI("Click")
				c.BackgroundTransparency = 0.75
				tween(c, { BackgroundTransparency = 0.94 }, 0.5)
				call(o.Callback)
			end)
		end

		function Target:Toggle(o)
			local state = o.Value == true
			local c, head, s = card(o, 56)
			local track = squircle(c, 13, "White", 0.83, {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(44, 26),
			})
			local knob = squircle(track, 11, "White", 0, { Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(2, 2) })
			local function draw(animate)
				tween(track, { BackgroundColor3 = state and theme().Toggle or WHITE, BackgroundTransparency = state and 0 or 0.83 })
				if animate then
					tween(knob, { Size = UDim2.fromOffset(30, 22), Position = UDim2.fromOffset(state and 12 or 2, 2) }, 0.14)
					task.delay(0.12, function()
						tween(knob, { Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(state and 20 or 2, 2) }, 0.35, Enum.EasingStyle.Back)
					end)
				else
					knob.Position = UDim2.fromOffset(state and 20 or 2, 2)
				end
			end
			table.insert(redraws, function() draw(false) end)
			local api = {}
			function api:Set(v)
				state = v == true
				draw(true)
				call(o.Callback, state)
			end
			connect(hit(c, head, s).Activated, function()
				playUI(state and "Off" or "On")
				api:Set(not state)
			end)
			table.insert(cleanups, function() if state then api:Set(false) end end)
			register(o, path, function() return state end, function(v)
				if (v == true) ~= state then api:Set(v == true) end
			end, true)
			draw(false)
			if state then call(o.Callback, true) end
			return api
		end

		function Target:Slider(o)
			local min, max, step = o.Value.Min, o.Value.Max, o.Step or 1
			local value = o.Value.Default or min
			local c, head = card(o, 60, 20)
			local number = text(c, tostring(value), 14, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 12), Size = UDim2.fromOffset(56, 20),
				TextXAlignment = Enum.TextXAlignment.Right,
			}, "Muted")
			local track = squircle(c, 3, "White", 0.86, { Position = UDim2.fromOffset(14, head), Size = UDim2.new(1, -28, 0, 6) })
			local fill = squircle(track, 3, "Slider", 0, { Size = UDim2.fromScale((value - min) / (max - min), 1) })
			local knob = squircle(fill, 8, "White", 0, {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(16, 16),
			})
			local knobScale = create("UIScale", {}, knob)
			local area = create("TextButton", {
				Position = UDim2.fromOffset(0, head - 12), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "",
			}, c)
			local function set(v)
				v = math.clamp(min + math.floor((v - min) / step + 0.5) * step, min, max)
				tween(fill, { Size = UDim2.fromScale((v - min) / math.max(max - min, 1), 1) }, 0.12)
				number.Text = tostring(v)
				if v ~= value then
					value = v
					call(o.Callback, v)
				end
			end
			local function update(p)
				local a = math.clamp((p.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
				set(min + (max - min) * a)
			end
			drag(area, function(p)
				container.ScrollingEnabled = false
				tween(knobScale, { Scale = 1.4 }, 0.25, Enum.EasingStyle.Back)
				update(p)
			end, update, function()
				container.ScrollingEnabled = true
				tween(knobScale, { Scale = 1 })
			end)
			local api = {}
			function api:Set(v)
				set(v)
			end
			function api:SetRange(newMin, newMax, v)
				min, max = newMin, newMax
				set(v or value)
			end
			register(o, path, function() return value end, function(v)
				if type(v) == "number" then set(v) end
			end)
			return api
		end

		function Target:Dropdown(o)
			local open = false
			local values = o.Values or {}
			local selected = o.Value or values[1] or "-"
			local c, head, s = card(o, 140)
			local down = icon(c, "chevron-down", 16, centered(16, UDim.new(1, -22), UDim.new(0, head / 2)), "Muted", "v")
			local up = icon(c, "chevron-up", 16, centered(16, UDim.new(1, -22), UDim.new(0, head / 2)), "Muted", "^")
			up.Visible = false
			local label = text(c, selected, 14, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 0), Size = UDim2.fromOffset(150, head),
				TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
			}, "Muted")
			local rows = {}
			local function setOpen(v)
				open = v
				up.Visible, down.Visible = open, not open
				tween(c, { Size = UDim2.new(1, 0, 0, open and head + #values * 36 + 6 or head) }, 0.4)
				for i, row in ipairs(rows) do
					if open then
						row.Position = UDim2.fromOffset(40, head + (i - 1) * 36)
						task.delay(i * 0.03, tween, row, { Position = UDim2.fromOffset(8, head + (i - 1) * 36) }, 0.35)
					end
				end
			end
			local function choose(option)
				selected = option
				label.Text = option
				call(o.Callback, option)
			end
			local function fill()
				for _, row in ipairs(rows) do row:Destroy() end
				table.clear(rows)
				for i, option in ipairs(values) do
					local row = squircle(c, 10, "White", 0.95, {
						Position = UDim2.fromOffset(8, head + (i - 1) * 36), Size = UDim2.new(1, -16, 0, 32),
					}, true)
					text(row, option, 14, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0) })
					connect(row.MouseEnter, function() tween(row, { BackgroundTransparency = 0.86 }) end)
					connect(row.MouseLeave, function() tween(row, { BackgroundTransparency = 0.95 }) end)
					connect(row.Activated, function()
						playUI("Click")
						setOpen(false)
						choose(option)
					end)
					table.insert(rows, row)
				end
			end
			fill()
			connect(hit(c, head, s).Activated, function()
				playUI("Panel")
				setOpen(not open)
			end)

			local api = {}
			function api:Show(value)
				selected = value
				label.Text = value
			end
			function api:Set(value)
				choose(value)
			end
			function api:Get()
				return selected
			end
			function api:Refresh(newValues)
				values = newValues
				if not table.find(values, selected) then
					selected = values[1] or "-"
					label.Text = selected
				end
				fill()
				setOpen(false)
			end
			register(o, path, function() return selected end, function(v)
				if table.find(values, v) then choose(v) end
			end)
			return api
		end

		function Target:ColorPicker(o)
			local hue, sat, val = o.Value:ToHSV()
			local c, head = card(o, 130)
			local holder = squircle(c, 8, "White", 0.92, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 0, (head - 28) / 2), Size = UDim2.fromOffset(82, 28),
			})
			local box = create("TextBox", {
				Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0), BackgroundTransparency = 1,
				Text = "", PlaceholderText = "#FFFFFF", TextSize = 13, Font = Enum.Font.Code,
				ClearTextOnFocus = false, ClipsDescendants = true,
			}, holder)
			paint(box, "TextColor3", "Text")
			paint(box, "PlaceholderColor3", "Muted")
			local swatch = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, (head - 28) / 2),
				Size = UDim2.fromOffset(28, 28), AutoButtonColor = false, Text = "",
			}, c)
			corner(swatch, 8)
			outline(swatch, 8, 0.7)

			local pop = popup(swatch, o.Title, 250, level, edge)
			local area = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 152) }, pop.holder)
			local square = create("Frame", { Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -46, 0, 140) }, area)
			corner(square, 8)
			local white = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE }, square)
			corner(white, 8)
			create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
			local black = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0) }, square)
			corner(black, 8)
			create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, black)
			local cursor = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 3,
			}, square)
			corner(cursor, 6)
			create("UIStroke", { Color = WHITE, Thickness = 2 }, cursor)

			local bar = create("Frame", {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6),
				Size = UDim2.fromOffset(22, 140), BackgroundColor3 = WHITE,
			}, area)
			corner(bar, 8)
			local keys = {}
			for i = 0, 6 do
				table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 1, 1)))
			end
			create("UIGradient", { Color = ColorSequence.new(keys), Rotation = 90 }, bar)
			local marker = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, 6, 0, 5), BackgroundColor3 = WHITE,
			}, bar)
			corner(marker, 3)
			create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.5 }, marker)

			local function color()
				return Color3.fromHSV(hue, sat, val)
			end
			local function render(keepText)
				local value = color()
				swatch.BackgroundColor3 = value
				square.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
				cursor.Position = UDim2.fromScale(sat, 1 - val)
				marker.Position = UDim2.fromScale(0.5, hue)
				if not keepText then box.Text = "#" .. value:ToHex():upper() end
			end
			local function assign(value, keepText)
				hue, sat, val = value:ToHSV()
				render(keepText)
				call(o.Callback, value)
			end
			local function parse(value)
				local digits = value:gsub("[%s#]", "")
				if #digits == 3 then
					digits = digits:gsub("%x", "%0%0")
				end
				if #digits == 6 and digits:match("^%x+$") then
					return Color3.fromHex(digits)
				end
				return nil
			end

			local function pick(target, apply)
				local press = create("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 4 }, target)
				local function update(p)
					apply(
						math.clamp((p.X - target.AbsolutePosition.X) / math.max(target.AbsoluteSize.X, 1), 0, 1),
						math.clamp((p.Y - target.AbsolutePosition.Y) / math.max(target.AbsoluteSize.Y, 1), 0, 1)
					)
					render()
					call(o.Callback, color())
				end
				drag(press, function(p)
					pop.holder.ScrollingEnabled = false
					update(p)
				end, update, function()
					pop.holder.ScrollingEnabled = true
				end)
			end
			pick(square, function(x, y) sat, val = x, 1 - y end)
			pick(bar, function(_, y) hue = math.min(y, 0.999) end)

			connect(box.Focused, function()
				task.defer(function()
					box.SelectionStart = 1
					box.CursorPosition = #box.Text + 1
				end)
			end)
			connect(box:GetPropertyChangedSignal("Text"), function()
				if not box:IsFocused() or #box.Text:gsub("[%s#]", "") ~= 6 then return end
				local value = parse(box.Text)
				if value then assign(value, true) end
			end)
			connect(box.FocusLost, function()
				local value = parse(box.Text)
				if value and value:ToHex() ~= color():ToHex() then
					assign(value)
				else
					render()
				end
			end)
			connect(swatch.Activated, function()
				playUI("Panel")
				if pop.open then
					closePopup(level)
				else
					pop.show()
				end
			end)
			render()

			local api = {}
			function api:Show(value)
				if value:ToHex() == color():ToHex() then return end
				hue, sat, val = value:ToHSV()
				render()
			end
			function api:Set(value)
				assign(value)
			end
			function api:Get()
				return color()
			end
			register(o, path, function() return { color = color():ToHex() } end, function(v)
				if type(v) == "table" and v.color then assign(hex(v.color)) end
			end)
			return api
		end

		function Target:Input(o)
			local c, head = card(o, 160)
			local holder = squircle(c, 10, "White", 0.92, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, (head - 30) / 2), Size = UDim2.fromOffset(150, 30),
			})
			local box = create("TextBox", {
				Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0), BackgroundTransparency = 1,
				Text = "", PlaceholderText = o.Placeholder or "...", TextSize = 14, Font = Enum.Font.BuilderSansMedium,
				ClearTextOnFocus = false, ClipsDescendants = true,
			}, holder)
			paint(box, "TextColor3", "Text")
			paint(box, "PlaceholderColor3", "Muted")
			connect(box.Focused, function() tween(holder, { BackgroundTransparency = 0.82, Size = UDim2.fromOffset(180, 30) }) end)
			connect(box.FocusLost, function()
				tween(holder, { BackgroundTransparency = 0.92, Size = UDim2.fromOffset(150, 30) })
				call(o.Callback, box.Text)
			end)
			local api = {}
			function api:Set(value)
				box.Text = tostring(value)
				call(o.Callback, box.Text)
			end
			function api:Get()
				return box.Text
			end
			register(o, path, function() return box.Text end, function(v)
				if v ~= box.Text then api:Set(v) end
			end)
			return api
		end

		function Target:Module(o)
			local state = false
			local c, head, s = card(o, 52)
			local glow = squircle(c, 16, "Slider", 1, { Size = UDim2.new(1, 0, 0, head), ZIndex = 0 })
			local b = hit(c, head, s)
			local gear = squircle(c, 10, "White", 0.9, {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -29, 0, head / 2), Size = UDim2.fromOffset(34, 34),
			}, true)
			gear.Visible = false
			local closed = icon(gear, "chevron-right", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Text", ">")
			local opened = icon(gear, "chevron-left", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Text", "<")
			opened.Visible = false

			local pop = popup(gear, o.Title, 270, level, edge)
			pop.onToggle = function(isOpen)
				closed.Visible, opened.Visible = not isOpen, isOpen
			end
			connect(pop.holder.ChildAdded, function(child)
				if child:IsA("GuiObject") then gear.Visible = true end
			end)

			local api = {}
			function api:Set(v)
				if state ~= (v == true) then
					activeCount += v and 1 or -1
				end
				state = v == true
				tween(glow, { BackgroundTransparency = state and theme().Glow or 1 }, 0.35)
				call(o.Callback, state)
			end
			table.insert(redraws, function() glow.BackgroundTransparency = state and theme().Glow or 1 end)
			function api:Get()
				return state
			end
			connect(b.Activated, function()
				playUI(state and "Off" or "On")
				api:Set(not state)
			end)

			connect(gear.Activated, function()
				playUI("Panel")
				if pop.open then
					closePopup(level)
				else
					pop.show()
				end
			end)
			table.insert(cleanups, function() if state then api:Set(false) end end)
			register(o, path, function() return state end, function(v)
				if (v == true) ~= state then api:Set(v == true) end
			end, true)
			build(api, pop.holder, {}, level + 1, pop.frame, path .. "/" .. tostring(o.Title))
			if o.Value then api:Set(true) end
			return api
		end
	end
	build(Tab, page, entry.cards, 1, main, tostring(info.Title))

		if #tabs == 1 then select(entry) end
		return Tab
	end

	local notes = create("Frame", { Size = UDim2.new(0, 280, 1, -40), BackgroundTransparency = 1 }, gui)
	local noteList = create("UIListLayout", { Padding = UDim.new(0, 8) }, notes)
	local side_x = 1
	local sound = create("Sound", { Name = root .. "Sound", SoundId = NOTIFY_SOUNDS.Ping, Volume = 0.5 }, SoundService)
	local soundEnabled = true

	function Window:GetNotifyPositions()
		return NOTIFY_POSITIONS
	end

	function Window:SetNotifyPosition(name)
		local isTop = string.find(name, "Top") ~= nil
		local isLeft = string.find(name, "Left") ~= nil
		local anchor = Vector2.new(isLeft and 0 or 1, isTop and 0 or 1)
		notes.AnchorPoint = anchor
		notes.Position = UDim2.new(anchor.X, isLeft and 20 or -20, anchor.Y, isTop and 20 or -20)
		noteList.VerticalAlignment = isTop and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
		side_x = isLeft and -1 or 1
	end
	Window:SetNotifyPosition("Top Right")

	local function soundFiles()
		local files = {}
		if listfiles and isfolder and isfolder(SOUND_FOLDER) then
			for _, path in ipairs(listfiles(SOUND_FOLDER)) do
				local name = path:match("([^/\\]+)%.%w+$")
				local ext = path:match("%.(%w+)$")
				ext = ext and ext:lower()
				if name and (ext == "mp3" or ext == "ogg" or ext == "wav") then files[name] = path end
			end
		end
		return files
	end

	function Window:GetNotifySounds()
		local list = table.clone(BUILTIN_SOUND_ORDER)
		local files = soundFiles()
		local names = {}
		for name in pairs(files) do table.insert(names, name) end
		table.sort(names)
		for _, name in ipairs(names) do table.insert(list, name) end
		table.insert(list, "Off")
		return list
	end

	function Window:SetNotifySound(name)
		local id = NOTIFY_SOUNDS[name]
		if not id then
			local path = soundFiles()[name]
			if path and getcustomasset then
				local ok, asset = pcall(getcustomasset, path)
				id = ok and asset or nil
			end
		end
		soundEnabled = id ~= nil
		if soundEnabled then sound.SoundId = id end
	end

	function Window:SetNotifySoundId(assetId)
		sound.SoundId = "rbxassetid://" .. tostring(assetId)
		soundEnabled = true
	end

	function Window:SetNotifyVolume(volume)
		sound.Volume = math.clamp(volume, 0, 2)
	end

	function Window:PlayNotifySound()
		if soundEnabled then SoundService:PlayLocalSound(sound) end
	end

	function Window:Notify(o)
		local duration = o.Duration or 4
		Window:PlayNotifySound()
		local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, notes)
		local away = UDim2.fromScale(1.2 * side_x, 0)
		local c = squircle(holder, 18, "Dialog", 0.02, { Position = away, Size = UDim2.new(1, 0, 0, 70) })
		outline(c, 18, 0.88)
		icon(c, o.Icon or "bell", 18, centered(18, UDim.new(0, 23), UDim.new(0, 21)), "Slider")
		text(c, o.Title, 16, { Position = UDim2.fromOffset(40, 12), Size = UDim2.new(1, -52, 0, 18), Font = Enum.Font.BuilderSansBold })
		text(c, o.Content or "", 13, { Position = UDim2.fromOffset(14, 34), Size = UDim2.new(1, -28, 0, 18) }, "Muted")
		local progress = squircle(c, 2, "Slider", 0, { Position = UDim2.fromOffset(14, 58), Size = UDim2.new(1, -28, 0, 3) })
		tween(holder, { Size = UDim2.new(1, 0, 0, 70) })
		tween(c, { Position = UDim2.new() }, 0.55, Enum.EasingStyle.Back)
		tween(progress, { Size = UDim2.fromOffset(0, 3) }, duration, Enum.EasingStyle.Linear)
		task.delay(duration, function()
			if not holder.Parent then return end
			tween(c, { Position = away }, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.wait(0.4)
			tween(holder, { Size = UDim2.new(1, 0, 0, 0) })
			task.wait(0.25)
			holder:Destroy()
		end)
	end

	local islandBackground
	local userTransparency, glassTransparency = 0, 45

	function Window:GetTransparency()
		return theme().Glass and glassTransparency or userTransparency
	end

	function Window:GetTransparencyRange()
		if theme().Glass then return 30, 70 end
		return 0, 90
	end

	local function applyTransparency()
		local t = Window:GetTransparency() / 100
		tween(background, { BackgroundTransparency = t }, 0.3)
		for _, hudFrame in ipairs(hudBackgrounds) do
			tween(hudFrame, { BackgroundTransparency = math.min(t, 0.6) }, 0.3)
		end
		if islandBackground then
			tween(islandBackground, { BackgroundTransparency = math.min(t, 0.6) }, 0.3)
		end
	end

	function Window:SetTransparency(percent)
		local low, high = Window:GetTransparencyRange()
		percent = math.clamp(percent, low, high)
		if theme().Glass then
			glassTransparency = percent
		else
			userTransparency = percent
		end
		applyTransparency()
	end

	function Window:GetThemes()
		return THEME_NAMES
	end

	local function repaint(duration)
		for i = #bindings, 1, -1 do
			local b = bindings[i]
			if not b[1].Parent then
				table.remove(bindings, i)
			elseif duration > 0 then
				tween(b[1], { [b[2]] = theme()[b[3]] }, duration)
			else
				b[1][b[2]] = theme()[b[3]]
			end
		end
		for _, redraw in ipairs(redraws) do redraw() end
		sheen.BackgroundTransparency = theme().Sheen
		rim.Transparency = theme().Rim
		rimGradient.Enabled = theme().Glass
		gloss.Visible = theme().Glass
		applyTransparency()
		for _, listener in ipairs(themeListeners) do call(listener, themeName) end
	end

	function Window:GetTheme()
		return themeName
	end

	function Window:GetThemeKeys()
		return table.clone(THEME_KEYS)
	end

	function Window:OnThemeChanged(listener)
		table.insert(themeListeners, listener)
	end

	function Window:SetTheme(name)
		if not Themes[name] then return end
		themeName = name
		repaint(0.45)
	end

	function Window:GetThemeColor(key)
		return theme()[key]
	end

	function Window:SetThemeColor(key, value)
		if themeName ~= "Custom" then
			Themes.Custom = table.clone(theme())
			themeName = "Custom"
		end
		Themes.Custom[key] = value
		repaint(0)
	end

	function Window:SaveTheme()
		if not writefile then return false end
		local data = { Glass = theme().Glass }
		for _, key in ipairs(THEME_KEYS) do
			data[key] = theme()[key]:ToHex()
		end
		writefile(THEME_FILE, HttpService:JSONEncode(data))
		return true
	end

	function Window:SetDefaultTheme(name)
		if not (writefile and Themes[name]) then return false end
		local ok = pcall(writefile, DEFAULT_THEME_FILE, name)
		if ok then defaultTheme = name end
		return ok
	end

	function Window:GetDefaultTheme()
		return defaultTheme
	end

	function Window:ResetTheme()
		if delfile and isfile and isfile(THEME_FILE) then delfile(THEME_FILE) end
		Themes.Custom = table.clone(Themes.Dark)
		Window:SetTheme("Dark")
	end

	local island = squircle(gui, 24, "Background", 0, {
		AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -70),
		Size = UDim2.fromOffset(220, 48), Visible = false,
	}, true)
	islandBackground = island
	applyTransparency()
	outline(island, 24, 0.85)
	local badge = squircle(island, 17, "Slider", 0.1, {
		AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 7, 0.5, 0), Size = UDim2.fromOffset(34, 34),
	})
	icon(badge, config.Icon or "layers", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "White", "N")
	text(island, config.Title or "Nova Hub", 15, {
		Position = UDim2.fromOffset(50, 8), Size = UDim2.new(1, -86, 0, 17), Font = Enum.Font.BuilderSansBold,
	})
	local status = text(island, "", 12, { Position = UDim2.fromOffset(50, 26), Size = UDim2.new(1, -86, 0, 14) }, "Muted")
	icon(island, "chevron-down", 16, centered(16, UDim.new(1, -23), UDim.new(0.5, 0)), "Muted", "⌄")

	local islandSpring = spring(island, 380, 26)
	local home = Vector2.new(0, 12)

	connect(island.MouseEnter, function() tween(island, { Size = UDim2.fromOffset(240, 50) }, 0.35, Enum.EasingStyle.Back) end)
	connect(island.MouseLeave, function() tween(island, { Size = UDim2.fromOffset(220, 48) }, 0.3) end)

	local shown, token, destroyed = false, 0, false
	local autoUnlock = config.AutoUnlockMouse ~= false
	local modal = create("TextButton", {
		Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Text = "", Modal = false,
	}, gui)
	local lockedBefore = nil
	local function applyMouse(v)
		if v then
			if autoUnlock then
				if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
					lockedBefore = UIS.MouseBehavior
					modal.Modal = true
				else
					lockedBefore = nil
				end
			end
		else
			modal.Modal = false
			if lockedBefore then
				local restore = lockedBefore
				lockedBefore = nil
				task.defer(function()
					if UIS.MouseBehavior == Enum.MouseBehavior.Default then UIS.MouseBehavior = restore end
				end)
			end
		end
	end
	connect(RunService.RenderStepped, function()
		if lockedBefore and shown and UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
			UIS.MouseBehavior = Enum.MouseBehavior.Default
		end
	end)

	function Window:SetAutoUnlockMouse(on)
		autoUnlock = on == true
		if not autoUnlock then
			modal.Modal = false
			lockedBefore = nil
		elseif shown then
			applyMouse(true)
		end
	end

	local function setShown(v, quiet)
		if v == shown and quiet == nil and token > 0 then return end
		shown = v
		closePopup(1)
		if not quiet then playUI(v and "Open" or "Close") end
		applyMouse(v)
		token += 1
		local mine = token
		if v then
			main.Visible = true
			rim.Transparency = 1
			tween(rim, { Transparency = theme().Rim }, 0.35)
			scale.Scale = fitValue() * 0.82
			tween(scale, { Scale = fitValue() }, 0.5, Enum.EasingStyle.Back)
			tween(main, { GroupTransparency = 0 }, 0.3)
			islandSpring.to(Vector2.new(home.X, -70))
			task.delay(0.3, function()
				if mine == token then island.Visible = false end
			end)
		else
			tween(rim, { Transparency = 1 }, 0.07)
			tween(scale, { Scale = fitValue() * 0.82 }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			tween(main, { GroupTransparency = 1 }, 0.28)
			task.delay(0.3, function()
				if mine ~= token or destroyed then return end
				main.Visible = false
				status.Text = activeCount > 0 and ("Включено: " .. activeCount) or "Нажми, чтобы открыть"
				islandSpring.snap(Vector2.new(home.X, -70))
				island.Visible = true
				islandSpring.to(home)
			end)
		end
	end

	local islandStart, moved
	drag(island, function()
		islandStart, moved = islandSpring.get(), false
	end, function(_, d)
		if Vector2.new(d.X, d.Y).Magnitude > 6 then moved = true end
		if moved then
			local view = gui.AbsoluteSize
			local limit = math.max(view.X / 2 - 120, 0)
			home = Vector2.new(
				math.clamp(islandStart.X + d.X, -limit, limit),
				math.clamp(islandStart.Y + d.Y, 4, math.max(view.Y - 54, 4))
			)
			islandSpring.to(home)
		end
	end, function()
		if not moved then setShown(true) end
	end)
	connect(minButton.Activated, function() setShown(false) end)
	connect(UIS.InputBegan, function(i, processed)
		if not processed and i.KeyCode == (config.ToggleKey or Enum.KeyCode.RightShift) then setShown(not shown) end
	end)

	function Window:Destroy(instant)
		if destroyed then return end
		destroyed = true
		for _, off in ipairs(cleanups) do off() end
		if Window.OnDestroy then Window.OnDestroy() end
		if env[envKey] == Window then env[envKey] = nil end
		local function finish()
			for _, c in ipairs(connections) do c:Disconnect() end
			sound:Destroy()
			for _, snd in pairs(uiSounds) do snd:Destroy() end
			gui:Destroy()
		end
		if instant then
			token += 1
			finish()
		else
			setShown(false)
			token += 1
			task.delay(0.3, finish)
		end
	end
	connect(closeButton.Activated, function() Window:Destroy() end)

	local watched, elapsed = {}, 0
	connect(RunService.Heartbeat, function(dt)
		elapsed += dt
		if elapsed < 0.25 then return end
		elapsed = 0
		for label, getter in pairs(watched) do
			local ok, result = pcall(getter)
			label.Text = ok and result ~= nil and tostring(result) or "-"
		end
	end)

	local function hud(x, y, radius)
		local box = squircle(gui, radius, "Background", math.min(Window:GetTransparency() / 100, 0.6), {
			Size = UDim2.fromOffset(0, 0),
		}, true)
		table.insert(hudBackgrounds, box)
		outline(box, radius, 0.85)
		local pop = create("UIScale", {}, box)
		local content = create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0) }, box)
		connect(content:GetPropertyChangedSignal("AbsoluteSize"), function()
			box.Size = UDim2.fromOffset(content.AbsoluteSize.X, content.AbsoluteSize.Y)
		end)

		local mover = spring(box, 625, 50)
		mover.snap(Vector2.new(x, y))
		local from
		drag(box, function()
			from = mover.get()
		end, function(_, d)
			local view = gui.AbsoluteSize
			mover.to(Vector2.new(
				math.clamp(from.X + d.X, 4, math.max(view.X - box.AbsoluteSize.X - 4, 4)),
				math.clamp(from.Y + d.Y, 4, math.max(view.Y - box.AbsoluteSize.Y - 4, 4))
			))
		end)

		local api, visible = {}, true
		function api:SetVisible(v)
			visible = v == true
			if visible then
				box.Visible = true
				tween(pop, { Scale = 1 }, 0.35, Enum.EasingStyle.Back)
			else
				tween(pop, { Scale = 0 }, 0.2)
				task.delay(0.2, function()
					if not visible then box.Visible = false end
				end)
			end
		end
		return api, content
	end

	local function handle(row, value, getter)
		if getter then watched[value] = getter end
		local api = {}
		function api:Set(v)
			watched[value] = nil
			value.Text = tostring(v)
		end
		function api:Remove()
			watched[value] = nil
			row:Destroy()
		end
		return api
	end

	function Window:SmallIsland(o)
		o = o or {}
		local kind = "Small island"
		local api, content = hud(o.X or 12, o.Y or 64, 16)
		table.insert(islands, { name = o.Name or kind, api = api })
		content.AutomaticSize = Enum.AutomaticSize.X
		content.Size = UDim2.fromOffset(0, 32)
		create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, content)
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14),
			VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
		}, content)

		local order = 0
		function api:Stat(name, getter, iconName)
			order += 1
			local row = create("Frame", {
				BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 18), LayoutOrder = order,
			}, content)
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}, row)
			if iconName then
				icon(row, iconName, 14, { Size = UDim2.fromOffset(14, 14), LayoutOrder = 0 }, "Muted")
			end
			local function part(value, key, index)
				return text(row, value, 13, {
					AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18),
					TextTruncate = Enum.TextTruncate.None, LayoutOrder = index,
				}, key)
			end
			part(name, "Muted", 1)
			return handle(row, part("-", "Text", 2), getter)
		end
		return api
	end

	function Window:BigIsland(o)
		o = o or {}
		local kind = "Big island"
		local api, content = hud(o.X or 12, o.Y or 108, 20)
		table.insert(islands, { name = o.Name or kind, api = api })
		content.AutomaticSize = Enum.AutomaticSize.Y
		content.Size = UDim2.fromOffset(o.Width or 240, 0)
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12),
		}, content)
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, content)

		local head = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24) }, content)
		icon(head, o.Icon or "crosshair", 16, centered(16, UDim.new(0, 8), UDim.new(0.5, 0)), "Slider")
		text(head, o.Title or "Info", 15, {
			Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -24, 1, 0), Font = Enum.Font.BuilderSansBold,
		})

		local order = 0
		function api:Stat(name, getter, iconName)
			order += 1
			local row = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = order }, content)
			local x = 0
			if iconName then
				x = 22
				icon(row, iconName, 14, centered(14, UDim.new(0, 8), UDim.new(0.5, 0)), "Muted")
			end
			text(row, name, 13, { Position = UDim2.fromOffset(x, 0), Size = UDim2.new(0.5, -x, 1, 0) }, "Muted")
			local value = text(row, "-", 13, {
				Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromScale(0.5, 1), TextXAlignment = Enum.TextXAlignment.Right,
			})
			return handle(row, value, getter)
		end
		return api
	end

	local function ensureFolder()
		if not makefolder then return end
		for _, path in ipairs({ root, configFolder, SOUND_FOLDER }) do
			if not (isfolder and isfolder(path)) then pcall(makefolder, path) end
		end
	end

	local function configPath(name)
		name = tostring(name or ""):gsub("[^%w%-_ ]", "")
		if name == "" or name == "-" then return nil end
		return configFolder .. "/" .. name .. ".json"
	end

	function Window:SaveConfig(name)
		local path = configPath(name)
		if not (path and writefile) then return false end
		local data = {}
		for _, key in ipairs(flagOrder) do
			data[key] = flags[key].get()
		end
		ensureFolder()
		return (pcall(writefile, path, HttpService:JSONEncode(data)))
	end

	function Window:LoadConfig(name)
		local path = configPath(name)
		if not (path and isfile and isfile(path)) then return false end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		if not ok or type(data) ~= "table" then return false end
		for _, late in ipairs({ false, true }) do
			for _, key in ipairs(flagOrder) do
				local flag = flags[key]
				if (flag.late == true) == late and data[key] ~= nil then
					local applied, err = pcall(flag.set, data[key])
					if not applied then warn("[" .. root .. "] " .. key .. ": " .. tostring(err)) end
				end
			end
		end
		return true
	end

	function Window:DeleteConfig(name)
		local path = configPath(name)
		if not (path and delfile and isfile and isfile(path)) then return false end
		delfile(path)
		return true
	end

	function Window:GetConfigs()
		local names = {}
		if listfiles and isfolder and isfolder(configFolder) then
			for _, path in ipairs(listfiles(configFolder)) do
				local name = path:match("([^/\\]+)%.json$")
				if name then table.insert(names, name) end
			end
		end
		table.sort(names)
		return names
	end

	function Window:SetAutoload(name)
		if not (configPath(name) and writefile) then return false end
		ensureFolder()
		return (pcall(writefile, configFolder .. "/autoload.txt", name))
	end

	function Window:LoadAutoload()
		local path = configFolder .. "/autoload.txt"
		if not (isfile and isfile(path)) then return nil end
		local name = readfile(path)
		return Window:LoadConfig(name) and name or nil
	end

	ensureFolder()
	env[envKey] = Window
	setShown(true, true)
	return Window
end

return Library
