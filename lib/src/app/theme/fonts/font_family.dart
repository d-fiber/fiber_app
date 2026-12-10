// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meta/meta.dart';

/// The font family of a theme: the font of the system, or a font of Google
/// Fonts by its name in camel case, such as [FontFamily.inter] or
/// [FontFamily.playfairDisplay].
///
/// [FontFamily.system] is San Francisco on Apple, Roboto on Android and
/// Segoe UI on Windows. A font of Google Fonts is downloaded from Google
/// the first time a text shows it, kept on the device, and the font of the
/// system shows until it arrives. To ship its files with the app instead,
/// and show the font at once and offline, download its `.ttf` files from
/// fonts.google.com into a folder of assets declared in `pubspec.yaml`,
/// such as `assets/google_fonts/`, with their names unchanged.
///
/// A font the app ships in `assets/fonts/` is not listed here: the theme
/// takes the getter `fiber assets` writes for it, such as
/// `Assets.fonts.poppins`.
///
/// ```dart
/// ThemeFontFamily get family => FontFamily.inter;
/// ```
enum FontFamily implements ThemeFontFamily {
  /// The font of the system the app runs on.
  system,

  /// ABeeZee.
  aBeeZee,

  /// ADLaMDisplay.
  aDLaMDisplay,

  /// AROneSans.
  arOneSans,

  /// Abel.
  abel,

  /// AbhayaLibre.
  abhayaLibre,

  /// Aboreto.
  aboreto,

  /// AbrilFatface.
  abrilFatface,

  /// AbyssinicaSIL.
  abyssinicaSil,

  /// Aclonica.
  aclonica,

  /// Acme.
  acme,

  /// Actor.
  actor,

  /// Adamina.
  adamina,

  /// AdventPro.
  adventPro,

  /// Afacad.
  afacad,

  /// Agbalumo.
  agbalumo,

  /// Agdasima.
  agdasima,

  /// AguafinaScript.
  aguafinaScript,

  /// Akatab.
  akatab,

  /// AkayaKanadaka.
  akayaKanadaka,

  /// AkayaTelivigala.
  akayaTelivigala,

  /// Akronim.
  akronim,

  /// Akshar.
  akshar,

  /// Aladin.
  aladin,

  /// Alata.
  alata,

  /// Alatsi.
  alatsi,

  /// AlbertSans.
  albertSans,

  /// Aldrich.
  aldrich,

  /// Alef.
  alef,

  /// Alegreya.
  alegreya,

  /// AlegreyaSC.
  alegreyaSc,

  /// AlegreyaSans.
  alegreyaSans,

  /// AlegreyaSansSC.
  alegreyaSansSc,

  /// Aleo.
  aleo,

  /// AlexBrush.
  alexBrush,

  /// Alexandria.
  alexandria,

  /// AlfaSlabOne.
  alfaSlabOne,

  /// Alice.
  alice,

  /// Alike.
  alike,

  /// AlikeAngular.
  alikeAngular,

  /// Alkalami.
  alkalami,

  /// Alkatra.
  alkatra,

  /// Allan.
  allan,

  /// Allerta.
  allerta,

  /// AllertaStencil.
  allertaStencil,

  /// Allison.
  allison,

  /// Allura.
  allura,

  /// Almarai.
  almarai,

  /// Almendra.
  almendra,

  /// AlmendraDisplay.
  almendraDisplay,

  /// AlmendraSC.
  almendraSc,

  /// AlumniSans.
  alumniSans,

  /// AlumniSansCollegiateOne.
  alumniSansCollegiateOne,

  /// AlumniSansInlineOne.
  alumniSansInlineOne,

  /// AlumniSansPinstripe.
  alumniSansPinstripe,

  /// Amarante.
  amarante,

  /// Amaranth.
  amaranth,

  /// AmaticSC.
  amaticSc,

  /// Amethysta.
  amethysta,

  /// Amiko.
  amiko,

  /// Amiri.
  amiri,

  /// AmiriQuran.
  amiriQuran,

  /// Amita.
  amita,

  /// Anaheim.
  anaheim,

  /// AndadaPro.
  andadaPro,

  /// Andika.
  andika,

  /// AnekBangla.
  anekBangla,

  /// AnekDevanagari.
  anekDevanagari,

  /// AnekGujarati.
  anekGujarati,

  /// AnekGurmukhi.
  anekGurmukhi,

  /// AnekKannada.
  anekKannada,

  /// AnekLatin.
  anekLatin,

  /// AnekMalayalam.
  anekMalayalam,

  /// AnekOdia.
  anekOdia,

  /// AnekTamil.
  anekTamil,

  /// AnekTelugu.
  anekTelugu,

  /// Angkor.
  angkor,

  /// AnnapurnaSIL.
  annapurnaSil,

  /// AnnieUseYourTelescope.
  annieUseYourTelescope,

  /// AnonymousPro.
  anonymousPro,

  /// Anta.
  anta,

  /// Antic.
  antic,

  /// AnticDidone.
  anticDidone,

  /// AnticSlab.
  anticSlab,

  /// Anton.
  anton,

  /// AntonSC.
  antonSc,

  /// Antonio.
  antonio,

  /// Anuphan.
  anuphan,

  /// Anybody.
  anybody,

  /// AoboshiOne.
  aoboshiOne,

  /// Arapey.
  arapey,

  /// Arbutus.
  arbutus,

  /// ArbutusSlab.
  arbutusSlab,

  /// ArchitectsDaughter.
  architectsDaughter,

  /// Archivo.
  archivo,

  /// ArchivoBlack.
  archivoBlack,

  /// ArchivoNarrow.
  archivoNarrow,

  /// AreYouSerious.
  areYouSerious,

  /// ArefRuqaa.
  arefRuqaa,

  /// ArefRuqaaInk.
  arefRuqaaInk,

  /// Arima.
  arima,

  /// Arimo.
  arimo,

  /// Arizonia.
  arizonia,

  /// Armata.
  armata,

  /// Arsenal.
  arsenal,

  /// ArsenalSC.
  arsenalSc,

  /// Artifika.
  artifika,

  /// Arvo.
  arvo,

  /// Arya.
  arya,

  /// Asap.
  asap,

  /// Asar.
  asar,

  /// Asset.
  asset,

  /// Assistant.
  assistant,

  /// Astloch.
  astloch,

  /// Asul.
  asul,

  /// Athiti.
  athiti,

  /// AtkinsonHyperlegible.
  atkinsonHyperlegible,

  /// Atma.
  atma,

  /// AtomicAge.
  atomicAge,

  /// Aubrey.
  aubrey,

  /// Audiowide.
  audiowide,

  /// AutourOne.
  autourOne,

  /// Average.
  average,

  /// AverageSans.
  averageSans,

  /// AveriaGruesaLibre.
  averiaGruesaLibre,

  /// AveriaLibre.
  averiaLibre,

  /// AveriaSansLibre.
  averiaSansLibre,

  /// AveriaSerifLibre.
  averiaSerifLibre,

  /// AzeretMono.
  azeretMono,

  /// B612.
  b612,

  /// B612Mono.
  b612Mono,

  /// BIZUDGothic.
  bizUDGothic,

  /// BIZUDMincho.
  bizUDMincho,

  /// BIZUDPGothic.
  bizUDPGothic,

  /// BIZUDPMincho.
  bizUDPMincho,

  /// Babylonica.
  babylonica,

  /// BacasimeAntique.
  bacasimeAntique,

  /// BadScript.
  badScript,

  /// BagelFatOne.
  bagelFatOne,

  /// Bahiana.
  bahiana,

  /// Bahianita.
  bahianita,

  /// BaiJamjuree.
  baiJamjuree,

  /// BakbakOne.
  bakbakOne,

  /// Ballet.
  ballet,

  /// Baloo2.
  baloo2,

  /// BalooBhai2.
  balooBhai2,

  /// BalooBhaijaan2.
  balooBhaijaan2,

  /// BalooBhaina2.
  balooBhaina2,

  /// BalooChettan2.
  balooChettan2,

  /// BalooDa2.
  balooDa2,

  /// BalooPaaji2.
  balooPaaji2,

  /// BalooTamma2.
  balooTamma2,

  /// BalooTammudu2.
  balooTammudu2,

  /// BalooThambi2.
  balooThambi2,

  /// BalsamiqSans.
  balsamiqSans,

  /// Balthazar.
  balthazar,

  /// Bangers.
  bangers,

  /// Barlow.
  barlow,

  /// BarlowCondensed.
  barlowCondensed,

  /// BarlowSemiCondensed.
  barlowSemiCondensed,

  /// Barriecito.
  barriecito,

  /// Barrio.
  barrio,

  /// Basic.
  basic,

  /// Baskervville.
  baskervville,

  /// BaskervvilleSC.
  baskervvilleSc,

  /// Battambang.
  battambang,

  /// Baumans.
  baumans,

  /// Bayon.
  bayon,

  /// BeVietnamPro.
  beVietnamPro,

  /// BeauRivage.
  beauRivage,

  /// BebasNeue.
  bebasNeue,

  /// Beiruti.
  beiruti,

  /// Belanosima.
  belanosima,

  /// Belgrano.
  belgrano,

  /// Bellefair.
  bellefair,

  /// Belleza.
  belleza,

  /// Bellota.
  bellota,

  /// BellotaText.
  bellotaText,

  /// BenchNine.
  benchNine,

  /// Benne.
  benne,

  /// Bentham.
  bentham,

  /// BerkshireSwash.
  berkshireSwash,

  /// Besley.
  besley,

  /// BethEllen.
  bethEllen,

  /// Bevan.
  bevan,

  /// BhuTukaExpandedOne.
  bhuTukaExpandedOne,

  /// BigelowRules.
  bigelowRules,

  /// BigshotOne.
  bigshotOne,

  /// Bilbo.
  bilbo,

  /// BilboSwashCaps.
  bilboSwashCaps,

  /// BioRhyme.
  bioRhyme,

  /// Birthstone.
  birthstone,

  /// BirthstoneBounce.
  birthstoneBounce,

  /// Biryani.
  biryani,

  /// Bitter.
  bitter,

  /// BlackAndWhitePicture.
  blackAndWhitePicture,

  /// BlackHanSans.
  blackHanSans,

  /// BlackOpsOne.
  blackOpsOne,

  /// Blaka.
  blaka,

  /// BlakaHollow.
  blakaHollow,

  /// BlakaInk.
  blakaInk,

  /// Blinker.
  blinker,

  /// BodoniModa.
  bodoniModa,

  /// BodoniModaSC.
  bodoniModaSc,

  /// Bokor.
  bokor,

  /// BonaNova.
  bonaNova,

  /// BonaNovaSC.
  bonaNovaSc,

  /// Bonbon.
  bonbon,

  /// BonheurRoyale.
  bonheurRoyale,

  /// Boogaloo.
  boogaloo,

  /// Borel.
  borel,

  /// BowlbyOne.
  bowlbyOne,

  /// BowlbyOneSC.
  bowlbyOneSc,

  /// BraahOne.
  braahOne,

  /// Brawler.
  brawler,

  /// BreeSerif.
  breeSerif,

  /// BricolageGrotesque.
  bricolageGrotesque,

  /// BrunoAce.
  brunoAce,

  /// BrunoAceSC.
  brunoAceSc,

  /// Brygada1918.
  brygada1918,

  /// BubblegumSans.
  bubblegumSans,

  /// BubblerOne.
  bubblerOne,

  /// Buda.
  buda,

  /// Buenard.
  buenard,

  /// Bungee.
  bungee,

  /// BungeeHairline.
  bungeeHairline,

  /// BungeeInline.
  bungeeInline,

  /// BungeeOutline.
  bungeeOutline,

  /// BungeeShade.
  bungeeShade,

  /// BungeeSpice.
  bungeeSpice,

  /// Butcherman.
  butcherman,

  /// ButterflyKids.
  butterflyKids,

  /// Cabin.
  cabin,

  /// CabinSketch.
  cabinSketch,

  /// CactusClassicalSerif.
  cactusClassicalSerif,

  /// CaesarDressing.
  caesarDressing,

  /// Cagliostro.
  cagliostro,

  /// Cairo.
  cairo,

  /// CairoPlay.
  cairoPlay,

  /// Caladea.
  caladea,

  /// Calistoga.
  calistoga,

  /// Calligraffitti.
  calligraffitti,

  /// Cambay.
  cambay,

  /// Cambo.
  cambo,

  /// Candal.
  candal,

  /// Cantarell.
  cantarell,

  /// CantataOne.
  cantataOne,

  /// CantoraOne.
  cantoraOne,

  /// Caprasimo.
  caprasimo,

  /// Capriola.
  capriola,

  /// Caramel.
  caramel,

  /// Carattere.
  carattere,

  /// Cardo.
  cardo,

  /// Carlito.
  carlito,

  /// Carme.
  carme,

  /// CarroisGothic.
  carroisGothic,

  /// CarroisGothicSC.
  carroisGothicSc,

  /// CarterOne.
  carterOne,

  /// Castoro.
  castoro,

  /// CastoroTitling.
  castoroTitling,

  /// Catamaran.
  catamaran,

  /// Caudex.
  caudex,

  /// Caveat.
  caveat,

  /// CaveatBrush.
  caveatBrush,

  /// CedarvilleCursive.
  cedarvilleCursive,

  /// CevicheOne.
  cevicheOne,

  /// ChakraPetch.
  chakraPetch,

  /// Changa.
  changa,

  /// ChangaOne.
  changaOne,

  /// Chango.
  chango,

  /// CharisSIL.
  charisSil,

  /// Charm.
  charm,

  /// Charmonman.
  charmonman,

  /// Chathura.
  chathura,

  /// ChauPhilomeneOne.
  chauPhilomeneOne,

  /// ChelaOne.
  chelaOne,

  /// ChelseaMarket.
  chelseaMarket,

  /// Chenla.
  chenla,

  /// Cherish.
  cherish,

  /// CherryBombOne.
  cherryBombOne,

  /// CherryCreamSoda.
  cherryCreamSoda,

  /// CherrySwash.
  cherrySwash,

  /// Chewy.
  chewy,

  /// Chicle.
  chicle,

  /// Chilanka.
  chilanka,

  /// Chivo.
  chivo,

  /// ChivoMono.
  chivoMono,

  /// ChocolateClassicalSans.
  chocolateClassicalSans,

  /// Chokokutai.
  chokokutai,

  /// Chonburi.
  chonburi,

  /// Cinzel.
  cinzel,

  /// CinzelDecorative.
  cinzelDecorative,

  /// ClickerScript.
  clickerScript,

  /// ClimateCrisis.
  climateCrisis,

  /// Coda.
  coda,

  /// Codystar.
  codystar,

  /// Coiny.
  coiny,

  /// Combo.
  combo,

  /// Comfortaa.
  comfortaa,

  /// Comforter.
  comforter,

  /// ComforterBrush.
  comforterBrush,

  /// ComicNeue.
  comicNeue,

  /// ComingSoon.
  comingSoon,

  /// Comme.
  comme,

  /// Commissioner.
  commissioner,

  /// ConcertOne.
  concertOne,

  /// Condiment.
  condiment,

  /// Content.
  content,

  /// ContrailOne.
  contrailOne,

  /// Convergence.
  convergence,

  /// Cookie.
  cookie,

  /// Copse.
  copse,

  /// Corben.
  corben,

  /// Corinthia.
  corinthia,

  /// Cormorant.
  cormorant,

  /// CormorantGaramond.
  cormorantGaramond,

  /// CormorantInfant.
  cormorantInfant,

  /// CormorantSC.
  cormorantSc,

  /// CormorantUnicase.
  cormorantUnicase,

  /// CormorantUpright.
  cormorantUpright,

  /// Courgette.
  courgette,

  /// CourierPrime.
  courierPrime,

  /// Cousine.
  cousine,

  /// Coustard.
  coustard,

  /// CoveredByYourGrace.
  coveredByYourGrace,

  /// CraftyGirls.
  craftyGirls,

  /// Creepster.
  creepster,

  /// CreteRound.
  creteRound,

  /// CrimsonPro.
  crimsonPro,

  /// CrimsonText.
  crimsonText,

  /// CroissantOne.
  croissantOne,

  /// Crushed.
  crushed,

  /// Cuprum.
  cuprum,

  /// CuteFont.
  cuteFont,

  /// Cutive.
  cutive,

  /// CutiveMono.
  cutiveMono,

  /// DMMono.
  dmMono,

  /// DMSans.
  dmSans,

  /// DMSerifDisplay.
  dmSerifDisplay,

  /// DMSerifText.
  dmSerifText,

  /// DaiBannaSIL.
  daiBannaSil,

  /// Damion.
  damion,

  /// DancingScript.
  dancingScript,

  /// Danfo.
  danfo,

  /// Dangrek.
  dangrek,

  /// DarkerGrotesque.
  darkerGrotesque,

  /// DarumadropOne.
  darumadropOne,

  /// DavidLibre.
  davidLibre,

  /// DawningofaNewDay.
  dawningOfANewDay,

  /// DaysOne.
  daysOne,

  /// Dekko.
  dekko,

  /// DelaGothicOne.
  delaGothicOne,

  /// DeliciousHandrawn.
  deliciousHandrawn,

  /// Delius.
  delius,

  /// DeliusSwashCaps.
  deliusSwashCaps,

  /// DeliusUnicase.
  deliusUnicase,

  /// DellaRespira.
  dellaRespira,

  /// DenkOne.
  denkOne,

  /// Devonshire.
  devonshire,

  /// Dhurjati.
  dhurjati,

  /// DidactGothic.
  didactGothic,

  /// Diphylleia.
  diphylleia,

  /// Diplomata.
  diplomata,

  /// DiplomataSC.
  diplomataSc,

  /// DoHyeon.
  doHyeon,

  /// Dokdo.
  dokdo,

  /// Domine.
  domine,

  /// DonegalOne.
  donegalOne,

  /// Dongle.
  dongle,

  /// DoppioOne.
  doppioOne,

  /// Dorsa.
  dorsa,

  /// Dosis.
  dosis,

  /// DotGothic16.
  dotGothic16,

  /// DrSugiyama.
  drSugiyama,

  /// DuruSans.
  duruSans,

  /// DynaPuff.
  dynaPuff,

  /// Dynalight.
  dynalight,

  /// EBGaramond.
  ebGaramond,

  /// EagleLake.
  eagleLake,

  /// EastSeaDokdo.
  eastSeaDokdo,

  /// Eater.
  eater,

  /// Economica.
  economica,

  /// Eczar.
  eczar,

  /// EduAUVICWANTHand.
  eduAuVicWaNtHand,

  /// EduNSWACTFoundation.
  eduNswActFoundation,

  /// EduQLDBeginner.
  eduQldBeginner,

  /// EduSABeginner.
  eduSaBeginner,

  /// EduTASBeginner.
  eduTasBeginner,

  /// EduVICWANTBeginner.
  eduVicWaNtBeginner,

  /// ElMessiri.
  elMessiri,

  /// Electrolize.
  electrolize,

  /// Elsie.
  elsie,

  /// ElsieSwashCaps.
  elsieSwashCaps,

  /// EmblemaOne.
  emblemaOne,

  /// EmilysCandy.
  emilysCandy,

  /// EncodeSans.
  encodeSans,

  /// EncodeSansSC.
  encodeSansSc,

  /// Engagement.
  engagement,

  /// Englebert.
  englebert,

  /// Enriqueta.
  enriqueta,

  /// Ephesis.
  ephesis,

  /// Epilogue.
  epilogue,

  /// EricaOne.
  ericaOne,

  /// Esteban.
  esteban,

  /// Estonia.
  estonia,

  /// EuphoriaScript.
  euphoriaScript,

  /// Ewert.
  ewert,

  /// Exo.
  exo,

  /// Exo2.
  exo2,

  /// ExpletusSans.
  expletusSans,

  /// Explora.
  explora,

  /// Fahkwang.
  fahkwang,

  /// FamiljenGrotesk.
  familjenGrotesk,

  /// FanwoodText.
  fanwoodText,

  /// Farro.
  farro,

  /// Farsan.
  farsan,

  /// Fascinate.
  fascinate,

  /// FascinateInline.
  fascinateInline,

  /// FasterOne.
  fasterOne,

  /// Fasthand.
  fasthand,

  /// FaunaOne.
  faunaOne,

  /// Faustina.
  faustina,

  /// Federant.
  federant,

  /// Federo.
  federo,

  /// Felipa.
  felipa,

  /// Fenix.
  fenix,

  /// Festive.
  festive,

  /// Figtree.
  figtree,

  /// FingerPaint.
  fingerPaint,

  /// Finlandica.
  finlandica,

  /// FiraCode.
  firaCode,

  /// FiraMono.
  firaMono,

  /// FiraSans.
  firaSans,

  /// FiraSansCondensed.
  firaSansCondensed,

  /// FiraSansExtraCondensed.
  firaSansExtraCondensed,

  /// FjallaOne.
  fjallaOne,

  /// FjordOne.
  fjordOne,

  /// Flamenco.
  flamenco,

  /// Flavors.
  flavors,

  /// FleurDeLeah.
  fleurDeLeah,

  /// FlowBlock.
  flowBlock,

  /// FlowCircular.
  flowCircular,

  /// FlowRounded.
  flowRounded,

  /// Foldit.
  foldit,

  /// Fondamento.
  fondamento,

  /// FontdinerSwanky.
  fontdinerSwanky,

  /// Forum.
  forum,

  /// FragmentMono.
  fragmentMono,

  /// FrancoisOne.
  francoisOne,

  /// FrankRuhlLibre.
  frankRuhlLibre,

  /// Fraunces.
  fraunces,

  /// FreckleFace.
  freckleFace,

  /// FrederickatheGreat.
  frederickaTheGreat,

  /// Fredoka.
  fredoka,

  /// Freehand.
  freehand,

  /// Freeman.
  freeman,

  /// Fresca.
  fresca,

  /// Frijole.
  frijole,

  /// Fruktur.
  fruktur,

  /// FugazOne.
  fugazOne,

  /// Fuggles.
  fuggles,

  /// Fustat.
  fustat,

  /// FuzzyBubbles.
  fuzzyBubbles,

  /// GFSDidot.
  gfsDidot,

  /// GFSNeohellenic.
  gfsNeohellenic,

  /// GaMaamli.
  gaMaamli,

  /// Gabarito.
  gabarito,

  /// Gabriela.
  gabriela,

  /// Gaegu.
  gaegu,

  /// Gafata.
  gafata,

  /// GajrajOne.
  gajrajOne,

  /// Galada.
  galada,

  /// Galdeano.
  galdeano,

  /// Galindo.
  galindo,

  /// GamjaFlower.
  gamjaFlower,

  /// Gantari.
  gantari,

  /// GasoekOne.
  gasoekOne,

  /// Gayathri.
  gayathri,

  /// Gelasio.
  gelasio,

  /// GemunuLibre.
  gemunuLibre,

  /// Genos.
  genos,

  /// GentiumBookPlus.
  gentiumBookPlus,

  /// GentiumPlus.
  gentiumPlus,

  /// Geo.
  geo,

  /// Geologica.
  geologica,

  /// Georama.
  georama,

  /// Geostar.
  geostar,

  /// GeostarFill.
  geostarFill,

  /// GermaniaOne.
  germaniaOne,

  /// GideonRoman.
  gideonRoman,

  /// Gidugu.
  gidugu,

  /// GildaDisplay.
  gildaDisplay,

  /// Girassol.
  girassol,

  /// GiveYouGlory.
  giveYouGlory,

  /// GlassAntiqua.
  glassAntiqua,

  /// Glegoo.
  glegoo,

  /// Gloock.
  gloock,

  /// GloriaHallelujah.
  gloriaHallelujah,

  /// Glory.
  glory,

  /// Gluten.
  gluten,

  /// GoblinOne.
  goblinOne,

  /// GochiHand.
  gochiHand,

  /// Goldman.
  goldman,

  /// GolosText.
  golosText,

  /// Gorditas.
  gorditas,

  /// GothicA1.
  gothicA1,

  /// Gotu.
  gotu,

  /// GoudyBookletter1911.
  goudyBookletter1911,

  /// GowunBatang.
  gowunBatang,

  /// GowunDodum.
  gowunDodum,

  /// Graduate.
  graduate,

  /// GrandHotel.
  grandHotel,

  /// GrandifloraOne.
  grandifloraOne,

  /// Grandstander.
  grandstander,

  /// GrapeNuts.
  grapeNuts,

  /// GravitasOne.
  gravitasOne,

  /// GreatVibes.
  greatVibes,

  /// GrechenFuemen.
  grechenFuemen,

  /// Grenze.
  grenze,

  /// GrenzeGotisch.
  grenzeGotisch,

  /// GreyQo.
  greyQo,

  /// Griffy.
  griffy,

  /// Gruppo.
  gruppo,

  /// Gudea.
  gudea,

  /// Gugi.
  gugi,

  /// Gulzar.
  gulzar,

  /// Gupter.
  gupter,

  /// Gurajada.
  gurajada,

  /// Gwendolyn.
  gwendolyn,

  /// Habibi.
  habibi,

  /// HachiMaruPop.
  hachiMaruPop,

  /// Hahmlet.
  hahmlet,

  /// Halant.
  halant,

  /// HammersmithOne.
  hammersmithOne,

  /// Hanalei.
  hanalei,

  /// HanaleiFill.
  hanaleiFill,

  /// Handjet.
  handjet,

  /// Handlee.
  handlee,

  /// HankenGrotesk.
  hankenGrotesk,

  /// Hanuman.
  hanuman,

  /// HappyMonkey.
  happyMonkey,

  /// Harmattan.
  harmattan,

  /// HeadlandOne.
  headlandOne,

  /// HedvigLettersSans.
  hedvigLettersSans,

  /// HedvigLettersSerif.
  hedvigLettersSerif,

  /// Heebo.
  heebo,

  /// HennyPenny.
  hennyPenny,

  /// HeptaSlab.
  heptaSlab,

  /// HerrVonMuellerhoff.
  herrVonMuellerhoff,

  /// HiMelody.
  hiMelody,

  /// HinaMincho.
  hinaMincho,

  /// Hind.
  hind,

  /// HindGuntur.
  hindGuntur,

  /// HindMadurai.
  hindMadurai,

  /// HindSiliguri.
  hindSiliguri,

  /// HindVadodara.
  hindVadodara,

  /// HoltwoodOneSC.
  holtwoodOneSc,

  /// HomemadeApple.
  homemadeApple,

  /// Homenaje.
  homenaje,

  /// Honk.
  honk,

  /// Hubballi.
  hubballi,

  /// Hurricane.
  hurricane,

  /// IBMPlexMono.
  ibmPlexMono,

  /// IBMPlexSans.
  ibmPlexSans,

  /// IBMPlexSansArabic.
  ibmPlexSansArabic,

  /// IBMPlexSansDevanagari.
  ibmPlexSansDevanagari,

  /// IBMPlexSansHebrew.
  ibmPlexSansHebrew,

  /// IBMPlexSansJP.
  ibmPlexSansJp,

  /// IBMPlexSansKR.
  ibmPlexSansKr,

  /// IBMPlexSansThai.
  ibmPlexSansThai,

  /// IBMPlexSansThaiLooped.
  ibmPlexSansThaiLooped,

  /// IBMPlexSerif.
  ibmPlexSerif,

  /// IMFellDWPica.
  imFellDwPica,

  /// IMFellDWPicaSC.
  imFellDwPicaSc,

  /// IMFellDoublePica.
  imFellDoublePica,

  /// IMFellDoublePicaSC.
  imFellDoublePicaSc,

  /// IMFellEnglish.
  imFellEnglish,

  /// IMFellEnglishSC.
  imFellEnglishSc,

  /// IMFellFrenchCanon.
  imFellFrenchCanon,

  /// IMFellFrenchCanonSC.
  imFellFrenchCanonSc,

  /// IMFellGreatPrimer.
  imFellGreatPrimer,

  /// IMFellGreatPrimerSC.
  imFellGreatPrimerSc,

  /// IbarraRealNova.
  ibarraRealNova,

  /// Iceberg.
  iceberg,

  /// Iceland.
  iceland,

  /// Imbue.
  imbue,

  /// ImperialScript.
  imperialScript,

  /// Imprima.
  imprima,

  /// InclusiveSans.
  inclusiveSans,

  /// Inconsolata.
  inconsolata,

  /// Inder.
  inder,

  /// IndieFlower.
  indieFlower,

  /// IngridDarling.
  ingridDarling,

  /// Inika.
  inika,

  /// InknutAntiqua.
  inknutAntiqua,

  /// InriaSans.
  inriaSans,

  /// InriaSerif.
  inriaSerif,

  /// Inspiration.
  inspiration,

  /// InstrumentSans.
  instrumentSans,

  /// InstrumentSerif.
  instrumentSerif,

  /// Inter.
  inter,

  /// InterTight.
  interTight,

  /// IrishGrover.
  irishGrover,

  /// IslandMoments.
  islandMoments,

  /// IstokWeb.
  istokWeb,

  /// Italiana.
  italiana,

  /// Italianno.
  italianno,

  /// Itim.
  itim,

  /// Jacquard12.
  jacquard12,

  /// Jacquard12Charted.
  jacquard12Charted,

  /// Jacquard24.
  jacquard24,

  /// Jacquard24Charted.
  jacquard24Charted,

  /// JacquardaBastarda9.
  jacquardaBastarda9,

  /// JacquardaBastarda9Charted.
  jacquardaBastarda9Charted,

  /// JacquesFrancois.
  jacquesFrancois,

  /// JacquesFrancoisShadow.
  jacquesFrancoisShadow,

  /// Jaini.
  jaini,

  /// JainiPurva.
  jainiPurva,

  /// Jaldi.
  jaldi,

  /// Jaro.
  jaro,

  /// Jersey10.
  jersey10,

  /// Jersey10Charted.
  jersey10Charted,

  /// Jersey15.
  jersey15,

  /// Jersey15Charted.
  jersey15Charted,

  /// Jersey20.
  jersey20,

  /// Jersey20Charted.
  jersey20Charted,

  /// Jersey25.
  jersey25,

  /// Jersey25Charted.
  jersey25Charted,

  /// JetBrainsMono.
  jetBrainsMono,

  /// JimNightshade.
  jimNightshade,

  /// Joan.
  joan,

  /// JockeyOne.
  jockeyOne,

  /// JollyLodger.
  jollyLodger,

  /// Jomhuria.
  jomhuria,

  /// Jomolhari.
  jomolhari,

  /// JosefinSans.
  josefinSans,

  /// JosefinSlab.
  josefinSlab,

  /// Jost.
  jost,

  /// JotiOne.
  jotiOne,

  /// Jua.
  jua,

  /// Judson.
  judson,

  /// Julee.
  julee,

  /// JuliusSansOne.
  juliusSansOne,

  /// Junge.
  junge,

  /// Jura.
  jura,

  /// JustAnotherHand.
  justAnotherHand,

  /// JustMeAgainDownHere.
  justMeAgainDownHere,

  /// K2D.
  k2d,

  /// Kablammo.
  kablammo,

  /// Kadwa.
  kadwa,

  /// KaiseiDecol.
  kaiseiDecol,

  /// KaiseiHarunoUmi.
  kaiseiHarunoUmi,

  /// KaiseiOpti.
  kaiseiOpti,

  /// KaiseiTokumin.
  kaiseiTokumin,

  /// Kalam.
  kalam,

  /// Kalnia.
  kalnia,

  /// KalniaGlaze.
  kalniaGlaze,

  /// Kameron.
  kameron,

  /// Kanit.
  kanit,

  /// KantumruyPro.
  kantumruyPro,

  /// Karantina.
  karantina,

  /// Karla.
  karla,

  /// Karma.
  karma,

  /// Katibeh.
  katibeh,

  /// KaushanScript.
  kaushanScript,

  /// Kavivanar.
  kavivanar,

  /// Kavoon.
  kavoon,

  /// KayPhoDu.
  kayPhoDu,

  /// KdamThmorPro.
  kdamThmorPro,

  /// KeaniaOne.
  keaniaOne,

  /// KellySlab.
  kellySlab,

  /// Kenia.
  kenia,

  /// Khand.
  khand,

  /// Khmer.
  khmer,

  /// Khula.
  khula,

  /// Kings.
  kings,

  /// KirangHaerang.
  kirangHaerang,

  /// KiteOne.
  kiteOne,

  /// KiwiMaru.
  kiwiMaru,

  /// KleeOne.
  kleeOne,

  /// Knewave.
  knewave,

  /// KoHo.
  koHo,

  /// Kodchasan.
  kodchasan,

  /// KodeMono.
  kodeMono,

  /// KohSantepheap.
  kohSantepheap,

  /// KolkerBrush.
  kolkerBrush,

  /// KonkhmerSleokchher.
  konkhmerSleokchher,

  /// Kosugi.
  kosugi,

  /// KosugiMaru.
  kosugiMaru,

  /// KottaOne.
  kottaOne,

  /// Koulen.
  koulen,

  /// Kranky.
  kranky,

  /// Kreon.
  kreon,

  /// Kristi.
  kristi,

  /// KronaOne.
  kronaOne,

  /// Krub.
  krub,

  /// Kufam.
  kufam,

  /// KulimPark.
  kulimPark,

  /// KumarOne.
  kumarOne,

  /// KumarOneOutline.
  kumarOneOutline,

  /// KumbhSans.
  kumbhSans,

  /// Kurale.
  kurale,

  /// LXGWWenKaiMonoTC.
  lxgwWenKaiMonoTc,

  /// LXGWWenKaiTC.
  lxgwWenKaiTc,

  /// LaBelleAurore.
  laBelleAurore,

  /// Labrada.
  labrada,

  /// Lacquer.
  lacquer,

  /// Laila.
  laila,

  /// LakkiReddy.
  lakkiReddy,

  /// Lalezar.
  lalezar,

  /// Lancelot.
  lancelot,

  /// Langar.
  langar,

  /// Lateef.
  lateef,

  /// Lato.
  lato,

  /// LavishlyYours.
  lavishlyYours,

  /// LeagueGothic.
  leagueGothic,

  /// LeagueScript.
  leagueScript,

  /// LeagueSpartan.
  leagueSpartan,

  /// LeckerliOne.
  leckerliOne,

  /// Ledger.
  ledger,

  /// Lekton.
  lekton,

  /// Lemon.
  lemon,

  /// Lemonada.
  lemonada,

  /// Lexend.
  lexend,

  /// LexendDeca.
  lexendDeca,

  /// LexendExa.
  lexendExa,

  /// LexendGiga.
  lexendGiga,

  /// LexendMega.
  lexendMega,

  /// LexendPeta.
  lexendPeta,

  /// LexendTera.
  lexendTera,

  /// LexendZetta.
  lexendZetta,

  /// LibreBarcode128.
  libreBarcode128,

  /// LibreBarcode128Text.
  libreBarcode128Text,

  /// LibreBarcode39.
  libreBarcode39,

  /// LibreBarcode39Extended.
  libreBarcode39Extended,

  /// LibreBarcode39ExtendedText.
  libreBarcode39ExtendedText,

  /// LibreBarcode39Text.
  libreBarcode39Text,

  /// LibreBarcodeEAN13Text.
  libreBarcodeEan13Text,

  /// LibreBaskerville.
  libreBaskerville,

  /// LibreBodoni.
  libreBodoni,

  /// LibreCaslonDisplay.
  libreCaslonDisplay,

  /// LibreCaslonText.
  libreCaslonText,

  /// LibreFranklin.
  libreFranklin,

  /// Licorice.
  licorice,

  /// LifeSavers.
  lifeSavers,

  /// LilitaOne.
  lilitaOne,

  /// LilyScriptOne.
  lilyScriptOne,

  /// Limelight.
  limelight,

  /// LindenHill.
  lindenHill,

  /// Linefont.
  linefont,

  /// LisuBosa.
  lisuBosa,

  /// Literata.
  literata,

  /// LiuJianMaoCao.
  liuJianMaoCao,

  /// Livvic.
  livvic,

  /// Lobster.
  lobster,

  /// LobsterTwo.
  lobsterTwo,

  /// LondrinaOutline.
  londrinaOutline,

  /// LondrinaShadow.
  londrinaShadow,

  /// LondrinaSketch.
  londrinaSketch,

  /// LondrinaSolid.
  londrinaSolid,

  /// LongCang.
  longCang,

  /// Lora.
  lora,

  /// LoveLight.
  loveLight,

  /// LoveYaLikeASister.
  loveYaLikeASister,

  /// LovedbytheKing.
  lovedByTheKing,

  /// LoversQuarrel.
  loversQuarrel,

  /// LuckiestGuy.
  luckiestGuy,

  /// Lugrasimo.
  lugrasimo,

  /// Lumanosimo.
  lumanosimo,

  /// Lunasima.
  lunasima,

  /// Lusitana.
  lusitana,

  /// Lustria.
  lustria,

  /// LuxuriousRoman.
  luxuriousRoman,

  /// LuxuriousScript.
  luxuriousScript,

  /// MPLUS1.
  mPlus1,

  /// MPLUS1Code.
  mPlus1Code,

  /// MPLUS1p.
  mPlus1p,

  /// MPLUS2.
  mPlus2,

  /// MPLUSCodeLatin.
  mPlusCodeLatin,

  /// MPLUSRounded1c.
  mPlusRounded1c,

  /// MaShanZheng.
  maShanZheng,

  /// Macondo.
  macondo,

  /// MacondoSwashCaps.
  macondoSwashCaps,

  /// Mada.
  mada,

  /// MadimiOne.
  madimiOne,

  /// Magra.
  magra,

  /// MaidenOrange.
  maidenOrange,

  /// Maitree.
  maitree,

  /// MajorMonoDisplay.
  majorMonoDisplay,

  /// Mako.
  mako,

  /// Mali.
  mali,

  /// Mallanna.
  mallanna,

  /// Maname.
  maname,

  /// Mandali.
  mandali,

  /// Manjari.
  manjari,

  /// Manrope.
  manrope,

  /// Mansalva.
  mansalva,

  /// Manuale.
  manuale,

  /// Marcellus.
  marcellus,

  /// MarcellusSC.
  marcellusSc,

  /// MarckScript.
  marckScript,

  /// Margarine.
  margarine,

  /// Marhey.
  marhey,

  /// MarkaziText.
  markaziText,

  /// MarkoOne.
  markoOne,

  /// Marmelad.
  marmelad,

  /// Martel.
  martel,

  /// MartelSans.
  martelSans,

  /// MartianMono.
  martianMono,

  /// Marvel.
  marvel,

  /// Mate.
  mate,

  /// MateSC.
  mateSc,

  /// MavenPro.
  mavenPro,

  /// McLaren.
  mcLaren,

  /// MeaCulpa.
  meaCulpa,

  /// Meddon.
  meddon,

  /// MedievalSharp.
  medievalSharp,

  /// MedulaOne.
  medulaOne,

  /// MeeraInimai.
  meeraInimai,

  /// Megrim.
  megrim,

  /// MeieScript.
  meieScript,

  /// MeowScript.
  meowScript,

  /// Merienda.
  merienda,

  /// Merriweather.
  merriweather,

  /// MerriweatherSans.
  merriweatherSans,

  /// Metal.
  metal,

  /// MetalMania.
  metalMania,

  /// Metamorphous.
  metamorphous,

  /// Metrophobic.
  metrophobic,

  /// Michroma.
  michroma,

  /// Micro5.
  micro5,

  /// Micro5Charted.
  micro5Charted,

  /// Milonga.
  milonga,

  /// Miltonian.
  miltonian,

  /// MiltonianTattoo.
  miltonianTattoo,

  /// Mina.
  mina,

  /// Mingzat.
  mingzat,

  /// Miniver.
  miniver,

  /// MiriamLibre.
  miriamLibre,

  /// Mirza.
  mirza,

  /// MissFajardose.
  missFajardose,

  /// Mitr.
  mitr,

  /// MochiyPopOne.
  mochiyPopOne,

  /// MochiyPopPOne.
  mochiyPopPOne,

  /// Modak.
  modak,

  /// ModernAntiqua.
  modernAntiqua,

  /// Mogra.
  mogra,

  /// Mohave.
  mohave,

  /// MoiraiOne.
  moiraiOne,

  /// Molengo.
  molengo,

  /// Molle.
  molle,

  /// Monda.
  monda,

  /// Monofett.
  monofett,

  /// MonomaniacOne.
  monomaniacOne,

  /// Monoton.
  monoton,

  /// MonsieurLaDoulaise.
  monsieurLaDoulaise,

  /// Montaga.
  montaga,

  /// MontaguSlab.
  montaguSlab,

  /// MonteCarlo.
  monteCarlo,

  /// Montez.
  montez,

  /// Montserrat.
  montserrat,

  /// MontserratAlternates.
  montserratAlternates,

  /// MooLahLah.
  mooLahLah,

  /// Mooli.
  mooli,

  /// MoonDance.
  moonDance,

  /// Moul.
  moul,

  /// Moulpali.
  moulpali,

  /// MountainsofChristmas.
  mountainsOfChristmas,

  /// MouseMemoirs.
  mouseMemoirs,

  /// MrBedfort.
  mrBedfort,

  /// MrDafoe.
  mrDafoe,

  /// MrDeHaviland.
  mrDeHaviland,

  /// MrsSaintDelafield.
  mrsSaintDelafield,

  /// MrsSheppards.
  mrsSheppards,

  /// MsMadi.
  msMadi,

  /// Mukta.
  mukta,

  /// MuktaMahee.
  muktaMahee,

  /// MuktaMalar.
  muktaMalar,

  /// MuktaVaani.
  muktaVaani,

  /// Mulish.
  mulish,

  /// Murecho.
  murecho,

  /// MuseoModerno.
  museoModerno,

  /// MySoul.
  mySoul,

  /// Mynerve.
  mynerve,

  /// MysteryQuest.
  mysteryQuest,

  /// NTR.
  ntr,

  /// Nabla.
  nabla,

  /// Namdhinggo.
  namdhinggo,

  /// NanumBrushScript.
  nanumBrushScript,

  /// NanumGothic.
  nanumGothic,

  /// NanumGothicCoding.
  nanumGothicCoding,

  /// NanumMyeongjo.
  nanumMyeongjo,

  /// NanumPenScript.
  nanumPenScript,

  /// Narnoor.
  narnoor,

  /// Neonderthaw.
  neonderthaw,

  /// NerkoOne.
  nerkoOne,

  /// Neucha.
  neucha,

  /// Neuton.
  neuton,

  /// NewRocker.
  newRocker,

  /// NewTegomin.
  newTegomin,

  /// NewsCycle.
  newsCycle,

  /// Newsreader.
  newsreader,

  /// Niconne.
  niconne,

  /// Niramit.
  niramit,

  /// NixieOne.
  nixieOne,

  /// Nobile.
  nobile,

  /// Nokora.
  nokora,

  /// Norican.
  norican,

  /// Nosifer.
  nosifer,

  /// Notable.
  notable,

  /// NothingYouCouldDo.
  nothingYouCouldDo,

  /// NoticiaText.
  noticiaText,

  /// NotoColorEmoji.
  notoColorEmoji,

  /// NotoEmoji.
  notoEmoji,

  /// NotoKufiArabic.
  notoKufiArabic,

  /// NotoMusic.
  notoMusic,

  /// NotoNaskhArabic.
  notoNaskhArabic,

  /// NotoNastaliqUrdu.
  notoNastaliqUrdu,

  /// NotoRashiHebrew.
  notoRashiHebrew,

  /// NotoSans.
  notoSans,

  /// NotoSansAdlam.
  notoSansAdlam,

  /// NotoSansAdlamUnjoined.
  notoSansAdlamUnjoined,

  /// NotoSansAnatolianHieroglyphs.
  notoSansAnatolianHieroglyphs,

  /// NotoSansArabic.
  notoSansArabic,

  /// NotoSansArmenian.
  notoSansArmenian,

  /// NotoSansAvestan.
  notoSansAvestan,

  /// NotoSansBalinese.
  notoSansBalinese,

  /// NotoSansBamum.
  notoSansBamum,

  /// NotoSansBassaVah.
  notoSansBassaVah,

  /// NotoSansBatak.
  notoSansBatak,

  /// NotoSansBengali.
  notoSansBengali,

  /// NotoSansBhaiksuki.
  notoSansBhaiksuki,

  /// NotoSansBrahmi.
  notoSansBrahmi,

  /// NotoSansBuginese.
  notoSansBuginese,

  /// NotoSansBuhid.
  notoSansBuhid,

  /// NotoSansCanadianAboriginal.
  notoSansCanadianAboriginal,

  /// NotoSansCarian.
  notoSansCarian,

  /// NotoSansCaucasianAlbanian.
  notoSansCaucasianAlbanian,

  /// NotoSansChakma.
  notoSansChakma,

  /// NotoSansCham.
  notoSansCham,

  /// NotoSansCherokee.
  notoSansCherokee,

  /// NotoSansChorasmian.
  notoSansChorasmian,

  /// NotoSansCoptic.
  notoSansCoptic,

  /// NotoSansCuneiform.
  notoSansCuneiform,

  /// NotoSansCypriot.
  notoSansCypriot,

  /// NotoSansCyproMinoan.
  notoSansCyproMinoan,

  /// NotoSansDeseret.
  notoSansDeseret,

  /// NotoSansDevanagari.
  notoSansDevanagari,

  /// NotoSansDisplay.
  notoSansDisplay,

  /// NotoSansDuployan.
  notoSansDuployan,

  /// NotoSansEgyptianHieroglyphs.
  notoSansEgyptianHieroglyphs,

  /// NotoSansElbasan.
  notoSansElbasan,

  /// NotoSansElymaic.
  notoSansElymaic,

  /// NotoSansEthiopic.
  notoSansEthiopic,

  /// NotoSansGeorgian.
  notoSansGeorgian,

  /// NotoSansGlagolitic.
  notoSansGlagolitic,

  /// NotoSansGothic.
  notoSansGothic,

  /// NotoSansGrantha.
  notoSansGrantha,

  /// NotoSansGujarati.
  notoSansGujarati,

  /// NotoSansGunjalaGondi.
  notoSansGunjalaGondi,

  /// NotoSansGurmukhi.
  notoSansGurmukhi,

  /// NotoSansHK.
  notoSansHk,

  /// NotoSansHanifiRohingya.
  notoSansHanifiRohingya,

  /// NotoSansHanunoo.
  notoSansHanunoo,

  /// NotoSansHatran.
  notoSansHatran,

  /// NotoSansHebrew.
  notoSansHebrew,

  /// NotoSansImperialAramaic.
  notoSansImperialAramaic,

  /// NotoSansIndicSiyaqNumbers.
  notoSansIndicSiyaqNumbers,

  /// NotoSansInscriptionalPahlavi.
  notoSansInscriptionalPahlavi,

  /// NotoSansInscriptionalParthian.
  notoSansInscriptionalParthian,

  /// NotoSansJP.
  notoSansJp,

  /// NotoSansJavanese.
  notoSansJavanese,

  /// NotoSansKR.
  notoSansKr,

  /// NotoSansKaithi.
  notoSansKaithi,

  /// NotoSansKannada.
  notoSansKannada,

  /// NotoSansKawi.
  notoSansKawi,

  /// NotoSansKayahLi.
  notoSansKayahLi,

  /// NotoSansKharoshthi.
  notoSansKharoshthi,

  /// NotoSansKhmer.
  notoSansKhmer,

  /// NotoSansKhojki.
  notoSansKhojki,

  /// NotoSansKhudawadi.
  notoSansKhudawadi,

  /// NotoSansLao.
  notoSansLao,

  /// NotoSansLaoLooped.
  notoSansLaoLooped,

  /// NotoSansLepcha.
  notoSansLepcha,

  /// NotoSansLimbu.
  notoSansLimbu,

  /// NotoSansLinearA.
  notoSansLinearA,

  /// NotoSansLinearB.
  notoSansLinearB,

  /// NotoSansLisu.
  notoSansLisu,

  /// NotoSansLycian.
  notoSansLycian,

  /// NotoSansLydian.
  notoSansLydian,

  /// NotoSansMahajani.
  notoSansMahajani,

  /// NotoSansMalayalam.
  notoSansMalayalam,

  /// NotoSansMandaic.
  notoSansMandaic,

  /// NotoSansManichaean.
  notoSansManichaean,

  /// NotoSansMarchen.
  notoSansMarchen,

  /// NotoSansMasaramGondi.
  notoSansMasaramGondi,

  /// NotoSansMath.
  notoSansMath,

  /// NotoSansMayanNumerals.
  notoSansMayanNumerals,

  /// NotoSansMedefaidrin.
  notoSansMedefaidrin,

  /// NotoSansMeeteiMayek.
  notoSansMeeteiMayek,

  /// NotoSansMendeKikakui.
  notoSansMendeKikakui,

  /// NotoSansMeroitic.
  notoSansMeroitic,

  /// NotoSansMiao.
  notoSansMiao,

  /// NotoSansModi.
  notoSansModi,

  /// NotoSansMongolian.
  notoSansMongolian,

  /// NotoSansMono.
  notoSansMono,

  /// NotoSansMro.
  notoSansMro,

  /// NotoSansMultani.
  notoSansMultani,

  /// NotoSansMyanmar.
  notoSansMyanmar,

  /// NotoSansNKo.
  notoSansNKo,

  /// NotoSansNKoUnjoined.
  notoSansNKoUnjoined,

  /// NotoSansNabataean.
  notoSansNabataean,

  /// NotoSansNagMundari.
  notoSansNagMundari,

  /// NotoSansNandinagari.
  notoSansNandinagari,

  /// NotoSansNewTaiLue.
  notoSansNewTaiLue,

  /// NotoSansNewa.
  notoSansNewa,

  /// NotoSansNushu.
  notoSansNushu,

  /// NotoSansOgham.
  notoSansOgham,

  /// NotoSansOlChiki.
  notoSansOlChiki,

  /// NotoSansOldHungarian.
  notoSansOldHungarian,

  /// NotoSansOldItalic.
  notoSansOldItalic,

  /// NotoSansOldNorthArabian.
  notoSansOldNorthArabian,

  /// NotoSansOldPermic.
  notoSansOldPermic,

  /// NotoSansOldPersian.
  notoSansOldPersian,

  /// NotoSansOldSogdian.
  notoSansOldSogdian,

  /// NotoSansOldSouthArabian.
  notoSansOldSouthArabian,

  /// NotoSansOldTurkic.
  notoSansOldTurkic,

  /// NotoSansOriya.
  notoSansOriya,

  /// NotoSansOsage.
  notoSansOsage,

  /// NotoSansOsmanya.
  notoSansOsmanya,

  /// NotoSansPahawhHmong.
  notoSansPahawhHmong,

  /// NotoSansPalmyrene.
  notoSansPalmyrene,

  /// NotoSansPauCinHau.
  notoSansPauCinHau,

  /// NotoSansPhagsPa.
  notoSansPhagsPa,

  /// NotoSansPhoenician.
  notoSansPhoenician,

  /// NotoSansPsalterPahlavi.
  notoSansPsalterPahlavi,

  /// NotoSansRejang.
  notoSansRejang,

  /// NotoSansRunic.
  notoSansRunic,

  /// NotoSansSC.
  notoSansSc,

  /// NotoSansSamaritan.
  notoSansSamaritan,

  /// NotoSansSaurashtra.
  notoSansSaurashtra,

  /// NotoSansSharada.
  notoSansSharada,

  /// NotoSansShavian.
  notoSansShavian,

  /// NotoSansSiddham.
  notoSansSiddham,

  /// NotoSansSignWriting.
  notoSansSignWriting,

  /// NotoSansSinhala.
  notoSansSinhala,

  /// NotoSansSogdian.
  notoSansSogdian,

  /// NotoSansSoraSompeng.
  notoSansSoraSompeng,

  /// NotoSansSoyombo.
  notoSansSoyombo,

  /// NotoSansSundanese.
  notoSansSundanese,

  /// NotoSansSylotiNagri.
  notoSansSylotiNagri,

  /// NotoSansSymbols.
  notoSansSymbols,

  /// NotoSansSymbols2.
  notoSansSymbols2,

  /// NotoSansSyriac.
  notoSansSyriac,

  /// NotoSansSyriacEastern.
  notoSansSyriacEastern,

  /// NotoSansTC.
  notoSansTc,

  /// NotoSansTagalog.
  notoSansTagalog,

  /// NotoSansTagbanwa.
  notoSansTagbanwa,

  /// NotoSansTaiLe.
  notoSansTaiLe,

  /// NotoSansTaiTham.
  notoSansTaiTham,

  /// NotoSansTaiViet.
  notoSansTaiViet,

  /// NotoSansTakri.
  notoSansTakri,

  /// NotoSansTamil.
  notoSansTamil,

  /// NotoSansTamilSupplement.
  notoSansTamilSupplement,

  /// NotoSansTangsa.
  notoSansTangsa,

  /// NotoSansTelugu.
  notoSansTelugu,

  /// NotoSansThaana.
  notoSansThaana,

  /// NotoSansThai.
  notoSansThai,

  /// NotoSansThaiLooped.
  notoSansThaiLooped,

  /// NotoSansTifinagh.
  notoSansTifinagh,

  /// NotoSansTirhuta.
  notoSansTirhuta,

  /// NotoSansUgaritic.
  notoSansUgaritic,

  /// NotoSansVai.
  notoSansVai,

  /// NotoSansVithkuqi.
  notoSansVithkuqi,

  /// NotoSansWancho.
  notoSansWancho,

  /// NotoSansWarangCiti.
  notoSansWarangCiti,

  /// NotoSansYi.
  notoSansYi,

  /// NotoSansZanabazarSquare.
  notoSansZanabazarSquare,

  /// NotoSerif.
  notoSerif,

  /// NotoSerifAhom.
  notoSerifAhom,

  /// NotoSerifArmenian.
  notoSerifArmenian,

  /// NotoSerifBalinese.
  notoSerifBalinese,

  /// NotoSerifBengali.
  notoSerifBengali,

  /// NotoSerifDevanagari.
  notoSerifDevanagari,

  /// NotoSerifDisplay.
  notoSerifDisplay,

  /// NotoSerifDogra.
  notoSerifDogra,

  /// NotoSerifEthiopic.
  notoSerifEthiopic,

  /// NotoSerifGeorgian.
  notoSerifGeorgian,

  /// NotoSerifGrantha.
  notoSerifGrantha,

  /// NotoSerifGujarati.
  notoSerifGujarati,

  /// NotoSerifGurmukhi.
  notoSerifGurmukhi,

  /// NotoSerifHK.
  notoSerifHk,

  /// NotoSerifHebrew.
  notoSerifHebrew,

  /// NotoSerifJP.
  notoSerifJp,

  /// NotoSerifKR.
  notoSerifKr,

  /// NotoSerifKannada.
  notoSerifKannada,

  /// NotoSerifKhitanSmallScript.
  notoSerifKhitanSmallScript,

  /// NotoSerifKhmer.
  notoSerifKhmer,

  /// NotoSerifKhojki.
  notoSerifKhojki,

  /// NotoSerifLao.
  notoSerifLao,

  /// NotoSerifMakasar.
  notoSerifMakasar,

  /// NotoSerifMalayalam.
  notoSerifMalayalam,

  /// NotoSerifMyanmar.
  notoSerifMyanmar,

  /// NotoSerifNPHmong.
  notoSerifNpHmong,

  /// NotoSerifOldUyghur.
  notoSerifOldUyghur,

  /// NotoSerifOriya.
  notoSerifOriya,

  /// NotoSerifOttomanSiyaq.
  notoSerifOttomanSiyaq,

  /// NotoSerifSC.
  notoSerifSc,

  /// NotoSerifSinhala.
  notoSerifSinhala,

  /// NotoSerifTC.
  notoSerifTc,

  /// NotoSerifTamil.
  notoSerifTamil,

  /// NotoSerifTangut.
  notoSerifTangut,

  /// NotoSerifTelugu.
  notoSerifTelugu,

  /// NotoSerifThai.
  notoSerifThai,

  /// NotoSerifTibetan.
  notoSerifTibetan,

  /// NotoSerifToto.
  notoSerifToto,

  /// NotoSerifVithkuqi.
  notoSerifVithkuqi,

  /// NotoSerifYezidi.
  notoSerifYezidi,

  /// NotoTraditionalNushu.
  notoTraditionalNushu,

  /// NotoZnamennyMusicalNotation.
  notoZnamennyMusicalNotation,

  /// NovaCut.
  novaCut,

  /// NovaFlat.
  novaFlat,

  /// NovaMono.
  novaMono,

  /// NovaOval.
  novaOval,

  /// NovaRound.
  novaRound,

  /// NovaScript.
  novaScript,

  /// NovaSlim.
  novaSlim,

  /// NovaSquare.
  novaSquare,

  /// Numans.
  numans,

  /// Nunito.
  nunito,

  /// NunitoSans.
  nunitoSans,

  /// NuosuSIL.
  nuosuSil,

  /// OdibeeSans.
  odibeeSans,

  /// OdorMeanChey.
  odorMeanChey,

  /// Offside.
  offside,

  /// Oi.
  oi,

  /// Ojuju.
  ojuju,

  /// OldStandardTT.
  oldStandardTt,

  /// Oldenburg.
  oldenburg,

  /// Ole.
  ole,

  /// OleoScript.
  oleoScript,

  /// OleoScriptSwashCaps.
  oleoScriptSwashCaps,

  /// Onest.
  onest,

  /// OoohBaby.
  ooohBaby,

  /// OpenSans.
  openSans,

  /// Oranienbaum.
  oranienbaum,

  /// Orbit.
  orbit,

  /// Orbitron.
  orbitron,

  /// Oregano.
  oregano,

  /// OrelegaOne.
  orelegaOne,

  /// Orienta.
  orienta,

  /// OriginalSurfer.
  originalSurfer,

  /// Oswald.
  oswald,

  /// Outfit.
  outfit,

  /// OvertheRainbow.
  overTheRainbow,

  /// Overlock.
  overlock,

  /// OverlockSC.
  overlockSc,

  /// Overpass.
  overpass,

  /// OverpassMono.
  overpassMono,

  /// Ovo.
  ovo,

  /// Oxanium.
  oxanium,

  /// Oxygen.
  oxygen,

  /// OxygenMono.
  oxygenMono,

  /// PTMono.
  ptMono,

  /// PTSans.
  ptSans,

  /// PTSansCaption.
  ptSansCaption,

  /// PTSansNarrow.
  ptSansNarrow,

  /// PTSerif.
  ptSerif,

  /// PTSerifCaption.
  ptSerifCaption,

  /// Pacifico.
  pacifico,

  /// Padauk.
  padauk,

  /// PadyakkeExpandedOne.
  padyakkeExpandedOne,

  /// Palanquin.
  palanquin,

  /// PalanquinDark.
  palanquinDark,

  /// PaletteMosaic.
  paletteMosaic,

  /// Pangolin.
  pangolin,

  /// Paprika.
  paprika,

  /// Parisienne.
  parisienne,

  /// PasseroOne.
  passeroOne,

  /// PassionOne.
  passionOne,

  /// PassionsConflict.
  passionsConflict,

  /// PathwayExtreme.
  pathwayExtreme,

  /// PathwayGothicOne.
  pathwayGothicOne,

  /// PatrickHand.
  patrickHand,

  /// PatrickHandSC.
  patrickHandSc,

  /// Pattaya.
  pattaya,

  /// PatuaOne.
  patuaOne,

  /// Pavanam.
  pavanam,

  /// PaytoneOne.
  paytoneOne,

  /// Peddana.
  peddana,

  /// Peralta.
  peralta,

  /// PermanentMarker.
  permanentMarker,

  /// Petemoss.
  petemoss,

  /// PetitFormalScript.
  petitFormalScript,

  /// Petrona.
  petrona,

  /// Philosopher.
  philosopher,

  /// Phudu.
  phudu,

  /// Piazzolla.
  piazzolla,

  /// Piedra.
  piedra,

  /// PinyonScript.
  pinyonScript,

  /// PirataOne.
  pirataOne,

  /// PixelifySans.
  pixelifySans,

  /// Plaster.
  plaster,

  /// Platypi.
  platypi,

  /// Play.
  play,

  /// Playball.
  playball,

  /// Playfair.
  playfair,

  /// PlayfairDisplay.
  playfairDisplay,

  /// PlayfairDisplaySC.
  playfairDisplaySc,

  /// PlaypenSans.
  playpenSans,

  /// PlaywriteAR.
  playwriteAr,

  /// PlaywriteAT.
  playwriteAt,

  /// PlaywriteAUNSW.
  playwriteAuNsw,

  /// PlaywriteAUQLD.
  playwriteAuQld,

  /// PlaywriteAUSA.
  playwriteAuSa,

  /// PlaywriteAUTAS.
  playwriteAuTas,

  /// PlaywriteAUVIC.
  playwriteAuVic,

  /// PlaywriteBEVLG.
  playwriteBeVlg,

  /// PlaywriteBEWAL.
  playwriteBeWal,

  /// PlaywriteBR.
  playwriteBr,

  /// PlaywriteCA.
  playwriteCa,

  /// PlaywriteCL.
  playwriteCl,

  /// PlaywriteCO.
  playwriteCo,

  /// PlaywriteCU.
  playwriteCu,

  /// PlaywriteCZ.
  playwriteCz,

  /// PlaywriteDEGrund.
  playwriteDeGrund,

  /// PlaywriteDELA.
  playwriteDeLa,

  /// PlaywriteDESAS.
  playwriteDeSas,

  /// PlaywriteDEVA.
  playwriteDeVa,

  /// PlaywriteDKLoopet.
  playwriteDkLoopet,

  /// PlaywriteDKUloopet.
  playwriteDkUloopet,

  /// PlaywriteES.
  playwriteEs,

  /// PlaywriteESDeco.
  playwriteEsDeco,

  /// PlaywriteFRModerne.
  playwriteFrModerne,

  /// PlaywriteFRTrad.
  playwriteFrTrad,

  /// PlaywriteGBJ.
  playwriteGbJ,

  /// PlaywriteGBS.
  playwriteGbS,

  /// PlaywriteHR.
  playwriteHr,

  /// PlaywriteHRLijeva.
  playwriteHrLijeva,

  /// PlaywriteHU.
  playwriteHu,

  /// PlaywriteID.
  playwriteId,

  /// PlaywriteIE.
  playwriteIe,

  /// PlaywriteIN.
  playwriteIn,

  /// PlaywriteIS.
  playwriteIs,

  /// PlaywriteITModerna.
  playwriteItModerna,

  /// PlaywriteITTrad.
  playwriteItTrad,

  /// PlaywriteMX.
  playwriteMx,

  /// PlaywriteNGModern.
  playwriteNgModern,

  /// PlaywriteNL.
  playwriteNl,

  /// PlaywriteNO.
  playwriteNo,

  /// PlaywriteNZ.
  playwriteNz,

  /// PlaywritePE.
  playwritePe,

  /// PlaywritePL.
  playwritePl,

  /// PlaywritePT.
  playwritePt,

  /// PlaywriteRO.
  playwriteRo,

  /// PlaywriteSK.
  playwriteSk,

  /// PlaywriteTZ.
  playwriteTz,

  /// PlaywriteUSModern.
  playwriteUsModern,

  /// PlaywriteUSTrad.
  playwriteUsTrad,

  /// PlaywriteVN.
  playwriteVn,

  /// PlaywriteZA.
  playwriteZa,

  /// PlusJakartaSans.
  plusJakartaSans,

  /// Podkova.
  podkova,

  /// PoetsenOne.
  poetsenOne,

  /// PoiretOne.
  poiretOne,

  /// PollerOne.
  pollerOne,

  /// PoltawskiNowy.
  poltawskiNowy,

  /// Poly.
  poly,

  /// Pompiere.
  pompiere,

  /// PontanoSans.
  pontanoSans,

  /// PoorStory.
  poorStory,

  /// Poppins.
  poppins,

  /// PortLligatSans.
  portLligatSans,

  /// PortLligatSlab.
  portLligatSlab,

  /// PottaOne.
  pottaOne,

  /// PragatiNarrow.
  pragatiNarrow,

  /// Praise.
  praise,

  /// Prata.
  prata,

  /// Preahvihear.
  preahvihear,

  /// PressStart2P.
  pressStart2p,

  /// Pridi.
  pridi,

  /// PrincessSofia.
  princessSofia,

  /// Prociono.
  prociono,

  /// Prompt.
  prompt,

  /// ProstoOne.
  prostoOne,

  /// ProtestGuerrilla.
  protestGuerrilla,

  /// ProtestRevolution.
  protestRevolution,

  /// ProtestRiot.
  protestRiot,

  /// ProtestStrike.
  protestStrike,

  /// ProzaLibre.
  prozaLibre,

  /// PublicSans.
  publicSans,

  /// PuppiesPlay.
  puppiesPlay,

  /// Puritan.
  puritan,

  /// PurplePurse.
  purplePurse,

  /// Qahiri.
  qahiri,

  /// Quando.
  quando,

  /// Quantico.
  quantico,

  /// Quattrocento.
  quattrocento,

  /// QuattrocentoSans.
  quattrocentoSans,

  /// Questrial.
  questrial,

  /// Quicksand.
  quicksand,

  /// Quintessential.
  quintessential,

  /// Qwigley.
  qwigley,

  /// QwitcherGrypen.
  qwitcherGrypen,

  /// REM.
  rem,

  /// RacingSansOne.
  racingSansOne,

  /// RadioCanada.
  radioCanada,

  /// RadioCanadaBig.
  radioCanadaBig,

  /// Radley.
  radley,

  /// Rajdhani.
  rajdhani,

  /// Rakkas.
  rakkas,

  /// Raleway.
  raleway,

  /// RalewayDots.
  ralewayDots,

  /// Ramabhadra.
  ramabhadra,

  /// Ramaraja.
  ramaraja,

  /// Rambla.
  rambla,

  /// RammettoOne.
  rammettoOne,

  /// RampartOne.
  rampartOne,

  /// Ranchers.
  ranchers,

  /// Rancho.
  rancho,

  /// Ranga.
  ranga,

  /// Rasa.
  rasa,

  /// Rationale.
  rationale,

  /// RaviPrakash.
  raviPrakash,

  /// ReadexPro.
  readexPro,

  /// Recursive.
  recursive,

  /// RedHatDisplay.
  redHatDisplay,

  /// RedHatMono.
  redHatMono,

  /// RedHatText.
  redHatText,

  /// RedRose.
  redRose,

  /// Redacted.
  redacted,

  /// RedactedScript.
  redactedScript,

  /// RedditMono.
  redditMono,

  /// RedditSans.
  redditSans,

  /// RedditSansCondensed.
  redditSansCondensed,

  /// Redressed.
  redressed,

  /// ReemKufi.
  reemKufi,

  /// ReemKufiFun.
  reemKufiFun,

  /// ReemKufiInk.
  reemKufiInk,

  /// ReenieBeanie.
  reenieBeanie,

  /// ReggaeOne.
  reggaeOne,

  /// RethinkSans.
  rethinkSans,

  /// Revalia.
  revalia,

  /// RhodiumLibre.
  rhodiumLibre,

  /// Ribeye.
  ribeye,

  /// RibeyeMarrow.
  ribeyeMarrow,

  /// Righteous.
  righteous,

  /// Risque.
  risque,

  /// RoadRage.
  roadRage,

  /// Roboto.
  roboto,

  /// RobotoFlex.
  robotoFlex,

  /// RobotoMono.
  robotoMono,

  /// RobotoSerif.
  robotoSerif,

  /// RobotoSlab.
  robotoSlab,

  /// Rochester.
  rochester,

  /// Rock3D.
  rock3d,

  /// RockSalt.
  rockSalt,

  /// RocknRollOne.
  rocknRollOne,

  /// Rokkitt.
  rokkitt,

  /// Romanesco.
  romanesco,

  /// RopaSans.
  ropaSans,

  /// Rosario.
  rosario,

  /// Rosarivo.
  rosarivo,

  /// RougeScript.
  rougeScript,

  /// Rowdies.
  rowdies,

  /// RozhaOne.
  rozhaOne,

  /// Rubik.
  rubik,

  /// Rubik80sFade.
  rubik80sFade,

  /// RubikBeastly.
  rubikBeastly,

  /// RubikBrokenFax.
  rubikBrokenFax,

  /// RubikBubbles.
  rubikBubbles,

  /// RubikBurned.
  rubikBurned,

  /// RubikDirt.
  rubikDirt,

  /// RubikDistressed.
  rubikDistressed,

  /// RubikDoodleShadow.
  rubikDoodleShadow,

  /// RubikDoodleTriangles.
  rubikDoodleTriangles,

  /// RubikGemstones.
  rubikGemstones,

  /// RubikGlitch.
  rubikGlitch,

  /// RubikGlitchPop.
  rubikGlitchPop,

  /// RubikIso.
  rubikIso,

  /// RubikLines.
  rubikLines,

  /// RubikMaps.
  rubikMaps,

  /// RubikMarkerHatch.
  rubikMarkerHatch,

  /// RubikMaze.
  rubikMaze,

  /// RubikMicrobe.
  rubikMicrobe,

  /// RubikMonoOne.
  rubikMonoOne,

  /// RubikMoonrocks.
  rubikMoonrocks,

  /// RubikPixels.
  rubikPixels,

  /// RubikPuddles.
  rubikPuddles,

  /// RubikScribble.
  rubikScribble,

  /// RubikSprayPaint.
  rubikSprayPaint,

  /// RubikStorm.
  rubikStorm,

  /// RubikVinyl.
  rubikVinyl,

  /// RubikWetPaint.
  rubikWetPaint,

  /// Ruda.
  ruda,

  /// Rufina.
  rufina,

  /// RugeBoogie.
  rugeBoogie,

  /// Ruluko.
  ruluko,

  /// RumRaisin.
  rumRaisin,

  /// RuslanDisplay.
  ruslanDisplay,

  /// RussoOne.
  russoOne,

  /// Ruthie.
  ruthie,

  /// Ruwudu.
  ruwudu,

  /// Rye.
  rye,

  /// STIXTwoText.
  stixTwoText,

  /// Sacramento.
  sacramento,

  /// Sahitya.
  sahitya,

  /// Sail.
  sail,

  /// Saira.
  saira,

  /// SairaStencilOne.
  sairaStencilOne,

  /// Salsa.
  salsa,

  /// Sanchez.
  sanchez,

  /// Sancreek.
  sancreek,

  /// Sansita.
  sansita,

  /// SansitaSwashed.
  sansitaSwashed,

  /// Sarabun.
  sarabun,

  /// Sarala.
  sarala,

  /// Sarina.
  sarina,

  /// Sarpanch.
  sarpanch,

  /// SassyFrass.
  sassyFrass,

  /// Satisfy.
  satisfy,

  /// SawarabiGothic.
  sawarabiGothic,

  /// SawarabiMincho.
  sawarabiMincho,

  /// Scada.
  scada,

  /// ScheherazadeNew.
  scheherazadeNew,

  /// SchibstedGrotesk.
  schibstedGrotesk,

  /// Schoolbell.
  schoolbell,

  /// ScopeOne.
  scopeOne,

  /// SeaweedScript.
  seaweedScript,

  /// SecularOne.
  secularOne,

  /// Sedan.
  sedan,

  /// SedanSC.
  sedanSc,

  /// SedgwickAve.
  sedgwickAve,

  /// SedgwickAveDisplay.
  sedgwickAveDisplay,

  /// Sen.
  sen,

  /// SendFlowers.
  sendFlowers,

  /// Sevillana.
  sevillana,

  /// SeymourOne.
  seymourOne,

  /// ShadowsIntoLight.
  shadowsIntoLight,

  /// ShadowsIntoLightTwo.
  shadowsIntoLightTwo,

  /// Shalimar.
  shalimar,

  /// ShantellSans.
  shantellSans,

  /// Shanti.
  shanti,

  /// Share.
  share,

  /// ShareTech.
  shareTech,

  /// ShareTechMono.
  shareTechMono,

  /// ShipporiAntique.
  shipporiAntique,

  /// ShipporiAntiqueB1.
  shipporiAntiqueB1,

  /// ShipporiMincho.
  shipporiMincho,

  /// ShipporiMinchoB1.
  shipporiMinchoB1,

  /// Shizuru.
  shizuru,

  /// Shojumaru.
  shojumaru,

  /// ShortStack.
  shortStack,

  /// Shrikhand.
  shrikhand,

  /// Siemreap.
  siemreap,

  /// Sigmar.
  sigmar,

  /// SigmarOne.
  sigmarOne,

  /// Signika.
  signika,

  /// SignikaNegative.
  signikaNegative,

  /// Silkscreen.
  silkscreen,

  /// Simonetta.
  simonetta,

  /// SingleDay.
  singleDay,

  /// Sintony.
  sintony,

  /// SirinStencil.
  sirinStencil,

  /// SixCaps.
  sixCaps,

  /// Sixtyfour.
  sixtyfour,

  /// Skranji.
  skranji,

  /// Slabo13px.
  slabo13px,

  /// Slabo27px.
  slabo27px,

  /// Slackey.
  slackey,

  /// SlacksideOne.
  slacksideOne,

  /// Smokum.
  smokum,

  /// Smooch.
  smooch,

  /// SmoochSans.
  smoochSans,

  /// Smythe.
  smythe,

  /// Sniglet.
  sniglet,

  /// Snippet.
  snippet,

  /// SnowburstOne.
  snowburstOne,

  /// SofadiOne.
  sofadiOne,

  /// Sofia.
  sofia,

  /// SofiaSans.
  sofiaSans,

  /// SofiaSansCondensed.
  sofiaSansCondensed,

  /// SofiaSansExtraCondensed.
  sofiaSansExtraCondensed,

  /// SofiaSansSemiCondensed.
  sofiaSansSemiCondensed,

  /// Solitreo.
  solitreo,

  /// Solway.
  solway,

  /// SometypeMono.
  sometypeMono,

  /// SongMyung.
  songMyung,

  /// Sono.
  sono,

  /// SonsieOne.
  sonsieOne,

  /// Sora.
  sora,

  /// SortsMillGoudy.
  sortsMillGoudy,

  /// SourceCodePro.
  sourceCodePro,

  /// SourceSans3.
  sourceSans3,

  /// SourceSerif4.
  sourceSerif4,

  /// SpaceGrotesk.
  spaceGrotesk,

  /// SpaceMono.
  spaceMono,

  /// SpecialElite.
  specialElite,

  /// Spectral.
  spectral,

  /// SpectralSC.
  spectralSc,

  /// SpicyRice.
  spicyRice,

  /// Spinnaker.
  spinnaker,

  /// Spirax.
  spirax,

  /// Splash.
  splash,

  /// SplineSans.
  splineSans,

  /// SplineSansMono.
  splineSansMono,

  /// SquadaOne.
  squadaOne,

  /// SquarePeg.
  squarePeg,

  /// SreeKrushnadevaraya.
  sreeKrushnadevaraya,

  /// Sriracha.
  sriracha,

  /// Srisakdi.
  srisakdi,

  /// Staatliches.
  staatliches,

  /// Stalemate.
  stalemate,

  /// StalinistOne.
  stalinistOne,

  /// StardosStencil.
  stardosStencil,

  /// Stick.
  stick,

  /// StickNoBills.
  stickNoBills,

  /// StintUltraCondensed.
  stintUltraCondensed,

  /// StintUltraExpanded.
  stintUltraExpanded,

  /// Stoke.
  stoke,

  /// Strait.
  strait,

  /// StyleScript.
  styleScript,

  /// Stylish.
  stylish,

  /// SueEllenFrancisco.
  sueEllenFrancisco,

  /// SuezOne.
  suezOne,

  /// SulphurPoint.
  sulphurPoint,

  /// Sumana.
  sumana,

  /// Sunflower.
  sunflower,

  /// Sunshiney.
  sunshiney,

  /// SupermercadoOne.
  supermercadoOne,

  /// Sura.
  sura,

  /// Suranna.
  suranna,

  /// Suravaram.
  suravaram,

  /// Suwannaphum.
  suwannaphum,

  /// SwankyandMooMoo.
  swankyAndMooMoo,

  /// Syncopate.
  syncopate,

  /// Syne.
  syne,

  /// SyneMono.
  syneMono,

  /// SyneTactile.
  syneTactile,

  /// TacOne.
  tacOne,

  /// TaiHeritagePro.
  taiHeritagePro,

  /// Tajawal.
  tajawal,

  /// Tangerine.
  tangerine,

  /// Tapestry.
  tapestry,

  /// Taprom.
  taprom,

  /// Tauri.
  tauri,

  /// Taviraj.
  taviraj,

  /// Teachers.
  teachers,

  /// Teko.
  teko,

  /// Tektur.
  tektur,

  /// Telex.
  telex,

  /// TenaliRamakrishna.
  tenaliRamakrishna,

  /// TenorSans.
  tenorSans,

  /// TextMeOne.
  textMeOne,

  /// Texturina.
  texturina,

  /// Thasadith.
  thasadith,

  /// TheGirlNextDoor.
  theGirlNextDoor,

  /// TheNautigal.
  theNautigal,

  /// Tienne.
  tienne,

  /// Tillana.
  tillana,

  /// TiltNeon.
  tiltNeon,

  /// TiltPrism.
  tiltPrism,

  /// TiltWarp.
  tiltWarp,

  /// Timmana.
  timmana,

  /// Tinos.
  tinos,

  /// Tiny5.
  tiny5,

  /// TiroBangla.
  tiroBangla,

  /// TiroDevanagariHindi.
  tiroDevanagariHindi,

  /// TiroDevanagariMarathi.
  tiroDevanagariMarathi,

  /// TiroDevanagariSanskrit.
  tiroDevanagariSanskrit,

  /// TiroGurmukhi.
  tiroGurmukhi,

  /// TiroKannada.
  tiroKannada,

  /// TiroTamil.
  tiroTamil,

  /// TiroTelugu.
  tiroTelugu,

  /// TitanOne.
  titanOne,

  /// TitilliumWeb.
  titilliumWeb,

  /// Tomorrow.
  tomorrow,

  /// Tourney.
  tourney,

  /// TradeWinds.
  tradeWinds,

  /// TrainOne.
  trainOne,

  /// Trirong.
  trirong,

  /// Trispace.
  trispace,

  /// Trocchi.
  trocchi,

  /// Trochut.
  trochut,

  /// Truculenta.
  truculenta,

  /// Trykker.
  trykker,

  /// TsukimiRounded.
  tsukimiRounded,

  /// TulpenOne.
  tulpenOne,

  /// TurretRoad.
  turretRoad,

  /// TwinkleStar.
  twinkleStar,

  /// Ubuntu.
  ubuntu,

  /// UbuntuCondensed.
  ubuntuCondensed,

  /// UbuntuMono.
  ubuntuMono,

  /// UbuntuSans.
  ubuntuSans,

  /// UbuntuSansMono.
  ubuntuSansMono,

  /// Uchen.
  uchen,

  /// Ultra.
  ultra,

  /// Unbounded.
  unbounded,

  /// UncialAntiqua.
  uncialAntiqua,

  /// Underdog.
  underdog,

  /// UnicaOne.
  unicaOne,

  /// UnifrakturCook.
  unifrakturCook,

  /// UnifrakturMaguntia.
  unifrakturMaguntia,

  /// Unkempt.
  unkempt,

  /// Unlock.
  unlock,

  /// Unna.
  unna,

  /// Updock.
  updock,

  /// Urbanist.
  urbanist,

  /// VT323.
  vt323,

  /// VampiroOne.
  vampiroOne,

  /// Varela.
  varela,

  /// VarelaRound.
  varelaRound,

  /// Varta.
  varta,

  /// VastShadow.
  vastShadow,

  /// Vazirmatn.
  vazirmatn,

  /// VesperLibre.
  vesperLibre,

  /// ViaodaLibre.
  viaodaLibre,

  /// Vibes.
  vibes,

  /// Vibur.
  vibur,

  /// VictorMono.
  victorMono,

  /// Vidaloka.
  vidaloka,

  /// Viga.
  viga,

  /// VinaSans.
  vinaSans,

  /// Voces.
  voces,

  /// Volkhov.
  volkhov,

  /// Vollkorn.
  vollkorn,

  /// VollkornSC.
  vollkornSc,

  /// Voltaire.
  voltaire,

  /// VujahdayScript.
  vujahdayScript,

  /// WaitingfortheSunrise.
  waitingForTheSunrise,

  /// Wallpoet.
  wallpoet,

  /// WalterTurncoat.
  walterTurncoat,

  /// Warnes.
  warnes,

  /// WaterBrush.
  waterBrush,

  /// Waterfall.
  waterfall,

  /// Wavefont.
  wavefont,

  /// Wellfleet.
  wellfleet,

  /// WendyOne.
  wendyOne,

  /// Whisper.
  whisper,

  /// WindSong.
  windSong,

  /// WireOne.
  wireOne,

  /// Wittgenstein.
  wittgenstein,

  /// WixMadeforDisplay.
  wixMadeforDisplay,

  /// WixMadeforText.
  wixMadeforText,

  /// WorkSans.
  workSans,

  /// Workbench.
  workbench,

  /// XanhMono.
  xanhMono,

  /// Yaldevi.
  yaldevi,

  /// YanoneKaffeesatz.
  yanoneKaffeesatz,

  /// Yantramanav.
  yantramanav,

  /// Yarndings12.
  yarndings12,

  /// Yarndings12Charted.
  yarndings12Charted,

  /// Yarndings20.
  yarndings20,

  /// Yarndings20Charted.
  yarndings20Charted,

  /// YatraOne.
  yatraOne,

  /// Yellowtail.
  yellowtail,

  /// YeonSung.
  yeonSung,

  /// YesevaOne.
  yesevaOne,

  /// Yesteryear.
  yesteryear,

  /// Yomogi.
  yomogi,

  /// YoungSerif.
  youngSerif,

  /// Yrsa.
  yrsa,

  /// Ysabeau.
  ysabeau,

  /// YsabeauInfant.
  ysabeauInfant,

  /// YsabeauOffice.
  ysabeauOffice,

  /// YsabeauSC.
  ysabeauSc,

  /// YujiBoku.
  yujiBoku,

  /// YujiHentaiganaAkari.
  yujiHentaiganaAkari,

  /// YujiHentaiganaAkebono.
  yujiHentaiganaAkebono,

  /// YujiMai.
  yujiMai,

  /// YujiSyuku.
  yujiSyuku,

  /// YuseiMagic.
  yuseiMagic,

  /// ZCOOLKuaiLe.
  zcoolKuaiLe,

  /// ZCOOLQingKeHuangYou.
  zcoolQingKeHuangYou,

  /// ZCOOLXiaoWei.
  zcoolXiaoWei,

  /// Zain.
  zain,

  /// ZenAntique.
  zenAntique,

  /// ZenAntiqueSoft.
  zenAntiqueSoft,

  /// ZenDots.
  zenDots,

  /// ZenKakuGothicAntique.
  zenKakuGothicAntique,

  /// ZenKakuGothicNew.
  zenKakuGothicNew,

  /// ZenKurenaido.
  zenKurenaido,

  /// ZenLoop.
  zenLoop,

  /// ZenMaruGothic.
  zenMaruGothic,

  /// ZenOldMincho.
  zenOldMincho,

  /// ZenTokyoZoo.
  zenTokyoZoo,

  /// Zeyada.
  zeyada,

  /// ZhiMangXing.
  zhiMangXing,

  /// ZillaSlab.
  zillaSlab,

  /// ZillaSlabHighlight.
  zillaSlabHighlight;

  @internal
  @override
  TextStyle styled(TextStyle style) => switch (this) {
    FontFamily.system => style,
    FontFamily.aBeeZee => GoogleFonts.aBeeZee(textStyle: style),
    FontFamily.aDLaMDisplay => GoogleFonts.aDLaMDisplay(textStyle: style),
    FontFamily.arOneSans => GoogleFonts.arOneSans(textStyle: style),
    FontFamily.abel => GoogleFonts.abel(textStyle: style),
    FontFamily.abhayaLibre => GoogleFonts.abhayaLibre(textStyle: style),
    FontFamily.aboreto => GoogleFonts.aboreto(textStyle: style),
    FontFamily.abrilFatface => GoogleFonts.abrilFatface(textStyle: style),
    FontFamily.abyssinicaSil => GoogleFonts.abyssinicaSil(textStyle: style),
    FontFamily.aclonica => GoogleFonts.aclonica(textStyle: style),
    FontFamily.acme => GoogleFonts.acme(textStyle: style),
    FontFamily.actor => GoogleFonts.actor(textStyle: style),
    FontFamily.adamina => GoogleFonts.adamina(textStyle: style),
    FontFamily.adventPro => GoogleFonts.adventPro(textStyle: style),
    FontFamily.afacad => GoogleFonts.afacad(textStyle: style),
    FontFamily.agbalumo => GoogleFonts.agbalumo(textStyle: style),
    FontFamily.agdasima => GoogleFonts.agdasima(textStyle: style),
    FontFamily.aguafinaScript => GoogleFonts.aguafinaScript(textStyle: style),
    FontFamily.akatab => GoogleFonts.akatab(textStyle: style),
    FontFamily.akayaKanadaka => GoogleFonts.akayaKanadaka(textStyle: style),
    FontFamily.akayaTelivigala => GoogleFonts.akayaTelivigala(textStyle: style),
    FontFamily.akronim => GoogleFonts.akronim(textStyle: style),
    FontFamily.akshar => GoogleFonts.akshar(textStyle: style),
    FontFamily.aladin => GoogleFonts.aladin(textStyle: style),
    FontFamily.alata => GoogleFonts.alata(textStyle: style),
    FontFamily.alatsi => GoogleFonts.alatsi(textStyle: style),
    FontFamily.albertSans => GoogleFonts.albertSans(textStyle: style),
    FontFamily.aldrich => GoogleFonts.aldrich(textStyle: style),
    FontFamily.alef => GoogleFonts.alef(textStyle: style),
    FontFamily.alegreya => GoogleFonts.alegreya(textStyle: style),
    FontFamily.alegreyaSc => GoogleFonts.alegreyaSc(textStyle: style),
    FontFamily.alegreyaSans => GoogleFonts.alegreyaSans(textStyle: style),
    FontFamily.alegreyaSansSc => GoogleFonts.alegreyaSansSc(textStyle: style),
    FontFamily.aleo => GoogleFonts.aleo(textStyle: style),
    FontFamily.alexBrush => GoogleFonts.alexBrush(textStyle: style),
    FontFamily.alexandria => GoogleFonts.alexandria(textStyle: style),
    FontFamily.alfaSlabOne => GoogleFonts.alfaSlabOne(textStyle: style),
    FontFamily.alice => GoogleFonts.alice(textStyle: style),
    FontFamily.alike => GoogleFonts.alike(textStyle: style),
    FontFamily.alikeAngular => GoogleFonts.alikeAngular(textStyle: style),
    FontFamily.alkalami => GoogleFonts.alkalami(textStyle: style),
    FontFamily.alkatra => GoogleFonts.alkatra(textStyle: style),
    FontFamily.allan => GoogleFonts.allan(textStyle: style),
    FontFamily.allerta => GoogleFonts.allerta(textStyle: style),
    FontFamily.allertaStencil => GoogleFonts.allertaStencil(textStyle: style),
    FontFamily.allison => GoogleFonts.allison(textStyle: style),
    FontFamily.allura => GoogleFonts.allura(textStyle: style),
    FontFamily.almarai => GoogleFonts.almarai(textStyle: style),
    FontFamily.almendra => GoogleFonts.almendra(textStyle: style),
    FontFamily.almendraDisplay => GoogleFonts.almendraDisplay(textStyle: style),
    FontFamily.almendraSc => GoogleFonts.almendraSc(textStyle: style),
    FontFamily.alumniSans => GoogleFonts.alumniSans(textStyle: style),
    FontFamily.alumniSansCollegiateOne => GoogleFonts.alumniSansCollegiateOne(textStyle: style),
    FontFamily.alumniSansInlineOne => GoogleFonts.alumniSansInlineOne(textStyle: style),
    FontFamily.alumniSansPinstripe => GoogleFonts.alumniSansPinstripe(textStyle: style),
    FontFamily.amarante => GoogleFonts.amarante(textStyle: style),
    FontFamily.amaranth => GoogleFonts.amaranth(textStyle: style),
    FontFamily.amaticSc => GoogleFonts.amaticSc(textStyle: style),
    FontFamily.amethysta => GoogleFonts.amethysta(textStyle: style),
    FontFamily.amiko => GoogleFonts.amiko(textStyle: style),
    FontFamily.amiri => GoogleFonts.amiri(textStyle: style),
    FontFamily.amiriQuran => GoogleFonts.amiriQuran(textStyle: style),
    FontFamily.amita => GoogleFonts.amita(textStyle: style),
    FontFamily.anaheim => GoogleFonts.anaheim(textStyle: style),
    FontFamily.andadaPro => GoogleFonts.andadaPro(textStyle: style),
    FontFamily.andika => GoogleFonts.andika(textStyle: style),
    FontFamily.anekBangla => GoogleFonts.anekBangla(textStyle: style),
    FontFamily.anekDevanagari => GoogleFonts.anekDevanagari(textStyle: style),
    FontFamily.anekGujarati => GoogleFonts.anekGujarati(textStyle: style),
    FontFamily.anekGurmukhi => GoogleFonts.anekGurmukhi(textStyle: style),
    FontFamily.anekKannada => GoogleFonts.anekKannada(textStyle: style),
    FontFamily.anekLatin => GoogleFonts.anekLatin(textStyle: style),
    FontFamily.anekMalayalam => GoogleFonts.anekMalayalam(textStyle: style),
    FontFamily.anekOdia => GoogleFonts.anekOdia(textStyle: style),
    FontFamily.anekTamil => GoogleFonts.anekTamil(textStyle: style),
    FontFamily.anekTelugu => GoogleFonts.anekTelugu(textStyle: style),
    FontFamily.angkor => GoogleFonts.angkor(textStyle: style),
    FontFamily.annapurnaSil => GoogleFonts.annapurnaSil(textStyle: style),
    FontFamily.annieUseYourTelescope => GoogleFonts.annieUseYourTelescope(textStyle: style),
    FontFamily.anonymousPro => GoogleFonts.anonymousPro(textStyle: style),
    FontFamily.anta => GoogleFonts.anta(textStyle: style),
    FontFamily.antic => GoogleFonts.antic(textStyle: style),
    FontFamily.anticDidone => GoogleFonts.anticDidone(textStyle: style),
    FontFamily.anticSlab => GoogleFonts.anticSlab(textStyle: style),
    FontFamily.anton => GoogleFonts.anton(textStyle: style),
    FontFamily.antonSc => GoogleFonts.antonSc(textStyle: style),
    FontFamily.antonio => GoogleFonts.antonio(textStyle: style),
    FontFamily.anuphan => GoogleFonts.anuphan(textStyle: style),
    FontFamily.anybody => GoogleFonts.anybody(textStyle: style),
    FontFamily.aoboshiOne => GoogleFonts.aoboshiOne(textStyle: style),
    FontFamily.arapey => GoogleFonts.arapey(textStyle: style),
    FontFamily.arbutus => GoogleFonts.arbutus(textStyle: style),
    FontFamily.arbutusSlab => GoogleFonts.arbutusSlab(textStyle: style),
    FontFamily.architectsDaughter => GoogleFonts.architectsDaughter(textStyle: style),
    FontFamily.archivo => GoogleFonts.archivo(textStyle: style),
    FontFamily.archivoBlack => GoogleFonts.archivoBlack(textStyle: style),
    FontFamily.archivoNarrow => GoogleFonts.archivoNarrow(textStyle: style),
    FontFamily.areYouSerious => GoogleFonts.areYouSerious(textStyle: style),
    FontFamily.arefRuqaa => GoogleFonts.arefRuqaa(textStyle: style),
    FontFamily.arefRuqaaInk => GoogleFonts.arefRuqaaInk(textStyle: style),
    FontFamily.arima => GoogleFonts.arima(textStyle: style),
    FontFamily.arimo => GoogleFonts.arimo(textStyle: style),
    FontFamily.arizonia => GoogleFonts.arizonia(textStyle: style),
    FontFamily.armata => GoogleFonts.armata(textStyle: style),
    FontFamily.arsenal => GoogleFonts.arsenal(textStyle: style),
    FontFamily.arsenalSc => GoogleFonts.arsenalSc(textStyle: style),
    FontFamily.artifika => GoogleFonts.artifika(textStyle: style),
    FontFamily.arvo => GoogleFonts.arvo(textStyle: style),
    FontFamily.arya => GoogleFonts.arya(textStyle: style),
    FontFamily.asap => GoogleFonts.asap(textStyle: style),
    FontFamily.asar => GoogleFonts.asar(textStyle: style),
    FontFamily.asset => GoogleFonts.asset(textStyle: style),
    FontFamily.assistant => GoogleFonts.assistant(textStyle: style),
    FontFamily.astloch => GoogleFonts.astloch(textStyle: style),
    FontFamily.asul => GoogleFonts.asul(textStyle: style),
    FontFamily.athiti => GoogleFonts.athiti(textStyle: style),
    FontFamily.atkinsonHyperlegible => GoogleFonts.atkinsonHyperlegible(textStyle: style),
    FontFamily.atma => GoogleFonts.atma(textStyle: style),
    FontFamily.atomicAge => GoogleFonts.atomicAge(textStyle: style),
    FontFamily.aubrey => GoogleFonts.aubrey(textStyle: style),
    FontFamily.audiowide => GoogleFonts.audiowide(textStyle: style),
    FontFamily.autourOne => GoogleFonts.autourOne(textStyle: style),
    FontFamily.average => GoogleFonts.average(textStyle: style),
    FontFamily.averageSans => GoogleFonts.averageSans(textStyle: style),
    FontFamily.averiaGruesaLibre => GoogleFonts.averiaGruesaLibre(textStyle: style),
    FontFamily.averiaLibre => GoogleFonts.averiaLibre(textStyle: style),
    FontFamily.averiaSansLibre => GoogleFonts.averiaSansLibre(textStyle: style),
    FontFamily.averiaSerifLibre => GoogleFonts.averiaSerifLibre(textStyle: style),
    FontFamily.azeretMono => GoogleFonts.azeretMono(textStyle: style),
    FontFamily.b612 => GoogleFonts.b612(textStyle: style),
    FontFamily.b612Mono => GoogleFonts.b612Mono(textStyle: style),
    FontFamily.bizUDGothic => GoogleFonts.bizUDGothic(textStyle: style),
    FontFamily.bizUDMincho => GoogleFonts.bizUDMincho(textStyle: style),
    FontFamily.bizUDPGothic => GoogleFonts.bizUDPGothic(textStyle: style),
    FontFamily.bizUDPMincho => GoogleFonts.bizUDPMincho(textStyle: style),
    FontFamily.babylonica => GoogleFonts.babylonica(textStyle: style),
    FontFamily.bacasimeAntique => GoogleFonts.bacasimeAntique(textStyle: style),
    FontFamily.badScript => GoogleFonts.badScript(textStyle: style),
    FontFamily.bagelFatOne => GoogleFonts.bagelFatOne(textStyle: style),
    FontFamily.bahiana => GoogleFonts.bahiana(textStyle: style),
    FontFamily.bahianita => GoogleFonts.bahianita(textStyle: style),
    FontFamily.baiJamjuree => GoogleFonts.baiJamjuree(textStyle: style),
    FontFamily.bakbakOne => GoogleFonts.bakbakOne(textStyle: style),
    FontFamily.ballet => GoogleFonts.ballet(textStyle: style),
    FontFamily.baloo2 => GoogleFonts.baloo2(textStyle: style),
    FontFamily.balooBhai2 => GoogleFonts.balooBhai2(textStyle: style),
    FontFamily.balooBhaijaan2 => GoogleFonts.balooBhaijaan2(textStyle: style),
    FontFamily.balooBhaina2 => GoogleFonts.balooBhaina2(textStyle: style),
    FontFamily.balooChettan2 => GoogleFonts.balooChettan2(textStyle: style),
    FontFamily.balooDa2 => GoogleFonts.balooDa2(textStyle: style),
    FontFamily.balooPaaji2 => GoogleFonts.balooPaaji2(textStyle: style),
    FontFamily.balooTamma2 => GoogleFonts.balooTamma2(textStyle: style),
    FontFamily.balooTammudu2 => GoogleFonts.balooTammudu2(textStyle: style),
    FontFamily.balooThambi2 => GoogleFonts.balooThambi2(textStyle: style),
    FontFamily.balsamiqSans => GoogleFonts.balsamiqSans(textStyle: style),
    FontFamily.balthazar => GoogleFonts.balthazar(textStyle: style),
    FontFamily.bangers => GoogleFonts.bangers(textStyle: style),
    FontFamily.barlow => GoogleFonts.barlow(textStyle: style),
    FontFamily.barlowCondensed => GoogleFonts.barlowCondensed(textStyle: style),
    FontFamily.barlowSemiCondensed => GoogleFonts.barlowSemiCondensed(textStyle: style),
    FontFamily.barriecito => GoogleFonts.barriecito(textStyle: style),
    FontFamily.barrio => GoogleFonts.barrio(textStyle: style),
    FontFamily.basic => GoogleFonts.basic(textStyle: style),
    FontFamily.baskervville => GoogleFonts.baskervville(textStyle: style),
    FontFamily.baskervvilleSc => GoogleFonts.baskervvilleSc(textStyle: style),
    FontFamily.battambang => GoogleFonts.battambang(textStyle: style),
    FontFamily.baumans => GoogleFonts.baumans(textStyle: style),
    FontFamily.bayon => GoogleFonts.bayon(textStyle: style),
    FontFamily.beVietnamPro => GoogleFonts.beVietnamPro(textStyle: style),
    FontFamily.beauRivage => GoogleFonts.beauRivage(textStyle: style),
    FontFamily.bebasNeue => GoogleFonts.bebasNeue(textStyle: style),
    FontFamily.beiruti => GoogleFonts.beiruti(textStyle: style),
    FontFamily.belanosima => GoogleFonts.belanosima(textStyle: style),
    FontFamily.belgrano => GoogleFonts.belgrano(textStyle: style),
    FontFamily.bellefair => GoogleFonts.bellefair(textStyle: style),
    FontFamily.belleza => GoogleFonts.belleza(textStyle: style),
    FontFamily.bellota => GoogleFonts.bellota(textStyle: style),
    FontFamily.bellotaText => GoogleFonts.bellotaText(textStyle: style),
    FontFamily.benchNine => GoogleFonts.benchNine(textStyle: style),
    FontFamily.benne => GoogleFonts.benne(textStyle: style),
    FontFamily.bentham => GoogleFonts.bentham(textStyle: style),
    FontFamily.berkshireSwash => GoogleFonts.berkshireSwash(textStyle: style),
    FontFamily.besley => GoogleFonts.besley(textStyle: style),
    FontFamily.bethEllen => GoogleFonts.bethEllen(textStyle: style),
    FontFamily.bevan => GoogleFonts.bevan(textStyle: style),
    FontFamily.bhuTukaExpandedOne => GoogleFonts.bhuTukaExpandedOne(textStyle: style),
    FontFamily.bigelowRules => GoogleFonts.bigelowRules(textStyle: style),
    FontFamily.bigshotOne => GoogleFonts.bigshotOne(textStyle: style),
    FontFamily.bilbo => GoogleFonts.bilbo(textStyle: style),
    FontFamily.bilboSwashCaps => GoogleFonts.bilboSwashCaps(textStyle: style),
    FontFamily.bioRhyme => GoogleFonts.bioRhyme(textStyle: style),
    FontFamily.birthstone => GoogleFonts.birthstone(textStyle: style),
    FontFamily.birthstoneBounce => GoogleFonts.birthstoneBounce(textStyle: style),
    FontFamily.biryani => GoogleFonts.biryani(textStyle: style),
    FontFamily.bitter => GoogleFonts.bitter(textStyle: style),
    FontFamily.blackAndWhitePicture => GoogleFonts.blackAndWhitePicture(textStyle: style),
    FontFamily.blackHanSans => GoogleFonts.blackHanSans(textStyle: style),
    FontFamily.blackOpsOne => GoogleFonts.blackOpsOne(textStyle: style),
    FontFamily.blaka => GoogleFonts.blaka(textStyle: style),
    FontFamily.blakaHollow => GoogleFonts.blakaHollow(textStyle: style),
    FontFamily.blakaInk => GoogleFonts.blakaInk(textStyle: style),
    FontFamily.blinker => GoogleFonts.blinker(textStyle: style),
    FontFamily.bodoniModa => GoogleFonts.bodoniModa(textStyle: style),
    FontFamily.bodoniModaSc => GoogleFonts.bodoniModaSc(textStyle: style),
    FontFamily.bokor => GoogleFonts.bokor(textStyle: style),
    FontFamily.bonaNova => GoogleFonts.bonaNova(textStyle: style),
    FontFamily.bonaNovaSc => GoogleFonts.bonaNovaSc(textStyle: style),
    FontFamily.bonbon => GoogleFonts.bonbon(textStyle: style),
    FontFamily.bonheurRoyale => GoogleFonts.bonheurRoyale(textStyle: style),
    FontFamily.boogaloo => GoogleFonts.boogaloo(textStyle: style),
    FontFamily.borel => GoogleFonts.borel(textStyle: style),
    FontFamily.bowlbyOne => GoogleFonts.bowlbyOne(textStyle: style),
    FontFamily.bowlbyOneSc => GoogleFonts.bowlbyOneSc(textStyle: style),
    FontFamily.braahOne => GoogleFonts.braahOne(textStyle: style),
    FontFamily.brawler => GoogleFonts.brawler(textStyle: style),
    FontFamily.breeSerif => GoogleFonts.breeSerif(textStyle: style),
    FontFamily.bricolageGrotesque => GoogleFonts.bricolageGrotesque(textStyle: style),
    FontFamily.brunoAce => GoogleFonts.brunoAce(textStyle: style),
    FontFamily.brunoAceSc => GoogleFonts.brunoAceSc(textStyle: style),
    FontFamily.brygada1918 => GoogleFonts.brygada1918(textStyle: style),
    FontFamily.bubblegumSans => GoogleFonts.bubblegumSans(textStyle: style),
    FontFamily.bubblerOne => GoogleFonts.bubblerOne(textStyle: style),
    FontFamily.buda => GoogleFonts.buda(textStyle: style),
    FontFamily.buenard => GoogleFonts.buenard(textStyle: style),
    FontFamily.bungee => GoogleFonts.bungee(textStyle: style),
    FontFamily.bungeeHairline => GoogleFonts.bungeeHairline(textStyle: style),
    FontFamily.bungeeInline => GoogleFonts.bungeeInline(textStyle: style),
    FontFamily.bungeeOutline => GoogleFonts.bungeeOutline(textStyle: style),
    FontFamily.bungeeShade => GoogleFonts.bungeeShade(textStyle: style),
    FontFamily.bungeeSpice => GoogleFonts.bungeeSpice(textStyle: style),
    FontFamily.butcherman => GoogleFonts.butcherman(textStyle: style),
    FontFamily.butterflyKids => GoogleFonts.butterflyKids(textStyle: style),
    FontFamily.cabin => GoogleFonts.cabin(textStyle: style),
    FontFamily.cabinSketch => GoogleFonts.cabinSketch(textStyle: style),
    FontFamily.cactusClassicalSerif => GoogleFonts.cactusClassicalSerif(textStyle: style),
    FontFamily.caesarDressing => GoogleFonts.caesarDressing(textStyle: style),
    FontFamily.cagliostro => GoogleFonts.cagliostro(textStyle: style),
    FontFamily.cairo => GoogleFonts.cairo(textStyle: style),
    FontFamily.cairoPlay => GoogleFonts.cairoPlay(textStyle: style),
    FontFamily.caladea => GoogleFonts.caladea(textStyle: style),
    FontFamily.calistoga => GoogleFonts.calistoga(textStyle: style),
    FontFamily.calligraffitti => GoogleFonts.calligraffitti(textStyle: style),
    FontFamily.cambay => GoogleFonts.cambay(textStyle: style),
    FontFamily.cambo => GoogleFonts.cambo(textStyle: style),
    FontFamily.candal => GoogleFonts.candal(textStyle: style),
    FontFamily.cantarell => GoogleFonts.cantarell(textStyle: style),
    FontFamily.cantataOne => GoogleFonts.cantataOne(textStyle: style),
    FontFamily.cantoraOne => GoogleFonts.cantoraOne(textStyle: style),
    FontFamily.caprasimo => GoogleFonts.caprasimo(textStyle: style),
    FontFamily.capriola => GoogleFonts.capriola(textStyle: style),
    FontFamily.caramel => GoogleFonts.caramel(textStyle: style),
    FontFamily.carattere => GoogleFonts.carattere(textStyle: style),
    FontFamily.cardo => GoogleFonts.cardo(textStyle: style),
    FontFamily.carlito => GoogleFonts.carlito(textStyle: style),
    FontFamily.carme => GoogleFonts.carme(textStyle: style),
    FontFamily.carroisGothic => GoogleFonts.carroisGothic(textStyle: style),
    FontFamily.carroisGothicSc => GoogleFonts.carroisGothicSc(textStyle: style),
    FontFamily.carterOne => GoogleFonts.carterOne(textStyle: style),
    FontFamily.castoro => GoogleFonts.castoro(textStyle: style),
    FontFamily.castoroTitling => GoogleFonts.castoroTitling(textStyle: style),
    FontFamily.catamaran => GoogleFonts.catamaran(textStyle: style),
    FontFamily.caudex => GoogleFonts.caudex(textStyle: style),
    FontFamily.caveat => GoogleFonts.caveat(textStyle: style),
    FontFamily.caveatBrush => GoogleFonts.caveatBrush(textStyle: style),
    FontFamily.cedarvilleCursive => GoogleFonts.cedarvilleCursive(textStyle: style),
    FontFamily.cevicheOne => GoogleFonts.cevicheOne(textStyle: style),
    FontFamily.chakraPetch => GoogleFonts.chakraPetch(textStyle: style),
    FontFamily.changa => GoogleFonts.changa(textStyle: style),
    FontFamily.changaOne => GoogleFonts.changaOne(textStyle: style),
    FontFamily.chango => GoogleFonts.chango(textStyle: style),
    FontFamily.charisSil => GoogleFonts.charisSil(textStyle: style),
    FontFamily.charm => GoogleFonts.charm(textStyle: style),
    FontFamily.charmonman => GoogleFonts.charmonman(textStyle: style),
    FontFamily.chathura => GoogleFonts.chathura(textStyle: style),
    FontFamily.chauPhilomeneOne => GoogleFonts.chauPhilomeneOne(textStyle: style),
    FontFamily.chelaOne => GoogleFonts.chelaOne(textStyle: style),
    FontFamily.chelseaMarket => GoogleFonts.chelseaMarket(textStyle: style),
    FontFamily.chenla => GoogleFonts.chenla(textStyle: style),
    FontFamily.cherish => GoogleFonts.cherish(textStyle: style),
    FontFamily.cherryBombOne => GoogleFonts.cherryBombOne(textStyle: style),
    FontFamily.cherryCreamSoda => GoogleFonts.cherryCreamSoda(textStyle: style),
    FontFamily.cherrySwash => GoogleFonts.cherrySwash(textStyle: style),
    FontFamily.chewy => GoogleFonts.chewy(textStyle: style),
    FontFamily.chicle => GoogleFonts.chicle(textStyle: style),
    FontFamily.chilanka => GoogleFonts.chilanka(textStyle: style),
    FontFamily.chivo => GoogleFonts.chivo(textStyle: style),
    FontFamily.chivoMono => GoogleFonts.chivoMono(textStyle: style),
    FontFamily.chocolateClassicalSans => GoogleFonts.chocolateClassicalSans(textStyle: style),
    FontFamily.chokokutai => GoogleFonts.chokokutai(textStyle: style),
    FontFamily.chonburi => GoogleFonts.chonburi(textStyle: style),
    FontFamily.cinzel => GoogleFonts.cinzel(textStyle: style),
    FontFamily.cinzelDecorative => GoogleFonts.cinzelDecorative(textStyle: style),
    FontFamily.clickerScript => GoogleFonts.clickerScript(textStyle: style),
    FontFamily.climateCrisis => GoogleFonts.climateCrisis(textStyle: style),
    FontFamily.coda => GoogleFonts.coda(textStyle: style),
    FontFamily.codystar => GoogleFonts.codystar(textStyle: style),
    FontFamily.coiny => GoogleFonts.coiny(textStyle: style),
    FontFamily.combo => GoogleFonts.combo(textStyle: style),
    FontFamily.comfortaa => GoogleFonts.comfortaa(textStyle: style),
    FontFamily.comforter => GoogleFonts.comforter(textStyle: style),
    FontFamily.comforterBrush => GoogleFonts.comforterBrush(textStyle: style),
    FontFamily.comicNeue => GoogleFonts.comicNeue(textStyle: style),
    FontFamily.comingSoon => GoogleFonts.comingSoon(textStyle: style),
    FontFamily.comme => GoogleFonts.comme(textStyle: style),
    FontFamily.commissioner => GoogleFonts.commissioner(textStyle: style),
    FontFamily.concertOne => GoogleFonts.concertOne(textStyle: style),
    FontFamily.condiment => GoogleFonts.condiment(textStyle: style),
    FontFamily.content => GoogleFonts.content(textStyle: style),
    FontFamily.contrailOne => GoogleFonts.contrailOne(textStyle: style),
    FontFamily.convergence => GoogleFonts.convergence(textStyle: style),
    FontFamily.cookie => GoogleFonts.cookie(textStyle: style),
    FontFamily.copse => GoogleFonts.copse(textStyle: style),
    FontFamily.corben => GoogleFonts.corben(textStyle: style),
    FontFamily.corinthia => GoogleFonts.corinthia(textStyle: style),
    FontFamily.cormorant => GoogleFonts.cormorant(textStyle: style),
    FontFamily.cormorantGaramond => GoogleFonts.cormorantGaramond(textStyle: style),
    FontFamily.cormorantInfant => GoogleFonts.cormorantInfant(textStyle: style),
    FontFamily.cormorantSc => GoogleFonts.cormorantSc(textStyle: style),
    FontFamily.cormorantUnicase => GoogleFonts.cormorantUnicase(textStyle: style),
    FontFamily.cormorantUpright => GoogleFonts.cormorantUpright(textStyle: style),
    FontFamily.courgette => GoogleFonts.courgette(textStyle: style),
    FontFamily.courierPrime => GoogleFonts.courierPrime(textStyle: style),
    FontFamily.cousine => GoogleFonts.cousine(textStyle: style),
    FontFamily.coustard => GoogleFonts.coustard(textStyle: style),
    FontFamily.coveredByYourGrace => GoogleFonts.coveredByYourGrace(textStyle: style),
    FontFamily.craftyGirls => GoogleFonts.craftyGirls(textStyle: style),
    FontFamily.creepster => GoogleFonts.creepster(textStyle: style),
    FontFamily.creteRound => GoogleFonts.creteRound(textStyle: style),
    FontFamily.crimsonPro => GoogleFonts.crimsonPro(textStyle: style),
    FontFamily.crimsonText => GoogleFonts.crimsonText(textStyle: style),
    FontFamily.croissantOne => GoogleFonts.croissantOne(textStyle: style),
    FontFamily.crushed => GoogleFonts.crushed(textStyle: style),
    FontFamily.cuprum => GoogleFonts.cuprum(textStyle: style),
    FontFamily.cuteFont => GoogleFonts.cuteFont(textStyle: style),
    FontFamily.cutive => GoogleFonts.cutive(textStyle: style),
    FontFamily.cutiveMono => GoogleFonts.cutiveMono(textStyle: style),
    FontFamily.dmMono => GoogleFonts.dmMono(textStyle: style),
    FontFamily.dmSans => GoogleFonts.dmSans(textStyle: style),
    FontFamily.dmSerifDisplay => GoogleFonts.dmSerifDisplay(textStyle: style),
    FontFamily.dmSerifText => GoogleFonts.dmSerifText(textStyle: style),
    FontFamily.daiBannaSil => GoogleFonts.daiBannaSil(textStyle: style),
    FontFamily.damion => GoogleFonts.damion(textStyle: style),
    FontFamily.dancingScript => GoogleFonts.dancingScript(textStyle: style),
    FontFamily.danfo => GoogleFonts.danfo(textStyle: style),
    FontFamily.dangrek => GoogleFonts.dangrek(textStyle: style),
    FontFamily.darkerGrotesque => GoogleFonts.darkerGrotesque(textStyle: style),
    FontFamily.darumadropOne => GoogleFonts.darumadropOne(textStyle: style),
    FontFamily.davidLibre => GoogleFonts.davidLibre(textStyle: style),
    FontFamily.dawningOfANewDay => GoogleFonts.dawningOfANewDay(textStyle: style),
    FontFamily.daysOne => GoogleFonts.daysOne(textStyle: style),
    FontFamily.dekko => GoogleFonts.dekko(textStyle: style),
    FontFamily.delaGothicOne => GoogleFonts.delaGothicOne(textStyle: style),
    FontFamily.deliciousHandrawn => GoogleFonts.deliciousHandrawn(textStyle: style),
    FontFamily.delius => GoogleFonts.delius(textStyle: style),
    FontFamily.deliusSwashCaps => GoogleFonts.deliusSwashCaps(textStyle: style),
    FontFamily.deliusUnicase => GoogleFonts.deliusUnicase(textStyle: style),
    FontFamily.dellaRespira => GoogleFonts.dellaRespira(textStyle: style),
    FontFamily.denkOne => GoogleFonts.denkOne(textStyle: style),
    FontFamily.devonshire => GoogleFonts.devonshire(textStyle: style),
    FontFamily.dhurjati => GoogleFonts.dhurjati(textStyle: style),
    FontFamily.didactGothic => GoogleFonts.didactGothic(textStyle: style),
    FontFamily.diphylleia => GoogleFonts.diphylleia(textStyle: style),
    FontFamily.diplomata => GoogleFonts.diplomata(textStyle: style),
    FontFamily.diplomataSc => GoogleFonts.diplomataSc(textStyle: style),
    FontFamily.doHyeon => GoogleFonts.doHyeon(textStyle: style),
    FontFamily.dokdo => GoogleFonts.dokdo(textStyle: style),
    FontFamily.domine => GoogleFonts.domine(textStyle: style),
    FontFamily.donegalOne => GoogleFonts.donegalOne(textStyle: style),
    FontFamily.dongle => GoogleFonts.dongle(textStyle: style),
    FontFamily.doppioOne => GoogleFonts.doppioOne(textStyle: style),
    FontFamily.dorsa => GoogleFonts.dorsa(textStyle: style),
    FontFamily.dosis => GoogleFonts.dosis(textStyle: style),
    FontFamily.dotGothic16 => GoogleFonts.dotGothic16(textStyle: style),
    FontFamily.drSugiyama => GoogleFonts.drSugiyama(textStyle: style),
    FontFamily.duruSans => GoogleFonts.duruSans(textStyle: style),
    FontFamily.dynaPuff => GoogleFonts.dynaPuff(textStyle: style),
    FontFamily.dynalight => GoogleFonts.dynalight(textStyle: style),
    FontFamily.ebGaramond => GoogleFonts.ebGaramond(textStyle: style),
    FontFamily.eagleLake => GoogleFonts.eagleLake(textStyle: style),
    FontFamily.eastSeaDokdo => GoogleFonts.eastSeaDokdo(textStyle: style),
    FontFamily.eater => GoogleFonts.eater(textStyle: style),
    FontFamily.economica => GoogleFonts.economica(textStyle: style),
    FontFamily.eczar => GoogleFonts.eczar(textStyle: style),
    FontFamily.eduAuVicWaNtHand => GoogleFonts.eduAuVicWaNtHand(textStyle: style),
    FontFamily.eduNswActFoundation => GoogleFonts.eduNswActFoundation(textStyle: style),
    FontFamily.eduQldBeginner => GoogleFonts.eduQldBeginner(textStyle: style),
    FontFamily.eduSaBeginner => GoogleFonts.eduSaBeginner(textStyle: style),
    FontFamily.eduTasBeginner => GoogleFonts.eduTasBeginner(textStyle: style),
    FontFamily.eduVicWaNtBeginner => GoogleFonts.eduVicWaNtBeginner(textStyle: style),
    FontFamily.elMessiri => GoogleFonts.elMessiri(textStyle: style),
    FontFamily.electrolize => GoogleFonts.electrolize(textStyle: style),
    FontFamily.elsie => GoogleFonts.elsie(textStyle: style),
    FontFamily.elsieSwashCaps => GoogleFonts.elsieSwashCaps(textStyle: style),
    FontFamily.emblemaOne => GoogleFonts.emblemaOne(textStyle: style),
    FontFamily.emilysCandy => GoogleFonts.emilysCandy(textStyle: style),
    FontFamily.encodeSans => GoogleFonts.encodeSans(textStyle: style),
    FontFamily.encodeSansSc => GoogleFonts.encodeSansSc(textStyle: style),
    FontFamily.engagement => GoogleFonts.engagement(textStyle: style),
    FontFamily.englebert => GoogleFonts.englebert(textStyle: style),
    FontFamily.enriqueta => GoogleFonts.enriqueta(textStyle: style),
    FontFamily.ephesis => GoogleFonts.ephesis(textStyle: style),
    FontFamily.epilogue => GoogleFonts.epilogue(textStyle: style),
    FontFamily.ericaOne => GoogleFonts.ericaOne(textStyle: style),
    FontFamily.esteban => GoogleFonts.esteban(textStyle: style),
    FontFamily.estonia => GoogleFonts.estonia(textStyle: style),
    FontFamily.euphoriaScript => GoogleFonts.euphoriaScript(textStyle: style),
    FontFamily.ewert => GoogleFonts.ewert(textStyle: style),
    FontFamily.exo => GoogleFonts.exo(textStyle: style),
    FontFamily.exo2 => GoogleFonts.exo2(textStyle: style),
    FontFamily.expletusSans => GoogleFonts.expletusSans(textStyle: style),
    FontFamily.explora => GoogleFonts.explora(textStyle: style),
    FontFamily.fahkwang => GoogleFonts.fahkwang(textStyle: style),
    FontFamily.familjenGrotesk => GoogleFonts.familjenGrotesk(textStyle: style),
    FontFamily.fanwoodText => GoogleFonts.fanwoodText(textStyle: style),
    FontFamily.farro => GoogleFonts.farro(textStyle: style),
    FontFamily.farsan => GoogleFonts.farsan(textStyle: style),
    FontFamily.fascinate => GoogleFonts.fascinate(textStyle: style),
    FontFamily.fascinateInline => GoogleFonts.fascinateInline(textStyle: style),
    FontFamily.fasterOne => GoogleFonts.fasterOne(textStyle: style),
    FontFamily.fasthand => GoogleFonts.fasthand(textStyle: style),
    FontFamily.faunaOne => GoogleFonts.faunaOne(textStyle: style),
    FontFamily.faustina => GoogleFonts.faustina(textStyle: style),
    FontFamily.federant => GoogleFonts.federant(textStyle: style),
    FontFamily.federo => GoogleFonts.federo(textStyle: style),
    FontFamily.felipa => GoogleFonts.felipa(textStyle: style),
    FontFamily.fenix => GoogleFonts.fenix(textStyle: style),
    FontFamily.festive => GoogleFonts.festive(textStyle: style),
    FontFamily.figtree => GoogleFonts.figtree(textStyle: style),
    FontFamily.fingerPaint => GoogleFonts.fingerPaint(textStyle: style),
    FontFamily.finlandica => GoogleFonts.finlandica(textStyle: style),
    FontFamily.firaCode => GoogleFonts.firaCode(textStyle: style),
    FontFamily.firaMono => GoogleFonts.firaMono(textStyle: style),
    FontFamily.firaSans => GoogleFonts.firaSans(textStyle: style),
    FontFamily.firaSansCondensed => GoogleFonts.firaSansCondensed(textStyle: style),
    FontFamily.firaSansExtraCondensed => GoogleFonts.firaSansExtraCondensed(textStyle: style),
    FontFamily.fjallaOne => GoogleFonts.fjallaOne(textStyle: style),
    FontFamily.fjordOne => GoogleFonts.fjordOne(textStyle: style),
    FontFamily.flamenco => GoogleFonts.flamenco(textStyle: style),
    FontFamily.flavors => GoogleFonts.flavors(textStyle: style),
    FontFamily.fleurDeLeah => GoogleFonts.fleurDeLeah(textStyle: style),
    FontFamily.flowBlock => GoogleFonts.flowBlock(textStyle: style),
    FontFamily.flowCircular => GoogleFonts.flowCircular(textStyle: style),
    FontFamily.flowRounded => GoogleFonts.flowRounded(textStyle: style),
    FontFamily.foldit => GoogleFonts.foldit(textStyle: style),
    FontFamily.fondamento => GoogleFonts.fondamento(textStyle: style),
    FontFamily.fontdinerSwanky => GoogleFonts.fontdinerSwanky(textStyle: style),
    FontFamily.forum => GoogleFonts.forum(textStyle: style),
    FontFamily.fragmentMono => GoogleFonts.fragmentMono(textStyle: style),
    FontFamily.francoisOne => GoogleFonts.francoisOne(textStyle: style),
    FontFamily.frankRuhlLibre => GoogleFonts.frankRuhlLibre(textStyle: style),
    FontFamily.fraunces => GoogleFonts.fraunces(textStyle: style),
    FontFamily.freckleFace => GoogleFonts.freckleFace(textStyle: style),
    FontFamily.frederickaTheGreat => GoogleFonts.frederickaTheGreat(textStyle: style),
    FontFamily.fredoka => GoogleFonts.fredoka(textStyle: style),
    FontFamily.freehand => GoogleFonts.freehand(textStyle: style),
    FontFamily.freeman => GoogleFonts.freeman(textStyle: style),
    FontFamily.fresca => GoogleFonts.fresca(textStyle: style),
    FontFamily.frijole => GoogleFonts.frijole(textStyle: style),
    FontFamily.fruktur => GoogleFonts.fruktur(textStyle: style),
    FontFamily.fugazOne => GoogleFonts.fugazOne(textStyle: style),
    FontFamily.fuggles => GoogleFonts.fuggles(textStyle: style),
    FontFamily.fustat => GoogleFonts.fustat(textStyle: style),
    FontFamily.fuzzyBubbles => GoogleFonts.fuzzyBubbles(textStyle: style),
    FontFamily.gfsDidot => GoogleFonts.gfsDidot(textStyle: style),
    FontFamily.gfsNeohellenic => GoogleFonts.gfsNeohellenic(textStyle: style),
    FontFamily.gaMaamli => GoogleFonts.gaMaamli(textStyle: style),
    FontFamily.gabarito => GoogleFonts.gabarito(textStyle: style),
    FontFamily.gabriela => GoogleFonts.gabriela(textStyle: style),
    FontFamily.gaegu => GoogleFonts.gaegu(textStyle: style),
    FontFamily.gafata => GoogleFonts.gafata(textStyle: style),
    FontFamily.gajrajOne => GoogleFonts.gajrajOne(textStyle: style),
    FontFamily.galada => GoogleFonts.galada(textStyle: style),
    FontFamily.galdeano => GoogleFonts.galdeano(textStyle: style),
    FontFamily.galindo => GoogleFonts.galindo(textStyle: style),
    FontFamily.gamjaFlower => GoogleFonts.gamjaFlower(textStyle: style),
    FontFamily.gantari => GoogleFonts.gantari(textStyle: style),
    FontFamily.gasoekOne => GoogleFonts.gasoekOne(textStyle: style),
    FontFamily.gayathri => GoogleFonts.gayathri(textStyle: style),
    FontFamily.gelasio => GoogleFonts.gelasio(textStyle: style),
    FontFamily.gemunuLibre => GoogleFonts.gemunuLibre(textStyle: style),
    FontFamily.genos => GoogleFonts.genos(textStyle: style),
    FontFamily.gentiumBookPlus => GoogleFonts.gentiumBookPlus(textStyle: style),
    FontFamily.gentiumPlus => GoogleFonts.gentiumPlus(textStyle: style),
    FontFamily.geo => GoogleFonts.geo(textStyle: style),
    FontFamily.geologica => GoogleFonts.geologica(textStyle: style),
    FontFamily.georama => GoogleFonts.georama(textStyle: style),
    FontFamily.geostar => GoogleFonts.geostar(textStyle: style),
    FontFamily.geostarFill => GoogleFonts.geostarFill(textStyle: style),
    FontFamily.germaniaOne => GoogleFonts.germaniaOne(textStyle: style),
    FontFamily.gideonRoman => GoogleFonts.gideonRoman(textStyle: style),
    FontFamily.gidugu => GoogleFonts.gidugu(textStyle: style),
    FontFamily.gildaDisplay => GoogleFonts.gildaDisplay(textStyle: style),
    FontFamily.girassol => GoogleFonts.girassol(textStyle: style),
    FontFamily.giveYouGlory => GoogleFonts.giveYouGlory(textStyle: style),
    FontFamily.glassAntiqua => GoogleFonts.glassAntiqua(textStyle: style),
    FontFamily.glegoo => GoogleFonts.glegoo(textStyle: style),
    FontFamily.gloock => GoogleFonts.gloock(textStyle: style),
    FontFamily.gloriaHallelujah => GoogleFonts.gloriaHallelujah(textStyle: style),
    FontFamily.glory => GoogleFonts.glory(textStyle: style),
    FontFamily.gluten => GoogleFonts.gluten(textStyle: style),
    FontFamily.goblinOne => GoogleFonts.goblinOne(textStyle: style),
    FontFamily.gochiHand => GoogleFonts.gochiHand(textStyle: style),
    FontFamily.goldman => GoogleFonts.goldman(textStyle: style),
    FontFamily.golosText => GoogleFonts.golosText(textStyle: style),
    FontFamily.gorditas => GoogleFonts.gorditas(textStyle: style),
    FontFamily.gothicA1 => GoogleFonts.gothicA1(textStyle: style),
    FontFamily.gotu => GoogleFonts.gotu(textStyle: style),
    FontFamily.goudyBookletter1911 => GoogleFonts.goudyBookletter1911(textStyle: style),
    FontFamily.gowunBatang => GoogleFonts.gowunBatang(textStyle: style),
    FontFamily.gowunDodum => GoogleFonts.gowunDodum(textStyle: style),
    FontFamily.graduate => GoogleFonts.graduate(textStyle: style),
    FontFamily.grandHotel => GoogleFonts.grandHotel(textStyle: style),
    FontFamily.grandifloraOne => GoogleFonts.grandifloraOne(textStyle: style),
    FontFamily.grandstander => GoogleFonts.grandstander(textStyle: style),
    FontFamily.grapeNuts => GoogleFonts.grapeNuts(textStyle: style),
    FontFamily.gravitasOne => GoogleFonts.gravitasOne(textStyle: style),
    FontFamily.greatVibes => GoogleFonts.greatVibes(textStyle: style),
    FontFamily.grechenFuemen => GoogleFonts.grechenFuemen(textStyle: style),
    FontFamily.grenze => GoogleFonts.grenze(textStyle: style),
    FontFamily.grenzeGotisch => GoogleFonts.grenzeGotisch(textStyle: style),
    FontFamily.greyQo => GoogleFonts.greyQo(textStyle: style),
    FontFamily.griffy => GoogleFonts.griffy(textStyle: style),
    FontFamily.gruppo => GoogleFonts.gruppo(textStyle: style),
    FontFamily.gudea => GoogleFonts.gudea(textStyle: style),
    FontFamily.gugi => GoogleFonts.gugi(textStyle: style),
    FontFamily.gulzar => GoogleFonts.gulzar(textStyle: style),
    FontFamily.gupter => GoogleFonts.gupter(textStyle: style),
    FontFamily.gurajada => GoogleFonts.gurajada(textStyle: style),
    FontFamily.gwendolyn => GoogleFonts.gwendolyn(textStyle: style),
    FontFamily.habibi => GoogleFonts.habibi(textStyle: style),
    FontFamily.hachiMaruPop => GoogleFonts.hachiMaruPop(textStyle: style),
    FontFamily.hahmlet => GoogleFonts.hahmlet(textStyle: style),
    FontFamily.halant => GoogleFonts.halant(textStyle: style),
    FontFamily.hammersmithOne => GoogleFonts.hammersmithOne(textStyle: style),
    FontFamily.hanalei => GoogleFonts.hanalei(textStyle: style),
    FontFamily.hanaleiFill => GoogleFonts.hanaleiFill(textStyle: style),
    FontFamily.handjet => GoogleFonts.handjet(textStyle: style),
    FontFamily.handlee => GoogleFonts.handlee(textStyle: style),
    FontFamily.hankenGrotesk => GoogleFonts.hankenGrotesk(textStyle: style),
    FontFamily.hanuman => GoogleFonts.hanuman(textStyle: style),
    FontFamily.happyMonkey => GoogleFonts.happyMonkey(textStyle: style),
    FontFamily.harmattan => GoogleFonts.harmattan(textStyle: style),
    FontFamily.headlandOne => GoogleFonts.headlandOne(textStyle: style),
    FontFamily.hedvigLettersSans => GoogleFonts.hedvigLettersSans(textStyle: style),
    FontFamily.hedvigLettersSerif => GoogleFonts.hedvigLettersSerif(textStyle: style),
    FontFamily.heebo => GoogleFonts.heebo(textStyle: style),
    FontFamily.hennyPenny => GoogleFonts.hennyPenny(textStyle: style),
    FontFamily.heptaSlab => GoogleFonts.heptaSlab(textStyle: style),
    FontFamily.herrVonMuellerhoff => GoogleFonts.herrVonMuellerhoff(textStyle: style),
    FontFamily.hiMelody => GoogleFonts.hiMelody(textStyle: style),
    FontFamily.hinaMincho => GoogleFonts.hinaMincho(textStyle: style),
    FontFamily.hind => GoogleFonts.hind(textStyle: style),
    FontFamily.hindGuntur => GoogleFonts.hindGuntur(textStyle: style),
    FontFamily.hindMadurai => GoogleFonts.hindMadurai(textStyle: style),
    FontFamily.hindSiliguri => GoogleFonts.hindSiliguri(textStyle: style),
    FontFamily.hindVadodara => GoogleFonts.hindVadodara(textStyle: style),
    FontFamily.holtwoodOneSc => GoogleFonts.holtwoodOneSc(textStyle: style),
    FontFamily.homemadeApple => GoogleFonts.homemadeApple(textStyle: style),
    FontFamily.homenaje => GoogleFonts.homenaje(textStyle: style),
    FontFamily.honk => GoogleFonts.honk(textStyle: style),
    FontFamily.hubballi => GoogleFonts.hubballi(textStyle: style),
    FontFamily.hurricane => GoogleFonts.hurricane(textStyle: style),
    FontFamily.ibmPlexMono => GoogleFonts.ibmPlexMono(textStyle: style),
    FontFamily.ibmPlexSans => GoogleFonts.ibmPlexSans(textStyle: style),
    FontFamily.ibmPlexSansArabic => GoogleFonts.ibmPlexSansArabic(textStyle: style),
    FontFamily.ibmPlexSansDevanagari => GoogleFonts.ibmPlexSansDevanagari(textStyle: style),
    FontFamily.ibmPlexSansHebrew => GoogleFonts.ibmPlexSansHebrew(textStyle: style),
    FontFamily.ibmPlexSansJp => GoogleFonts.ibmPlexSansJp(textStyle: style),
    FontFamily.ibmPlexSansKr => GoogleFonts.ibmPlexSansKr(textStyle: style),
    FontFamily.ibmPlexSansThai => GoogleFonts.ibmPlexSansThai(textStyle: style),
    FontFamily.ibmPlexSansThaiLooped => GoogleFonts.ibmPlexSansThaiLooped(textStyle: style),
    FontFamily.ibmPlexSerif => GoogleFonts.ibmPlexSerif(textStyle: style),
    FontFamily.imFellDwPica => GoogleFonts.imFellDwPica(textStyle: style),
    FontFamily.imFellDwPicaSc => GoogleFonts.imFellDwPicaSc(textStyle: style),
    FontFamily.imFellDoublePica => GoogleFonts.imFellDoublePica(textStyle: style),
    FontFamily.imFellDoublePicaSc => GoogleFonts.imFellDoublePicaSc(textStyle: style),
    FontFamily.imFellEnglish => GoogleFonts.imFellEnglish(textStyle: style),
    FontFamily.imFellEnglishSc => GoogleFonts.imFellEnglishSc(textStyle: style),
    FontFamily.imFellFrenchCanon => GoogleFonts.imFellFrenchCanon(textStyle: style),
    FontFamily.imFellFrenchCanonSc => GoogleFonts.imFellFrenchCanonSc(textStyle: style),
    FontFamily.imFellGreatPrimer => GoogleFonts.imFellGreatPrimer(textStyle: style),
    FontFamily.imFellGreatPrimerSc => GoogleFonts.imFellGreatPrimerSc(textStyle: style),
    FontFamily.ibarraRealNova => GoogleFonts.ibarraRealNova(textStyle: style),
    FontFamily.iceberg => GoogleFonts.iceberg(textStyle: style),
    FontFamily.iceland => GoogleFonts.iceland(textStyle: style),
    FontFamily.imbue => GoogleFonts.imbue(textStyle: style),
    FontFamily.imperialScript => GoogleFonts.imperialScript(textStyle: style),
    FontFamily.imprima => GoogleFonts.imprima(textStyle: style),
    FontFamily.inclusiveSans => GoogleFonts.inclusiveSans(textStyle: style),
    FontFamily.inconsolata => GoogleFonts.inconsolata(textStyle: style),
    FontFamily.inder => GoogleFonts.inder(textStyle: style),
    FontFamily.indieFlower => GoogleFonts.indieFlower(textStyle: style),
    FontFamily.ingridDarling => GoogleFonts.ingridDarling(textStyle: style),
    FontFamily.inika => GoogleFonts.inika(textStyle: style),
    FontFamily.inknutAntiqua => GoogleFonts.inknutAntiqua(textStyle: style),
    FontFamily.inriaSans => GoogleFonts.inriaSans(textStyle: style),
    FontFamily.inriaSerif => GoogleFonts.inriaSerif(textStyle: style),
    FontFamily.inspiration => GoogleFonts.inspiration(textStyle: style),
    FontFamily.instrumentSans => GoogleFonts.instrumentSans(textStyle: style),
    FontFamily.instrumentSerif => GoogleFonts.instrumentSerif(textStyle: style),
    FontFamily.inter => GoogleFonts.inter(textStyle: style),
    FontFamily.interTight => GoogleFonts.interTight(textStyle: style),
    FontFamily.irishGrover => GoogleFonts.irishGrover(textStyle: style),
    FontFamily.islandMoments => GoogleFonts.islandMoments(textStyle: style),
    FontFamily.istokWeb => GoogleFonts.istokWeb(textStyle: style),
    FontFamily.italiana => GoogleFonts.italiana(textStyle: style),
    FontFamily.italianno => GoogleFonts.italianno(textStyle: style),
    FontFamily.itim => GoogleFonts.itim(textStyle: style),
    FontFamily.jacquard12 => GoogleFonts.jacquard12(textStyle: style),
    FontFamily.jacquard12Charted => GoogleFonts.jacquard12Charted(textStyle: style),
    FontFamily.jacquard24 => GoogleFonts.jacquard24(textStyle: style),
    FontFamily.jacquard24Charted => GoogleFonts.jacquard24Charted(textStyle: style),
    FontFamily.jacquardaBastarda9 => GoogleFonts.jacquardaBastarda9(textStyle: style),
    FontFamily.jacquardaBastarda9Charted => GoogleFonts.jacquardaBastarda9Charted(textStyle: style),
    FontFamily.jacquesFrancois => GoogleFonts.jacquesFrancois(textStyle: style),
    FontFamily.jacquesFrancoisShadow => GoogleFonts.jacquesFrancoisShadow(textStyle: style),
    FontFamily.jaini => GoogleFonts.jaini(textStyle: style),
    FontFamily.jainiPurva => GoogleFonts.jainiPurva(textStyle: style),
    FontFamily.jaldi => GoogleFonts.jaldi(textStyle: style),
    FontFamily.jaro => GoogleFonts.jaro(textStyle: style),
    FontFamily.jersey10 => GoogleFonts.jersey10(textStyle: style),
    FontFamily.jersey10Charted => GoogleFonts.jersey10Charted(textStyle: style),
    FontFamily.jersey15 => GoogleFonts.jersey15(textStyle: style),
    FontFamily.jersey15Charted => GoogleFonts.jersey15Charted(textStyle: style),
    FontFamily.jersey20 => GoogleFonts.jersey20(textStyle: style),
    FontFamily.jersey20Charted => GoogleFonts.jersey20Charted(textStyle: style),
    FontFamily.jersey25 => GoogleFonts.jersey25(textStyle: style),
    FontFamily.jersey25Charted => GoogleFonts.jersey25Charted(textStyle: style),
    FontFamily.jetBrainsMono => GoogleFonts.jetBrainsMono(textStyle: style),
    FontFamily.jimNightshade => GoogleFonts.jimNightshade(textStyle: style),
    FontFamily.joan => GoogleFonts.joan(textStyle: style),
    FontFamily.jockeyOne => GoogleFonts.jockeyOne(textStyle: style),
    FontFamily.jollyLodger => GoogleFonts.jollyLodger(textStyle: style),
    FontFamily.jomhuria => GoogleFonts.jomhuria(textStyle: style),
    FontFamily.jomolhari => GoogleFonts.jomolhari(textStyle: style),
    FontFamily.josefinSans => GoogleFonts.josefinSans(textStyle: style),
    FontFamily.josefinSlab => GoogleFonts.josefinSlab(textStyle: style),
    FontFamily.jost => GoogleFonts.jost(textStyle: style),
    FontFamily.jotiOne => GoogleFonts.jotiOne(textStyle: style),
    FontFamily.jua => GoogleFonts.jua(textStyle: style),
    FontFamily.judson => GoogleFonts.judson(textStyle: style),
    FontFamily.julee => GoogleFonts.julee(textStyle: style),
    FontFamily.juliusSansOne => GoogleFonts.juliusSansOne(textStyle: style),
    FontFamily.junge => GoogleFonts.junge(textStyle: style),
    FontFamily.jura => GoogleFonts.jura(textStyle: style),
    FontFamily.justAnotherHand => GoogleFonts.justAnotherHand(textStyle: style),
    FontFamily.justMeAgainDownHere => GoogleFonts.justMeAgainDownHere(textStyle: style),
    FontFamily.k2d => GoogleFonts.k2d(textStyle: style),
    FontFamily.kablammo => GoogleFonts.kablammo(textStyle: style),
    FontFamily.kadwa => GoogleFonts.kadwa(textStyle: style),
    FontFamily.kaiseiDecol => GoogleFonts.kaiseiDecol(textStyle: style),
    FontFamily.kaiseiHarunoUmi => GoogleFonts.kaiseiHarunoUmi(textStyle: style),
    FontFamily.kaiseiOpti => GoogleFonts.kaiseiOpti(textStyle: style),
    FontFamily.kaiseiTokumin => GoogleFonts.kaiseiTokumin(textStyle: style),
    FontFamily.kalam => GoogleFonts.kalam(textStyle: style),
    FontFamily.kalnia => GoogleFonts.kalnia(textStyle: style),
    FontFamily.kalniaGlaze => GoogleFonts.kalniaGlaze(textStyle: style),
    FontFamily.kameron => GoogleFonts.kameron(textStyle: style),
    FontFamily.kanit => GoogleFonts.kanit(textStyle: style),
    FontFamily.kantumruyPro => GoogleFonts.kantumruyPro(textStyle: style),
    FontFamily.karantina => GoogleFonts.karantina(textStyle: style),
    FontFamily.karla => GoogleFonts.karla(textStyle: style),
    FontFamily.karma => GoogleFonts.karma(textStyle: style),
    FontFamily.katibeh => GoogleFonts.katibeh(textStyle: style),
    FontFamily.kaushanScript => GoogleFonts.kaushanScript(textStyle: style),
    FontFamily.kavivanar => GoogleFonts.kavivanar(textStyle: style),
    FontFamily.kavoon => GoogleFonts.kavoon(textStyle: style),
    FontFamily.kayPhoDu => GoogleFonts.kayPhoDu(textStyle: style),
    FontFamily.kdamThmorPro => GoogleFonts.kdamThmorPro(textStyle: style),
    FontFamily.keaniaOne => GoogleFonts.keaniaOne(textStyle: style),
    FontFamily.kellySlab => GoogleFonts.kellySlab(textStyle: style),
    FontFamily.kenia => GoogleFonts.kenia(textStyle: style),
    FontFamily.khand => GoogleFonts.khand(textStyle: style),
    FontFamily.khmer => GoogleFonts.khmer(textStyle: style),
    FontFamily.khula => GoogleFonts.khula(textStyle: style),
    FontFamily.kings => GoogleFonts.kings(textStyle: style),
    FontFamily.kirangHaerang => GoogleFonts.kirangHaerang(textStyle: style),
    FontFamily.kiteOne => GoogleFonts.kiteOne(textStyle: style),
    FontFamily.kiwiMaru => GoogleFonts.kiwiMaru(textStyle: style),
    FontFamily.kleeOne => GoogleFonts.kleeOne(textStyle: style),
    FontFamily.knewave => GoogleFonts.knewave(textStyle: style),
    FontFamily.koHo => GoogleFonts.koHo(textStyle: style),
    FontFamily.kodchasan => GoogleFonts.kodchasan(textStyle: style),
    FontFamily.kodeMono => GoogleFonts.kodeMono(textStyle: style),
    FontFamily.kohSantepheap => GoogleFonts.kohSantepheap(textStyle: style),
    FontFamily.kolkerBrush => GoogleFonts.kolkerBrush(textStyle: style),
    FontFamily.konkhmerSleokchher => GoogleFonts.konkhmerSleokchher(textStyle: style),
    FontFamily.kosugi => GoogleFonts.kosugi(textStyle: style),
    FontFamily.kosugiMaru => GoogleFonts.kosugiMaru(textStyle: style),
    FontFamily.kottaOne => GoogleFonts.kottaOne(textStyle: style),
    FontFamily.koulen => GoogleFonts.koulen(textStyle: style),
    FontFamily.kranky => GoogleFonts.kranky(textStyle: style),
    FontFamily.kreon => GoogleFonts.kreon(textStyle: style),
    FontFamily.kristi => GoogleFonts.kristi(textStyle: style),
    FontFamily.kronaOne => GoogleFonts.kronaOne(textStyle: style),
    FontFamily.krub => GoogleFonts.krub(textStyle: style),
    FontFamily.kufam => GoogleFonts.kufam(textStyle: style),
    FontFamily.kulimPark => GoogleFonts.kulimPark(textStyle: style),
    FontFamily.kumarOne => GoogleFonts.kumarOne(textStyle: style),
    FontFamily.kumarOneOutline => GoogleFonts.kumarOneOutline(textStyle: style),
    FontFamily.kumbhSans => GoogleFonts.kumbhSans(textStyle: style),
    FontFamily.kurale => GoogleFonts.kurale(textStyle: style),
    FontFamily.lxgwWenKaiMonoTc => GoogleFonts.lxgwWenKaiMonoTc(textStyle: style),
    FontFamily.lxgwWenKaiTc => GoogleFonts.lxgwWenKaiTc(textStyle: style),
    FontFamily.laBelleAurore => GoogleFonts.laBelleAurore(textStyle: style),
    FontFamily.labrada => GoogleFonts.labrada(textStyle: style),
    FontFamily.lacquer => GoogleFonts.lacquer(textStyle: style),
    FontFamily.laila => GoogleFonts.laila(textStyle: style),
    FontFamily.lakkiReddy => GoogleFonts.lakkiReddy(textStyle: style),
    FontFamily.lalezar => GoogleFonts.lalezar(textStyle: style),
    FontFamily.lancelot => GoogleFonts.lancelot(textStyle: style),
    FontFamily.langar => GoogleFonts.langar(textStyle: style),
    FontFamily.lateef => GoogleFonts.lateef(textStyle: style),
    FontFamily.lato => GoogleFonts.lato(textStyle: style),
    FontFamily.lavishlyYours => GoogleFonts.lavishlyYours(textStyle: style),
    FontFamily.leagueGothic => GoogleFonts.leagueGothic(textStyle: style),
    FontFamily.leagueScript => GoogleFonts.leagueScript(textStyle: style),
    FontFamily.leagueSpartan => GoogleFonts.leagueSpartan(textStyle: style),
    FontFamily.leckerliOne => GoogleFonts.leckerliOne(textStyle: style),
    FontFamily.ledger => GoogleFonts.ledger(textStyle: style),
    FontFamily.lekton => GoogleFonts.lekton(textStyle: style),
    FontFamily.lemon => GoogleFonts.lemon(textStyle: style),
    FontFamily.lemonada => GoogleFonts.lemonada(textStyle: style),
    FontFamily.lexend => GoogleFonts.lexend(textStyle: style),
    FontFamily.lexendDeca => GoogleFonts.lexendDeca(textStyle: style),
    FontFamily.lexendExa => GoogleFonts.lexendExa(textStyle: style),
    FontFamily.lexendGiga => GoogleFonts.lexendGiga(textStyle: style),
    FontFamily.lexendMega => GoogleFonts.lexendMega(textStyle: style),
    FontFamily.lexendPeta => GoogleFonts.lexendPeta(textStyle: style),
    FontFamily.lexendTera => GoogleFonts.lexendTera(textStyle: style),
    FontFamily.lexendZetta => GoogleFonts.lexendZetta(textStyle: style),
    FontFamily.libreBarcode128 => GoogleFonts.libreBarcode128(textStyle: style),
    FontFamily.libreBarcode128Text => GoogleFonts.libreBarcode128Text(textStyle: style),
    FontFamily.libreBarcode39 => GoogleFonts.libreBarcode39(textStyle: style),
    FontFamily.libreBarcode39Extended => GoogleFonts.libreBarcode39Extended(textStyle: style),
    FontFamily.libreBarcode39ExtendedText => GoogleFonts.libreBarcode39ExtendedText(textStyle: style),
    FontFamily.libreBarcode39Text => GoogleFonts.libreBarcode39Text(textStyle: style),
    FontFamily.libreBarcodeEan13Text => GoogleFonts.libreBarcodeEan13Text(textStyle: style),
    FontFamily.libreBaskerville => GoogleFonts.libreBaskerville(textStyle: style),
    FontFamily.libreBodoni => GoogleFonts.libreBodoni(textStyle: style),
    FontFamily.libreCaslonDisplay => GoogleFonts.libreCaslonDisplay(textStyle: style),
    FontFamily.libreCaslonText => GoogleFonts.libreCaslonText(textStyle: style),
    FontFamily.libreFranklin => GoogleFonts.libreFranklin(textStyle: style),
    FontFamily.licorice => GoogleFonts.licorice(textStyle: style),
    FontFamily.lifeSavers => GoogleFonts.lifeSavers(textStyle: style),
    FontFamily.lilitaOne => GoogleFonts.lilitaOne(textStyle: style),
    FontFamily.lilyScriptOne => GoogleFonts.lilyScriptOne(textStyle: style),
    FontFamily.limelight => GoogleFonts.limelight(textStyle: style),
    FontFamily.lindenHill => GoogleFonts.lindenHill(textStyle: style),
    FontFamily.linefont => GoogleFonts.linefont(textStyle: style),
    FontFamily.lisuBosa => GoogleFonts.lisuBosa(textStyle: style),
    FontFamily.literata => GoogleFonts.literata(textStyle: style),
    FontFamily.liuJianMaoCao => GoogleFonts.liuJianMaoCao(textStyle: style),
    FontFamily.livvic => GoogleFonts.livvic(textStyle: style),
    FontFamily.lobster => GoogleFonts.lobster(textStyle: style),
    FontFamily.lobsterTwo => GoogleFonts.lobsterTwo(textStyle: style),
    FontFamily.londrinaOutline => GoogleFonts.londrinaOutline(textStyle: style),
    FontFamily.londrinaShadow => GoogleFonts.londrinaShadow(textStyle: style),
    FontFamily.londrinaSketch => GoogleFonts.londrinaSketch(textStyle: style),
    FontFamily.londrinaSolid => GoogleFonts.londrinaSolid(textStyle: style),
    FontFamily.longCang => GoogleFonts.longCang(textStyle: style),
    FontFamily.lora => GoogleFonts.lora(textStyle: style),
    FontFamily.loveLight => GoogleFonts.loveLight(textStyle: style),
    FontFamily.loveYaLikeASister => GoogleFonts.loveYaLikeASister(textStyle: style),
    FontFamily.lovedByTheKing => GoogleFonts.lovedByTheKing(textStyle: style),
    FontFamily.loversQuarrel => GoogleFonts.loversQuarrel(textStyle: style),
    FontFamily.luckiestGuy => GoogleFonts.luckiestGuy(textStyle: style),
    FontFamily.lugrasimo => GoogleFonts.lugrasimo(textStyle: style),
    FontFamily.lumanosimo => GoogleFonts.lumanosimo(textStyle: style),
    FontFamily.lunasima => GoogleFonts.lunasima(textStyle: style),
    FontFamily.lusitana => GoogleFonts.lusitana(textStyle: style),
    FontFamily.lustria => GoogleFonts.lustria(textStyle: style),
    FontFamily.luxuriousRoman => GoogleFonts.luxuriousRoman(textStyle: style),
    FontFamily.luxuriousScript => GoogleFonts.luxuriousScript(textStyle: style),
    FontFamily.mPlus1 => GoogleFonts.mPlus1(textStyle: style),
    FontFamily.mPlus1Code => GoogleFonts.mPlus1Code(textStyle: style),
    FontFamily.mPlus1p => GoogleFonts.mPlus1p(textStyle: style),
    FontFamily.mPlus2 => GoogleFonts.mPlus2(textStyle: style),
    FontFamily.mPlusCodeLatin => GoogleFonts.mPlusCodeLatin(textStyle: style),
    FontFamily.mPlusRounded1c => GoogleFonts.mPlusRounded1c(textStyle: style),
    FontFamily.maShanZheng => GoogleFonts.maShanZheng(textStyle: style),
    FontFamily.macondo => GoogleFonts.macondo(textStyle: style),
    FontFamily.macondoSwashCaps => GoogleFonts.macondoSwashCaps(textStyle: style),
    FontFamily.mada => GoogleFonts.mada(textStyle: style),
    FontFamily.madimiOne => GoogleFonts.madimiOne(textStyle: style),
    FontFamily.magra => GoogleFonts.magra(textStyle: style),
    FontFamily.maidenOrange => GoogleFonts.maidenOrange(textStyle: style),
    FontFamily.maitree => GoogleFonts.maitree(textStyle: style),
    FontFamily.majorMonoDisplay => GoogleFonts.majorMonoDisplay(textStyle: style),
    FontFamily.mako => GoogleFonts.mako(textStyle: style),
    FontFamily.mali => GoogleFonts.mali(textStyle: style),
    FontFamily.mallanna => GoogleFonts.mallanna(textStyle: style),
    FontFamily.maname => GoogleFonts.maname(textStyle: style),
    FontFamily.mandali => GoogleFonts.mandali(textStyle: style),
    FontFamily.manjari => GoogleFonts.manjari(textStyle: style),
    FontFamily.manrope => GoogleFonts.manrope(textStyle: style),
    FontFamily.mansalva => GoogleFonts.mansalva(textStyle: style),
    FontFamily.manuale => GoogleFonts.manuale(textStyle: style),
    FontFamily.marcellus => GoogleFonts.marcellus(textStyle: style),
    FontFamily.marcellusSc => GoogleFonts.marcellusSc(textStyle: style),
    FontFamily.marckScript => GoogleFonts.marckScript(textStyle: style),
    FontFamily.margarine => GoogleFonts.margarine(textStyle: style),
    FontFamily.marhey => GoogleFonts.marhey(textStyle: style),
    FontFamily.markaziText => GoogleFonts.markaziText(textStyle: style),
    FontFamily.markoOne => GoogleFonts.markoOne(textStyle: style),
    FontFamily.marmelad => GoogleFonts.marmelad(textStyle: style),
    FontFamily.martel => GoogleFonts.martel(textStyle: style),
    FontFamily.martelSans => GoogleFonts.martelSans(textStyle: style),
    FontFamily.martianMono => GoogleFonts.martianMono(textStyle: style),
    FontFamily.marvel => GoogleFonts.marvel(textStyle: style),
    FontFamily.mate => GoogleFonts.mate(textStyle: style),
    FontFamily.mateSc => GoogleFonts.mateSc(textStyle: style),
    FontFamily.mavenPro => GoogleFonts.mavenPro(textStyle: style),
    FontFamily.mcLaren => GoogleFonts.mcLaren(textStyle: style),
    FontFamily.meaCulpa => GoogleFonts.meaCulpa(textStyle: style),
    FontFamily.meddon => GoogleFonts.meddon(textStyle: style),
    FontFamily.medievalSharp => GoogleFonts.medievalSharp(textStyle: style),
    FontFamily.medulaOne => GoogleFonts.medulaOne(textStyle: style),
    FontFamily.meeraInimai => GoogleFonts.meeraInimai(textStyle: style),
    FontFamily.megrim => GoogleFonts.megrim(textStyle: style),
    FontFamily.meieScript => GoogleFonts.meieScript(textStyle: style),
    FontFamily.meowScript => GoogleFonts.meowScript(textStyle: style),
    FontFamily.merienda => GoogleFonts.merienda(textStyle: style),
    FontFamily.merriweather => GoogleFonts.merriweather(textStyle: style),
    FontFamily.merriweatherSans => GoogleFonts.merriweatherSans(textStyle: style),
    FontFamily.metal => GoogleFonts.metal(textStyle: style),
    FontFamily.metalMania => GoogleFonts.metalMania(textStyle: style),
    FontFamily.metamorphous => GoogleFonts.metamorphous(textStyle: style),
    FontFamily.metrophobic => GoogleFonts.metrophobic(textStyle: style),
    FontFamily.michroma => GoogleFonts.michroma(textStyle: style),
    FontFamily.micro5 => GoogleFonts.micro5(textStyle: style),
    FontFamily.micro5Charted => GoogleFonts.micro5Charted(textStyle: style),
    FontFamily.milonga => GoogleFonts.milonga(textStyle: style),
    FontFamily.miltonian => GoogleFonts.miltonian(textStyle: style),
    FontFamily.miltonianTattoo => GoogleFonts.miltonianTattoo(textStyle: style),
    FontFamily.mina => GoogleFonts.mina(textStyle: style),
    FontFamily.mingzat => GoogleFonts.mingzat(textStyle: style),
    FontFamily.miniver => GoogleFonts.miniver(textStyle: style),
    FontFamily.miriamLibre => GoogleFonts.miriamLibre(textStyle: style),
    FontFamily.mirza => GoogleFonts.mirza(textStyle: style),
    FontFamily.missFajardose => GoogleFonts.missFajardose(textStyle: style),
    FontFamily.mitr => GoogleFonts.mitr(textStyle: style),
    FontFamily.mochiyPopOne => GoogleFonts.mochiyPopOne(textStyle: style),
    FontFamily.mochiyPopPOne => GoogleFonts.mochiyPopPOne(textStyle: style),
    FontFamily.modak => GoogleFonts.modak(textStyle: style),
    FontFamily.modernAntiqua => GoogleFonts.modernAntiqua(textStyle: style),
    FontFamily.mogra => GoogleFonts.mogra(textStyle: style),
    FontFamily.mohave => GoogleFonts.mohave(textStyle: style),
    FontFamily.moiraiOne => GoogleFonts.moiraiOne(textStyle: style),
    FontFamily.molengo => GoogleFonts.molengo(textStyle: style),
    FontFamily.molle => GoogleFonts.molle(textStyle: style),
    FontFamily.monda => GoogleFonts.monda(textStyle: style),
    FontFamily.monofett => GoogleFonts.monofett(textStyle: style),
    FontFamily.monomaniacOne => GoogleFonts.monomaniacOne(textStyle: style),
    FontFamily.monoton => GoogleFonts.monoton(textStyle: style),
    FontFamily.monsieurLaDoulaise => GoogleFonts.monsieurLaDoulaise(textStyle: style),
    FontFamily.montaga => GoogleFonts.montaga(textStyle: style),
    FontFamily.montaguSlab => GoogleFonts.montaguSlab(textStyle: style),
    FontFamily.monteCarlo => GoogleFonts.monteCarlo(textStyle: style),
    FontFamily.montez => GoogleFonts.montez(textStyle: style),
    FontFamily.montserrat => GoogleFonts.montserrat(textStyle: style),
    FontFamily.montserratAlternates => GoogleFonts.montserratAlternates(textStyle: style),
    FontFamily.mooLahLah => GoogleFonts.mooLahLah(textStyle: style),
    FontFamily.mooli => GoogleFonts.mooli(textStyle: style),
    FontFamily.moonDance => GoogleFonts.moonDance(textStyle: style),
    FontFamily.moul => GoogleFonts.moul(textStyle: style),
    FontFamily.moulpali => GoogleFonts.moulpali(textStyle: style),
    FontFamily.mountainsOfChristmas => GoogleFonts.mountainsOfChristmas(textStyle: style),
    FontFamily.mouseMemoirs => GoogleFonts.mouseMemoirs(textStyle: style),
    FontFamily.mrBedfort => GoogleFonts.mrBedfort(textStyle: style),
    FontFamily.mrDafoe => GoogleFonts.mrDafoe(textStyle: style),
    FontFamily.mrDeHaviland => GoogleFonts.mrDeHaviland(textStyle: style),
    FontFamily.mrsSaintDelafield => GoogleFonts.mrsSaintDelafield(textStyle: style),
    FontFamily.mrsSheppards => GoogleFonts.mrsSheppards(textStyle: style),
    FontFamily.msMadi => GoogleFonts.msMadi(textStyle: style),
    FontFamily.mukta => GoogleFonts.mukta(textStyle: style),
    FontFamily.muktaMahee => GoogleFonts.muktaMahee(textStyle: style),
    FontFamily.muktaMalar => GoogleFonts.muktaMalar(textStyle: style),
    FontFamily.muktaVaani => GoogleFonts.muktaVaani(textStyle: style),
    FontFamily.mulish => GoogleFonts.mulish(textStyle: style),
    FontFamily.murecho => GoogleFonts.murecho(textStyle: style),
    FontFamily.museoModerno => GoogleFonts.museoModerno(textStyle: style),
    FontFamily.mySoul => GoogleFonts.mySoul(textStyle: style),
    FontFamily.mynerve => GoogleFonts.mynerve(textStyle: style),
    FontFamily.mysteryQuest => GoogleFonts.mysteryQuest(textStyle: style),
    FontFamily.ntr => GoogleFonts.ntr(textStyle: style),
    FontFamily.nabla => GoogleFonts.nabla(textStyle: style),
    FontFamily.namdhinggo => GoogleFonts.namdhinggo(textStyle: style),
    FontFamily.nanumBrushScript => GoogleFonts.nanumBrushScript(textStyle: style),
    FontFamily.nanumGothic => GoogleFonts.nanumGothic(textStyle: style),
    FontFamily.nanumGothicCoding => GoogleFonts.nanumGothicCoding(textStyle: style),
    FontFamily.nanumMyeongjo => GoogleFonts.nanumMyeongjo(textStyle: style),
    FontFamily.nanumPenScript => GoogleFonts.nanumPenScript(textStyle: style),
    FontFamily.narnoor => GoogleFonts.narnoor(textStyle: style),
    FontFamily.neonderthaw => GoogleFonts.neonderthaw(textStyle: style),
    FontFamily.nerkoOne => GoogleFonts.nerkoOne(textStyle: style),
    FontFamily.neucha => GoogleFonts.neucha(textStyle: style),
    FontFamily.neuton => GoogleFonts.neuton(textStyle: style),
    FontFamily.newRocker => GoogleFonts.newRocker(textStyle: style),
    FontFamily.newTegomin => GoogleFonts.newTegomin(textStyle: style),
    FontFamily.newsCycle => GoogleFonts.newsCycle(textStyle: style),
    FontFamily.newsreader => GoogleFonts.newsreader(textStyle: style),
    FontFamily.niconne => GoogleFonts.niconne(textStyle: style),
    FontFamily.niramit => GoogleFonts.niramit(textStyle: style),
    FontFamily.nixieOne => GoogleFonts.nixieOne(textStyle: style),
    FontFamily.nobile => GoogleFonts.nobile(textStyle: style),
    FontFamily.nokora => GoogleFonts.nokora(textStyle: style),
    FontFamily.norican => GoogleFonts.norican(textStyle: style),
    FontFamily.nosifer => GoogleFonts.nosifer(textStyle: style),
    FontFamily.notable => GoogleFonts.notable(textStyle: style),
    FontFamily.nothingYouCouldDo => GoogleFonts.nothingYouCouldDo(textStyle: style),
    FontFamily.noticiaText => GoogleFonts.noticiaText(textStyle: style),
    FontFamily.notoColorEmoji => GoogleFonts.notoColorEmoji(textStyle: style),
    FontFamily.notoEmoji => GoogleFonts.notoEmoji(textStyle: style),
    FontFamily.notoKufiArabic => GoogleFonts.notoKufiArabic(textStyle: style),
    FontFamily.notoMusic => GoogleFonts.notoMusic(textStyle: style),
    FontFamily.notoNaskhArabic => GoogleFonts.notoNaskhArabic(textStyle: style),
    FontFamily.notoNastaliqUrdu => GoogleFonts.notoNastaliqUrdu(textStyle: style),
    FontFamily.notoRashiHebrew => GoogleFonts.notoRashiHebrew(textStyle: style),
    FontFamily.notoSans => GoogleFonts.notoSans(textStyle: style),
    FontFamily.notoSansAdlam => GoogleFonts.notoSansAdlam(textStyle: style),
    FontFamily.notoSansAdlamUnjoined => GoogleFonts.notoSansAdlamUnjoined(textStyle: style),
    FontFamily.notoSansAnatolianHieroglyphs => GoogleFonts.notoSansAnatolianHieroglyphs(textStyle: style),
    FontFamily.notoSansArabic => GoogleFonts.notoSansArabic(textStyle: style),
    FontFamily.notoSansArmenian => GoogleFonts.notoSansArmenian(textStyle: style),
    FontFamily.notoSansAvestan => GoogleFonts.notoSansAvestan(textStyle: style),
    FontFamily.notoSansBalinese => GoogleFonts.notoSansBalinese(textStyle: style),
    FontFamily.notoSansBamum => GoogleFonts.notoSansBamum(textStyle: style),
    FontFamily.notoSansBassaVah => GoogleFonts.notoSansBassaVah(textStyle: style),
    FontFamily.notoSansBatak => GoogleFonts.notoSansBatak(textStyle: style),
    FontFamily.notoSansBengali => GoogleFonts.notoSansBengali(textStyle: style),
    FontFamily.notoSansBhaiksuki => GoogleFonts.notoSansBhaiksuki(textStyle: style),
    FontFamily.notoSansBrahmi => GoogleFonts.notoSansBrahmi(textStyle: style),
    FontFamily.notoSansBuginese => GoogleFonts.notoSansBuginese(textStyle: style),
    FontFamily.notoSansBuhid => GoogleFonts.notoSansBuhid(textStyle: style),
    FontFamily.notoSansCanadianAboriginal => GoogleFonts.notoSansCanadianAboriginal(textStyle: style),
    FontFamily.notoSansCarian => GoogleFonts.notoSansCarian(textStyle: style),
    FontFamily.notoSansCaucasianAlbanian => GoogleFonts.notoSansCaucasianAlbanian(textStyle: style),
    FontFamily.notoSansChakma => GoogleFonts.notoSansChakma(textStyle: style),
    FontFamily.notoSansCham => GoogleFonts.notoSansCham(textStyle: style),
    FontFamily.notoSansCherokee => GoogleFonts.notoSansCherokee(textStyle: style),
    FontFamily.notoSansChorasmian => GoogleFonts.notoSansChorasmian(textStyle: style),
    FontFamily.notoSansCoptic => GoogleFonts.notoSansCoptic(textStyle: style),
    FontFamily.notoSansCuneiform => GoogleFonts.notoSansCuneiform(textStyle: style),
    FontFamily.notoSansCypriot => GoogleFonts.notoSansCypriot(textStyle: style),
    FontFamily.notoSansCyproMinoan => GoogleFonts.notoSansCyproMinoan(textStyle: style),
    FontFamily.notoSansDeseret => GoogleFonts.notoSansDeseret(textStyle: style),
    FontFamily.notoSansDevanagari => GoogleFonts.notoSansDevanagari(textStyle: style),
    FontFamily.notoSansDisplay => GoogleFonts.notoSansDisplay(textStyle: style),
    FontFamily.notoSansDuployan => GoogleFonts.notoSansDuployan(textStyle: style),
    FontFamily.notoSansEgyptianHieroglyphs => GoogleFonts.notoSansEgyptianHieroglyphs(textStyle: style),
    FontFamily.notoSansElbasan => GoogleFonts.notoSansElbasan(textStyle: style),
    FontFamily.notoSansElymaic => GoogleFonts.notoSansElymaic(textStyle: style),
    FontFamily.notoSansEthiopic => GoogleFonts.notoSansEthiopic(textStyle: style),
    FontFamily.notoSansGeorgian => GoogleFonts.notoSansGeorgian(textStyle: style),
    FontFamily.notoSansGlagolitic => GoogleFonts.notoSansGlagolitic(textStyle: style),
    FontFamily.notoSansGothic => GoogleFonts.notoSansGothic(textStyle: style),
    FontFamily.notoSansGrantha => GoogleFonts.notoSansGrantha(textStyle: style),
    FontFamily.notoSansGujarati => GoogleFonts.notoSansGujarati(textStyle: style),
    FontFamily.notoSansGunjalaGondi => GoogleFonts.notoSansGunjalaGondi(textStyle: style),
    FontFamily.notoSansGurmukhi => GoogleFonts.notoSansGurmukhi(textStyle: style),
    FontFamily.notoSansHk => GoogleFonts.notoSansHk(textStyle: style),
    FontFamily.notoSansHanifiRohingya => GoogleFonts.notoSansHanifiRohingya(textStyle: style),
    FontFamily.notoSansHanunoo => GoogleFonts.notoSansHanunoo(textStyle: style),
    FontFamily.notoSansHatran => GoogleFonts.notoSansHatran(textStyle: style),
    FontFamily.notoSansHebrew => GoogleFonts.notoSansHebrew(textStyle: style),
    FontFamily.notoSansImperialAramaic => GoogleFonts.notoSansImperialAramaic(textStyle: style),
    FontFamily.notoSansIndicSiyaqNumbers => GoogleFonts.notoSansIndicSiyaqNumbers(textStyle: style),
    FontFamily.notoSansInscriptionalPahlavi => GoogleFonts.notoSansInscriptionalPahlavi(textStyle: style),
    FontFamily.notoSansInscriptionalParthian => GoogleFonts.notoSansInscriptionalParthian(textStyle: style),
    FontFamily.notoSansJp => GoogleFonts.notoSansJp(textStyle: style),
    FontFamily.notoSansJavanese => GoogleFonts.notoSansJavanese(textStyle: style),
    FontFamily.notoSansKr => GoogleFonts.notoSansKr(textStyle: style),
    FontFamily.notoSansKaithi => GoogleFonts.notoSansKaithi(textStyle: style),
    FontFamily.notoSansKannada => GoogleFonts.notoSansKannada(textStyle: style),
    FontFamily.notoSansKawi => GoogleFonts.notoSansKawi(textStyle: style),
    FontFamily.notoSansKayahLi => GoogleFonts.notoSansKayahLi(textStyle: style),
    FontFamily.notoSansKharoshthi => GoogleFonts.notoSansKharoshthi(textStyle: style),
    FontFamily.notoSansKhmer => GoogleFonts.notoSansKhmer(textStyle: style),
    FontFamily.notoSansKhojki => GoogleFonts.notoSansKhojki(textStyle: style),
    FontFamily.notoSansKhudawadi => GoogleFonts.notoSansKhudawadi(textStyle: style),
    FontFamily.notoSansLao => GoogleFonts.notoSansLao(textStyle: style),
    FontFamily.notoSansLaoLooped => GoogleFonts.notoSansLaoLooped(textStyle: style),
    FontFamily.notoSansLepcha => GoogleFonts.notoSansLepcha(textStyle: style),
    FontFamily.notoSansLimbu => GoogleFonts.notoSansLimbu(textStyle: style),
    FontFamily.notoSansLinearA => GoogleFonts.notoSansLinearA(textStyle: style),
    FontFamily.notoSansLinearB => GoogleFonts.notoSansLinearB(textStyle: style),
    FontFamily.notoSansLisu => GoogleFonts.notoSansLisu(textStyle: style),
    FontFamily.notoSansLycian => GoogleFonts.notoSansLycian(textStyle: style),
    FontFamily.notoSansLydian => GoogleFonts.notoSansLydian(textStyle: style),
    FontFamily.notoSansMahajani => GoogleFonts.notoSansMahajani(textStyle: style),
    FontFamily.notoSansMalayalam => GoogleFonts.notoSansMalayalam(textStyle: style),
    FontFamily.notoSansMandaic => GoogleFonts.notoSansMandaic(textStyle: style),
    FontFamily.notoSansManichaean => GoogleFonts.notoSansManichaean(textStyle: style),
    FontFamily.notoSansMarchen => GoogleFonts.notoSansMarchen(textStyle: style),
    FontFamily.notoSansMasaramGondi => GoogleFonts.notoSansMasaramGondi(textStyle: style),
    FontFamily.notoSansMath => GoogleFonts.notoSansMath(textStyle: style),
    FontFamily.notoSansMayanNumerals => GoogleFonts.notoSansMayanNumerals(textStyle: style),
    FontFamily.notoSansMedefaidrin => GoogleFonts.notoSansMedefaidrin(textStyle: style),
    FontFamily.notoSansMeeteiMayek => GoogleFonts.notoSansMeeteiMayek(textStyle: style),
    FontFamily.notoSansMendeKikakui => GoogleFonts.notoSansMendeKikakui(textStyle: style),
    FontFamily.notoSansMeroitic => GoogleFonts.notoSansMeroitic(textStyle: style),
    FontFamily.notoSansMiao => GoogleFonts.notoSansMiao(textStyle: style),
    FontFamily.notoSansModi => GoogleFonts.notoSansModi(textStyle: style),
    FontFamily.notoSansMongolian => GoogleFonts.notoSansMongolian(textStyle: style),
    FontFamily.notoSansMono => GoogleFonts.notoSansMono(textStyle: style),
    FontFamily.notoSansMro => GoogleFonts.notoSansMro(textStyle: style),
    FontFamily.notoSansMultani => GoogleFonts.notoSansMultani(textStyle: style),
    FontFamily.notoSansMyanmar => GoogleFonts.notoSansMyanmar(textStyle: style),
    FontFamily.notoSansNKo => GoogleFonts.notoSansNKo(textStyle: style),
    FontFamily.notoSansNKoUnjoined => GoogleFonts.notoSansNKoUnjoined(textStyle: style),
    FontFamily.notoSansNabataean => GoogleFonts.notoSansNabataean(textStyle: style),
    FontFamily.notoSansNagMundari => GoogleFonts.notoSansNagMundari(textStyle: style),
    FontFamily.notoSansNandinagari => GoogleFonts.notoSansNandinagari(textStyle: style),
    FontFamily.notoSansNewTaiLue => GoogleFonts.notoSansNewTaiLue(textStyle: style),
    FontFamily.notoSansNewa => GoogleFonts.notoSansNewa(textStyle: style),
    FontFamily.notoSansNushu => GoogleFonts.notoSansNushu(textStyle: style),
    FontFamily.notoSansOgham => GoogleFonts.notoSansOgham(textStyle: style),
    FontFamily.notoSansOlChiki => GoogleFonts.notoSansOlChiki(textStyle: style),
    FontFamily.notoSansOldHungarian => GoogleFonts.notoSansOldHungarian(textStyle: style),
    FontFamily.notoSansOldItalic => GoogleFonts.notoSansOldItalic(textStyle: style),
    FontFamily.notoSansOldNorthArabian => GoogleFonts.notoSansOldNorthArabian(textStyle: style),
    FontFamily.notoSansOldPermic => GoogleFonts.notoSansOldPermic(textStyle: style),
    FontFamily.notoSansOldPersian => GoogleFonts.notoSansOldPersian(textStyle: style),
    FontFamily.notoSansOldSogdian => GoogleFonts.notoSansOldSogdian(textStyle: style),
    FontFamily.notoSansOldSouthArabian => GoogleFonts.notoSansOldSouthArabian(textStyle: style),
    FontFamily.notoSansOldTurkic => GoogleFonts.notoSansOldTurkic(textStyle: style),
    FontFamily.notoSansOriya => GoogleFonts.notoSansOriya(textStyle: style),
    FontFamily.notoSansOsage => GoogleFonts.notoSansOsage(textStyle: style),
    FontFamily.notoSansOsmanya => GoogleFonts.notoSansOsmanya(textStyle: style),
    FontFamily.notoSansPahawhHmong => GoogleFonts.notoSansPahawhHmong(textStyle: style),
    FontFamily.notoSansPalmyrene => GoogleFonts.notoSansPalmyrene(textStyle: style),
    FontFamily.notoSansPauCinHau => GoogleFonts.notoSansPauCinHau(textStyle: style),
    FontFamily.notoSansPhagsPa => GoogleFonts.notoSansPhagsPa(textStyle: style),
    FontFamily.notoSansPhoenician => GoogleFonts.notoSansPhoenician(textStyle: style),
    FontFamily.notoSansPsalterPahlavi => GoogleFonts.notoSansPsalterPahlavi(textStyle: style),
    FontFamily.notoSansRejang => GoogleFonts.notoSansRejang(textStyle: style),
    FontFamily.notoSansRunic => GoogleFonts.notoSansRunic(textStyle: style),
    FontFamily.notoSansSc => GoogleFonts.notoSansSc(textStyle: style),
    FontFamily.notoSansSamaritan => GoogleFonts.notoSansSamaritan(textStyle: style),
    FontFamily.notoSansSaurashtra => GoogleFonts.notoSansSaurashtra(textStyle: style),
    FontFamily.notoSansSharada => GoogleFonts.notoSansSharada(textStyle: style),
    FontFamily.notoSansShavian => GoogleFonts.notoSansShavian(textStyle: style),
    FontFamily.notoSansSiddham => GoogleFonts.notoSansSiddham(textStyle: style),
    FontFamily.notoSansSignWriting => GoogleFonts.notoSansSignWriting(textStyle: style),
    FontFamily.notoSansSinhala => GoogleFonts.notoSansSinhala(textStyle: style),
    FontFamily.notoSansSogdian => GoogleFonts.notoSansSogdian(textStyle: style),
    FontFamily.notoSansSoraSompeng => GoogleFonts.notoSansSoraSompeng(textStyle: style),
    FontFamily.notoSansSoyombo => GoogleFonts.notoSansSoyombo(textStyle: style),
    FontFamily.notoSansSundanese => GoogleFonts.notoSansSundanese(textStyle: style),
    FontFamily.notoSansSylotiNagri => GoogleFonts.notoSansSylotiNagri(textStyle: style),
    FontFamily.notoSansSymbols => GoogleFonts.notoSansSymbols(textStyle: style),
    FontFamily.notoSansSymbols2 => GoogleFonts.notoSansSymbols2(textStyle: style),
    FontFamily.notoSansSyriac => GoogleFonts.notoSansSyriac(textStyle: style),
    FontFamily.notoSansSyriacEastern => GoogleFonts.notoSansSyriacEastern(textStyle: style),
    FontFamily.notoSansTc => GoogleFonts.notoSansTc(textStyle: style),
    FontFamily.notoSansTagalog => GoogleFonts.notoSansTagalog(textStyle: style),
    FontFamily.notoSansTagbanwa => GoogleFonts.notoSansTagbanwa(textStyle: style),
    FontFamily.notoSansTaiLe => GoogleFonts.notoSansTaiLe(textStyle: style),
    FontFamily.notoSansTaiTham => GoogleFonts.notoSansTaiTham(textStyle: style),
    FontFamily.notoSansTaiViet => GoogleFonts.notoSansTaiViet(textStyle: style),
    FontFamily.notoSansTakri => GoogleFonts.notoSansTakri(textStyle: style),
    FontFamily.notoSansTamil => GoogleFonts.notoSansTamil(textStyle: style),
    FontFamily.notoSansTamilSupplement => GoogleFonts.notoSansTamilSupplement(textStyle: style),
    FontFamily.notoSansTangsa => GoogleFonts.notoSansTangsa(textStyle: style),
    FontFamily.notoSansTelugu => GoogleFonts.notoSansTelugu(textStyle: style),
    FontFamily.notoSansThaana => GoogleFonts.notoSansThaana(textStyle: style),
    FontFamily.notoSansThai => GoogleFonts.notoSansThai(textStyle: style),
    FontFamily.notoSansThaiLooped => GoogleFonts.notoSansThaiLooped(textStyle: style),
    FontFamily.notoSansTifinagh => GoogleFonts.notoSansTifinagh(textStyle: style),
    FontFamily.notoSansTirhuta => GoogleFonts.notoSansTirhuta(textStyle: style),
    FontFamily.notoSansUgaritic => GoogleFonts.notoSansUgaritic(textStyle: style),
    FontFamily.notoSansVai => GoogleFonts.notoSansVai(textStyle: style),
    FontFamily.notoSansVithkuqi => GoogleFonts.notoSansVithkuqi(textStyle: style),
    FontFamily.notoSansWancho => GoogleFonts.notoSansWancho(textStyle: style),
    FontFamily.notoSansWarangCiti => GoogleFonts.notoSansWarangCiti(textStyle: style),
    FontFamily.notoSansYi => GoogleFonts.notoSansYi(textStyle: style),
    FontFamily.notoSansZanabazarSquare => GoogleFonts.notoSansZanabazarSquare(textStyle: style),
    FontFamily.notoSerif => GoogleFonts.notoSerif(textStyle: style),
    FontFamily.notoSerifAhom => GoogleFonts.notoSerifAhom(textStyle: style),
    FontFamily.notoSerifArmenian => GoogleFonts.notoSerifArmenian(textStyle: style),
    FontFamily.notoSerifBalinese => GoogleFonts.notoSerifBalinese(textStyle: style),
    FontFamily.notoSerifBengali => GoogleFonts.notoSerifBengali(textStyle: style),
    FontFamily.notoSerifDevanagari => GoogleFonts.notoSerifDevanagari(textStyle: style),
    FontFamily.notoSerifDisplay => GoogleFonts.notoSerifDisplay(textStyle: style),
    FontFamily.notoSerifDogra => GoogleFonts.notoSerifDogra(textStyle: style),
    FontFamily.notoSerifEthiopic => GoogleFonts.notoSerifEthiopic(textStyle: style),
    FontFamily.notoSerifGeorgian => GoogleFonts.notoSerifGeorgian(textStyle: style),
    FontFamily.notoSerifGrantha => GoogleFonts.notoSerifGrantha(textStyle: style),
    FontFamily.notoSerifGujarati => GoogleFonts.notoSerifGujarati(textStyle: style),
    FontFamily.notoSerifGurmukhi => GoogleFonts.notoSerifGurmukhi(textStyle: style),
    FontFamily.notoSerifHk => GoogleFonts.notoSerifHk(textStyle: style),
    FontFamily.notoSerifHebrew => GoogleFonts.notoSerifHebrew(textStyle: style),
    FontFamily.notoSerifJp => GoogleFonts.notoSerifJp(textStyle: style),
    FontFamily.notoSerifKr => GoogleFonts.notoSerifKr(textStyle: style),
    FontFamily.notoSerifKannada => GoogleFonts.notoSerifKannada(textStyle: style),
    FontFamily.notoSerifKhitanSmallScript => GoogleFonts.notoSerifKhitanSmallScript(textStyle: style),
    FontFamily.notoSerifKhmer => GoogleFonts.notoSerifKhmer(textStyle: style),
    FontFamily.notoSerifKhojki => GoogleFonts.notoSerifKhojki(textStyle: style),
    FontFamily.notoSerifLao => GoogleFonts.notoSerifLao(textStyle: style),
    FontFamily.notoSerifMakasar => GoogleFonts.notoSerifMakasar(textStyle: style),
    FontFamily.notoSerifMalayalam => GoogleFonts.notoSerifMalayalam(textStyle: style),
    FontFamily.notoSerifMyanmar => GoogleFonts.notoSerifMyanmar(textStyle: style),
    FontFamily.notoSerifNpHmong => GoogleFonts.notoSerifNpHmong(textStyle: style),
    FontFamily.notoSerifOldUyghur => GoogleFonts.notoSerifOldUyghur(textStyle: style),
    FontFamily.notoSerifOriya => GoogleFonts.notoSerifOriya(textStyle: style),
    FontFamily.notoSerifOttomanSiyaq => GoogleFonts.notoSerifOttomanSiyaq(textStyle: style),
    FontFamily.notoSerifSc => GoogleFonts.notoSerifSc(textStyle: style),
    FontFamily.notoSerifSinhala => GoogleFonts.notoSerifSinhala(textStyle: style),
    FontFamily.notoSerifTc => GoogleFonts.notoSerifTc(textStyle: style),
    FontFamily.notoSerifTamil => GoogleFonts.notoSerifTamil(textStyle: style),
    FontFamily.notoSerifTangut => GoogleFonts.notoSerifTangut(textStyle: style),
    FontFamily.notoSerifTelugu => GoogleFonts.notoSerifTelugu(textStyle: style),
    FontFamily.notoSerifThai => GoogleFonts.notoSerifThai(textStyle: style),
    FontFamily.notoSerifTibetan => GoogleFonts.notoSerifTibetan(textStyle: style),
    FontFamily.notoSerifToto => GoogleFonts.notoSerifToto(textStyle: style),
    FontFamily.notoSerifVithkuqi => GoogleFonts.notoSerifVithkuqi(textStyle: style),
    FontFamily.notoSerifYezidi => GoogleFonts.notoSerifYezidi(textStyle: style),
    FontFamily.notoTraditionalNushu => GoogleFonts.notoTraditionalNushu(textStyle: style),
    FontFamily.notoZnamennyMusicalNotation => GoogleFonts.notoZnamennyMusicalNotation(textStyle: style),
    FontFamily.novaCut => GoogleFonts.novaCut(textStyle: style),
    FontFamily.novaFlat => GoogleFonts.novaFlat(textStyle: style),
    FontFamily.novaMono => GoogleFonts.novaMono(textStyle: style),
    FontFamily.novaOval => GoogleFonts.novaOval(textStyle: style),
    FontFamily.novaRound => GoogleFonts.novaRound(textStyle: style),
    FontFamily.novaScript => GoogleFonts.novaScript(textStyle: style),
    FontFamily.novaSlim => GoogleFonts.novaSlim(textStyle: style),
    FontFamily.novaSquare => GoogleFonts.novaSquare(textStyle: style),
    FontFamily.numans => GoogleFonts.numans(textStyle: style),
    FontFamily.nunito => GoogleFonts.nunito(textStyle: style),
    FontFamily.nunitoSans => GoogleFonts.nunitoSans(textStyle: style),
    FontFamily.nuosuSil => GoogleFonts.nuosuSil(textStyle: style),
    FontFamily.odibeeSans => GoogleFonts.odibeeSans(textStyle: style),
    FontFamily.odorMeanChey => GoogleFonts.odorMeanChey(textStyle: style),
    FontFamily.offside => GoogleFonts.offside(textStyle: style),
    FontFamily.oi => GoogleFonts.oi(textStyle: style),
    FontFamily.ojuju => GoogleFonts.ojuju(textStyle: style),
    FontFamily.oldStandardTt => GoogleFonts.oldStandardTt(textStyle: style),
    FontFamily.oldenburg => GoogleFonts.oldenburg(textStyle: style),
    FontFamily.ole => GoogleFonts.ole(textStyle: style),
    FontFamily.oleoScript => GoogleFonts.oleoScript(textStyle: style),
    FontFamily.oleoScriptSwashCaps => GoogleFonts.oleoScriptSwashCaps(textStyle: style),
    FontFamily.onest => GoogleFonts.onest(textStyle: style),
    FontFamily.ooohBaby => GoogleFonts.ooohBaby(textStyle: style),
    FontFamily.openSans => GoogleFonts.openSans(textStyle: style),
    FontFamily.oranienbaum => GoogleFonts.oranienbaum(textStyle: style),
    FontFamily.orbit => GoogleFonts.orbit(textStyle: style),
    FontFamily.orbitron => GoogleFonts.orbitron(textStyle: style),
    FontFamily.oregano => GoogleFonts.oregano(textStyle: style),
    FontFamily.orelegaOne => GoogleFonts.orelegaOne(textStyle: style),
    FontFamily.orienta => GoogleFonts.orienta(textStyle: style),
    FontFamily.originalSurfer => GoogleFonts.originalSurfer(textStyle: style),
    FontFamily.oswald => GoogleFonts.oswald(textStyle: style),
    FontFamily.outfit => GoogleFonts.outfit(textStyle: style),
    FontFamily.overTheRainbow => GoogleFonts.overTheRainbow(textStyle: style),
    FontFamily.overlock => GoogleFonts.overlock(textStyle: style),
    FontFamily.overlockSc => GoogleFonts.overlockSc(textStyle: style),
    FontFamily.overpass => GoogleFonts.overpass(textStyle: style),
    FontFamily.overpassMono => GoogleFonts.overpassMono(textStyle: style),
    FontFamily.ovo => GoogleFonts.ovo(textStyle: style),
    FontFamily.oxanium => GoogleFonts.oxanium(textStyle: style),
    FontFamily.oxygen => GoogleFonts.oxygen(textStyle: style),
    FontFamily.oxygenMono => GoogleFonts.oxygenMono(textStyle: style),
    FontFamily.ptMono => GoogleFonts.ptMono(textStyle: style),
    FontFamily.ptSans => GoogleFonts.ptSans(textStyle: style),
    FontFamily.ptSansCaption => GoogleFonts.ptSansCaption(textStyle: style),
    FontFamily.ptSansNarrow => GoogleFonts.ptSansNarrow(textStyle: style),
    FontFamily.ptSerif => GoogleFonts.ptSerif(textStyle: style),
    FontFamily.ptSerifCaption => GoogleFonts.ptSerifCaption(textStyle: style),
    FontFamily.pacifico => GoogleFonts.pacifico(textStyle: style),
    FontFamily.padauk => GoogleFonts.padauk(textStyle: style),
    FontFamily.padyakkeExpandedOne => GoogleFonts.padyakkeExpandedOne(textStyle: style),
    FontFamily.palanquin => GoogleFonts.palanquin(textStyle: style),
    FontFamily.palanquinDark => GoogleFonts.palanquinDark(textStyle: style),
    FontFamily.paletteMosaic => GoogleFonts.paletteMosaic(textStyle: style),
    FontFamily.pangolin => GoogleFonts.pangolin(textStyle: style),
    FontFamily.paprika => GoogleFonts.paprika(textStyle: style),
    FontFamily.parisienne => GoogleFonts.parisienne(textStyle: style),
    FontFamily.passeroOne => GoogleFonts.passeroOne(textStyle: style),
    FontFamily.passionOne => GoogleFonts.passionOne(textStyle: style),
    FontFamily.passionsConflict => GoogleFonts.passionsConflict(textStyle: style),
    FontFamily.pathwayExtreme => GoogleFonts.pathwayExtreme(textStyle: style),
    FontFamily.pathwayGothicOne => GoogleFonts.pathwayGothicOne(textStyle: style),
    FontFamily.patrickHand => GoogleFonts.patrickHand(textStyle: style),
    FontFamily.patrickHandSc => GoogleFonts.patrickHandSc(textStyle: style),
    FontFamily.pattaya => GoogleFonts.pattaya(textStyle: style),
    FontFamily.patuaOne => GoogleFonts.patuaOne(textStyle: style),
    FontFamily.pavanam => GoogleFonts.pavanam(textStyle: style),
    FontFamily.paytoneOne => GoogleFonts.paytoneOne(textStyle: style),
    FontFamily.peddana => GoogleFonts.peddana(textStyle: style),
    FontFamily.peralta => GoogleFonts.peralta(textStyle: style),
    FontFamily.permanentMarker => GoogleFonts.permanentMarker(textStyle: style),
    FontFamily.petemoss => GoogleFonts.petemoss(textStyle: style),
    FontFamily.petitFormalScript => GoogleFonts.petitFormalScript(textStyle: style),
    FontFamily.petrona => GoogleFonts.petrona(textStyle: style),
    FontFamily.philosopher => GoogleFonts.philosopher(textStyle: style),
    FontFamily.phudu => GoogleFonts.phudu(textStyle: style),
    FontFamily.piazzolla => GoogleFonts.piazzolla(textStyle: style),
    FontFamily.piedra => GoogleFonts.piedra(textStyle: style),
    FontFamily.pinyonScript => GoogleFonts.pinyonScript(textStyle: style),
    FontFamily.pirataOne => GoogleFonts.pirataOne(textStyle: style),
    FontFamily.pixelifySans => GoogleFonts.pixelifySans(textStyle: style),
    FontFamily.plaster => GoogleFonts.plaster(textStyle: style),
    FontFamily.platypi => GoogleFonts.platypi(textStyle: style),
    FontFamily.play => GoogleFonts.play(textStyle: style),
    FontFamily.playball => GoogleFonts.playball(textStyle: style),
    FontFamily.playfair => GoogleFonts.playfair(textStyle: style),
    FontFamily.playfairDisplay => GoogleFonts.playfairDisplay(textStyle: style),
    FontFamily.playfairDisplaySc => GoogleFonts.playfairDisplaySc(textStyle: style),
    FontFamily.playpenSans => GoogleFonts.playpenSans(textStyle: style),
    FontFamily.playwriteAr => GoogleFonts.playwriteAr(textStyle: style),
    FontFamily.playwriteAt => GoogleFonts.playwriteAt(textStyle: style),
    FontFamily.playwriteAuNsw => GoogleFonts.playwriteAuNsw(textStyle: style),
    FontFamily.playwriteAuQld => GoogleFonts.playwriteAuQld(textStyle: style),
    FontFamily.playwriteAuSa => GoogleFonts.playwriteAuSa(textStyle: style),
    FontFamily.playwriteAuTas => GoogleFonts.playwriteAuTas(textStyle: style),
    FontFamily.playwriteAuVic => GoogleFonts.playwriteAuVic(textStyle: style),
    FontFamily.playwriteBeVlg => GoogleFonts.playwriteBeVlg(textStyle: style),
    FontFamily.playwriteBeWal => GoogleFonts.playwriteBeWal(textStyle: style),
    FontFamily.playwriteBr => GoogleFonts.playwriteBr(textStyle: style),
    FontFamily.playwriteCa => GoogleFonts.playwriteCa(textStyle: style),
    FontFamily.playwriteCl => GoogleFonts.playwriteCl(textStyle: style),
    FontFamily.playwriteCo => GoogleFonts.playwriteCo(textStyle: style),
    FontFamily.playwriteCu => GoogleFonts.playwriteCu(textStyle: style),
    FontFamily.playwriteCz => GoogleFonts.playwriteCz(textStyle: style),
    FontFamily.playwriteDeGrund => GoogleFonts.playwriteDeGrund(textStyle: style),
    FontFamily.playwriteDeLa => GoogleFonts.playwriteDeLa(textStyle: style),
    FontFamily.playwriteDeSas => GoogleFonts.playwriteDeSas(textStyle: style),
    FontFamily.playwriteDeVa => GoogleFonts.playwriteDeVa(textStyle: style),
    FontFamily.playwriteDkLoopet => GoogleFonts.playwriteDkLoopet(textStyle: style),
    FontFamily.playwriteDkUloopet => GoogleFonts.playwriteDkUloopet(textStyle: style),
    FontFamily.playwriteEs => GoogleFonts.playwriteEs(textStyle: style),
    FontFamily.playwriteEsDeco => GoogleFonts.playwriteEsDeco(textStyle: style),
    FontFamily.playwriteFrModerne => GoogleFonts.playwriteFrModerne(textStyle: style),
    FontFamily.playwriteFrTrad => GoogleFonts.playwriteFrTrad(textStyle: style),
    FontFamily.playwriteGbJ => GoogleFonts.playwriteGbJ(textStyle: style),
    FontFamily.playwriteGbS => GoogleFonts.playwriteGbS(textStyle: style),
    FontFamily.playwriteHr => GoogleFonts.playwriteHr(textStyle: style),
    FontFamily.playwriteHrLijeva => GoogleFonts.playwriteHrLijeva(textStyle: style),
    FontFamily.playwriteHu => GoogleFonts.playwriteHu(textStyle: style),
    FontFamily.playwriteId => GoogleFonts.playwriteId(textStyle: style),
    FontFamily.playwriteIe => GoogleFonts.playwriteIe(textStyle: style),
    FontFamily.playwriteIn => GoogleFonts.playwriteIn(textStyle: style),
    FontFamily.playwriteIs => GoogleFonts.playwriteIs(textStyle: style),
    FontFamily.playwriteItModerna => GoogleFonts.playwriteItModerna(textStyle: style),
    FontFamily.playwriteItTrad => GoogleFonts.playwriteItTrad(textStyle: style),
    FontFamily.playwriteMx => GoogleFonts.playwriteMx(textStyle: style),
    FontFamily.playwriteNgModern => GoogleFonts.playwriteNgModern(textStyle: style),
    FontFamily.playwriteNl => GoogleFonts.playwriteNl(textStyle: style),
    FontFamily.playwriteNo => GoogleFonts.playwriteNo(textStyle: style),
    FontFamily.playwriteNz => GoogleFonts.playwriteNz(textStyle: style),
    FontFamily.playwritePe => GoogleFonts.playwritePe(textStyle: style),
    FontFamily.playwritePl => GoogleFonts.playwritePl(textStyle: style),
    FontFamily.playwritePt => GoogleFonts.playwritePt(textStyle: style),
    FontFamily.playwriteRo => GoogleFonts.playwriteRo(textStyle: style),
    FontFamily.playwriteSk => GoogleFonts.playwriteSk(textStyle: style),
    FontFamily.playwriteTz => GoogleFonts.playwriteTz(textStyle: style),
    FontFamily.playwriteUsModern => GoogleFonts.playwriteUsModern(textStyle: style),
    FontFamily.playwriteUsTrad => GoogleFonts.playwriteUsTrad(textStyle: style),
    FontFamily.playwriteVn => GoogleFonts.playwriteVn(textStyle: style),
    FontFamily.playwriteZa => GoogleFonts.playwriteZa(textStyle: style),
    FontFamily.plusJakartaSans => GoogleFonts.plusJakartaSans(textStyle: style),
    FontFamily.podkova => GoogleFonts.podkova(textStyle: style),
    FontFamily.poetsenOne => GoogleFonts.poetsenOne(textStyle: style),
    FontFamily.poiretOne => GoogleFonts.poiretOne(textStyle: style),
    FontFamily.pollerOne => GoogleFonts.pollerOne(textStyle: style),
    FontFamily.poltawskiNowy => GoogleFonts.poltawskiNowy(textStyle: style),
    FontFamily.poly => GoogleFonts.poly(textStyle: style),
    FontFamily.pompiere => GoogleFonts.pompiere(textStyle: style),
    FontFamily.pontanoSans => GoogleFonts.pontanoSans(textStyle: style),
    FontFamily.poorStory => GoogleFonts.poorStory(textStyle: style),
    FontFamily.poppins => GoogleFonts.poppins(textStyle: style),
    FontFamily.portLligatSans => GoogleFonts.portLligatSans(textStyle: style),
    FontFamily.portLligatSlab => GoogleFonts.portLligatSlab(textStyle: style),
    FontFamily.pottaOne => GoogleFonts.pottaOne(textStyle: style),
    FontFamily.pragatiNarrow => GoogleFonts.pragatiNarrow(textStyle: style),
    FontFamily.praise => GoogleFonts.praise(textStyle: style),
    FontFamily.prata => GoogleFonts.prata(textStyle: style),
    FontFamily.preahvihear => GoogleFonts.preahvihear(textStyle: style),
    FontFamily.pressStart2p => GoogleFonts.pressStart2p(textStyle: style),
    FontFamily.pridi => GoogleFonts.pridi(textStyle: style),
    FontFamily.princessSofia => GoogleFonts.princessSofia(textStyle: style),
    FontFamily.prociono => GoogleFonts.prociono(textStyle: style),
    FontFamily.prompt => GoogleFonts.prompt(textStyle: style),
    FontFamily.prostoOne => GoogleFonts.prostoOne(textStyle: style),
    FontFamily.protestGuerrilla => GoogleFonts.protestGuerrilla(textStyle: style),
    FontFamily.protestRevolution => GoogleFonts.protestRevolution(textStyle: style),
    FontFamily.protestRiot => GoogleFonts.protestRiot(textStyle: style),
    FontFamily.protestStrike => GoogleFonts.protestStrike(textStyle: style),
    FontFamily.prozaLibre => GoogleFonts.prozaLibre(textStyle: style),
    FontFamily.publicSans => GoogleFonts.publicSans(textStyle: style),
    FontFamily.puppiesPlay => GoogleFonts.puppiesPlay(textStyle: style),
    FontFamily.puritan => GoogleFonts.puritan(textStyle: style),
    FontFamily.purplePurse => GoogleFonts.purplePurse(textStyle: style),
    FontFamily.qahiri => GoogleFonts.qahiri(textStyle: style),
    FontFamily.quando => GoogleFonts.quando(textStyle: style),
    FontFamily.quantico => GoogleFonts.quantico(textStyle: style),
    FontFamily.quattrocento => GoogleFonts.quattrocento(textStyle: style),
    FontFamily.quattrocentoSans => GoogleFonts.quattrocentoSans(textStyle: style),
    FontFamily.questrial => GoogleFonts.questrial(textStyle: style),
    FontFamily.quicksand => GoogleFonts.quicksand(textStyle: style),
    FontFamily.quintessential => GoogleFonts.quintessential(textStyle: style),
    FontFamily.qwigley => GoogleFonts.qwigley(textStyle: style),
    FontFamily.qwitcherGrypen => GoogleFonts.qwitcherGrypen(textStyle: style),
    FontFamily.rem => GoogleFonts.rem(textStyle: style),
    FontFamily.racingSansOne => GoogleFonts.racingSansOne(textStyle: style),
    FontFamily.radioCanada => GoogleFonts.radioCanada(textStyle: style),
    FontFamily.radioCanadaBig => GoogleFonts.radioCanadaBig(textStyle: style),
    FontFamily.radley => GoogleFonts.radley(textStyle: style),
    FontFamily.rajdhani => GoogleFonts.rajdhani(textStyle: style),
    FontFamily.rakkas => GoogleFonts.rakkas(textStyle: style),
    FontFamily.raleway => GoogleFonts.raleway(textStyle: style),
    FontFamily.ralewayDots => GoogleFonts.ralewayDots(textStyle: style),
    FontFamily.ramabhadra => GoogleFonts.ramabhadra(textStyle: style),
    FontFamily.ramaraja => GoogleFonts.ramaraja(textStyle: style),
    FontFamily.rambla => GoogleFonts.rambla(textStyle: style),
    FontFamily.rammettoOne => GoogleFonts.rammettoOne(textStyle: style),
    FontFamily.rampartOne => GoogleFonts.rampartOne(textStyle: style),
    FontFamily.ranchers => GoogleFonts.ranchers(textStyle: style),
    FontFamily.rancho => GoogleFonts.rancho(textStyle: style),
    FontFamily.ranga => GoogleFonts.ranga(textStyle: style),
    FontFamily.rasa => GoogleFonts.rasa(textStyle: style),
    FontFamily.rationale => GoogleFonts.rationale(textStyle: style),
    FontFamily.raviPrakash => GoogleFonts.raviPrakash(textStyle: style),
    FontFamily.readexPro => GoogleFonts.readexPro(textStyle: style),
    FontFamily.recursive => GoogleFonts.recursive(textStyle: style),
    FontFamily.redHatDisplay => GoogleFonts.redHatDisplay(textStyle: style),
    FontFamily.redHatMono => GoogleFonts.redHatMono(textStyle: style),
    FontFamily.redHatText => GoogleFonts.redHatText(textStyle: style),
    FontFamily.redRose => GoogleFonts.redRose(textStyle: style),
    FontFamily.redacted => GoogleFonts.redacted(textStyle: style),
    FontFamily.redactedScript => GoogleFonts.redactedScript(textStyle: style),
    FontFamily.redditMono => GoogleFonts.redditMono(textStyle: style),
    FontFamily.redditSans => GoogleFonts.redditSans(textStyle: style),
    FontFamily.redditSansCondensed => GoogleFonts.redditSansCondensed(textStyle: style),
    FontFamily.redressed => GoogleFonts.redressed(textStyle: style),
    FontFamily.reemKufi => GoogleFonts.reemKufi(textStyle: style),
    FontFamily.reemKufiFun => GoogleFonts.reemKufiFun(textStyle: style),
    FontFamily.reemKufiInk => GoogleFonts.reemKufiInk(textStyle: style),
    FontFamily.reenieBeanie => GoogleFonts.reenieBeanie(textStyle: style),
    FontFamily.reggaeOne => GoogleFonts.reggaeOne(textStyle: style),
    FontFamily.rethinkSans => GoogleFonts.rethinkSans(textStyle: style),
    FontFamily.revalia => GoogleFonts.revalia(textStyle: style),
    FontFamily.rhodiumLibre => GoogleFonts.rhodiumLibre(textStyle: style),
    FontFamily.ribeye => GoogleFonts.ribeye(textStyle: style),
    FontFamily.ribeyeMarrow => GoogleFonts.ribeyeMarrow(textStyle: style),
    FontFamily.righteous => GoogleFonts.righteous(textStyle: style),
    FontFamily.risque => GoogleFonts.risque(textStyle: style),
    FontFamily.roadRage => GoogleFonts.roadRage(textStyle: style),
    FontFamily.roboto => GoogleFonts.roboto(textStyle: style),
    FontFamily.robotoFlex => GoogleFonts.robotoFlex(textStyle: style),
    FontFamily.robotoMono => GoogleFonts.robotoMono(textStyle: style),
    FontFamily.robotoSerif => GoogleFonts.robotoSerif(textStyle: style),
    FontFamily.robotoSlab => GoogleFonts.robotoSlab(textStyle: style),
    FontFamily.rochester => GoogleFonts.rochester(textStyle: style),
    FontFamily.rock3d => GoogleFonts.rock3d(textStyle: style),
    FontFamily.rockSalt => GoogleFonts.rockSalt(textStyle: style),
    FontFamily.rocknRollOne => GoogleFonts.rocknRollOne(textStyle: style),
    FontFamily.rokkitt => GoogleFonts.rokkitt(textStyle: style),
    FontFamily.romanesco => GoogleFonts.romanesco(textStyle: style),
    FontFamily.ropaSans => GoogleFonts.ropaSans(textStyle: style),
    FontFamily.rosario => GoogleFonts.rosario(textStyle: style),
    FontFamily.rosarivo => GoogleFonts.rosarivo(textStyle: style),
    FontFamily.rougeScript => GoogleFonts.rougeScript(textStyle: style),
    FontFamily.rowdies => GoogleFonts.rowdies(textStyle: style),
    FontFamily.rozhaOne => GoogleFonts.rozhaOne(textStyle: style),
    FontFamily.rubik => GoogleFonts.rubik(textStyle: style),
    FontFamily.rubik80sFade => GoogleFonts.rubik80sFade(textStyle: style),
    FontFamily.rubikBeastly => GoogleFonts.rubikBeastly(textStyle: style),
    FontFamily.rubikBrokenFax => GoogleFonts.rubikBrokenFax(textStyle: style),
    FontFamily.rubikBubbles => GoogleFonts.rubikBubbles(textStyle: style),
    FontFamily.rubikBurned => GoogleFonts.rubikBurned(textStyle: style),
    FontFamily.rubikDirt => GoogleFonts.rubikDirt(textStyle: style),
    FontFamily.rubikDistressed => GoogleFonts.rubikDistressed(textStyle: style),
    FontFamily.rubikDoodleShadow => GoogleFonts.rubikDoodleShadow(textStyle: style),
    FontFamily.rubikDoodleTriangles => GoogleFonts.rubikDoodleTriangles(textStyle: style),
    FontFamily.rubikGemstones => GoogleFonts.rubikGemstones(textStyle: style),
    FontFamily.rubikGlitch => GoogleFonts.rubikGlitch(textStyle: style),
    FontFamily.rubikGlitchPop => GoogleFonts.rubikGlitchPop(textStyle: style),
    FontFamily.rubikIso => GoogleFonts.rubikIso(textStyle: style),
    FontFamily.rubikLines => GoogleFonts.rubikLines(textStyle: style),
    FontFamily.rubikMaps => GoogleFonts.rubikMaps(textStyle: style),
    FontFamily.rubikMarkerHatch => GoogleFonts.rubikMarkerHatch(textStyle: style),
    FontFamily.rubikMaze => GoogleFonts.rubikMaze(textStyle: style),
    FontFamily.rubikMicrobe => GoogleFonts.rubikMicrobe(textStyle: style),
    FontFamily.rubikMonoOne => GoogleFonts.rubikMonoOne(textStyle: style),
    FontFamily.rubikMoonrocks => GoogleFonts.rubikMoonrocks(textStyle: style),
    FontFamily.rubikPixels => GoogleFonts.rubikPixels(textStyle: style),
    FontFamily.rubikPuddles => GoogleFonts.rubikPuddles(textStyle: style),
    FontFamily.rubikScribble => GoogleFonts.rubikScribble(textStyle: style),
    FontFamily.rubikSprayPaint => GoogleFonts.rubikSprayPaint(textStyle: style),
    FontFamily.rubikStorm => GoogleFonts.rubikStorm(textStyle: style),
    FontFamily.rubikVinyl => GoogleFonts.rubikVinyl(textStyle: style),
    FontFamily.rubikWetPaint => GoogleFonts.rubikWetPaint(textStyle: style),
    FontFamily.ruda => GoogleFonts.ruda(textStyle: style),
    FontFamily.rufina => GoogleFonts.rufina(textStyle: style),
    FontFamily.rugeBoogie => GoogleFonts.rugeBoogie(textStyle: style),
    FontFamily.ruluko => GoogleFonts.ruluko(textStyle: style),
    FontFamily.rumRaisin => GoogleFonts.rumRaisin(textStyle: style),
    FontFamily.ruslanDisplay => GoogleFonts.ruslanDisplay(textStyle: style),
    FontFamily.russoOne => GoogleFonts.russoOne(textStyle: style),
    FontFamily.ruthie => GoogleFonts.ruthie(textStyle: style),
    FontFamily.ruwudu => GoogleFonts.ruwudu(textStyle: style),
    FontFamily.rye => GoogleFonts.rye(textStyle: style),
    FontFamily.stixTwoText => GoogleFonts.stixTwoText(textStyle: style),
    FontFamily.sacramento => GoogleFonts.sacramento(textStyle: style),
    FontFamily.sahitya => GoogleFonts.sahitya(textStyle: style),
    FontFamily.sail => GoogleFonts.sail(textStyle: style),
    FontFamily.saira => GoogleFonts.saira(textStyle: style),
    FontFamily.sairaStencilOne => GoogleFonts.sairaStencilOne(textStyle: style),
    FontFamily.salsa => GoogleFonts.salsa(textStyle: style),
    FontFamily.sanchez => GoogleFonts.sanchez(textStyle: style),
    FontFamily.sancreek => GoogleFonts.sancreek(textStyle: style),
    FontFamily.sansita => GoogleFonts.sansita(textStyle: style),
    FontFamily.sansitaSwashed => GoogleFonts.sansitaSwashed(textStyle: style),
    FontFamily.sarabun => GoogleFonts.sarabun(textStyle: style),
    FontFamily.sarala => GoogleFonts.sarala(textStyle: style),
    FontFamily.sarina => GoogleFonts.sarina(textStyle: style),
    FontFamily.sarpanch => GoogleFonts.sarpanch(textStyle: style),
    FontFamily.sassyFrass => GoogleFonts.sassyFrass(textStyle: style),
    FontFamily.satisfy => GoogleFonts.satisfy(textStyle: style),
    FontFamily.sawarabiGothic => GoogleFonts.sawarabiGothic(textStyle: style),
    FontFamily.sawarabiMincho => GoogleFonts.sawarabiMincho(textStyle: style),
    FontFamily.scada => GoogleFonts.scada(textStyle: style),
    FontFamily.scheherazadeNew => GoogleFonts.scheherazadeNew(textStyle: style),
    FontFamily.schibstedGrotesk => GoogleFonts.schibstedGrotesk(textStyle: style),
    FontFamily.schoolbell => GoogleFonts.schoolbell(textStyle: style),
    FontFamily.scopeOne => GoogleFonts.scopeOne(textStyle: style),
    FontFamily.seaweedScript => GoogleFonts.seaweedScript(textStyle: style),
    FontFamily.secularOne => GoogleFonts.secularOne(textStyle: style),
    FontFamily.sedan => GoogleFonts.sedan(textStyle: style),
    FontFamily.sedanSc => GoogleFonts.sedanSc(textStyle: style),
    FontFamily.sedgwickAve => GoogleFonts.sedgwickAve(textStyle: style),
    FontFamily.sedgwickAveDisplay => GoogleFonts.sedgwickAveDisplay(textStyle: style),
    FontFamily.sen => GoogleFonts.sen(textStyle: style),
    FontFamily.sendFlowers => GoogleFonts.sendFlowers(textStyle: style),
    FontFamily.sevillana => GoogleFonts.sevillana(textStyle: style),
    FontFamily.seymourOne => GoogleFonts.seymourOne(textStyle: style),
    FontFamily.shadowsIntoLight => GoogleFonts.shadowsIntoLight(textStyle: style),
    FontFamily.shadowsIntoLightTwo => GoogleFonts.shadowsIntoLightTwo(textStyle: style),
    FontFamily.shalimar => GoogleFonts.shalimar(textStyle: style),
    FontFamily.shantellSans => GoogleFonts.shantellSans(textStyle: style),
    FontFamily.shanti => GoogleFonts.shanti(textStyle: style),
    FontFamily.share => GoogleFonts.share(textStyle: style),
    FontFamily.shareTech => GoogleFonts.shareTech(textStyle: style),
    FontFamily.shareTechMono => GoogleFonts.shareTechMono(textStyle: style),
    FontFamily.shipporiAntique => GoogleFonts.shipporiAntique(textStyle: style),
    FontFamily.shipporiAntiqueB1 => GoogleFonts.shipporiAntiqueB1(textStyle: style),
    FontFamily.shipporiMincho => GoogleFonts.shipporiMincho(textStyle: style),
    FontFamily.shipporiMinchoB1 => GoogleFonts.shipporiMinchoB1(textStyle: style),
    FontFamily.shizuru => GoogleFonts.shizuru(textStyle: style),
    FontFamily.shojumaru => GoogleFonts.shojumaru(textStyle: style),
    FontFamily.shortStack => GoogleFonts.shortStack(textStyle: style),
    FontFamily.shrikhand => GoogleFonts.shrikhand(textStyle: style),
    FontFamily.siemreap => GoogleFonts.siemreap(textStyle: style),
    FontFamily.sigmar => GoogleFonts.sigmar(textStyle: style),
    FontFamily.sigmarOne => GoogleFonts.sigmarOne(textStyle: style),
    FontFamily.signika => GoogleFonts.signika(textStyle: style),
    FontFamily.signikaNegative => GoogleFonts.signikaNegative(textStyle: style),
    FontFamily.silkscreen => GoogleFonts.silkscreen(textStyle: style),
    FontFamily.simonetta => GoogleFonts.simonetta(textStyle: style),
    FontFamily.singleDay => GoogleFonts.singleDay(textStyle: style),
    FontFamily.sintony => GoogleFonts.sintony(textStyle: style),
    FontFamily.sirinStencil => GoogleFonts.sirinStencil(textStyle: style),
    FontFamily.sixCaps => GoogleFonts.sixCaps(textStyle: style),
    FontFamily.sixtyfour => GoogleFonts.sixtyfour(textStyle: style),
    FontFamily.skranji => GoogleFonts.skranji(textStyle: style),
    FontFamily.slabo13px => GoogleFonts.slabo13px(textStyle: style),
    FontFamily.slabo27px => GoogleFonts.slabo27px(textStyle: style),
    FontFamily.slackey => GoogleFonts.slackey(textStyle: style),
    FontFamily.slacksideOne => GoogleFonts.slacksideOne(textStyle: style),
    FontFamily.smokum => GoogleFonts.smokum(textStyle: style),
    FontFamily.smooch => GoogleFonts.smooch(textStyle: style),
    FontFamily.smoochSans => GoogleFonts.smoochSans(textStyle: style),
    FontFamily.smythe => GoogleFonts.smythe(textStyle: style),
    FontFamily.sniglet => GoogleFonts.sniglet(textStyle: style),
    FontFamily.snippet => GoogleFonts.snippet(textStyle: style),
    FontFamily.snowburstOne => GoogleFonts.snowburstOne(textStyle: style),
    FontFamily.sofadiOne => GoogleFonts.sofadiOne(textStyle: style),
    FontFamily.sofia => GoogleFonts.sofia(textStyle: style),
    FontFamily.sofiaSans => GoogleFonts.sofiaSans(textStyle: style),
    FontFamily.sofiaSansCondensed => GoogleFonts.sofiaSansCondensed(textStyle: style),
    FontFamily.sofiaSansExtraCondensed => GoogleFonts.sofiaSansExtraCondensed(textStyle: style),
    FontFamily.sofiaSansSemiCondensed => GoogleFonts.sofiaSansSemiCondensed(textStyle: style),
    FontFamily.solitreo => GoogleFonts.solitreo(textStyle: style),
    FontFamily.solway => GoogleFonts.solway(textStyle: style),
    FontFamily.sometypeMono => GoogleFonts.sometypeMono(textStyle: style),
    FontFamily.songMyung => GoogleFonts.songMyung(textStyle: style),
    FontFamily.sono => GoogleFonts.sono(textStyle: style),
    FontFamily.sonsieOne => GoogleFonts.sonsieOne(textStyle: style),
    FontFamily.sora => GoogleFonts.sora(textStyle: style),
    FontFamily.sortsMillGoudy => GoogleFonts.sortsMillGoudy(textStyle: style),
    FontFamily.sourceCodePro => GoogleFonts.sourceCodePro(textStyle: style),
    FontFamily.sourceSans3 => GoogleFonts.sourceSans3(textStyle: style),
    FontFamily.sourceSerif4 => GoogleFonts.sourceSerif4(textStyle: style),
    FontFamily.spaceGrotesk => GoogleFonts.spaceGrotesk(textStyle: style),
    FontFamily.spaceMono => GoogleFonts.spaceMono(textStyle: style),
    FontFamily.specialElite => GoogleFonts.specialElite(textStyle: style),
    FontFamily.spectral => GoogleFonts.spectral(textStyle: style),
    FontFamily.spectralSc => GoogleFonts.spectralSc(textStyle: style),
    FontFamily.spicyRice => GoogleFonts.spicyRice(textStyle: style),
    FontFamily.spinnaker => GoogleFonts.spinnaker(textStyle: style),
    FontFamily.spirax => GoogleFonts.spirax(textStyle: style),
    FontFamily.splash => GoogleFonts.splash(textStyle: style),
    FontFamily.splineSans => GoogleFonts.splineSans(textStyle: style),
    FontFamily.splineSansMono => GoogleFonts.splineSansMono(textStyle: style),
    FontFamily.squadaOne => GoogleFonts.squadaOne(textStyle: style),
    FontFamily.squarePeg => GoogleFonts.squarePeg(textStyle: style),
    FontFamily.sreeKrushnadevaraya => GoogleFonts.sreeKrushnadevaraya(textStyle: style),
    FontFamily.sriracha => GoogleFonts.sriracha(textStyle: style),
    FontFamily.srisakdi => GoogleFonts.srisakdi(textStyle: style),
    FontFamily.staatliches => GoogleFonts.staatliches(textStyle: style),
    FontFamily.stalemate => GoogleFonts.stalemate(textStyle: style),
    FontFamily.stalinistOne => GoogleFonts.stalinistOne(textStyle: style),
    FontFamily.stardosStencil => GoogleFonts.stardosStencil(textStyle: style),
    FontFamily.stick => GoogleFonts.stick(textStyle: style),
    FontFamily.stickNoBills => GoogleFonts.stickNoBills(textStyle: style),
    FontFamily.stintUltraCondensed => GoogleFonts.stintUltraCondensed(textStyle: style),
    FontFamily.stintUltraExpanded => GoogleFonts.stintUltraExpanded(textStyle: style),
    FontFamily.stoke => GoogleFonts.stoke(textStyle: style),
    FontFamily.strait => GoogleFonts.strait(textStyle: style),
    FontFamily.styleScript => GoogleFonts.styleScript(textStyle: style),
    FontFamily.stylish => GoogleFonts.stylish(textStyle: style),
    FontFamily.sueEllenFrancisco => GoogleFonts.sueEllenFrancisco(textStyle: style),
    FontFamily.suezOne => GoogleFonts.suezOne(textStyle: style),
    FontFamily.sulphurPoint => GoogleFonts.sulphurPoint(textStyle: style),
    FontFamily.sumana => GoogleFonts.sumana(textStyle: style),
    FontFamily.sunflower => GoogleFonts.sunflower(textStyle: style),
    FontFamily.sunshiney => GoogleFonts.sunshiney(textStyle: style),
    FontFamily.supermercadoOne => GoogleFonts.supermercadoOne(textStyle: style),
    FontFamily.sura => GoogleFonts.sura(textStyle: style),
    FontFamily.suranna => GoogleFonts.suranna(textStyle: style),
    FontFamily.suravaram => GoogleFonts.suravaram(textStyle: style),
    FontFamily.suwannaphum => GoogleFonts.suwannaphum(textStyle: style),
    FontFamily.swankyAndMooMoo => GoogleFonts.swankyAndMooMoo(textStyle: style),
    FontFamily.syncopate => GoogleFonts.syncopate(textStyle: style),
    FontFamily.syne => GoogleFonts.syne(textStyle: style),
    FontFamily.syneMono => GoogleFonts.syneMono(textStyle: style),
    FontFamily.syneTactile => GoogleFonts.syneTactile(textStyle: style),
    FontFamily.tacOne => GoogleFonts.tacOne(textStyle: style),
    FontFamily.taiHeritagePro => GoogleFonts.taiHeritagePro(textStyle: style),
    FontFamily.tajawal => GoogleFonts.tajawal(textStyle: style),
    FontFamily.tangerine => GoogleFonts.tangerine(textStyle: style),
    FontFamily.tapestry => GoogleFonts.tapestry(textStyle: style),
    FontFamily.taprom => GoogleFonts.taprom(textStyle: style),
    FontFamily.tauri => GoogleFonts.tauri(textStyle: style),
    FontFamily.taviraj => GoogleFonts.taviraj(textStyle: style),
    FontFamily.teachers => GoogleFonts.teachers(textStyle: style),
    FontFamily.teko => GoogleFonts.teko(textStyle: style),
    FontFamily.tektur => GoogleFonts.tektur(textStyle: style),
    FontFamily.telex => GoogleFonts.telex(textStyle: style),
    FontFamily.tenaliRamakrishna => GoogleFonts.tenaliRamakrishna(textStyle: style),
    FontFamily.tenorSans => GoogleFonts.tenorSans(textStyle: style),
    FontFamily.textMeOne => GoogleFonts.textMeOne(textStyle: style),
    FontFamily.texturina => GoogleFonts.texturina(textStyle: style),
    FontFamily.thasadith => GoogleFonts.thasadith(textStyle: style),
    FontFamily.theGirlNextDoor => GoogleFonts.theGirlNextDoor(textStyle: style),
    FontFamily.theNautigal => GoogleFonts.theNautigal(textStyle: style),
    FontFamily.tienne => GoogleFonts.tienne(textStyle: style),
    FontFamily.tillana => GoogleFonts.tillana(textStyle: style),
    FontFamily.tiltNeon => GoogleFonts.tiltNeon(textStyle: style),
    FontFamily.tiltPrism => GoogleFonts.tiltPrism(textStyle: style),
    FontFamily.tiltWarp => GoogleFonts.tiltWarp(textStyle: style),
    FontFamily.timmana => GoogleFonts.timmana(textStyle: style),
    FontFamily.tinos => GoogleFonts.tinos(textStyle: style),
    FontFamily.tiny5 => GoogleFonts.tiny5(textStyle: style),
    FontFamily.tiroBangla => GoogleFonts.tiroBangla(textStyle: style),
    FontFamily.tiroDevanagariHindi => GoogleFonts.tiroDevanagariHindi(textStyle: style),
    FontFamily.tiroDevanagariMarathi => GoogleFonts.tiroDevanagariMarathi(textStyle: style),
    FontFamily.tiroDevanagariSanskrit => GoogleFonts.tiroDevanagariSanskrit(textStyle: style),
    FontFamily.tiroGurmukhi => GoogleFonts.tiroGurmukhi(textStyle: style),
    FontFamily.tiroKannada => GoogleFonts.tiroKannada(textStyle: style),
    FontFamily.tiroTamil => GoogleFonts.tiroTamil(textStyle: style),
    FontFamily.tiroTelugu => GoogleFonts.tiroTelugu(textStyle: style),
    FontFamily.titanOne => GoogleFonts.titanOne(textStyle: style),
    FontFamily.titilliumWeb => GoogleFonts.titilliumWeb(textStyle: style),
    FontFamily.tomorrow => GoogleFonts.tomorrow(textStyle: style),
    FontFamily.tourney => GoogleFonts.tourney(textStyle: style),
    FontFamily.tradeWinds => GoogleFonts.tradeWinds(textStyle: style),
    FontFamily.trainOne => GoogleFonts.trainOne(textStyle: style),
    FontFamily.trirong => GoogleFonts.trirong(textStyle: style),
    FontFamily.trispace => GoogleFonts.trispace(textStyle: style),
    FontFamily.trocchi => GoogleFonts.trocchi(textStyle: style),
    FontFamily.trochut => GoogleFonts.trochut(textStyle: style),
    FontFamily.truculenta => GoogleFonts.truculenta(textStyle: style),
    FontFamily.trykker => GoogleFonts.trykker(textStyle: style),
    FontFamily.tsukimiRounded => GoogleFonts.tsukimiRounded(textStyle: style),
    FontFamily.tulpenOne => GoogleFonts.tulpenOne(textStyle: style),
    FontFamily.turretRoad => GoogleFonts.turretRoad(textStyle: style),
    FontFamily.twinkleStar => GoogleFonts.twinkleStar(textStyle: style),
    FontFamily.ubuntu => GoogleFonts.ubuntu(textStyle: style),
    FontFamily.ubuntuCondensed => GoogleFonts.ubuntuCondensed(textStyle: style),
    FontFamily.ubuntuMono => GoogleFonts.ubuntuMono(textStyle: style),
    FontFamily.ubuntuSans => GoogleFonts.ubuntuSans(textStyle: style),
    FontFamily.ubuntuSansMono => GoogleFonts.ubuntuSansMono(textStyle: style),
    FontFamily.uchen => GoogleFonts.uchen(textStyle: style),
    FontFamily.ultra => GoogleFonts.ultra(textStyle: style),
    FontFamily.unbounded => GoogleFonts.unbounded(textStyle: style),
    FontFamily.uncialAntiqua => GoogleFonts.uncialAntiqua(textStyle: style),
    FontFamily.underdog => GoogleFonts.underdog(textStyle: style),
    FontFamily.unicaOne => GoogleFonts.unicaOne(textStyle: style),
    FontFamily.unifrakturCook => GoogleFonts.unifrakturCook(textStyle: style),
    FontFamily.unifrakturMaguntia => GoogleFonts.unifrakturMaguntia(textStyle: style),
    FontFamily.unkempt => GoogleFonts.unkempt(textStyle: style),
    FontFamily.unlock => GoogleFonts.unlock(textStyle: style),
    FontFamily.unna => GoogleFonts.unna(textStyle: style),
    FontFamily.updock => GoogleFonts.updock(textStyle: style),
    FontFamily.urbanist => GoogleFonts.urbanist(textStyle: style),
    FontFamily.vt323 => GoogleFonts.vt323(textStyle: style),
    FontFamily.vampiroOne => GoogleFonts.vampiroOne(textStyle: style),
    FontFamily.varela => GoogleFonts.varela(textStyle: style),
    FontFamily.varelaRound => GoogleFonts.varelaRound(textStyle: style),
    FontFamily.varta => GoogleFonts.varta(textStyle: style),
    FontFamily.vastShadow => GoogleFonts.vastShadow(textStyle: style),
    FontFamily.vazirmatn => GoogleFonts.vazirmatn(textStyle: style),
    FontFamily.vesperLibre => GoogleFonts.vesperLibre(textStyle: style),
    FontFamily.viaodaLibre => GoogleFonts.viaodaLibre(textStyle: style),
    FontFamily.vibes => GoogleFonts.vibes(textStyle: style),
    FontFamily.vibur => GoogleFonts.vibur(textStyle: style),
    FontFamily.victorMono => GoogleFonts.victorMono(textStyle: style),
    FontFamily.vidaloka => GoogleFonts.vidaloka(textStyle: style),
    FontFamily.viga => GoogleFonts.viga(textStyle: style),
    FontFamily.vinaSans => GoogleFonts.vinaSans(textStyle: style),
    FontFamily.voces => GoogleFonts.voces(textStyle: style),
    FontFamily.volkhov => GoogleFonts.volkhov(textStyle: style),
    FontFamily.vollkorn => GoogleFonts.vollkorn(textStyle: style),
    FontFamily.vollkornSc => GoogleFonts.vollkornSc(textStyle: style),
    FontFamily.voltaire => GoogleFonts.voltaire(textStyle: style),
    FontFamily.vujahdayScript => GoogleFonts.vujahdayScript(textStyle: style),
    FontFamily.waitingForTheSunrise => GoogleFonts.waitingForTheSunrise(textStyle: style),
    FontFamily.wallpoet => GoogleFonts.wallpoet(textStyle: style),
    FontFamily.walterTurncoat => GoogleFonts.walterTurncoat(textStyle: style),
    FontFamily.warnes => GoogleFonts.warnes(textStyle: style),
    FontFamily.waterBrush => GoogleFonts.waterBrush(textStyle: style),
    FontFamily.waterfall => GoogleFonts.waterfall(textStyle: style),
    FontFamily.wavefont => GoogleFonts.wavefont(textStyle: style),
    FontFamily.wellfleet => GoogleFonts.wellfleet(textStyle: style),
    FontFamily.wendyOne => GoogleFonts.wendyOne(textStyle: style),
    FontFamily.whisper => GoogleFonts.whisper(textStyle: style),
    FontFamily.windSong => GoogleFonts.windSong(textStyle: style),
    FontFamily.wireOne => GoogleFonts.wireOne(textStyle: style),
    FontFamily.wittgenstein => GoogleFonts.wittgenstein(textStyle: style),
    FontFamily.wixMadeforDisplay => GoogleFonts.wixMadeforDisplay(textStyle: style),
    FontFamily.wixMadeforText => GoogleFonts.wixMadeforText(textStyle: style),
    FontFamily.workSans => GoogleFonts.workSans(textStyle: style),
    FontFamily.workbench => GoogleFonts.workbench(textStyle: style),
    FontFamily.xanhMono => GoogleFonts.xanhMono(textStyle: style),
    FontFamily.yaldevi => GoogleFonts.yaldevi(textStyle: style),
    FontFamily.yanoneKaffeesatz => GoogleFonts.yanoneKaffeesatz(textStyle: style),
    FontFamily.yantramanav => GoogleFonts.yantramanav(textStyle: style),
    FontFamily.yarndings12 => GoogleFonts.yarndings12(textStyle: style),
    FontFamily.yarndings12Charted => GoogleFonts.yarndings12Charted(textStyle: style),
    FontFamily.yarndings20 => GoogleFonts.yarndings20(textStyle: style),
    FontFamily.yarndings20Charted => GoogleFonts.yarndings20Charted(textStyle: style),
    FontFamily.yatraOne => GoogleFonts.yatraOne(textStyle: style),
    FontFamily.yellowtail => GoogleFonts.yellowtail(textStyle: style),
    FontFamily.yeonSung => GoogleFonts.yeonSung(textStyle: style),
    FontFamily.yesevaOne => GoogleFonts.yesevaOne(textStyle: style),
    FontFamily.yesteryear => GoogleFonts.yesteryear(textStyle: style),
    FontFamily.yomogi => GoogleFonts.yomogi(textStyle: style),
    FontFamily.youngSerif => GoogleFonts.youngSerif(textStyle: style),
    FontFamily.yrsa => GoogleFonts.yrsa(textStyle: style),
    FontFamily.ysabeau => GoogleFonts.ysabeau(textStyle: style),
    FontFamily.ysabeauInfant => GoogleFonts.ysabeauInfant(textStyle: style),
    FontFamily.ysabeauOffice => GoogleFonts.ysabeauOffice(textStyle: style),
    FontFamily.ysabeauSc => GoogleFonts.ysabeauSc(textStyle: style),
    FontFamily.yujiBoku => GoogleFonts.yujiBoku(textStyle: style),
    FontFamily.yujiHentaiganaAkari => GoogleFonts.yujiHentaiganaAkari(textStyle: style),
    FontFamily.yujiHentaiganaAkebono => GoogleFonts.yujiHentaiganaAkebono(textStyle: style),
    FontFamily.yujiMai => GoogleFonts.yujiMai(textStyle: style),
    FontFamily.yujiSyuku => GoogleFonts.yujiSyuku(textStyle: style),
    FontFamily.yuseiMagic => GoogleFonts.yuseiMagic(textStyle: style),
    FontFamily.zcoolKuaiLe => GoogleFonts.zcoolKuaiLe(textStyle: style),
    FontFamily.zcoolQingKeHuangYou => GoogleFonts.zcoolQingKeHuangYou(textStyle: style),
    FontFamily.zcoolXiaoWei => GoogleFonts.zcoolXiaoWei(textStyle: style),
    FontFamily.zain => GoogleFonts.zain(textStyle: style),
    FontFamily.zenAntique => GoogleFonts.zenAntique(textStyle: style),
    FontFamily.zenAntiqueSoft => GoogleFonts.zenAntiqueSoft(textStyle: style),
    FontFamily.zenDots => GoogleFonts.zenDots(textStyle: style),
    FontFamily.zenKakuGothicAntique => GoogleFonts.zenKakuGothicAntique(textStyle: style),
    FontFamily.zenKakuGothicNew => GoogleFonts.zenKakuGothicNew(textStyle: style),
    FontFamily.zenKurenaido => GoogleFonts.zenKurenaido(textStyle: style),
    FontFamily.zenLoop => GoogleFonts.zenLoop(textStyle: style),
    FontFamily.zenMaruGothic => GoogleFonts.zenMaruGothic(textStyle: style),
    FontFamily.zenOldMincho => GoogleFonts.zenOldMincho(textStyle: style),
    FontFamily.zenTokyoZoo => GoogleFonts.zenTokyoZoo(textStyle: style),
    FontFamily.zeyada => GoogleFonts.zeyada(textStyle: style),
    FontFamily.zhiMangXing => GoogleFonts.zhiMangXing(textStyle: style),
    FontFamily.zillaSlab => GoogleFonts.zillaSlab(textStyle: style),
    FontFamily.zillaSlabHighlight => GoogleFonts.zillaSlabHighlight(textStyle: style),
  };
}
