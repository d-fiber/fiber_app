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

import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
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
/// A release build keeps only the families the app names: the others,
/// with the list of their files, add nothing to its size.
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
  system(null),

  /// ABeeZee.
  aBeeZee(_aBeeZee),

  /// ADLaMDisplay.
  aDLaMDisplay(_aDLaMDisplay),

  /// AROneSans.
  arOneSans(_arOneSans),

  /// Abel.
  abel(_abel),

  /// AbhayaLibre.
  abhayaLibre(_abhayaLibre),

  /// Aboreto.
  aboreto(_aboreto),

  /// AbrilFatface.
  abrilFatface(_abrilFatface),

  /// AbyssinicaSIL.
  abyssinicaSil(_abyssinicaSil),

  /// Aclonica.
  aclonica(_aclonica),

  /// Acme.
  acme(_acme),

  /// Actor.
  actor(_actor),

  /// Adamina.
  adamina(_adamina),

  /// AdventPro.
  adventPro(_adventPro),

  /// Afacad.
  afacad(_afacad),

  /// Agbalumo.
  agbalumo(_agbalumo),

  /// Agdasima.
  agdasima(_agdasima),

  /// AguafinaScript.
  aguafinaScript(_aguafinaScript),

  /// Akatab.
  akatab(_akatab),

  /// AkayaKanadaka.
  akayaKanadaka(_akayaKanadaka),

  /// AkayaTelivigala.
  akayaTelivigala(_akayaTelivigala),

  /// Akronim.
  akronim(_akronim),

  /// Akshar.
  akshar(_akshar),

  /// Aladin.
  aladin(_aladin),

  /// Alata.
  alata(_alata),

  /// Alatsi.
  alatsi(_alatsi),

  /// AlbertSans.
  albertSans(_albertSans),

  /// Aldrich.
  aldrich(_aldrich),

  /// Alef.
  alef(_alef),

  /// Alegreya.
  alegreya(_alegreya),

  /// AlegreyaSC.
  alegreyaSc(_alegreyaSc),

  /// AlegreyaSans.
  alegreyaSans(_alegreyaSans),

  /// AlegreyaSansSC.
  alegreyaSansSc(_alegreyaSansSc),

  /// Aleo.
  aleo(_aleo),

  /// AlexBrush.
  alexBrush(_alexBrush),

  /// Alexandria.
  alexandria(_alexandria),

  /// AlfaSlabOne.
  alfaSlabOne(_alfaSlabOne),

  /// Alice.
  alice(_alice),

  /// Alike.
  alike(_alike),

  /// AlikeAngular.
  alikeAngular(_alikeAngular),

  /// Alkalami.
  alkalami(_alkalami),

  /// Alkatra.
  alkatra(_alkatra),

  /// Allan.
  allan(_allan),

  /// Allerta.
  allerta(_allerta),

  /// AllertaStencil.
  allertaStencil(_allertaStencil),

  /// Allison.
  allison(_allison),

  /// Allura.
  allura(_allura),

  /// Almarai.
  almarai(_almarai),

  /// Almendra.
  almendra(_almendra),

  /// AlmendraDisplay.
  almendraDisplay(_almendraDisplay),

  /// AlmendraSC.
  almendraSc(_almendraSc),

  /// AlumniSans.
  alumniSans(_alumniSans),

  /// AlumniSansCollegiateOne.
  alumniSansCollegiateOne(_alumniSansCollegiateOne),

  /// AlumniSansInlineOne.
  alumniSansInlineOne(_alumniSansInlineOne),

  /// AlumniSansPinstripe.
  alumniSansPinstripe(_alumniSansPinstripe),

  /// Amarante.
  amarante(_amarante),

  /// Amaranth.
  amaranth(_amaranth),

  /// AmaticSC.
  amaticSc(_amaticSc),

  /// Amethysta.
  amethysta(_amethysta),

  /// Amiko.
  amiko(_amiko),

  /// Amiri.
  amiri(_amiri),

  /// AmiriQuran.
  amiriQuran(_amiriQuran),

  /// Amita.
  amita(_amita),

  /// Anaheim.
  anaheim(_anaheim),

  /// AndadaPro.
  andadaPro(_andadaPro),

  /// Andika.
  andika(_andika),

  /// AnekBangla.
  anekBangla(_anekBangla),

  /// AnekDevanagari.
  anekDevanagari(_anekDevanagari),

  /// AnekGujarati.
  anekGujarati(_anekGujarati),

  /// AnekGurmukhi.
  anekGurmukhi(_anekGurmukhi),

  /// AnekKannada.
  anekKannada(_anekKannada),

  /// AnekLatin.
  anekLatin(_anekLatin),

  /// AnekMalayalam.
  anekMalayalam(_anekMalayalam),

  /// AnekOdia.
  anekOdia(_anekOdia),

  /// AnekTamil.
  anekTamil(_anekTamil),

  /// AnekTelugu.
  anekTelugu(_anekTelugu),

  /// Angkor.
  angkor(_angkor),

  /// AnnapurnaSIL.
  annapurnaSil(_annapurnaSil),

  /// AnnieUseYourTelescope.
  annieUseYourTelescope(_annieUseYourTelescope),

  /// AnonymousPro.
  anonymousPro(_anonymousPro),

  /// Anta.
  anta(_anta),

  /// Antic.
  antic(_antic),

  /// AnticDidone.
  anticDidone(_anticDidone),

  /// AnticSlab.
  anticSlab(_anticSlab),

  /// Anton.
  anton(_anton),

  /// AntonSC.
  antonSc(_antonSc),

  /// Antonio.
  antonio(_antonio),

  /// Anuphan.
  anuphan(_anuphan),

  /// Anybody.
  anybody(_anybody),

  /// AoboshiOne.
  aoboshiOne(_aoboshiOne),

  /// Arapey.
  arapey(_arapey),

  /// Arbutus.
  arbutus(_arbutus),

  /// ArbutusSlab.
  arbutusSlab(_arbutusSlab),

  /// ArchitectsDaughter.
  architectsDaughter(_architectsDaughter),

  /// Archivo.
  archivo(_archivo),

  /// ArchivoBlack.
  archivoBlack(_archivoBlack),

  /// ArchivoNarrow.
  archivoNarrow(_archivoNarrow),

  /// AreYouSerious.
  areYouSerious(_areYouSerious),

  /// ArefRuqaa.
  arefRuqaa(_arefRuqaa),

  /// ArefRuqaaInk.
  arefRuqaaInk(_arefRuqaaInk),

  /// Arima.
  arima(_arima),

  /// Arimo.
  arimo(_arimo),

  /// Arizonia.
  arizonia(_arizonia),

  /// Armata.
  armata(_armata),

  /// Arsenal.
  arsenal(_arsenal),

  /// ArsenalSC.
  arsenalSc(_arsenalSc),

  /// Artifika.
  artifika(_artifika),

  /// Arvo.
  arvo(_arvo),

  /// Arya.
  arya(_arya),

  /// Asap.
  asap(_asap),

  /// Asar.
  asar(_asar),

  /// Asset.
  asset(_asset),

  /// Assistant.
  assistant(_assistant),

  /// Astloch.
  astloch(_astloch),

  /// Asul.
  asul(_asul),

  /// Athiti.
  athiti(_athiti),

  /// AtkinsonHyperlegible.
  atkinsonHyperlegible(_atkinsonHyperlegible),

  /// Atma.
  atma(_atma),

  /// AtomicAge.
  atomicAge(_atomicAge),

  /// Aubrey.
  aubrey(_aubrey),

  /// Audiowide.
  audiowide(_audiowide),

  /// AutourOne.
  autourOne(_autourOne),

  /// Average.
  average(_average),

  /// AverageSans.
  averageSans(_averageSans),

  /// AveriaGruesaLibre.
  averiaGruesaLibre(_averiaGruesaLibre),

  /// AveriaLibre.
  averiaLibre(_averiaLibre),

  /// AveriaSansLibre.
  averiaSansLibre(_averiaSansLibre),

  /// AveriaSerifLibre.
  averiaSerifLibre(_averiaSerifLibre),

  /// AzeretMono.
  azeretMono(_azeretMono),

  /// B612.
  b612(_b612),

  /// B612Mono.
  b612Mono(_b612Mono),

  /// BIZUDGothic.
  bizUDGothic(_bizUDGothic),

  /// BIZUDMincho.
  bizUDMincho(_bizUDMincho),

  /// BIZUDPGothic.
  bizUDPGothic(_bizUDPGothic),

  /// BIZUDPMincho.
  bizUDPMincho(_bizUDPMincho),

  /// Babylonica.
  babylonica(_babylonica),

  /// BacasimeAntique.
  bacasimeAntique(_bacasimeAntique),

  /// BadScript.
  badScript(_badScript),

  /// BagelFatOne.
  bagelFatOne(_bagelFatOne),

  /// Bahiana.
  bahiana(_bahiana),

  /// Bahianita.
  bahianita(_bahianita),

  /// BaiJamjuree.
  baiJamjuree(_baiJamjuree),

  /// BakbakOne.
  bakbakOne(_bakbakOne),

  /// Ballet.
  ballet(_ballet),

  /// Baloo2.
  baloo2(_baloo2),

  /// BalooBhai2.
  balooBhai2(_balooBhai2),

  /// BalooBhaijaan2.
  balooBhaijaan2(_balooBhaijaan2),

  /// BalooBhaina2.
  balooBhaina2(_balooBhaina2),

  /// BalooChettan2.
  balooChettan2(_balooChettan2),

  /// BalooDa2.
  balooDa2(_balooDa2),

  /// BalooPaaji2.
  balooPaaji2(_balooPaaji2),

  /// BalooTamma2.
  balooTamma2(_balooTamma2),

  /// BalooTammudu2.
  balooTammudu2(_balooTammudu2),

  /// BalooThambi2.
  balooThambi2(_balooThambi2),

  /// BalsamiqSans.
  balsamiqSans(_balsamiqSans),

  /// Balthazar.
  balthazar(_balthazar),

  /// Bangers.
  bangers(_bangers),

  /// Barlow.
  barlow(_barlow),

  /// BarlowCondensed.
  barlowCondensed(_barlowCondensed),

  /// BarlowSemiCondensed.
  barlowSemiCondensed(_barlowSemiCondensed),

  /// Barriecito.
  barriecito(_barriecito),

  /// Barrio.
  barrio(_barrio),

  /// Basic.
  basic(_basic),

  /// Baskervville.
  baskervville(_baskervville),

  /// BaskervvilleSC.
  baskervvilleSc(_baskervvilleSc),

  /// Battambang.
  battambang(_battambang),

  /// Baumans.
  baumans(_baumans),

  /// Bayon.
  bayon(_bayon),

  /// BeVietnamPro.
  beVietnamPro(_beVietnamPro),

  /// BeauRivage.
  beauRivage(_beauRivage),

  /// BebasNeue.
  bebasNeue(_bebasNeue),

  /// Beiruti.
  beiruti(_beiruti),

  /// Belanosima.
  belanosima(_belanosima),

  /// Belgrano.
  belgrano(_belgrano),

  /// Bellefair.
  bellefair(_bellefair),

  /// Belleza.
  belleza(_belleza),

  /// Bellota.
  bellota(_bellota),

  /// BellotaText.
  bellotaText(_bellotaText),

  /// BenchNine.
  benchNine(_benchNine),

  /// Benne.
  benne(_benne),

  /// Bentham.
  bentham(_bentham),

  /// BerkshireSwash.
  berkshireSwash(_berkshireSwash),

  /// Besley.
  besley(_besley),

  /// BethEllen.
  bethEllen(_bethEllen),

  /// Bevan.
  bevan(_bevan),

  /// BhuTukaExpandedOne.
  bhuTukaExpandedOne(_bhuTukaExpandedOne),

  /// BigelowRules.
  bigelowRules(_bigelowRules),

  /// BigshotOne.
  bigshotOne(_bigshotOne),

  /// Bilbo.
  bilbo(_bilbo),

  /// BilboSwashCaps.
  bilboSwashCaps(_bilboSwashCaps),

  /// BioRhyme.
  bioRhyme(_bioRhyme),

  /// Birthstone.
  birthstone(_birthstone),

  /// BirthstoneBounce.
  birthstoneBounce(_birthstoneBounce),

  /// Biryani.
  biryani(_biryani),

  /// Bitter.
  bitter(_bitter),

  /// BlackAndWhitePicture.
  blackAndWhitePicture(_blackAndWhitePicture),

  /// BlackHanSans.
  blackHanSans(_blackHanSans),

  /// BlackOpsOne.
  blackOpsOne(_blackOpsOne),

  /// Blaka.
  blaka(_blaka),

  /// BlakaHollow.
  blakaHollow(_blakaHollow),

  /// BlakaInk.
  blakaInk(_blakaInk),

  /// Blinker.
  blinker(_blinker),

  /// BodoniModa.
  bodoniModa(_bodoniModa),

  /// BodoniModaSC.
  bodoniModaSc(_bodoniModaSc),

  /// Bokor.
  bokor(_bokor),

  /// BonaNova.
  bonaNova(_bonaNova),

  /// BonaNovaSC.
  bonaNovaSc(_bonaNovaSc),

  /// Bonbon.
  bonbon(_bonbon),

  /// BonheurRoyale.
  bonheurRoyale(_bonheurRoyale),

  /// Boogaloo.
  boogaloo(_boogaloo),

  /// Borel.
  borel(_borel),

  /// BowlbyOne.
  bowlbyOne(_bowlbyOne),

  /// BowlbyOneSC.
  bowlbyOneSc(_bowlbyOneSc),

  /// BraahOne.
  braahOne(_braahOne),

  /// Brawler.
  brawler(_brawler),

  /// BreeSerif.
  breeSerif(_breeSerif),

  /// BricolageGrotesque.
  bricolageGrotesque(_bricolageGrotesque),

  /// BrunoAce.
  brunoAce(_brunoAce),

  /// BrunoAceSC.
  brunoAceSc(_brunoAceSc),

  /// Brygada1918.
  brygada1918(_brygada1918),

  /// BubblegumSans.
  bubblegumSans(_bubblegumSans),

  /// BubblerOne.
  bubblerOne(_bubblerOne),

  /// Buda.
  buda(_buda),

  /// Buenard.
  buenard(_buenard),

  /// Bungee.
  bungee(_bungee),

  /// BungeeHairline.
  bungeeHairline(_bungeeHairline),

  /// BungeeInline.
  bungeeInline(_bungeeInline),

  /// BungeeOutline.
  bungeeOutline(_bungeeOutline),

  /// BungeeShade.
  bungeeShade(_bungeeShade),

  /// BungeeSpice.
  bungeeSpice(_bungeeSpice),

  /// Butcherman.
  butcherman(_butcherman),

  /// ButterflyKids.
  butterflyKids(_butterflyKids),

  /// Cabin.
  cabin(_cabin),

  /// CabinSketch.
  cabinSketch(_cabinSketch),

  /// CactusClassicalSerif.
  cactusClassicalSerif(_cactusClassicalSerif),

  /// CaesarDressing.
  caesarDressing(_caesarDressing),

  /// Cagliostro.
  cagliostro(_cagliostro),

  /// Cairo.
  cairo(_cairo),

  /// CairoPlay.
  cairoPlay(_cairoPlay),

  /// Caladea.
  caladea(_caladea),

  /// Calistoga.
  calistoga(_calistoga),

  /// Calligraffitti.
  calligraffitti(_calligraffitti),

  /// Cambay.
  cambay(_cambay),

  /// Cambo.
  cambo(_cambo),

  /// Candal.
  candal(_candal),

  /// Cantarell.
  cantarell(_cantarell),

  /// CantataOne.
  cantataOne(_cantataOne),

  /// CantoraOne.
  cantoraOne(_cantoraOne),

  /// Caprasimo.
  caprasimo(_caprasimo),

  /// Capriola.
  capriola(_capriola),

  /// Caramel.
  caramel(_caramel),

  /// Carattere.
  carattere(_carattere),

  /// Cardo.
  cardo(_cardo),

  /// Carlito.
  carlito(_carlito),

  /// Carme.
  carme(_carme),

  /// CarroisGothic.
  carroisGothic(_carroisGothic),

  /// CarroisGothicSC.
  carroisGothicSc(_carroisGothicSc),

  /// CarterOne.
  carterOne(_carterOne),

  /// Castoro.
  castoro(_castoro),

  /// CastoroTitling.
  castoroTitling(_castoroTitling),

  /// Catamaran.
  catamaran(_catamaran),

  /// Caudex.
  caudex(_caudex),

  /// Caveat.
  caveat(_caveat),

  /// CaveatBrush.
  caveatBrush(_caveatBrush),

  /// CedarvilleCursive.
  cedarvilleCursive(_cedarvilleCursive),

  /// CevicheOne.
  cevicheOne(_cevicheOne),

  /// ChakraPetch.
  chakraPetch(_chakraPetch),

  /// Changa.
  changa(_changa),

  /// ChangaOne.
  changaOne(_changaOne),

  /// Chango.
  chango(_chango),

  /// CharisSIL.
  charisSil(_charisSil),

  /// Charm.
  charm(_charm),

  /// Charmonman.
  charmonman(_charmonman),

  /// Chathura.
  chathura(_chathura),

  /// ChauPhilomeneOne.
  chauPhilomeneOne(_chauPhilomeneOne),

  /// ChelaOne.
  chelaOne(_chelaOne),

  /// ChelseaMarket.
  chelseaMarket(_chelseaMarket),

  /// Chenla.
  chenla(_chenla),

  /// Cherish.
  cherish(_cherish),

  /// CherryBombOne.
  cherryBombOne(_cherryBombOne),

  /// CherryCreamSoda.
  cherryCreamSoda(_cherryCreamSoda),

  /// CherrySwash.
  cherrySwash(_cherrySwash),

  /// Chewy.
  chewy(_chewy),

  /// Chicle.
  chicle(_chicle),

  /// Chilanka.
  chilanka(_chilanka),

  /// Chivo.
  chivo(_chivo),

  /// ChivoMono.
  chivoMono(_chivoMono),

  /// ChocolateClassicalSans.
  chocolateClassicalSans(_chocolateClassicalSans),

  /// Chokokutai.
  chokokutai(_chokokutai),

  /// Chonburi.
  chonburi(_chonburi),

  /// Cinzel.
  cinzel(_cinzel),

  /// CinzelDecorative.
  cinzelDecorative(_cinzelDecorative),

  /// ClickerScript.
  clickerScript(_clickerScript),

  /// ClimateCrisis.
  climateCrisis(_climateCrisis),

  /// Coda.
  coda(_coda),

  /// Codystar.
  codystar(_codystar),

  /// Coiny.
  coiny(_coiny),

  /// Combo.
  combo(_combo),

  /// Comfortaa.
  comfortaa(_comfortaa),

  /// Comforter.
  comforter(_comforter),

  /// ComforterBrush.
  comforterBrush(_comforterBrush),

  /// ComicNeue.
  comicNeue(_comicNeue),

  /// ComingSoon.
  comingSoon(_comingSoon),

  /// Comme.
  comme(_comme),

  /// Commissioner.
  commissioner(_commissioner),

  /// ConcertOne.
  concertOne(_concertOne),

  /// Condiment.
  condiment(_condiment),

  /// Content.
  content(_content),

  /// ContrailOne.
  contrailOne(_contrailOne),

  /// Convergence.
  convergence(_convergence),

  /// Cookie.
  cookie(_cookie),

  /// Copse.
  copse(_copse),

  /// Corben.
  corben(_corben),

  /// Corinthia.
  corinthia(_corinthia),

  /// Cormorant.
  cormorant(_cormorant),

  /// CormorantGaramond.
  cormorantGaramond(_cormorantGaramond),

  /// CormorantInfant.
  cormorantInfant(_cormorantInfant),

  /// CormorantSC.
  cormorantSc(_cormorantSc),

  /// CormorantUnicase.
  cormorantUnicase(_cormorantUnicase),

  /// CormorantUpright.
  cormorantUpright(_cormorantUpright),

  /// Courgette.
  courgette(_courgette),

  /// CourierPrime.
  courierPrime(_courierPrime),

  /// Cousine.
  cousine(_cousine),

  /// Coustard.
  coustard(_coustard),

  /// CoveredByYourGrace.
  coveredByYourGrace(_coveredByYourGrace),

  /// CraftyGirls.
  craftyGirls(_craftyGirls),

  /// Creepster.
  creepster(_creepster),

  /// CreteRound.
  creteRound(_creteRound),

  /// CrimsonPro.
  crimsonPro(_crimsonPro),

  /// CrimsonText.
  crimsonText(_crimsonText),

  /// CroissantOne.
  croissantOne(_croissantOne),

  /// Crushed.
  crushed(_crushed),

  /// Cuprum.
  cuprum(_cuprum),

  /// CuteFont.
  cuteFont(_cuteFont),

  /// Cutive.
  cutive(_cutive),

  /// CutiveMono.
  cutiveMono(_cutiveMono),

  /// DMMono.
  dmMono(_dmMono),

  /// DMSans.
  dmSans(_dmSans),

  /// DMSerifDisplay.
  dmSerifDisplay(_dmSerifDisplay),

  /// DMSerifText.
  dmSerifText(_dmSerifText),

  /// DaiBannaSIL.
  daiBannaSil(_daiBannaSil),

  /// Damion.
  damion(_damion),

  /// DancingScript.
  dancingScript(_dancingScript),

  /// Danfo.
  danfo(_danfo),

  /// Dangrek.
  dangrek(_dangrek),

  /// DarkerGrotesque.
  darkerGrotesque(_darkerGrotesque),

  /// DarumadropOne.
  darumadropOne(_darumadropOne),

  /// DavidLibre.
  davidLibre(_davidLibre),

  /// DawningofaNewDay.
  dawningOfANewDay(_dawningOfANewDay),

  /// DaysOne.
  daysOne(_daysOne),

  /// Dekko.
  dekko(_dekko),

  /// DelaGothicOne.
  delaGothicOne(_delaGothicOne),

  /// DeliciousHandrawn.
  deliciousHandrawn(_deliciousHandrawn),

  /// Delius.
  delius(_delius),

  /// DeliusSwashCaps.
  deliusSwashCaps(_deliusSwashCaps),

  /// DeliusUnicase.
  deliusUnicase(_deliusUnicase),

  /// DellaRespira.
  dellaRespira(_dellaRespira),

  /// DenkOne.
  denkOne(_denkOne),

  /// Devonshire.
  devonshire(_devonshire),

  /// Dhurjati.
  dhurjati(_dhurjati),

  /// DidactGothic.
  didactGothic(_didactGothic),

  /// Diphylleia.
  diphylleia(_diphylleia),

  /// Diplomata.
  diplomata(_diplomata),

  /// DiplomataSC.
  diplomataSc(_diplomataSc),

  /// DoHyeon.
  doHyeon(_doHyeon),

  /// Dokdo.
  dokdo(_dokdo),

  /// Domine.
  domine(_domine),

  /// DonegalOne.
  donegalOne(_donegalOne),

  /// Dongle.
  dongle(_dongle),

  /// DoppioOne.
  doppioOne(_doppioOne),

  /// Dorsa.
  dorsa(_dorsa),

  /// Dosis.
  dosis(_dosis),

  /// DotGothic16.
  dotGothic16(_dotGothic16),

  /// DrSugiyama.
  drSugiyama(_drSugiyama),

  /// DuruSans.
  duruSans(_duruSans),

  /// DynaPuff.
  dynaPuff(_dynaPuff),

  /// Dynalight.
  dynalight(_dynalight),

  /// EBGaramond.
  ebGaramond(_ebGaramond),

  /// EagleLake.
  eagleLake(_eagleLake),

  /// EastSeaDokdo.
  eastSeaDokdo(_eastSeaDokdo),

  /// Eater.
  eater(_eater),

  /// Economica.
  economica(_economica),

  /// Eczar.
  eczar(_eczar),

  /// EduAUVICWANTHand.
  eduAuVicWaNtHand(_eduAuVicWaNtHand),

  /// EduNSWACTFoundation.
  eduNswActFoundation(_eduNswActFoundation),

  /// EduQLDBeginner.
  eduQldBeginner(_eduQldBeginner),

  /// EduSABeginner.
  eduSaBeginner(_eduSaBeginner),

  /// EduTASBeginner.
  eduTasBeginner(_eduTasBeginner),

  /// EduVICWANTBeginner.
  eduVicWaNtBeginner(_eduVicWaNtBeginner),

  /// ElMessiri.
  elMessiri(_elMessiri),

  /// Electrolize.
  electrolize(_electrolize),

  /// Elsie.
  elsie(_elsie),

  /// ElsieSwashCaps.
  elsieSwashCaps(_elsieSwashCaps),

  /// EmblemaOne.
  emblemaOne(_emblemaOne),

  /// EmilysCandy.
  emilysCandy(_emilysCandy),

  /// EncodeSans.
  encodeSans(_encodeSans),

  /// EncodeSansSC.
  encodeSansSc(_encodeSansSc),

  /// Engagement.
  engagement(_engagement),

  /// Englebert.
  englebert(_englebert),

  /// Enriqueta.
  enriqueta(_enriqueta),

  /// Ephesis.
  ephesis(_ephesis),

  /// Epilogue.
  epilogue(_epilogue),

  /// EricaOne.
  ericaOne(_ericaOne),

  /// Esteban.
  esteban(_esteban),

  /// Estonia.
  estonia(_estonia),

  /// EuphoriaScript.
  euphoriaScript(_euphoriaScript),

  /// Ewert.
  ewert(_ewert),

  /// Exo.
  exo(_exo),

  /// Exo2.
  exo2(_exo2),

  /// ExpletusSans.
  expletusSans(_expletusSans),

  /// Explora.
  explora(_explora),

  /// Fahkwang.
  fahkwang(_fahkwang),

  /// FamiljenGrotesk.
  familjenGrotesk(_familjenGrotesk),

  /// FanwoodText.
  fanwoodText(_fanwoodText),

  /// Farro.
  farro(_farro),

  /// Farsan.
  farsan(_farsan),

  /// Fascinate.
  fascinate(_fascinate),

  /// FascinateInline.
  fascinateInline(_fascinateInline),

  /// FasterOne.
  fasterOne(_fasterOne),

  /// Fasthand.
  fasthand(_fasthand),

  /// FaunaOne.
  faunaOne(_faunaOne),

  /// Faustina.
  faustina(_faustina),

  /// Federant.
  federant(_federant),

  /// Federo.
  federo(_federo),

  /// Felipa.
  felipa(_felipa),

  /// Fenix.
  fenix(_fenix),

  /// Festive.
  festive(_festive),

  /// Figtree.
  figtree(_figtree),

  /// FingerPaint.
  fingerPaint(_fingerPaint),

  /// FiraCode.
  firaCode(_firaCode),

  /// FiraMono.
  firaMono(_firaMono),

  /// FiraSans.
  firaSans(_firaSans),

  /// FiraSansCondensed.
  firaSansCondensed(_firaSansCondensed),

  /// FiraSansExtraCondensed.
  firaSansExtraCondensed(_firaSansExtraCondensed),

  /// FjallaOne.
  fjallaOne(_fjallaOne),

  /// FjordOne.
  fjordOne(_fjordOne),

  /// Flamenco.
  flamenco(_flamenco),

  /// Flavors.
  flavors(_flavors),

  /// FleurDeLeah.
  fleurDeLeah(_fleurDeLeah),

  /// FlowBlock.
  flowBlock(_flowBlock),

  /// FlowCircular.
  flowCircular(_flowCircular),

  /// FlowRounded.
  flowRounded(_flowRounded),

  /// Foldit.
  foldit(_foldit),

  /// Fondamento.
  fondamento(_fondamento),

  /// FontdinerSwanky.
  fontdinerSwanky(_fontdinerSwanky),

  /// Forum.
  forum(_forum),

  /// FragmentMono.
  fragmentMono(_fragmentMono),

  /// FrancoisOne.
  francoisOne(_francoisOne),

  /// FrankRuhlLibre.
  frankRuhlLibre(_frankRuhlLibre),

  /// Fraunces.
  fraunces(_fraunces),

  /// FreckleFace.
  freckleFace(_freckleFace),

  /// FrederickatheGreat.
  frederickaTheGreat(_frederickaTheGreat),

  /// Fredoka.
  fredoka(_fredoka),

  /// Freehand.
  freehand(_freehand),

  /// Freeman.
  freeman(_freeman),

  /// Fresca.
  fresca(_fresca),

  /// Frijole.
  frijole(_frijole),

  /// Fruktur.
  fruktur(_fruktur),

  /// FugazOne.
  fugazOne(_fugazOne),

  /// Fuggles.
  fuggles(_fuggles),

  /// Fustat.
  fustat(_fustat),

  /// FuzzyBubbles.
  fuzzyBubbles(_fuzzyBubbles),

  /// GFSDidot.
  gfsDidot(_gfsDidot),

  /// GFSNeohellenic.
  gfsNeohellenic(_gfsNeohellenic),

  /// GaMaamli.
  gaMaamli(_gaMaamli),

  /// Gabarito.
  gabarito(_gabarito),

  /// Gabriela.
  gabriela(_gabriela),

  /// Gaegu.
  gaegu(_gaegu),

  /// Gafata.
  gafata(_gafata),

  /// GajrajOne.
  gajrajOne(_gajrajOne),

  /// Galada.
  galada(_galada),

  /// Galdeano.
  galdeano(_galdeano),

  /// Galindo.
  galindo(_galindo),

  /// GamjaFlower.
  gamjaFlower(_gamjaFlower),

  /// Gantari.
  gantari(_gantari),

  /// GasoekOne.
  gasoekOne(_gasoekOne),

  /// Gayathri.
  gayathri(_gayathri),

  /// Gelasio.
  gelasio(_gelasio),

  /// GemunuLibre.
  gemunuLibre(_gemunuLibre),

  /// Genos.
  genos(_genos),

  /// GentiumBookPlus.
  gentiumBookPlus(_gentiumBookPlus),

  /// GentiumPlus.
  gentiumPlus(_gentiumPlus),

  /// Geo.
  geo(_geo),

  /// Geologica.
  geologica(_geologica),

  /// Georama.
  georama(_georama),

  /// Geostar.
  geostar(_geostar),

  /// GeostarFill.
  geostarFill(_geostarFill),

  /// GermaniaOne.
  germaniaOne(_germaniaOne),

  /// GideonRoman.
  gideonRoman(_gideonRoman),

  /// Gidugu.
  gidugu(_gidugu),

  /// GildaDisplay.
  gildaDisplay(_gildaDisplay),

  /// Girassol.
  girassol(_girassol),

  /// GiveYouGlory.
  giveYouGlory(_giveYouGlory),

  /// GlassAntiqua.
  glassAntiqua(_glassAntiqua),

  /// Glegoo.
  glegoo(_glegoo),

  /// Gloock.
  gloock(_gloock),

  /// GloriaHallelujah.
  gloriaHallelujah(_gloriaHallelujah),

  /// Glory.
  glory(_glory),

  /// Gluten.
  gluten(_gluten),

  /// GoblinOne.
  goblinOne(_goblinOne),

  /// GochiHand.
  gochiHand(_gochiHand),

  /// Goldman.
  goldman(_goldman),

  /// GolosText.
  golosText(_golosText),

  /// Gorditas.
  gorditas(_gorditas),

  /// GothicA1.
  gothicA1(_gothicA1),

  /// Gotu.
  gotu(_gotu),

  /// GoudyBookletter1911.
  goudyBookletter1911(_goudyBookletter1911),

  /// GowunBatang.
  gowunBatang(_gowunBatang),

  /// GowunDodum.
  gowunDodum(_gowunDodum),

  /// Graduate.
  graduate(_graduate),

  /// GrandHotel.
  grandHotel(_grandHotel),

  /// GrandifloraOne.
  grandifloraOne(_grandifloraOne),

  /// Grandstander.
  grandstander(_grandstander),

  /// GrapeNuts.
  grapeNuts(_grapeNuts),

  /// GravitasOne.
  gravitasOne(_gravitasOne),

  /// GreatVibes.
  greatVibes(_greatVibes),

  /// GrechenFuemen.
  grechenFuemen(_grechenFuemen),

  /// Grenze.
  grenze(_grenze),

  /// GrenzeGotisch.
  grenzeGotisch(_grenzeGotisch),

  /// GreyQo.
  greyQo(_greyQo),

  /// Griffy.
  griffy(_griffy),

  /// Gruppo.
  gruppo(_gruppo),

  /// Gudea.
  gudea(_gudea),

  /// Gugi.
  gugi(_gugi),

  /// Gulzar.
  gulzar(_gulzar),

  /// Gupter.
  gupter(_gupter),

  /// Gurajada.
  gurajada(_gurajada),

  /// Gwendolyn.
  gwendolyn(_gwendolyn),

  /// Habibi.
  habibi(_habibi),

  /// HachiMaruPop.
  hachiMaruPop(_hachiMaruPop),

  /// Hahmlet.
  hahmlet(_hahmlet),

  /// Halant.
  halant(_halant),

  /// HammersmithOne.
  hammersmithOne(_hammersmithOne),

  /// Hanalei.
  hanalei(_hanalei),

  /// HanaleiFill.
  hanaleiFill(_hanaleiFill),

  /// Handjet.
  handjet(_handjet),

  /// Handlee.
  handlee(_handlee),

  /// HankenGrotesk.
  hankenGrotesk(_hankenGrotesk),

  /// Hanuman.
  hanuman(_hanuman),

  /// HappyMonkey.
  happyMonkey(_happyMonkey),

  /// Harmattan.
  harmattan(_harmattan),

  /// HeadlandOne.
  headlandOne(_headlandOne),

  /// HedvigLettersSans.
  hedvigLettersSans(_hedvigLettersSans),

  /// HedvigLettersSerif.
  hedvigLettersSerif(_hedvigLettersSerif),

  /// Heebo.
  heebo(_heebo),

  /// HennyPenny.
  hennyPenny(_hennyPenny),

  /// HeptaSlab.
  heptaSlab(_heptaSlab),

  /// HerrVonMuellerhoff.
  herrVonMuellerhoff(_herrVonMuellerhoff),

  /// HiMelody.
  hiMelody(_hiMelody),

  /// HinaMincho.
  hinaMincho(_hinaMincho),

  /// Hind.
  hind(_hind),

  /// HindGuntur.
  hindGuntur(_hindGuntur),

  /// HindMadurai.
  hindMadurai(_hindMadurai),

  /// HindSiliguri.
  hindSiliguri(_hindSiliguri),

  /// HindVadodara.
  hindVadodara(_hindVadodara),

  /// HoltwoodOneSC.
  holtwoodOneSc(_holtwoodOneSc),

  /// HomemadeApple.
  homemadeApple(_homemadeApple),

  /// Homenaje.
  homenaje(_homenaje),

  /// Honk.
  honk(_honk),

  /// Hubballi.
  hubballi(_hubballi),

  /// Hurricane.
  hurricane(_hurricane),

  /// IBMPlexMono.
  ibmPlexMono(_ibmPlexMono),

  /// IBMPlexSans.
  ibmPlexSans(_ibmPlexSans),

  /// IBMPlexSansArabic.
  ibmPlexSansArabic(_ibmPlexSansArabic),

  /// IBMPlexSansDevanagari.
  ibmPlexSansDevanagari(_ibmPlexSansDevanagari),

  /// IBMPlexSansHebrew.
  ibmPlexSansHebrew(_ibmPlexSansHebrew),

  /// IBMPlexSansJP.
  ibmPlexSansJp(_ibmPlexSansJp),

  /// IBMPlexSansKR.
  ibmPlexSansKr(_ibmPlexSansKr),

  /// IBMPlexSansThai.
  ibmPlexSansThai(_ibmPlexSansThai),

  /// IBMPlexSansThaiLooped.
  ibmPlexSansThaiLooped(_ibmPlexSansThaiLooped),

  /// IBMPlexSerif.
  ibmPlexSerif(_ibmPlexSerif),

  /// IMFellDWPica.
  imFellDwPica(_imFellDwPica),

  /// IMFellDWPicaSC.
  imFellDwPicaSc(_imFellDwPicaSc),

  /// IMFellDoublePica.
  imFellDoublePica(_imFellDoublePica),

  /// IMFellDoublePicaSC.
  imFellDoublePicaSc(_imFellDoublePicaSc),

  /// IMFellEnglish.
  imFellEnglish(_imFellEnglish),

  /// IMFellEnglishSC.
  imFellEnglishSc(_imFellEnglishSc),

  /// IMFellFrenchCanon.
  imFellFrenchCanon(_imFellFrenchCanon),

  /// IMFellFrenchCanonSC.
  imFellFrenchCanonSc(_imFellFrenchCanonSc),

  /// IMFellGreatPrimer.
  imFellGreatPrimer(_imFellGreatPrimer),

  /// IMFellGreatPrimerSC.
  imFellGreatPrimerSc(_imFellGreatPrimerSc),

  /// IbarraRealNova.
  ibarraRealNova(_ibarraRealNova),

  /// Iceberg.
  iceberg(_iceberg),

  /// Iceland.
  iceland(_iceland),

  /// Imbue.
  imbue(_imbue),

  /// ImperialScript.
  imperialScript(_imperialScript),

  /// Imprima.
  imprima(_imprima),

  /// InclusiveSans.
  inclusiveSans(_inclusiveSans),

  /// Inconsolata.
  inconsolata(_inconsolata),

  /// Inder.
  inder(_inder),

  /// IndieFlower.
  indieFlower(_indieFlower),

  /// IngridDarling.
  ingridDarling(_ingridDarling),

  /// Inika.
  inika(_inika),

  /// InknutAntiqua.
  inknutAntiqua(_inknutAntiqua),

  /// InriaSans.
  inriaSans(_inriaSans),

  /// InriaSerif.
  inriaSerif(_inriaSerif),

  /// Inspiration.
  inspiration(_inspiration),

  /// InstrumentSans.
  instrumentSans(_instrumentSans),

  /// InstrumentSerif.
  instrumentSerif(_instrumentSerif),

  /// Inter.
  inter(_inter),

  /// InterTight.
  interTight(_interTight),

  /// IrishGrover.
  irishGrover(_irishGrover),

  /// IslandMoments.
  islandMoments(_islandMoments),

  /// IstokWeb.
  istokWeb(_istokWeb),

  /// Italiana.
  italiana(_italiana),

  /// Italianno.
  italianno(_italianno),

  /// Itim.
  itim(_itim),

  /// Jacquard12.
  jacquard12(_jacquard12),

  /// Jacquard12Charted.
  jacquard12Charted(_jacquard12Charted),

  /// Jacquard24.
  jacquard24(_jacquard24),

  /// Jacquard24Charted.
  jacquard24Charted(_jacquard24Charted),

  /// JacquardaBastarda9.
  jacquardaBastarda9(_jacquardaBastarda9),

  /// JacquardaBastarda9Charted.
  jacquardaBastarda9Charted(_jacquardaBastarda9Charted),

  /// JacquesFrancois.
  jacquesFrancois(_jacquesFrancois),

  /// JacquesFrancoisShadow.
  jacquesFrancoisShadow(_jacquesFrancoisShadow),

  /// Jaini.
  jaini(_jaini),

  /// JainiPurva.
  jainiPurva(_jainiPurva),

  /// Jaldi.
  jaldi(_jaldi),

  /// Jaro.
  jaro(_jaro),

  /// Jersey10.
  jersey10(_jersey10),

  /// Jersey10Charted.
  jersey10Charted(_jersey10Charted),

  /// Jersey15.
  jersey15(_jersey15),

  /// Jersey15Charted.
  jersey15Charted(_jersey15Charted),

  /// Jersey20.
  jersey20(_jersey20),

  /// Jersey20Charted.
  jersey20Charted(_jersey20Charted),

  /// Jersey25.
  jersey25(_jersey25),

  /// Jersey25Charted.
  jersey25Charted(_jersey25Charted),

  /// JetBrainsMono.
  jetBrainsMono(_jetBrainsMono),

  /// JimNightshade.
  jimNightshade(_jimNightshade),

  /// Joan.
  joan(_joan),

  /// JockeyOne.
  jockeyOne(_jockeyOne),

  /// JollyLodger.
  jollyLodger(_jollyLodger),

  /// Jomhuria.
  jomhuria(_jomhuria),

  /// Jomolhari.
  jomolhari(_jomolhari),

  /// JosefinSans.
  josefinSans(_josefinSans),

  /// JosefinSlab.
  josefinSlab(_josefinSlab),

  /// Jost.
  jost(_jost),

  /// JotiOne.
  jotiOne(_jotiOne),

  /// Jua.
  jua(_jua),

  /// Judson.
  judson(_judson),

  /// Julee.
  julee(_julee),

  /// JuliusSansOne.
  juliusSansOne(_juliusSansOne),

  /// Junge.
  junge(_junge),

  /// Jura.
  jura(_jura),

  /// JustAnotherHand.
  justAnotherHand(_justAnotherHand),

  /// JustMeAgainDownHere.
  justMeAgainDownHere(_justMeAgainDownHere),

  /// K2D.
  k2d(_k2d),

  /// Kablammo.
  kablammo(_kablammo),

  /// Kadwa.
  kadwa(_kadwa),

  /// KaiseiDecol.
  kaiseiDecol(_kaiseiDecol),

  /// KaiseiHarunoUmi.
  kaiseiHarunoUmi(_kaiseiHarunoUmi),

  /// KaiseiOpti.
  kaiseiOpti(_kaiseiOpti),

  /// KaiseiTokumin.
  kaiseiTokumin(_kaiseiTokumin),

  /// Kalam.
  kalam(_kalam),

  /// Kalnia.
  kalnia(_kalnia),

  /// KalniaGlaze.
  kalniaGlaze(_kalniaGlaze),

  /// Kameron.
  kameron(_kameron),

  /// Kanit.
  kanit(_kanit),

  /// KantumruyPro.
  kantumruyPro(_kantumruyPro),

  /// Karantina.
  karantina(_karantina),

  /// Karla.
  karla(_karla),

  /// Karma.
  karma(_karma),

  /// Katibeh.
  katibeh(_katibeh),

  /// KaushanScript.
  kaushanScript(_kaushanScript),

  /// Kavivanar.
  kavivanar(_kavivanar),

  /// Kavoon.
  kavoon(_kavoon),

  /// KayPhoDu.
  kayPhoDu(_kayPhoDu),

  /// KdamThmorPro.
  kdamThmorPro(_kdamThmorPro),

  /// KeaniaOne.
  keaniaOne(_keaniaOne),

  /// KellySlab.
  kellySlab(_kellySlab),

  /// Kenia.
  kenia(_kenia),

  /// Khand.
  khand(_khand),

  /// Khmer.
  khmer(_khmer),

  /// Khula.
  khula(_khula),

  /// Kings.
  kings(_kings),

  /// KirangHaerang.
  kirangHaerang(_kirangHaerang),

  /// KiteOne.
  kiteOne(_kiteOne),

  /// KiwiMaru.
  kiwiMaru(_kiwiMaru),

  /// KleeOne.
  kleeOne(_kleeOne),

  /// Knewave.
  knewave(_knewave),

  /// KoHo.
  koHo(_koHo),

  /// Kodchasan.
  kodchasan(_kodchasan),

  /// KodeMono.
  kodeMono(_kodeMono),

  /// KohSantepheap.
  kohSantepheap(_kohSantepheap),

  /// KolkerBrush.
  kolkerBrush(_kolkerBrush),

  /// KonkhmerSleokchher.
  konkhmerSleokchher(_konkhmerSleokchher),

  /// Kosugi.
  kosugi(_kosugi),

  /// KosugiMaru.
  kosugiMaru(_kosugiMaru),

  /// KottaOne.
  kottaOne(_kottaOne),

  /// Koulen.
  koulen(_koulen),

  /// Kranky.
  kranky(_kranky),

  /// Kreon.
  kreon(_kreon),

  /// Kristi.
  kristi(_kristi),

  /// KronaOne.
  kronaOne(_kronaOne),

  /// Krub.
  krub(_krub),

  /// Kufam.
  kufam(_kufam),

  /// KulimPark.
  kulimPark(_kulimPark),

  /// KumarOne.
  kumarOne(_kumarOne),

  /// KumarOneOutline.
  kumarOneOutline(_kumarOneOutline),

  /// KumbhSans.
  kumbhSans(_kumbhSans),

  /// Kurale.
  kurale(_kurale),

  /// LXGWWenKaiMonoTC.
  lxgwWenKaiMonoTc(_lxgwWenKaiMonoTc),

  /// LXGWWenKaiTC.
  lxgwWenKaiTc(_lxgwWenKaiTc),

  /// LaBelleAurore.
  laBelleAurore(_laBelleAurore),

  /// Labrada.
  labrada(_labrada),

  /// Lacquer.
  lacquer(_lacquer),

  /// Laila.
  laila(_laila),

  /// LakkiReddy.
  lakkiReddy(_lakkiReddy),

  /// Lalezar.
  lalezar(_lalezar),

  /// Lancelot.
  lancelot(_lancelot),

  /// Langar.
  langar(_langar),

  /// Lateef.
  lateef(_lateef),

  /// Lato.
  lato(_lato),

  /// LavishlyYours.
  lavishlyYours(_lavishlyYours),

  /// LeagueGothic.
  leagueGothic(_leagueGothic),

  /// LeagueScript.
  leagueScript(_leagueScript),

  /// LeagueSpartan.
  leagueSpartan(_leagueSpartan),

  /// LeckerliOne.
  leckerliOne(_leckerliOne),

  /// Ledger.
  ledger(_ledger),

  /// Lekton.
  lekton(_lekton),

  /// Lemon.
  lemon(_lemon),

  /// Lemonada.
  lemonada(_lemonada),

  /// Lexend.
  lexend(_lexend),

  /// LexendDeca.
  lexendDeca(_lexendDeca),

  /// LexendExa.
  lexendExa(_lexendExa),

  /// LexendGiga.
  lexendGiga(_lexendGiga),

  /// LexendMega.
  lexendMega(_lexendMega),

  /// LexendPeta.
  lexendPeta(_lexendPeta),

  /// LexendTera.
  lexendTera(_lexendTera),

  /// LexendZetta.
  lexendZetta(_lexendZetta),

  /// LibreBarcode128.
  libreBarcode128(_libreBarcode128),

  /// LibreBarcode128Text.
  libreBarcode128Text(_libreBarcode128Text),

  /// LibreBarcode39.
  libreBarcode39(_libreBarcode39),

  /// LibreBarcode39Extended.
  libreBarcode39Extended(_libreBarcode39Extended),

  /// LibreBarcode39ExtendedText.
  libreBarcode39ExtendedText(_libreBarcode39ExtendedText),

  /// LibreBarcode39Text.
  libreBarcode39Text(_libreBarcode39Text),

  /// LibreBarcodeEAN13Text.
  libreBarcodeEan13Text(_libreBarcodeEan13Text),

  /// LibreBaskerville.
  libreBaskerville(_libreBaskerville),

  /// LibreBodoni.
  libreBodoni(_libreBodoni),

  /// LibreCaslonDisplay.
  libreCaslonDisplay(_libreCaslonDisplay),

  /// LibreCaslonText.
  libreCaslonText(_libreCaslonText),

  /// LibreFranklin.
  libreFranklin(_libreFranklin),

  /// Licorice.
  licorice(_licorice),

  /// LifeSavers.
  lifeSavers(_lifeSavers),

  /// LilitaOne.
  lilitaOne(_lilitaOne),

  /// LilyScriptOne.
  lilyScriptOne(_lilyScriptOne),

  /// Limelight.
  limelight(_limelight),

  /// LindenHill.
  lindenHill(_lindenHill),

  /// Linefont.
  linefont(_linefont),

  /// LisuBosa.
  lisuBosa(_lisuBosa),

  /// Literata.
  literata(_literata),

  /// LiuJianMaoCao.
  liuJianMaoCao(_liuJianMaoCao),

  /// Livvic.
  livvic(_livvic),

  /// Lobster.
  lobster(_lobster),

  /// LobsterTwo.
  lobsterTwo(_lobsterTwo),

  /// LondrinaOutline.
  londrinaOutline(_londrinaOutline),

  /// LondrinaShadow.
  londrinaShadow(_londrinaShadow),

  /// LondrinaSketch.
  londrinaSketch(_londrinaSketch),

  /// LondrinaSolid.
  londrinaSolid(_londrinaSolid),

  /// LongCang.
  longCang(_longCang),

  /// Lora.
  lora(_lora),

  /// LoveLight.
  loveLight(_loveLight),

  /// LoveYaLikeASister.
  loveYaLikeASister(_loveYaLikeASister),

  /// LovedbytheKing.
  lovedByTheKing(_lovedByTheKing),

  /// LoversQuarrel.
  loversQuarrel(_loversQuarrel),

  /// LuckiestGuy.
  luckiestGuy(_luckiestGuy),

  /// Lugrasimo.
  lugrasimo(_lugrasimo),

  /// Lumanosimo.
  lumanosimo(_lumanosimo),

  /// Lunasima.
  lunasima(_lunasima),

  /// Lusitana.
  lusitana(_lusitana),

  /// Lustria.
  lustria(_lustria),

  /// LuxuriousRoman.
  luxuriousRoman(_luxuriousRoman),

  /// LuxuriousScript.
  luxuriousScript(_luxuriousScript),

  /// MPLUS1.
  mPlus1(_mPlus1),

  /// MPLUS1Code.
  mPlus1Code(_mPlus1Code),

  /// MPLUS1p.
  mPlus1p(_mPlus1p),

  /// MPLUS2.
  mPlus2(_mPlus2),

  /// MPLUSCodeLatin.
  mPlusCodeLatin(_mPlusCodeLatin),

  /// MPLUSRounded1c.
  mPlusRounded1c(_mPlusRounded1c),

  /// MaShanZheng.
  maShanZheng(_maShanZheng),

  /// Macondo.
  macondo(_macondo),

  /// MacondoSwashCaps.
  macondoSwashCaps(_macondoSwashCaps),

  /// Mada.
  mada(_mada),

  /// MadimiOne.
  madimiOne(_madimiOne),

  /// Magra.
  magra(_magra),

  /// MaidenOrange.
  maidenOrange(_maidenOrange),

  /// Maitree.
  maitree(_maitree),

  /// MajorMonoDisplay.
  majorMonoDisplay(_majorMonoDisplay),

  /// Mako.
  mako(_mako),

  /// Mali.
  mali(_mali),

  /// Mallanna.
  mallanna(_mallanna),

  /// Maname.
  maname(_maname),

  /// Mandali.
  mandali(_mandali),

  /// Manjari.
  manjari(_manjari),

  /// Manrope.
  manrope(_manrope),

  /// Mansalva.
  mansalva(_mansalva),

  /// Manuale.
  manuale(_manuale),

  /// Marcellus.
  marcellus(_marcellus),

  /// MarcellusSC.
  marcellusSc(_marcellusSc),

  /// MarckScript.
  marckScript(_marckScript),

  /// Margarine.
  margarine(_margarine),

  /// Marhey.
  marhey(_marhey),

  /// MarkaziText.
  markaziText(_markaziText),

  /// MarkoOne.
  markoOne(_markoOne),

  /// Marmelad.
  marmelad(_marmelad),

  /// Martel.
  martel(_martel),

  /// MartelSans.
  martelSans(_martelSans),

  /// MartianMono.
  martianMono(_martianMono),

  /// Marvel.
  marvel(_marvel),

  /// Mate.
  mate(_mate),

  /// MateSC.
  mateSc(_mateSc),

  /// MavenPro.
  mavenPro(_mavenPro),

  /// McLaren.
  mcLaren(_mcLaren),

  /// MeaCulpa.
  meaCulpa(_meaCulpa),

  /// Meddon.
  meddon(_meddon),

  /// MedievalSharp.
  medievalSharp(_medievalSharp),

  /// MedulaOne.
  medulaOne(_medulaOne),

  /// MeeraInimai.
  meeraInimai(_meeraInimai),

  /// Megrim.
  megrim(_megrim),

  /// MeieScript.
  meieScript(_meieScript),

  /// MeowScript.
  meowScript(_meowScript),

  /// Merienda.
  merienda(_merienda),

  /// Merriweather.
  merriweather(_merriweather),

  /// MerriweatherSans.
  merriweatherSans(_merriweatherSans),

  /// Metal.
  metal(_metal),

  /// MetalMania.
  metalMania(_metalMania),

  /// Metamorphous.
  metamorphous(_metamorphous),

  /// Metrophobic.
  metrophobic(_metrophobic),

  /// Michroma.
  michroma(_michroma),

  /// Micro5.
  micro5(_micro5),

  /// Micro5Charted.
  micro5Charted(_micro5Charted),

  /// Milonga.
  milonga(_milonga),

  /// Miltonian.
  miltonian(_miltonian),

  /// MiltonianTattoo.
  miltonianTattoo(_miltonianTattoo),

  /// Mina.
  mina(_mina),

  /// Mingzat.
  mingzat(_mingzat),

  /// Miniver.
  miniver(_miniver),

  /// MiriamLibre.
  miriamLibre(_miriamLibre),

  /// Mirza.
  mirza(_mirza),

  /// MissFajardose.
  missFajardose(_missFajardose),

  /// Mitr.
  mitr(_mitr),

  /// MochiyPopOne.
  mochiyPopOne(_mochiyPopOne),

  /// MochiyPopPOne.
  mochiyPopPOne(_mochiyPopPOne),

  /// Modak.
  modak(_modak),

  /// ModernAntiqua.
  modernAntiqua(_modernAntiqua),

  /// Mogra.
  mogra(_mogra),

  /// Mohave.
  mohave(_mohave),

  /// MoiraiOne.
  moiraiOne(_moiraiOne),

  /// Molengo.
  molengo(_molengo),

  /// Molle.
  molle(_molle),

  /// Monda.
  monda(_monda),

  /// Monofett.
  monofett(_monofett),

  /// MonomaniacOne.
  monomaniacOne(_monomaniacOne),

  /// Monoton.
  monoton(_monoton),

  /// MonsieurLaDoulaise.
  monsieurLaDoulaise(_monsieurLaDoulaise),

  /// Montaga.
  montaga(_montaga),

  /// MontaguSlab.
  montaguSlab(_montaguSlab),

  /// MonteCarlo.
  monteCarlo(_monteCarlo),

  /// Montez.
  montez(_montez),

  /// Montserrat.
  montserrat(_montserrat),

  /// MontserratAlternates.
  montserratAlternates(_montserratAlternates),

  /// MooLahLah.
  mooLahLah(_mooLahLah),

  /// Mooli.
  mooli(_mooli),

  /// MoonDance.
  moonDance(_moonDance),

  /// Moul.
  moul(_moul),

  /// Moulpali.
  moulpali(_moulpali),

  /// MountainsofChristmas.
  mountainsOfChristmas(_mountainsOfChristmas),

  /// MouseMemoirs.
  mouseMemoirs(_mouseMemoirs),

  /// MrBedfort.
  mrBedfort(_mrBedfort),

  /// MrDafoe.
  mrDafoe(_mrDafoe),

  /// MrDeHaviland.
  mrDeHaviland(_mrDeHaviland),

  /// MrsSaintDelafield.
  mrsSaintDelafield(_mrsSaintDelafield),

  /// MrsSheppards.
  mrsSheppards(_mrsSheppards),

  /// MsMadi.
  msMadi(_msMadi),

  /// Mukta.
  mukta(_mukta),

  /// MuktaMahee.
  muktaMahee(_muktaMahee),

  /// MuktaMalar.
  muktaMalar(_muktaMalar),

  /// MuktaVaani.
  muktaVaani(_muktaVaani),

  /// Mulish.
  mulish(_mulish),

  /// Murecho.
  murecho(_murecho),

  /// MuseoModerno.
  museoModerno(_museoModerno),

  /// MySoul.
  mySoul(_mySoul),

  /// Mynerve.
  mynerve(_mynerve),

  /// MysteryQuest.
  mysteryQuest(_mysteryQuest),

  /// NTR.
  ntr(_ntr),

  /// Nabla.
  nabla(_nabla),

  /// Namdhinggo.
  namdhinggo(_namdhinggo),

  /// NanumBrushScript.
  nanumBrushScript(_nanumBrushScript),

  /// NanumGothic.
  nanumGothic(_nanumGothic),

  /// NanumGothicCoding.
  nanumGothicCoding(_nanumGothicCoding),

  /// NanumMyeongjo.
  nanumMyeongjo(_nanumMyeongjo),

  /// NanumPenScript.
  nanumPenScript(_nanumPenScript),

  /// Narnoor.
  narnoor(_narnoor),

  /// Neonderthaw.
  neonderthaw(_neonderthaw),

  /// NerkoOne.
  nerkoOne(_nerkoOne),

  /// Neucha.
  neucha(_neucha),

  /// Neuton.
  neuton(_neuton),

  /// NewRocker.
  newRocker(_newRocker),

  /// NewTegomin.
  newTegomin(_newTegomin),

  /// NewsCycle.
  newsCycle(_newsCycle),

  /// Newsreader.
  newsreader(_newsreader),

  /// Niconne.
  niconne(_niconne),

  /// Niramit.
  niramit(_niramit),

  /// NixieOne.
  nixieOne(_nixieOne),

  /// Nobile.
  nobile(_nobile),

  /// Nokora.
  nokora(_nokora),

  /// Norican.
  norican(_norican),

  /// Nosifer.
  nosifer(_nosifer),

  /// Notable.
  notable(_notable),

  /// NothingYouCouldDo.
  nothingYouCouldDo(_nothingYouCouldDo),

  /// NoticiaText.
  noticiaText(_noticiaText),

  /// NotoColorEmoji.
  notoColorEmoji(_notoColorEmoji),

  /// NotoEmoji.
  notoEmoji(_notoEmoji),

  /// NotoKufiArabic.
  notoKufiArabic(_notoKufiArabic),

  /// NotoMusic.
  notoMusic(_notoMusic),

  /// NotoNaskhArabic.
  notoNaskhArabic(_notoNaskhArabic),

  /// NotoNastaliqUrdu.
  notoNastaliqUrdu(_notoNastaliqUrdu),

  /// NotoRashiHebrew.
  notoRashiHebrew(_notoRashiHebrew),

  /// NotoSans.
  notoSans(_notoSans),

  /// NotoSansAdlam.
  notoSansAdlam(_notoSansAdlam),

  /// NotoSansAdlamUnjoined.
  notoSansAdlamUnjoined(_notoSansAdlamUnjoined),

  /// NotoSansAnatolianHieroglyphs.
  notoSansAnatolianHieroglyphs(_notoSansAnatolianHieroglyphs),

  /// NotoSansArabic.
  notoSansArabic(_notoSansArabic),

  /// NotoSansArmenian.
  notoSansArmenian(_notoSansArmenian),

  /// NotoSansAvestan.
  notoSansAvestan(_notoSansAvestan),

  /// NotoSansBalinese.
  notoSansBalinese(_notoSansBalinese),

  /// NotoSansBamum.
  notoSansBamum(_notoSansBamum),

  /// NotoSansBassaVah.
  notoSansBassaVah(_notoSansBassaVah),

  /// NotoSansBatak.
  notoSansBatak(_notoSansBatak),

  /// NotoSansBengali.
  notoSansBengali(_notoSansBengali),

  /// NotoSansBhaiksuki.
  notoSansBhaiksuki(_notoSansBhaiksuki),

  /// NotoSansBrahmi.
  notoSansBrahmi(_notoSansBrahmi),

  /// NotoSansBuginese.
  notoSansBuginese(_notoSansBuginese),

  /// NotoSansBuhid.
  notoSansBuhid(_notoSansBuhid),

  /// NotoSansCanadianAboriginal.
  notoSansCanadianAboriginal(_notoSansCanadianAboriginal),

  /// NotoSansCarian.
  notoSansCarian(_notoSansCarian),

  /// NotoSansCaucasianAlbanian.
  notoSansCaucasianAlbanian(_notoSansCaucasianAlbanian),

  /// NotoSansChakma.
  notoSansChakma(_notoSansChakma),

  /// NotoSansCham.
  notoSansCham(_notoSansCham),

  /// NotoSansCherokee.
  notoSansCherokee(_notoSansCherokee),

  /// NotoSansChorasmian.
  notoSansChorasmian(_notoSansChorasmian),

  /// NotoSansCoptic.
  notoSansCoptic(_notoSansCoptic),

  /// NotoSansCuneiform.
  notoSansCuneiform(_notoSansCuneiform),

  /// NotoSansCypriot.
  notoSansCypriot(_notoSansCypriot),

  /// NotoSansCyproMinoan.
  notoSansCyproMinoan(_notoSansCyproMinoan),

  /// NotoSansDeseret.
  notoSansDeseret(_notoSansDeseret),

  /// NotoSansDevanagari.
  notoSansDevanagari(_notoSansDevanagari),

  /// NotoSansDisplay.
  notoSansDisplay(_notoSansDisplay),

  /// NotoSansDuployan.
  notoSansDuployan(_notoSansDuployan),

  /// NotoSansEgyptianHieroglyphs.
  notoSansEgyptianHieroglyphs(_notoSansEgyptianHieroglyphs),

  /// NotoSansElbasan.
  notoSansElbasan(_notoSansElbasan),

  /// NotoSansElymaic.
  notoSansElymaic(_notoSansElymaic),

  /// NotoSansEthiopic.
  notoSansEthiopic(_notoSansEthiopic),

  /// NotoSansGeorgian.
  notoSansGeorgian(_notoSansGeorgian),

  /// NotoSansGlagolitic.
  notoSansGlagolitic(_notoSansGlagolitic),

  /// NotoSansGothic.
  notoSansGothic(_notoSansGothic),

  /// NotoSansGrantha.
  notoSansGrantha(_notoSansGrantha),

  /// NotoSansGujarati.
  notoSansGujarati(_notoSansGujarati),

  /// NotoSansGunjalaGondi.
  notoSansGunjalaGondi(_notoSansGunjalaGondi),

  /// NotoSansGurmukhi.
  notoSansGurmukhi(_notoSansGurmukhi),

  /// NotoSansHK.
  notoSansHk(_notoSansHk),

  /// NotoSansHanifiRohingya.
  notoSansHanifiRohingya(_notoSansHanifiRohingya),

  /// NotoSansHanunoo.
  notoSansHanunoo(_notoSansHanunoo),

  /// NotoSansHatran.
  notoSansHatran(_notoSansHatran),

  /// NotoSansHebrew.
  notoSansHebrew(_notoSansHebrew),

  /// NotoSansImperialAramaic.
  notoSansImperialAramaic(_notoSansImperialAramaic),

  /// NotoSansIndicSiyaqNumbers.
  notoSansIndicSiyaqNumbers(_notoSansIndicSiyaqNumbers),

  /// NotoSansInscriptionalPahlavi.
  notoSansInscriptionalPahlavi(_notoSansInscriptionalPahlavi),

  /// NotoSansInscriptionalParthian.
  notoSansInscriptionalParthian(_notoSansInscriptionalParthian),

  /// NotoSansJP.
  notoSansJp(_notoSansJp),

  /// NotoSansJavanese.
  notoSansJavanese(_notoSansJavanese),

  /// NotoSansKR.
  notoSansKr(_notoSansKr),

  /// NotoSansKaithi.
  notoSansKaithi(_notoSansKaithi),

  /// NotoSansKannada.
  notoSansKannada(_notoSansKannada),

  /// NotoSansKawi.
  notoSansKawi(_notoSansKawi),

  /// NotoSansKayahLi.
  notoSansKayahLi(_notoSansKayahLi),

  /// NotoSansKharoshthi.
  notoSansKharoshthi(_notoSansKharoshthi),

  /// NotoSansKhmer.
  notoSansKhmer(_notoSansKhmer),

  /// NotoSansKhojki.
  notoSansKhojki(_notoSansKhojki),

  /// NotoSansKhudawadi.
  notoSansKhudawadi(_notoSansKhudawadi),

  /// NotoSansLao.
  notoSansLao(_notoSansLao),

  /// NotoSansLaoLooped.
  notoSansLaoLooped(_notoSansLaoLooped),

  /// NotoSansLepcha.
  notoSansLepcha(_notoSansLepcha),

  /// NotoSansLimbu.
  notoSansLimbu(_notoSansLimbu),

  /// NotoSansLinearA.
  notoSansLinearA(_notoSansLinearA),

  /// NotoSansLinearB.
  notoSansLinearB(_notoSansLinearB),

  /// NotoSansLisu.
  notoSansLisu(_notoSansLisu),

  /// NotoSansLycian.
  notoSansLycian(_notoSansLycian),

  /// NotoSansLydian.
  notoSansLydian(_notoSansLydian),

  /// NotoSansMahajani.
  notoSansMahajani(_notoSansMahajani),

  /// NotoSansMalayalam.
  notoSansMalayalam(_notoSansMalayalam),

  /// NotoSansMandaic.
  notoSansMandaic(_notoSansMandaic),

  /// NotoSansManichaean.
  notoSansManichaean(_notoSansManichaean),

  /// NotoSansMarchen.
  notoSansMarchen(_notoSansMarchen),

  /// NotoSansMasaramGondi.
  notoSansMasaramGondi(_notoSansMasaramGondi),

  /// NotoSansMath.
  notoSansMath(_notoSansMath),

  /// NotoSansMayanNumerals.
  notoSansMayanNumerals(_notoSansMayanNumerals),

  /// NotoSansMedefaidrin.
  notoSansMedefaidrin(_notoSansMedefaidrin),

  /// NotoSansMeeteiMayek.
  notoSansMeeteiMayek(_notoSansMeeteiMayek),

  /// NotoSansMendeKikakui.
  notoSansMendeKikakui(_notoSansMendeKikakui),

  /// NotoSansMeroitic.
  notoSansMeroitic(_notoSansMeroitic),

  /// NotoSansMiao.
  notoSansMiao(_notoSansMiao),

  /// NotoSansModi.
  notoSansModi(_notoSansModi),

  /// NotoSansMongolian.
  notoSansMongolian(_notoSansMongolian),

  /// NotoSansMono.
  notoSansMono(_notoSansMono),

  /// NotoSansMro.
  notoSansMro(_notoSansMro),

  /// NotoSansMultani.
  notoSansMultani(_notoSansMultani),

  /// NotoSansMyanmar.
  notoSansMyanmar(_notoSansMyanmar),

  /// NotoSansNKo.
  notoSansNKo(_notoSansNKo),

  /// NotoSansNKoUnjoined.
  notoSansNKoUnjoined(_notoSansNKoUnjoined),

  /// NotoSansNabataean.
  notoSansNabataean(_notoSansNabataean),

  /// NotoSansNagMundari.
  notoSansNagMundari(_notoSansNagMundari),

  /// NotoSansNandinagari.
  notoSansNandinagari(_notoSansNandinagari),

  /// NotoSansNewTaiLue.
  notoSansNewTaiLue(_notoSansNewTaiLue),

  /// NotoSansNewa.
  notoSansNewa(_notoSansNewa),

  /// NotoSansNushu.
  notoSansNushu(_notoSansNushu),

  /// NotoSansOgham.
  notoSansOgham(_notoSansOgham),

  /// NotoSansOlChiki.
  notoSansOlChiki(_notoSansOlChiki),

  /// NotoSansOldHungarian.
  notoSansOldHungarian(_notoSansOldHungarian),

  /// NotoSansOldItalic.
  notoSansOldItalic(_notoSansOldItalic),

  /// NotoSansOldNorthArabian.
  notoSansOldNorthArabian(_notoSansOldNorthArabian),

  /// NotoSansOldPermic.
  notoSansOldPermic(_notoSansOldPermic),

  /// NotoSansOldPersian.
  notoSansOldPersian(_notoSansOldPersian),

  /// NotoSansOldSogdian.
  notoSansOldSogdian(_notoSansOldSogdian),

  /// NotoSansOldSouthArabian.
  notoSansOldSouthArabian(_notoSansOldSouthArabian),

  /// NotoSansOldTurkic.
  notoSansOldTurkic(_notoSansOldTurkic),

  /// NotoSansOriya.
  notoSansOriya(_notoSansOriya),

  /// NotoSansOsage.
  notoSansOsage(_notoSansOsage),

  /// NotoSansOsmanya.
  notoSansOsmanya(_notoSansOsmanya),

  /// NotoSansPahawhHmong.
  notoSansPahawhHmong(_notoSansPahawhHmong),

  /// NotoSansPalmyrene.
  notoSansPalmyrene(_notoSansPalmyrene),

  /// NotoSansPauCinHau.
  notoSansPauCinHau(_notoSansPauCinHau),

  /// NotoSansPhagsPa.
  notoSansPhagsPa(_notoSansPhagsPa),

  /// NotoSansPhoenician.
  notoSansPhoenician(_notoSansPhoenician),

  /// NotoSansPsalterPahlavi.
  notoSansPsalterPahlavi(_notoSansPsalterPahlavi),

  /// NotoSansRejang.
  notoSansRejang(_notoSansRejang),

  /// NotoSansRunic.
  notoSansRunic(_notoSansRunic),

  /// NotoSansSC.
  notoSansSc(_notoSansSc),

  /// NotoSansSamaritan.
  notoSansSamaritan(_notoSansSamaritan),

  /// NotoSansSaurashtra.
  notoSansSaurashtra(_notoSansSaurashtra),

  /// NotoSansSharada.
  notoSansSharada(_notoSansSharada),

  /// NotoSansShavian.
  notoSansShavian(_notoSansShavian),

  /// NotoSansSiddham.
  notoSansSiddham(_notoSansSiddham),

  /// NotoSansSignWriting.
  notoSansSignWriting(_notoSansSignWriting),

  /// NotoSansSinhala.
  notoSansSinhala(_notoSansSinhala),

  /// NotoSansSogdian.
  notoSansSogdian(_notoSansSogdian),

  /// NotoSansSoraSompeng.
  notoSansSoraSompeng(_notoSansSoraSompeng),

  /// NotoSansSoyombo.
  notoSansSoyombo(_notoSansSoyombo),

  /// NotoSansSundanese.
  notoSansSundanese(_notoSansSundanese),

  /// NotoSansSylotiNagri.
  notoSansSylotiNagri(_notoSansSylotiNagri),

  /// NotoSansSymbols.
  notoSansSymbols(_notoSansSymbols),

  /// NotoSansSymbols2.
  notoSansSymbols2(_notoSansSymbols2),

  /// NotoSansSyriac.
  notoSansSyriac(_notoSansSyriac),

  /// NotoSansSyriacEastern.
  notoSansSyriacEastern(_notoSansSyriacEastern),

  /// NotoSansTC.
  notoSansTc(_notoSansTc),

  /// NotoSansTagalog.
  notoSansTagalog(_notoSansTagalog),

  /// NotoSansTagbanwa.
  notoSansTagbanwa(_notoSansTagbanwa),

  /// NotoSansTaiLe.
  notoSansTaiLe(_notoSansTaiLe),

  /// NotoSansTaiTham.
  notoSansTaiTham(_notoSansTaiTham),

  /// NotoSansTaiViet.
  notoSansTaiViet(_notoSansTaiViet),

  /// NotoSansTakri.
  notoSansTakri(_notoSansTakri),

  /// NotoSansTamil.
  notoSansTamil(_notoSansTamil),

  /// NotoSansTamilSupplement.
  notoSansTamilSupplement(_notoSansTamilSupplement),

  /// NotoSansTangsa.
  notoSansTangsa(_notoSansTangsa),

  /// NotoSansTelugu.
  notoSansTelugu(_notoSansTelugu),

  /// NotoSansThaana.
  notoSansThaana(_notoSansThaana),

  /// NotoSansThai.
  notoSansThai(_notoSansThai),

  /// NotoSansThaiLooped.
  notoSansThaiLooped(_notoSansThaiLooped),

  /// NotoSansTifinagh.
  notoSansTifinagh(_notoSansTifinagh),

  /// NotoSansTirhuta.
  notoSansTirhuta(_notoSansTirhuta),

  /// NotoSansUgaritic.
  notoSansUgaritic(_notoSansUgaritic),

  /// NotoSansVai.
  notoSansVai(_notoSansVai),

  /// NotoSansVithkuqi.
  notoSansVithkuqi(_notoSansVithkuqi),

  /// NotoSansWancho.
  notoSansWancho(_notoSansWancho),

  /// NotoSansWarangCiti.
  notoSansWarangCiti(_notoSansWarangCiti),

  /// NotoSansYi.
  notoSansYi(_notoSansYi),

  /// NotoSansZanabazarSquare.
  notoSansZanabazarSquare(_notoSansZanabazarSquare),

  /// NotoSerif.
  notoSerif(_notoSerif),

  /// NotoSerifAhom.
  notoSerifAhom(_notoSerifAhom),

  /// NotoSerifArmenian.
  notoSerifArmenian(_notoSerifArmenian),

  /// NotoSerifBalinese.
  notoSerifBalinese(_notoSerifBalinese),

  /// NotoSerifBengali.
  notoSerifBengali(_notoSerifBengali),

  /// NotoSerifDevanagari.
  notoSerifDevanagari(_notoSerifDevanagari),

  /// NotoSerifDisplay.
  notoSerifDisplay(_notoSerifDisplay),

  /// NotoSerifDogra.
  notoSerifDogra(_notoSerifDogra),

  /// NotoSerifEthiopic.
  notoSerifEthiopic(_notoSerifEthiopic),

  /// NotoSerifGeorgian.
  notoSerifGeorgian(_notoSerifGeorgian),

  /// NotoSerifGrantha.
  notoSerifGrantha(_notoSerifGrantha),

  /// NotoSerifGujarati.
  notoSerifGujarati(_notoSerifGujarati),

  /// NotoSerifGurmukhi.
  notoSerifGurmukhi(_notoSerifGurmukhi),

  /// NotoSerifHK.
  notoSerifHk(_notoSerifHk),

  /// NotoSerifHebrew.
  notoSerifHebrew(_notoSerifHebrew),

  /// NotoSerifJP.
  notoSerifJp(_notoSerifJp),

  /// NotoSerifKR.
  notoSerifKr(_notoSerifKr),

  /// NotoSerifKannada.
  notoSerifKannada(_notoSerifKannada),

  /// NotoSerifKhitanSmallScript.
  notoSerifKhitanSmallScript(_notoSerifKhitanSmallScript),

  /// NotoSerifKhmer.
  notoSerifKhmer(_notoSerifKhmer),

  /// NotoSerifKhojki.
  notoSerifKhojki(_notoSerifKhojki),

  /// NotoSerifLao.
  notoSerifLao(_notoSerifLao),

  /// NotoSerifMakasar.
  notoSerifMakasar(_notoSerifMakasar),

  /// NotoSerifMalayalam.
  notoSerifMalayalam(_notoSerifMalayalam),

  /// NotoSerifMyanmar.
  notoSerifMyanmar(_notoSerifMyanmar),

  /// NotoSerifNPHmong.
  notoSerifNpHmong(_notoSerifNpHmong),

  /// NotoSerifOldUyghur.
  notoSerifOldUyghur(_notoSerifOldUyghur),

  /// NotoSerifOriya.
  notoSerifOriya(_notoSerifOriya),

  /// NotoSerifOttomanSiyaq.
  notoSerifOttomanSiyaq(_notoSerifOttomanSiyaq),

  /// NotoSerifSC.
  notoSerifSc(_notoSerifSc),

  /// NotoSerifSinhala.
  notoSerifSinhala(_notoSerifSinhala),

  /// NotoSerifTC.
  notoSerifTc(_notoSerifTc),

  /// NotoSerifTamil.
  notoSerifTamil(_notoSerifTamil),

  /// NotoSerifTangut.
  notoSerifTangut(_notoSerifTangut),

  /// NotoSerifTelugu.
  notoSerifTelugu(_notoSerifTelugu),

  /// NotoSerifThai.
  notoSerifThai(_notoSerifThai),

  /// NotoSerifTibetan.
  notoSerifTibetan(_notoSerifTibetan),

  /// NotoSerifToto.
  notoSerifToto(_notoSerifToto),

  /// NotoSerifVithkuqi.
  notoSerifVithkuqi(_notoSerifVithkuqi),

  /// NotoSerifYezidi.
  notoSerifYezidi(_notoSerifYezidi),

  /// NotoTraditionalNushu.
  notoTraditionalNushu(_notoTraditionalNushu),

  /// NotoZnamennyMusicalNotation.
  notoZnamennyMusicalNotation(_notoZnamennyMusicalNotation),

  /// NovaCut.
  novaCut(_novaCut),

  /// NovaFlat.
  novaFlat(_novaFlat),

  /// NovaMono.
  novaMono(_novaMono),

  /// NovaOval.
  novaOval(_novaOval),

  /// NovaRound.
  novaRound(_novaRound),

  /// NovaScript.
  novaScript(_novaScript),

  /// NovaSlim.
  novaSlim(_novaSlim),

  /// NovaSquare.
  novaSquare(_novaSquare),

  /// Numans.
  numans(_numans),

  /// Nunito.
  nunito(_nunito),

  /// NunitoSans.
  nunitoSans(_nunitoSans),

  /// NuosuSIL.
  nuosuSil(_nuosuSil),

  /// OdibeeSans.
  odibeeSans(_odibeeSans),

  /// OdorMeanChey.
  odorMeanChey(_odorMeanChey),

  /// Offside.
  offside(_offside),

  /// Oi.
  oi(_oi),

  /// Ojuju.
  ojuju(_ojuju),

  /// OldStandardTT.
  oldStandardTt(_oldStandardTt),

  /// Oldenburg.
  oldenburg(_oldenburg),

  /// Ole.
  ole(_ole),

  /// OleoScript.
  oleoScript(_oleoScript),

  /// OleoScriptSwashCaps.
  oleoScriptSwashCaps(_oleoScriptSwashCaps),

  /// Onest.
  onest(_onest),

  /// OoohBaby.
  ooohBaby(_ooohBaby),

  /// OpenSans.
  openSans(_openSans),

  /// Oranienbaum.
  oranienbaum(_oranienbaum),

  /// Orbit.
  orbit(_orbit),

  /// Orbitron.
  orbitron(_orbitron),

  /// Oregano.
  oregano(_oregano),

  /// OrelegaOne.
  orelegaOne(_orelegaOne),

  /// Orienta.
  orienta(_orienta),

  /// OriginalSurfer.
  originalSurfer(_originalSurfer),

  /// Oswald.
  oswald(_oswald),

  /// Outfit.
  outfit(_outfit),

  /// OvertheRainbow.
  overTheRainbow(_overTheRainbow),

  /// Overlock.
  overlock(_overlock),

  /// OverlockSC.
  overlockSc(_overlockSc),

  /// Overpass.
  overpass(_overpass),

  /// OverpassMono.
  overpassMono(_overpassMono),

  /// Ovo.
  ovo(_ovo),

  /// Oxanium.
  oxanium(_oxanium),

  /// Oxygen.
  oxygen(_oxygen),

  /// OxygenMono.
  oxygenMono(_oxygenMono),

  /// PTMono.
  ptMono(_ptMono),

  /// PTSans.
  ptSans(_ptSans),

  /// PTSansCaption.
  ptSansCaption(_ptSansCaption),

  /// PTSansNarrow.
  ptSansNarrow(_ptSansNarrow),

  /// PTSerif.
  ptSerif(_ptSerif),

  /// PTSerifCaption.
  ptSerifCaption(_ptSerifCaption),

  /// Pacifico.
  pacifico(_pacifico),

  /// Padauk.
  padauk(_padauk),

  /// PadyakkeExpandedOne.
  padyakkeExpandedOne(_padyakkeExpandedOne),

  /// Palanquin.
  palanquin(_palanquin),

  /// PalanquinDark.
  palanquinDark(_palanquinDark),

  /// PaletteMosaic.
  paletteMosaic(_paletteMosaic),

  /// Pangolin.
  pangolin(_pangolin),

  /// Paprika.
  paprika(_paprika),

  /// Parisienne.
  parisienne(_parisienne),

  /// PasseroOne.
  passeroOne(_passeroOne),

  /// PassionOne.
  passionOne(_passionOne),

  /// PassionsConflict.
  passionsConflict(_passionsConflict),

  /// PathwayExtreme.
  pathwayExtreme(_pathwayExtreme),

  /// PathwayGothicOne.
  pathwayGothicOne(_pathwayGothicOne),

  /// PatrickHand.
  patrickHand(_patrickHand),

  /// PatrickHandSC.
  patrickHandSc(_patrickHandSc),

  /// Pattaya.
  pattaya(_pattaya),

  /// PatuaOne.
  patuaOne(_patuaOne),

  /// Pavanam.
  pavanam(_pavanam),

  /// PaytoneOne.
  paytoneOne(_paytoneOne),

  /// Peddana.
  peddana(_peddana),

  /// Peralta.
  peralta(_peralta),

  /// PermanentMarker.
  permanentMarker(_permanentMarker),

  /// Petemoss.
  petemoss(_petemoss),

  /// PetitFormalScript.
  petitFormalScript(_petitFormalScript),

  /// Petrona.
  petrona(_petrona),

  /// Philosopher.
  philosopher(_philosopher),

  /// Phudu.
  phudu(_phudu),

  /// Piazzolla.
  piazzolla(_piazzolla),

  /// Piedra.
  piedra(_piedra),

  /// PinyonScript.
  pinyonScript(_pinyonScript),

  /// PirataOne.
  pirataOne(_pirataOne),

  /// PixelifySans.
  pixelifySans(_pixelifySans),

  /// Plaster.
  plaster(_plaster),

  /// Platypi.
  platypi(_platypi),

  /// Play.
  play(_play),

  /// Playball.
  playball(_playball),

  /// Playfair.
  playfair(_playfair),

  /// PlayfairDisplay.
  playfairDisplay(_playfairDisplay),

  /// PlayfairDisplaySC.
  playfairDisplaySc(_playfairDisplaySc),

  /// PlaypenSans.
  playpenSans(_playpenSans),

  /// PlaywriteAR.
  playwriteAr(_playwriteAr),

  /// PlaywriteAT.
  playwriteAt(_playwriteAt),

  /// PlaywriteAUNSW.
  playwriteAuNsw(_playwriteAuNsw),

  /// PlaywriteAUQLD.
  playwriteAuQld(_playwriteAuQld),

  /// PlaywriteAUSA.
  playwriteAuSa(_playwriteAuSa),

  /// PlaywriteAUTAS.
  playwriteAuTas(_playwriteAuTas),

  /// PlaywriteAUVIC.
  playwriteAuVic(_playwriteAuVic),

  /// PlaywriteBEVLG.
  playwriteBeVlg(_playwriteBeVlg),

  /// PlaywriteBEWAL.
  playwriteBeWal(_playwriteBeWal),

  /// PlaywriteBR.
  playwriteBr(_playwriteBr),

  /// PlaywriteCA.
  playwriteCa(_playwriteCa),

  /// PlaywriteCL.
  playwriteCl(_playwriteCl),

  /// PlaywriteCO.
  playwriteCo(_playwriteCo),

  /// PlaywriteCU.
  playwriteCu(_playwriteCu),

  /// PlaywriteCZ.
  playwriteCz(_playwriteCz),

  /// PlaywriteDEGrund.
  playwriteDeGrund(_playwriteDeGrund),

  /// PlaywriteDELA.
  playwriteDeLa(_playwriteDeLa),

  /// PlaywriteDESAS.
  playwriteDeSas(_playwriteDeSas),

  /// PlaywriteDEVA.
  playwriteDeVa(_playwriteDeVa),

  /// PlaywriteDKLoopet.
  playwriteDkLoopet(_playwriteDkLoopet),

  /// PlaywriteDKUloopet.
  playwriteDkUloopet(_playwriteDkUloopet),

  /// PlaywriteES.
  playwriteEs(_playwriteEs),

  /// PlaywriteESDeco.
  playwriteEsDeco(_playwriteEsDeco),

  /// PlaywriteFRModerne.
  playwriteFrModerne(_playwriteFrModerne),

  /// PlaywriteFRTrad.
  playwriteFrTrad(_playwriteFrTrad),

  /// PlaywriteGBJ.
  playwriteGbJ(_playwriteGbJ),

  /// PlaywriteGBS.
  playwriteGbS(_playwriteGbS),

  /// PlaywriteHR.
  playwriteHr(_playwriteHr),

  /// PlaywriteHRLijeva.
  playwriteHrLijeva(_playwriteHrLijeva),

  /// PlaywriteHU.
  playwriteHu(_playwriteHu),

  /// PlaywriteID.
  playwriteId(_playwriteId),

  /// PlaywriteIE.
  playwriteIe(_playwriteIe),

  /// PlaywriteIN.
  playwriteIn(_playwriteIn),

  /// PlaywriteIS.
  playwriteIs(_playwriteIs),

  /// PlaywriteITModerna.
  playwriteItModerna(_playwriteItModerna),

  /// PlaywriteITTrad.
  playwriteItTrad(_playwriteItTrad),

  /// PlaywriteMX.
  playwriteMx(_playwriteMx),

  /// PlaywriteNGModern.
  playwriteNgModern(_playwriteNgModern),

  /// PlaywriteNL.
  playwriteNl(_playwriteNl),

  /// PlaywriteNO.
  playwriteNo(_playwriteNo),

  /// PlaywriteNZ.
  playwriteNz(_playwriteNz),

  /// PlaywritePE.
  playwritePe(_playwritePe),

  /// PlaywritePL.
  playwritePl(_playwritePl),

  /// PlaywritePT.
  playwritePt(_playwritePt),

  /// PlaywriteRO.
  playwriteRo(_playwriteRo),

  /// PlaywriteSK.
  playwriteSk(_playwriteSk),

  /// PlaywriteTZ.
  playwriteTz(_playwriteTz),

  /// PlaywriteUSModern.
  playwriteUsModern(_playwriteUsModern),

  /// PlaywriteUSTrad.
  playwriteUsTrad(_playwriteUsTrad),

  /// PlaywriteVN.
  playwriteVn(_playwriteVn),

  /// PlaywriteZA.
  playwriteZa(_playwriteZa),

  /// PlusJakartaSans.
  plusJakartaSans(_plusJakartaSans),

  /// Podkova.
  podkova(_podkova),

  /// PoetsenOne.
  poetsenOne(_poetsenOne),

  /// PoiretOne.
  poiretOne(_poiretOne),

  /// PollerOne.
  pollerOne(_pollerOne),

  /// PoltawskiNowy.
  poltawskiNowy(_poltawskiNowy),

  /// Poly.
  poly(_poly),

  /// Pompiere.
  pompiere(_pompiere),

  /// PontanoSans.
  pontanoSans(_pontanoSans),

  /// PoorStory.
  poorStory(_poorStory),

  /// Poppins.
  poppins(_poppins),

  /// PortLligatSans.
  portLligatSans(_portLligatSans),

  /// PortLligatSlab.
  portLligatSlab(_portLligatSlab),

  /// PottaOne.
  pottaOne(_pottaOne),

  /// PragatiNarrow.
  pragatiNarrow(_pragatiNarrow),

  /// Praise.
  praise(_praise),

  /// Prata.
  prata(_prata),

  /// Preahvihear.
  preahvihear(_preahvihear),

  /// PressStart2P.
  pressStart2p(_pressStart2p),

  /// Pridi.
  pridi(_pridi),

  /// PrincessSofia.
  princessSofia(_princessSofia),

  /// Prociono.
  prociono(_prociono),

  /// Prompt.
  prompt(_prompt),

  /// ProstoOne.
  prostoOne(_prostoOne),

  /// ProtestGuerrilla.
  protestGuerrilla(_protestGuerrilla),

  /// ProtestRevolution.
  protestRevolution(_protestRevolution),

  /// ProtestRiot.
  protestRiot(_protestRiot),

  /// ProtestStrike.
  protestStrike(_protestStrike),

  /// ProzaLibre.
  prozaLibre(_prozaLibre),

  /// PublicSans.
  publicSans(_publicSans),

  /// PuppiesPlay.
  puppiesPlay(_puppiesPlay),

  /// Puritan.
  puritan(_puritan),

  /// PurplePurse.
  purplePurse(_purplePurse),

  /// Qahiri.
  qahiri(_qahiri),

  /// Quando.
  quando(_quando),

  /// Quantico.
  quantico(_quantico),

  /// Quattrocento.
  quattrocento(_quattrocento),

  /// QuattrocentoSans.
  quattrocentoSans(_quattrocentoSans),

  /// Questrial.
  questrial(_questrial),

  /// Quicksand.
  quicksand(_quicksand),

  /// Quintessential.
  quintessential(_quintessential),

  /// Qwigley.
  qwigley(_qwigley),

  /// QwitcherGrypen.
  qwitcherGrypen(_qwitcherGrypen),

  /// REM.
  rem(_rem),

  /// RacingSansOne.
  racingSansOne(_racingSansOne),

  /// RadioCanada.
  radioCanada(_radioCanada),

  /// RadioCanadaBig.
  radioCanadaBig(_radioCanadaBig),

  /// Radley.
  radley(_radley),

  /// Rajdhani.
  rajdhani(_rajdhani),

  /// Rakkas.
  rakkas(_rakkas),

  /// Raleway.
  raleway(_raleway),

  /// RalewayDots.
  ralewayDots(_ralewayDots),

  /// Ramabhadra.
  ramabhadra(_ramabhadra),

  /// Ramaraja.
  ramaraja(_ramaraja),

  /// Rambla.
  rambla(_rambla),

  /// RammettoOne.
  rammettoOne(_rammettoOne),

  /// RampartOne.
  rampartOne(_rampartOne),

  /// Ranchers.
  ranchers(_ranchers),

  /// Rancho.
  rancho(_rancho),

  /// Ranga.
  ranga(_ranga),

  /// Rasa.
  rasa(_rasa),

  /// Rationale.
  rationale(_rationale),

  /// RaviPrakash.
  raviPrakash(_raviPrakash),

  /// ReadexPro.
  readexPro(_readexPro),

  /// Recursive.
  recursive(_recursive),

  /// RedHatDisplay.
  redHatDisplay(_redHatDisplay),

  /// RedHatMono.
  redHatMono(_redHatMono),

  /// RedHatText.
  redHatText(_redHatText),

  /// RedRose.
  redRose(_redRose),

  /// Redacted.
  redacted(_redacted),

  /// RedactedScript.
  redactedScript(_redactedScript),

  /// RedditMono.
  redditMono(_redditMono),

  /// RedditSans.
  redditSans(_redditSans),

  /// RedditSansCondensed.
  redditSansCondensed(_redditSansCondensed),

  /// Redressed.
  redressed(_redressed),

  /// ReemKufi.
  reemKufi(_reemKufi),

  /// ReemKufiFun.
  reemKufiFun(_reemKufiFun),

  /// ReemKufiInk.
  reemKufiInk(_reemKufiInk),

  /// ReenieBeanie.
  reenieBeanie(_reenieBeanie),

  /// ReggaeOne.
  reggaeOne(_reggaeOne),

  /// RethinkSans.
  rethinkSans(_rethinkSans),

  /// Revalia.
  revalia(_revalia),

  /// RhodiumLibre.
  rhodiumLibre(_rhodiumLibre),

  /// Ribeye.
  ribeye(_ribeye),

  /// RibeyeMarrow.
  ribeyeMarrow(_ribeyeMarrow),

  /// Righteous.
  righteous(_righteous),

  /// Risque.
  risque(_risque),

  /// RoadRage.
  roadRage(_roadRage),

  /// Roboto.
  roboto(_roboto),

  /// RobotoFlex.
  robotoFlex(_robotoFlex),

  /// RobotoMono.
  robotoMono(_robotoMono),

  /// RobotoSerif.
  robotoSerif(_robotoSerif),

  /// RobotoSlab.
  robotoSlab(_robotoSlab),

  /// Rochester.
  rochester(_rochester),

  /// Rock3D.
  rock3d(_rock3d),

  /// RockSalt.
  rockSalt(_rockSalt),

  /// RocknRollOne.
  rocknRollOne(_rocknRollOne),

  /// Rokkitt.
  rokkitt(_rokkitt),

  /// Romanesco.
  romanesco(_romanesco),

  /// RopaSans.
  ropaSans(_ropaSans),

  /// Rosario.
  rosario(_rosario),

  /// Rosarivo.
  rosarivo(_rosarivo),

  /// RougeScript.
  rougeScript(_rougeScript),

  /// Rowdies.
  rowdies(_rowdies),

  /// RozhaOne.
  rozhaOne(_rozhaOne),

  /// Rubik.
  rubik(_rubik),

  /// Rubik80sFade.
  rubik80sFade(_rubik80sFade),

  /// RubikBeastly.
  rubikBeastly(_rubikBeastly),

  /// RubikBrokenFax.
  rubikBrokenFax(_rubikBrokenFax),

  /// RubikBubbles.
  rubikBubbles(_rubikBubbles),

  /// RubikBurned.
  rubikBurned(_rubikBurned),

  /// RubikDirt.
  rubikDirt(_rubikDirt),

  /// RubikDistressed.
  rubikDistressed(_rubikDistressed),

  /// RubikDoodleShadow.
  rubikDoodleShadow(_rubikDoodleShadow),

  /// RubikDoodleTriangles.
  rubikDoodleTriangles(_rubikDoodleTriangles),

  /// RubikGemstones.
  rubikGemstones(_rubikGemstones),

  /// RubikGlitch.
  rubikGlitch(_rubikGlitch),

  /// RubikGlitchPop.
  rubikGlitchPop(_rubikGlitchPop),

  /// RubikIso.
  rubikIso(_rubikIso),

  /// RubikLines.
  rubikLines(_rubikLines),

  /// RubikMaps.
  rubikMaps(_rubikMaps),

  /// RubikMarkerHatch.
  rubikMarkerHatch(_rubikMarkerHatch),

  /// RubikMaze.
  rubikMaze(_rubikMaze),

  /// RubikMicrobe.
  rubikMicrobe(_rubikMicrobe),

  /// RubikMonoOne.
  rubikMonoOne(_rubikMonoOne),

  /// RubikMoonrocks.
  rubikMoonrocks(_rubikMoonrocks),

  /// RubikPixels.
  rubikPixels(_rubikPixels),

  /// RubikPuddles.
  rubikPuddles(_rubikPuddles),

  /// RubikScribble.
  rubikScribble(_rubikScribble),

  /// RubikSprayPaint.
  rubikSprayPaint(_rubikSprayPaint),

  /// RubikStorm.
  rubikStorm(_rubikStorm),

  /// RubikVinyl.
  rubikVinyl(_rubikVinyl),

  /// RubikWetPaint.
  rubikWetPaint(_rubikWetPaint),

  /// Ruda.
  ruda(_ruda),

  /// Rufina.
  rufina(_rufina),

  /// RugeBoogie.
  rugeBoogie(_rugeBoogie),

  /// Ruluko.
  ruluko(_ruluko),

  /// RumRaisin.
  rumRaisin(_rumRaisin),

  /// RuslanDisplay.
  ruslanDisplay(_ruslanDisplay),

  /// RussoOne.
  russoOne(_russoOne),

  /// Ruthie.
  ruthie(_ruthie),

  /// Ruwudu.
  ruwudu(_ruwudu),

  /// Rye.
  rye(_rye),

  /// STIXTwoText.
  stixTwoText(_stixTwoText),

  /// Sacramento.
  sacramento(_sacramento),

  /// Sahitya.
  sahitya(_sahitya),

  /// Sail.
  sail(_sail),

  /// Saira.
  saira(_saira),

  /// Salsa.
  salsa(_salsa),

  /// Sanchez.
  sanchez(_sanchez),

  /// Sancreek.
  sancreek(_sancreek),

  /// Sansita.
  sansita(_sansita),

  /// SansitaSwashed.
  sansitaSwashed(_sansitaSwashed),

  /// Sarabun.
  sarabun(_sarabun),

  /// Sarala.
  sarala(_sarala),

  /// Sarina.
  sarina(_sarina),

  /// Sarpanch.
  sarpanch(_sarpanch),

  /// SassyFrass.
  sassyFrass(_sassyFrass),

  /// Satisfy.
  satisfy(_satisfy),

  /// SawarabiGothic.
  sawarabiGothic(_sawarabiGothic),

  /// SawarabiMincho.
  sawarabiMincho(_sawarabiMincho),

  /// Scada.
  scada(_scada),

  /// ScheherazadeNew.
  scheherazadeNew(_scheherazadeNew),

  /// SchibstedGrotesk.
  schibstedGrotesk(_schibstedGrotesk),

  /// Schoolbell.
  schoolbell(_schoolbell),

  /// ScopeOne.
  scopeOne(_scopeOne),

  /// SeaweedScript.
  seaweedScript(_seaweedScript),

  /// SecularOne.
  secularOne(_secularOne),

  /// Sedan.
  sedan(_sedan),

  /// SedanSC.
  sedanSc(_sedanSc),

  /// SedgwickAve.
  sedgwickAve(_sedgwickAve),

  /// SedgwickAveDisplay.
  sedgwickAveDisplay(_sedgwickAveDisplay),

  /// Sen.
  sen(_sen),

  /// SendFlowers.
  sendFlowers(_sendFlowers),

  /// Sevillana.
  sevillana(_sevillana),

  /// SeymourOne.
  seymourOne(_seymourOne),

  /// ShadowsIntoLight.
  shadowsIntoLight(_shadowsIntoLight),

  /// ShadowsIntoLightTwo.
  shadowsIntoLightTwo(_shadowsIntoLightTwo),

  /// Shalimar.
  shalimar(_shalimar),

  /// ShantellSans.
  shantellSans(_shantellSans),

  /// Shanti.
  shanti(_shanti),

  /// Share.
  share(_share),

  /// ShareTech.
  shareTech(_shareTech),

  /// ShareTechMono.
  shareTechMono(_shareTechMono),

  /// ShipporiAntique.
  shipporiAntique(_shipporiAntique),

  /// ShipporiAntiqueB1.
  shipporiAntiqueB1(_shipporiAntiqueB1),

  /// ShipporiMincho.
  shipporiMincho(_shipporiMincho),

  /// ShipporiMinchoB1.
  shipporiMinchoB1(_shipporiMinchoB1),

  /// Shizuru.
  shizuru(_shizuru),

  /// Shojumaru.
  shojumaru(_shojumaru),

  /// ShortStack.
  shortStack(_shortStack),

  /// Shrikhand.
  shrikhand(_shrikhand),

  /// Siemreap.
  siemreap(_siemreap),

  /// Sigmar.
  sigmar(_sigmar),

  /// SigmarOne.
  sigmarOne(_sigmarOne),

  /// Signika.
  signika(_signika),

  /// SignikaNegative.
  signikaNegative(_signikaNegative),

  /// Silkscreen.
  silkscreen(_silkscreen),

  /// Simonetta.
  simonetta(_simonetta),

  /// SingleDay.
  singleDay(_singleDay),

  /// Sintony.
  sintony(_sintony),

  /// SirinStencil.
  sirinStencil(_sirinStencil),

  /// SixCaps.
  sixCaps(_sixCaps),

  /// Sixtyfour.
  sixtyfour(_sixtyfour),

  /// Skranji.
  skranji(_skranji),

  /// Slabo13px.
  slabo13px(_slabo13px),

  /// Slabo27px.
  slabo27px(_slabo27px),

  /// Slackey.
  slackey(_slackey),

  /// SlacksideOne.
  slacksideOne(_slacksideOne),

  /// Smokum.
  smokum(_smokum),

  /// Smooch.
  smooch(_smooch),

  /// SmoochSans.
  smoochSans(_smoochSans),

  /// Smythe.
  smythe(_smythe),

  /// Sniglet.
  sniglet(_sniglet),

  /// Snippet.
  snippet(_snippet),

  /// SnowburstOne.
  snowburstOne(_snowburstOne),

  /// SofadiOne.
  sofadiOne(_sofadiOne),

  /// Sofia.
  sofia(_sofia),

  /// SofiaSans.
  sofiaSans(_sofiaSans),

  /// SofiaSansCondensed.
  sofiaSansCondensed(_sofiaSansCondensed),

  /// SofiaSansExtraCondensed.
  sofiaSansExtraCondensed(_sofiaSansExtraCondensed),

  /// SofiaSansSemiCondensed.
  sofiaSansSemiCondensed(_sofiaSansSemiCondensed),

  /// Solitreo.
  solitreo(_solitreo),

  /// Solway.
  solway(_solway),

  /// SometypeMono.
  sometypeMono(_sometypeMono),

  /// SongMyung.
  songMyung(_songMyung),

  /// Sono.
  sono(_sono),

  /// SonsieOne.
  sonsieOne(_sonsieOne),

  /// Sora.
  sora(_sora),

  /// SortsMillGoudy.
  sortsMillGoudy(_sortsMillGoudy),

  /// SourceCodePro.
  sourceCodePro(_sourceCodePro),

  /// SourceSans3.
  sourceSans3(_sourceSans3),

  /// SourceSerif4.
  sourceSerif4(_sourceSerif4),

  /// SpaceGrotesk.
  spaceGrotesk(_spaceGrotesk),

  /// SpaceMono.
  spaceMono(_spaceMono),

  /// SpecialElite.
  specialElite(_specialElite),

  /// Spectral.
  spectral(_spectral),

  /// SpectralSC.
  spectralSc(_spectralSc),

  /// SpicyRice.
  spicyRice(_spicyRice),

  /// Spinnaker.
  spinnaker(_spinnaker),

  /// Spirax.
  spirax(_spirax),

  /// Splash.
  splash(_splash),

  /// SplineSans.
  splineSans(_splineSans),

  /// SplineSansMono.
  splineSansMono(_splineSansMono),

  /// SquadaOne.
  squadaOne(_squadaOne),

  /// SquarePeg.
  squarePeg(_squarePeg),

  /// SreeKrushnadevaraya.
  sreeKrushnadevaraya(_sreeKrushnadevaraya),

  /// Sriracha.
  sriracha(_sriracha),

  /// Srisakdi.
  srisakdi(_srisakdi),

  /// Staatliches.
  staatliches(_staatliches),

  /// Stalemate.
  stalemate(_stalemate),

  /// StalinistOne.
  stalinistOne(_stalinistOne),

  /// StardosStencil.
  stardosStencil(_stardosStencil),

  /// Stick.
  stick(_stick),

  /// StickNoBills.
  stickNoBills(_stickNoBills),

  /// StintUltraCondensed.
  stintUltraCondensed(_stintUltraCondensed),

  /// StintUltraExpanded.
  stintUltraExpanded(_stintUltraExpanded),

  /// Stoke.
  stoke(_stoke),

  /// Strait.
  strait(_strait),

  /// StyleScript.
  styleScript(_styleScript),

  /// Stylish.
  stylish(_stylish),

  /// SueEllenFrancisco.
  sueEllenFrancisco(_sueEllenFrancisco),

  /// SuezOne.
  suezOne(_suezOne),

  /// SulphurPoint.
  sulphurPoint(_sulphurPoint),

  /// Sumana.
  sumana(_sumana),

  /// Sunflower.
  sunflower(_sunflower),

  /// Sunshiney.
  sunshiney(_sunshiney),

  /// SupermercadoOne.
  supermercadoOne(_supermercadoOne),

  /// Sura.
  sura(_sura),

  /// Suranna.
  suranna(_suranna),

  /// Suravaram.
  suravaram(_suravaram),

  /// Suwannaphum.
  suwannaphum(_suwannaphum),

  /// SwankyandMooMoo.
  swankyAndMooMoo(_swankyAndMooMoo),

  /// Syncopate.
  syncopate(_syncopate),

  /// Syne.
  syne(_syne),

  /// SyneMono.
  syneMono(_syneMono),

  /// SyneTactile.
  syneTactile(_syneTactile),

  /// TacOne.
  tacOne(_tacOne),

  /// TaiHeritagePro.
  taiHeritagePro(_taiHeritagePro),

  /// Tajawal.
  tajawal(_tajawal),

  /// Tangerine.
  tangerine(_tangerine),

  /// Tapestry.
  tapestry(_tapestry),

  /// Taprom.
  taprom(_taprom),

  /// Tauri.
  tauri(_tauri),

  /// Taviraj.
  taviraj(_taviraj),

  /// Teachers.
  teachers(_teachers),

  /// Teko.
  teko(_teko),

  /// Tektur.
  tektur(_tektur),

  /// Telex.
  telex(_telex),

  /// TenaliRamakrishna.
  tenaliRamakrishna(_tenaliRamakrishna),

  /// TenorSans.
  tenorSans(_tenorSans),

  /// TextMeOne.
  textMeOne(_textMeOne),

  /// Texturina.
  texturina(_texturina),

  /// Thasadith.
  thasadith(_thasadith),

  /// TheGirlNextDoor.
  theGirlNextDoor(_theGirlNextDoor),

  /// TheNautigal.
  theNautigal(_theNautigal),

  /// Tienne.
  tienne(_tienne),

  /// Tillana.
  tillana(_tillana),

  /// TiltNeon.
  tiltNeon(_tiltNeon),

  /// TiltPrism.
  tiltPrism(_tiltPrism),

  /// TiltWarp.
  tiltWarp(_tiltWarp),

  /// Timmana.
  timmana(_timmana),

  /// Tinos.
  tinos(_tinos),

  /// Tiny5.
  tiny5(_tiny5),

  /// TiroBangla.
  tiroBangla(_tiroBangla),

  /// TiroDevanagariHindi.
  tiroDevanagariHindi(_tiroDevanagariHindi),

  /// TiroDevanagariMarathi.
  tiroDevanagariMarathi(_tiroDevanagariMarathi),

  /// TiroDevanagariSanskrit.
  tiroDevanagariSanskrit(_tiroDevanagariSanskrit),

  /// TiroGurmukhi.
  tiroGurmukhi(_tiroGurmukhi),

  /// TiroKannada.
  tiroKannada(_tiroKannada),

  /// TiroTamil.
  tiroTamil(_tiroTamil),

  /// TiroTelugu.
  tiroTelugu(_tiroTelugu),

  /// TitanOne.
  titanOne(_titanOne),

  /// TitilliumWeb.
  titilliumWeb(_titilliumWeb),

  /// Tomorrow.
  tomorrow(_tomorrow),

  /// Tourney.
  tourney(_tourney),

  /// TradeWinds.
  tradeWinds(_tradeWinds),

  /// TrainOne.
  trainOne(_trainOne),

  /// Trirong.
  trirong(_trirong),

  /// Trispace.
  trispace(_trispace),

  /// Trocchi.
  trocchi(_trocchi),

  /// Trochut.
  trochut(_trochut),

  /// Truculenta.
  truculenta(_truculenta),

  /// Trykker.
  trykker(_trykker),

  /// TsukimiRounded.
  tsukimiRounded(_tsukimiRounded),

  /// TulpenOne.
  tulpenOne(_tulpenOne),

  /// TurretRoad.
  turretRoad(_turretRoad),

  /// TwinkleStar.
  twinkleStar(_twinkleStar),

  /// Ubuntu.
  ubuntu(_ubuntu),

  /// UbuntuCondensed.
  ubuntuCondensed(_ubuntuCondensed),

  /// UbuntuMono.
  ubuntuMono(_ubuntuMono),

  /// UbuntuSans.
  ubuntuSans(_ubuntuSans),

  /// UbuntuSansMono.
  ubuntuSansMono(_ubuntuSansMono),

  /// Uchen.
  uchen(_uchen),

  /// Ultra.
  ultra(_ultra),

  /// Unbounded.
  unbounded(_unbounded),

  /// UncialAntiqua.
  uncialAntiqua(_uncialAntiqua),

  /// Underdog.
  underdog(_underdog),

  /// UnicaOne.
  unicaOne(_unicaOne),

  /// UnifrakturCook.
  unifrakturCook(_unifrakturCook),

  /// UnifrakturMaguntia.
  unifrakturMaguntia(_unifrakturMaguntia),

  /// Unkempt.
  unkempt(_unkempt),

  /// Unlock.
  unlock(_unlock),

  /// Unna.
  unna(_unna),

  /// Updock.
  updock(_updock),

  /// Urbanist.
  urbanist(_urbanist),

  /// VT323.
  vt323(_vt323),

  /// VampiroOne.
  vampiroOne(_vampiroOne),

  /// Varela.
  varela(_varela),

  /// VarelaRound.
  varelaRound(_varelaRound),

  /// Varta.
  varta(_varta),

  /// VastShadow.
  vastShadow(_vastShadow),

  /// Vazirmatn.
  vazirmatn(_vazirmatn),

  /// VesperLibre.
  vesperLibre(_vesperLibre),

  /// ViaodaLibre.
  viaodaLibre(_viaodaLibre),

  /// Vibes.
  vibes(_vibes),

  /// Vibur.
  vibur(_vibur),

  /// VictorMono.
  victorMono(_victorMono),

  /// Vidaloka.
  vidaloka(_vidaloka),

  /// Viga.
  viga(_viga),

  /// VinaSans.
  vinaSans(_vinaSans),

  /// Voces.
  voces(_voces),

  /// Volkhov.
  volkhov(_volkhov),

  /// Vollkorn.
  vollkorn(_vollkorn),

  /// VollkornSC.
  vollkornSc(_vollkornSc),

  /// Voltaire.
  voltaire(_voltaire),

  /// VujahdayScript.
  vujahdayScript(_vujahdayScript),

  /// WaitingfortheSunrise.
  waitingForTheSunrise(_waitingForTheSunrise),

  /// Wallpoet.
  wallpoet(_wallpoet),

  /// WalterTurncoat.
  walterTurncoat(_walterTurncoat),

  /// Warnes.
  warnes(_warnes),

  /// WaterBrush.
  waterBrush(_waterBrush),

  /// Waterfall.
  waterfall(_waterfall),

  /// Wavefont.
  wavefont(_wavefont),

  /// Wellfleet.
  wellfleet(_wellfleet),

  /// WendyOne.
  wendyOne(_wendyOne),

  /// Whisper.
  whisper(_whisper),

  /// WindSong.
  windSong(_windSong),

  /// WireOne.
  wireOne(_wireOne),

  /// Wittgenstein.
  wittgenstein(_wittgenstein),

  /// WixMadeforDisplay.
  wixMadeforDisplay(_wixMadeforDisplay),

  /// WixMadeforText.
  wixMadeforText(_wixMadeforText),

  /// WorkSans.
  workSans(_workSans),

  /// Workbench.
  workbench(_workbench),

  /// XanhMono.
  xanhMono(_xanhMono),

  /// Yaldevi.
  yaldevi(_yaldevi),

  /// YanoneKaffeesatz.
  yanoneKaffeesatz(_yanoneKaffeesatz),

  /// Yantramanav.
  yantramanav(_yantramanav),

  /// Yarndings12.
  yarndings12(_yarndings12),

  /// Yarndings12Charted.
  yarndings12Charted(_yarndings12Charted),

  /// Yarndings20.
  yarndings20(_yarndings20),

  /// Yarndings20Charted.
  yarndings20Charted(_yarndings20Charted),

  /// YatraOne.
  yatraOne(_yatraOne),

  /// Yellowtail.
  yellowtail(_yellowtail),

  /// YeonSung.
  yeonSung(_yeonSung),

  /// YesevaOne.
  yesevaOne(_yesevaOne),

  /// Yesteryear.
  yesteryear(_yesteryear),

  /// Yomogi.
  yomogi(_yomogi),

  /// YoungSerif.
  youngSerif(_youngSerif),

  /// Yrsa.
  yrsa(_yrsa),

  /// Ysabeau.
  ysabeau(_ysabeau),

  /// YsabeauInfant.
  ysabeauInfant(_ysabeauInfant),

  /// YsabeauOffice.
  ysabeauOffice(_ysabeauOffice),

  /// YsabeauSC.
  ysabeauSc(_ysabeauSc),

  /// YujiBoku.
  yujiBoku(_yujiBoku),

  /// YujiHentaiganaAkari.
  yujiHentaiganaAkari(_yujiHentaiganaAkari),

  /// YujiHentaiganaAkebono.
  yujiHentaiganaAkebono(_yujiHentaiganaAkebono),

  /// YujiMai.
  yujiMai(_yujiMai),

  /// YujiSyuku.
  yujiSyuku(_yujiSyuku),

  /// YuseiMagic.
  yuseiMagic(_yuseiMagic),

  /// ZCOOLKuaiLe.
  zcoolKuaiLe(_zcoolKuaiLe),

  /// ZCOOLQingKeHuangYou.
  zcoolQingKeHuangYou(_zcoolQingKeHuangYou),

  /// ZCOOLXiaoWei.
  zcoolXiaoWei(_zcoolXiaoWei),

  /// Zain.
  zain(_zain),

  /// ZenAntique.
  zenAntique(_zenAntique),

  /// ZenAntiqueSoft.
  zenAntiqueSoft(_zenAntiqueSoft),

  /// ZenDots.
  zenDots(_zenDots),

  /// ZenKakuGothicAntique.
  zenKakuGothicAntique(_zenKakuGothicAntique),

  /// ZenKakuGothicNew.
  zenKakuGothicNew(_zenKakuGothicNew),

  /// ZenKurenaido.
  zenKurenaido(_zenKurenaido),

  /// ZenLoop.
  zenLoop(_zenLoop),

  /// ZenMaruGothic.
  zenMaruGothic(_zenMaruGothic),

  /// ZenOldMincho.
  zenOldMincho(_zenOldMincho),

  /// ZenTokyoZoo.
  zenTokyoZoo(_zenTokyoZoo),

  /// Zeyada.
  zeyada(_zeyada),

  /// ZhiMangXing.
  zhiMangXing(_zhiMangXing),

  /// ZillaSlab.
  zillaSlab(_zillaSlab),

  /// ZillaSlabHighlight.
  zillaSlabHighlight(_zillaSlabHighlight);

  /// The function that writes a style in this family with its method of
  /// Google Fonts, none for [FontFamily.system].
  ///
  /// Each family holds its own function, rather than one `switch` over them
  /// all, so that a release build keeps the fonts the app names and drops
  /// the others with their files' list.
  final TextStyle Function(TextStyle style)? _font;

  const FontFamily(this._font);

  @internal
  @override
  TextStyle styled(TextStyle style) => _font?.call(style) ?? style;
}

TextStyle _aBeeZee(TextStyle style) => GoogleFonts.aBeeZee(textStyle: style);

TextStyle _aDLaMDisplay(TextStyle style) => GoogleFonts.aDLaMDisplay(textStyle: style);

TextStyle _arOneSans(TextStyle style) => GoogleFonts.arOneSans(textStyle: style);

TextStyle _abel(TextStyle style) => GoogleFonts.abel(textStyle: style);

TextStyle _abhayaLibre(TextStyle style) => GoogleFonts.abhayaLibre(textStyle: style);

TextStyle _aboreto(TextStyle style) => GoogleFonts.aboreto(textStyle: style);

TextStyle _abrilFatface(TextStyle style) => GoogleFonts.abrilFatface(textStyle: style);

TextStyle _abyssinicaSil(TextStyle style) => GoogleFonts.abyssinicaSil(textStyle: style);

TextStyle _aclonica(TextStyle style) => GoogleFonts.aclonica(textStyle: style);

TextStyle _acme(TextStyle style) => GoogleFonts.acme(textStyle: style);

TextStyle _actor(TextStyle style) => GoogleFonts.actor(textStyle: style);

TextStyle _adamina(TextStyle style) => GoogleFonts.adamina(textStyle: style);

TextStyle _adventPro(TextStyle style) => GoogleFonts.adventPro(textStyle: style);

TextStyle _afacad(TextStyle style) => GoogleFonts.afacad(textStyle: style);

TextStyle _agbalumo(TextStyle style) => GoogleFonts.agbalumo(textStyle: style);

TextStyle _agdasima(TextStyle style) => GoogleFonts.agdasima(textStyle: style);

TextStyle _aguafinaScript(TextStyle style) => GoogleFonts.aguafinaScript(textStyle: style);

TextStyle _akatab(TextStyle style) => GoogleFonts.akatab(textStyle: style);

TextStyle _akayaKanadaka(TextStyle style) => GoogleFonts.akayaKanadaka(textStyle: style);

TextStyle _akayaTelivigala(TextStyle style) => GoogleFonts.akayaTelivigala(textStyle: style);

TextStyle _akronim(TextStyle style) => GoogleFonts.akronim(textStyle: style);

TextStyle _akshar(TextStyle style) => GoogleFonts.akshar(textStyle: style);

TextStyle _aladin(TextStyle style) => GoogleFonts.aladin(textStyle: style);

TextStyle _alata(TextStyle style) => GoogleFonts.alata(textStyle: style);

TextStyle _alatsi(TextStyle style) => GoogleFonts.alatsi(textStyle: style);

TextStyle _albertSans(TextStyle style) => GoogleFonts.albertSans(textStyle: style);

TextStyle _aldrich(TextStyle style) => GoogleFonts.aldrich(textStyle: style);

TextStyle _alef(TextStyle style) => GoogleFonts.alef(textStyle: style);

TextStyle _alegreya(TextStyle style) => GoogleFonts.alegreya(textStyle: style);

TextStyle _alegreyaSc(TextStyle style) => GoogleFonts.alegreyaSc(textStyle: style);

TextStyle _alegreyaSans(TextStyle style) => GoogleFonts.alegreyaSans(textStyle: style);

TextStyle _alegreyaSansSc(TextStyle style) => GoogleFonts.alegreyaSansSc(textStyle: style);

TextStyle _aleo(TextStyle style) => GoogleFonts.aleo(textStyle: style);

TextStyle _alexBrush(TextStyle style) => GoogleFonts.alexBrush(textStyle: style);

TextStyle _alexandria(TextStyle style) => GoogleFonts.alexandria(textStyle: style);

TextStyle _alfaSlabOne(TextStyle style) => GoogleFonts.alfaSlabOne(textStyle: style);

TextStyle _alice(TextStyle style) => GoogleFonts.alice(textStyle: style);

TextStyle _alike(TextStyle style) => GoogleFonts.alike(textStyle: style);

TextStyle _alikeAngular(TextStyle style) => GoogleFonts.alikeAngular(textStyle: style);

TextStyle _alkalami(TextStyle style) => GoogleFonts.alkalami(textStyle: style);

TextStyle _alkatra(TextStyle style) => GoogleFonts.alkatra(textStyle: style);

TextStyle _allan(TextStyle style) => GoogleFonts.allan(textStyle: style);

TextStyle _allerta(TextStyle style) => GoogleFonts.allerta(textStyle: style);

TextStyle _allertaStencil(TextStyle style) => GoogleFonts.allertaStencil(textStyle: style);

TextStyle _allison(TextStyle style) => GoogleFonts.allison(textStyle: style);

TextStyle _allura(TextStyle style) => GoogleFonts.allura(textStyle: style);

TextStyle _almarai(TextStyle style) => GoogleFonts.almarai(textStyle: style);

TextStyle _almendra(TextStyle style) => GoogleFonts.almendra(textStyle: style);

TextStyle _almendraDisplay(TextStyle style) => GoogleFonts.almendraDisplay(textStyle: style);

TextStyle _almendraSc(TextStyle style) => GoogleFonts.almendraSc(textStyle: style);

TextStyle _alumniSans(TextStyle style) => GoogleFonts.alumniSans(textStyle: style);

TextStyle _alumniSansCollegiateOne(TextStyle style) => GoogleFonts.alumniSansCollegiateOne(textStyle: style);

TextStyle _alumniSansInlineOne(TextStyle style) => GoogleFonts.alumniSansInlineOne(textStyle: style);

TextStyle _alumniSansPinstripe(TextStyle style) => GoogleFonts.alumniSansPinstripe(textStyle: style);

TextStyle _amarante(TextStyle style) => GoogleFonts.amarante(textStyle: style);

TextStyle _amaranth(TextStyle style) => GoogleFonts.amaranth(textStyle: style);

TextStyle _amaticSc(TextStyle style) => GoogleFonts.amaticSc(textStyle: style);

TextStyle _amethysta(TextStyle style) => GoogleFonts.amethysta(textStyle: style);

TextStyle _amiko(TextStyle style) => GoogleFonts.amiko(textStyle: style);

TextStyle _amiri(TextStyle style) => GoogleFonts.amiri(textStyle: style);

TextStyle _amiriQuran(TextStyle style) => GoogleFonts.amiriQuran(textStyle: style);

TextStyle _amita(TextStyle style) => GoogleFonts.amita(textStyle: style);

TextStyle _anaheim(TextStyle style) => GoogleFonts.anaheim(textStyle: style);

TextStyle _andadaPro(TextStyle style) => GoogleFonts.andadaPro(textStyle: style);

TextStyle _andika(TextStyle style) => GoogleFonts.andika(textStyle: style);

TextStyle _anekBangla(TextStyle style) => GoogleFonts.anekBangla(textStyle: style);

TextStyle _anekDevanagari(TextStyle style) => GoogleFonts.anekDevanagari(textStyle: style);

TextStyle _anekGujarati(TextStyle style) => GoogleFonts.anekGujarati(textStyle: style);

TextStyle _anekGurmukhi(TextStyle style) => GoogleFonts.anekGurmukhi(textStyle: style);

TextStyle _anekKannada(TextStyle style) => GoogleFonts.anekKannada(textStyle: style);

TextStyle _anekLatin(TextStyle style) => GoogleFonts.anekLatin(textStyle: style);

TextStyle _anekMalayalam(TextStyle style) => GoogleFonts.anekMalayalam(textStyle: style);

TextStyle _anekOdia(TextStyle style) => GoogleFonts.anekOdia(textStyle: style);

TextStyle _anekTamil(TextStyle style) => GoogleFonts.anekTamil(textStyle: style);

TextStyle _anekTelugu(TextStyle style) => GoogleFonts.anekTelugu(textStyle: style);

TextStyle _angkor(TextStyle style) => GoogleFonts.angkor(textStyle: style);

TextStyle _annapurnaSil(TextStyle style) => GoogleFonts.annapurnaSil(textStyle: style);

TextStyle _annieUseYourTelescope(TextStyle style) => GoogleFonts.annieUseYourTelescope(textStyle: style);

TextStyle _anonymousPro(TextStyle style) => GoogleFonts.anonymousPro(textStyle: style);

TextStyle _anta(TextStyle style) => GoogleFonts.anta(textStyle: style);

TextStyle _antic(TextStyle style) => GoogleFonts.antic(textStyle: style);

TextStyle _anticDidone(TextStyle style) => GoogleFonts.anticDidone(textStyle: style);

TextStyle _anticSlab(TextStyle style) => GoogleFonts.anticSlab(textStyle: style);

TextStyle _anton(TextStyle style) => GoogleFonts.anton(textStyle: style);

TextStyle _antonSc(TextStyle style) => GoogleFonts.antonSc(textStyle: style);

TextStyle _antonio(TextStyle style) => GoogleFonts.antonio(textStyle: style);

TextStyle _anuphan(TextStyle style) => GoogleFonts.anuphan(textStyle: style);

TextStyle _anybody(TextStyle style) => GoogleFonts.anybody(textStyle: style);

TextStyle _aoboshiOne(TextStyle style) => GoogleFonts.aoboshiOne(textStyle: style);

TextStyle _arapey(TextStyle style) => GoogleFonts.arapey(textStyle: style);

TextStyle _arbutus(TextStyle style) => GoogleFonts.arbutus(textStyle: style);

TextStyle _arbutusSlab(TextStyle style) => GoogleFonts.arbutusSlab(textStyle: style);

TextStyle _architectsDaughter(TextStyle style) => GoogleFonts.architectsDaughter(textStyle: style);

TextStyle _archivo(TextStyle style) => GoogleFonts.archivo(textStyle: style);

TextStyle _archivoBlack(TextStyle style) => GoogleFonts.archivoBlack(textStyle: style);

TextStyle _archivoNarrow(TextStyle style) => GoogleFonts.archivoNarrow(textStyle: style);

TextStyle _areYouSerious(TextStyle style) => GoogleFonts.areYouSerious(textStyle: style);

TextStyle _arefRuqaa(TextStyle style) => GoogleFonts.arefRuqaa(textStyle: style);

TextStyle _arefRuqaaInk(TextStyle style) => GoogleFonts.arefRuqaaInk(textStyle: style);

TextStyle _arima(TextStyle style) => GoogleFonts.arima(textStyle: style);

TextStyle _arimo(TextStyle style) => GoogleFonts.arimo(textStyle: style);

TextStyle _arizonia(TextStyle style) => GoogleFonts.arizonia(textStyle: style);

TextStyle _armata(TextStyle style) => GoogleFonts.armata(textStyle: style);

TextStyle _arsenal(TextStyle style) => GoogleFonts.arsenal(textStyle: style);

TextStyle _arsenalSc(TextStyle style) => GoogleFonts.arsenalSc(textStyle: style);

TextStyle _artifika(TextStyle style) => GoogleFonts.artifika(textStyle: style);

TextStyle _arvo(TextStyle style) => GoogleFonts.arvo(textStyle: style);

TextStyle _arya(TextStyle style) => GoogleFonts.arya(textStyle: style);

TextStyle _asap(TextStyle style) => GoogleFonts.asap(textStyle: style);

TextStyle _asar(TextStyle style) => GoogleFonts.asar(textStyle: style);

TextStyle _asset(TextStyle style) => GoogleFonts.asset(textStyle: style);

TextStyle _assistant(TextStyle style) => GoogleFonts.assistant(textStyle: style);

TextStyle _astloch(TextStyle style) => GoogleFonts.astloch(textStyle: style);

TextStyle _asul(TextStyle style) => GoogleFonts.asul(textStyle: style);

TextStyle _athiti(TextStyle style) => GoogleFonts.athiti(textStyle: style);

TextStyle _atkinsonHyperlegible(TextStyle style) => GoogleFonts.atkinsonHyperlegible(textStyle: style);

TextStyle _atma(TextStyle style) => GoogleFonts.atma(textStyle: style);

TextStyle _atomicAge(TextStyle style) => GoogleFonts.atomicAge(textStyle: style);

TextStyle _aubrey(TextStyle style) => GoogleFonts.aubrey(textStyle: style);

TextStyle _audiowide(TextStyle style) => GoogleFonts.audiowide(textStyle: style);

TextStyle _autourOne(TextStyle style) => GoogleFonts.autourOne(textStyle: style);

TextStyle _average(TextStyle style) => GoogleFonts.average(textStyle: style);

TextStyle _averageSans(TextStyle style) => GoogleFonts.averageSans(textStyle: style);

TextStyle _averiaGruesaLibre(TextStyle style) => GoogleFonts.averiaGruesaLibre(textStyle: style);

TextStyle _averiaLibre(TextStyle style) => GoogleFonts.averiaLibre(textStyle: style);

TextStyle _averiaSansLibre(TextStyle style) => GoogleFonts.averiaSansLibre(textStyle: style);

TextStyle _averiaSerifLibre(TextStyle style) => GoogleFonts.averiaSerifLibre(textStyle: style);

TextStyle _azeretMono(TextStyle style) => GoogleFonts.azeretMono(textStyle: style);

TextStyle _b612(TextStyle style) => GoogleFonts.b612(textStyle: style);

TextStyle _b612Mono(TextStyle style) => GoogleFonts.b612Mono(textStyle: style);

TextStyle _bizUDGothic(TextStyle style) => GoogleFonts.bizUDGothic(textStyle: style);

TextStyle _bizUDMincho(TextStyle style) => GoogleFonts.bizUDMincho(textStyle: style);

TextStyle _bizUDPGothic(TextStyle style) => GoogleFonts.bizUDPGothic(textStyle: style);

TextStyle _bizUDPMincho(TextStyle style) => GoogleFonts.bizUDPMincho(textStyle: style);

TextStyle _babylonica(TextStyle style) => GoogleFonts.babylonica(textStyle: style);

TextStyle _bacasimeAntique(TextStyle style) => GoogleFonts.bacasimeAntique(textStyle: style);

TextStyle _badScript(TextStyle style) => GoogleFonts.badScript(textStyle: style);

TextStyle _bagelFatOne(TextStyle style) => GoogleFonts.bagelFatOne(textStyle: style);

TextStyle _bahiana(TextStyle style) => GoogleFonts.bahiana(textStyle: style);

TextStyle _bahianita(TextStyle style) => GoogleFonts.bahianita(textStyle: style);

TextStyle _baiJamjuree(TextStyle style) => GoogleFonts.baiJamjuree(textStyle: style);

TextStyle _bakbakOne(TextStyle style) => GoogleFonts.bakbakOne(textStyle: style);

TextStyle _ballet(TextStyle style) => GoogleFonts.ballet(textStyle: style);

TextStyle _baloo2(TextStyle style) => GoogleFonts.baloo2(textStyle: style);

TextStyle _balooBhai2(TextStyle style) => GoogleFonts.balooBhai2(textStyle: style);

TextStyle _balooBhaijaan2(TextStyle style) => GoogleFonts.balooBhaijaan2(textStyle: style);

TextStyle _balooBhaina2(TextStyle style) => GoogleFonts.balooBhaina2(textStyle: style);

TextStyle _balooChettan2(TextStyle style) => GoogleFonts.balooChettan2(textStyle: style);

TextStyle _balooDa2(TextStyle style) => GoogleFonts.balooDa2(textStyle: style);

TextStyle _balooPaaji2(TextStyle style) => GoogleFonts.balooPaaji2(textStyle: style);

TextStyle _balooTamma2(TextStyle style) => GoogleFonts.balooTamma2(textStyle: style);

TextStyle _balooTammudu2(TextStyle style) => GoogleFonts.balooTammudu2(textStyle: style);

TextStyle _balooThambi2(TextStyle style) => GoogleFonts.balooThambi2(textStyle: style);

TextStyle _balsamiqSans(TextStyle style) => GoogleFonts.balsamiqSans(textStyle: style);

TextStyle _balthazar(TextStyle style) => GoogleFonts.balthazar(textStyle: style);

TextStyle _bangers(TextStyle style) => GoogleFonts.bangers(textStyle: style);

TextStyle _barlow(TextStyle style) => GoogleFonts.barlow(textStyle: style);

TextStyle _barlowCondensed(TextStyle style) => GoogleFonts.barlowCondensed(textStyle: style);

TextStyle _barlowSemiCondensed(TextStyle style) => GoogleFonts.barlowSemiCondensed(textStyle: style);

TextStyle _barriecito(TextStyle style) => GoogleFonts.barriecito(textStyle: style);

TextStyle _barrio(TextStyle style) => GoogleFonts.barrio(textStyle: style);

TextStyle _basic(TextStyle style) => GoogleFonts.basic(textStyle: style);

TextStyle _baskervville(TextStyle style) => GoogleFonts.baskervville(textStyle: style);

TextStyle _baskervvilleSc(TextStyle style) => GoogleFonts.baskervvilleSc(textStyle: style);

TextStyle _battambang(TextStyle style) => GoogleFonts.battambang(textStyle: style);

TextStyle _baumans(TextStyle style) => GoogleFonts.baumans(textStyle: style);

TextStyle _bayon(TextStyle style) => GoogleFonts.bayon(textStyle: style);

TextStyle _beVietnamPro(TextStyle style) => GoogleFonts.beVietnamPro(textStyle: style);

TextStyle _beauRivage(TextStyle style) => GoogleFonts.beauRivage(textStyle: style);

TextStyle _bebasNeue(TextStyle style) => GoogleFonts.bebasNeue(textStyle: style);

TextStyle _beiruti(TextStyle style) => GoogleFonts.beiruti(textStyle: style);

TextStyle _belanosima(TextStyle style) => GoogleFonts.belanosima(textStyle: style);

TextStyle _belgrano(TextStyle style) => GoogleFonts.belgrano(textStyle: style);

TextStyle _bellefair(TextStyle style) => GoogleFonts.bellefair(textStyle: style);

TextStyle _belleza(TextStyle style) => GoogleFonts.belleza(textStyle: style);

TextStyle _bellota(TextStyle style) => GoogleFonts.bellota(textStyle: style);

TextStyle _bellotaText(TextStyle style) => GoogleFonts.bellotaText(textStyle: style);

TextStyle _benchNine(TextStyle style) => GoogleFonts.benchNine(textStyle: style);

TextStyle _benne(TextStyle style) => GoogleFonts.benne(textStyle: style);

TextStyle _bentham(TextStyle style) => GoogleFonts.bentham(textStyle: style);

TextStyle _berkshireSwash(TextStyle style) => GoogleFonts.berkshireSwash(textStyle: style);

TextStyle _besley(TextStyle style) => GoogleFonts.besley(textStyle: style);

TextStyle _bethEllen(TextStyle style) => GoogleFonts.bethEllen(textStyle: style);

TextStyle _bevan(TextStyle style) => GoogleFonts.bevan(textStyle: style);

TextStyle _bhuTukaExpandedOne(TextStyle style) => GoogleFonts.bhuTukaExpandedOne(textStyle: style);

TextStyle _bigelowRules(TextStyle style) => GoogleFonts.bigelowRules(textStyle: style);

TextStyle _bigshotOne(TextStyle style) => GoogleFonts.bigshotOne(textStyle: style);

TextStyle _bilbo(TextStyle style) => GoogleFonts.bilbo(textStyle: style);

TextStyle _bilboSwashCaps(TextStyle style) => GoogleFonts.bilboSwashCaps(textStyle: style);

TextStyle _bioRhyme(TextStyle style) => GoogleFonts.bioRhyme(textStyle: style);

TextStyle _birthstone(TextStyle style) => GoogleFonts.birthstone(textStyle: style);

TextStyle _birthstoneBounce(TextStyle style) => GoogleFonts.birthstoneBounce(textStyle: style);

TextStyle _biryani(TextStyle style) => GoogleFonts.biryani(textStyle: style);

TextStyle _bitter(TextStyle style) => GoogleFonts.bitter(textStyle: style);

TextStyle _blackAndWhitePicture(TextStyle style) => GoogleFonts.blackAndWhitePicture(textStyle: style);

TextStyle _blackHanSans(TextStyle style) => GoogleFonts.blackHanSans(textStyle: style);

TextStyle _blackOpsOne(TextStyle style) => GoogleFonts.blackOpsOne(textStyle: style);

TextStyle _blaka(TextStyle style) => GoogleFonts.blaka(textStyle: style);

TextStyle _blakaHollow(TextStyle style) => GoogleFonts.blakaHollow(textStyle: style);

TextStyle _blakaInk(TextStyle style) => GoogleFonts.blakaInk(textStyle: style);

TextStyle _blinker(TextStyle style) => GoogleFonts.blinker(textStyle: style);

TextStyle _bodoniModa(TextStyle style) => GoogleFonts.bodoniModa(textStyle: style);

TextStyle _bodoniModaSc(TextStyle style) => GoogleFonts.bodoniModaSc(textStyle: style);

TextStyle _bokor(TextStyle style) => GoogleFonts.bokor(textStyle: style);

TextStyle _bonaNova(TextStyle style) => GoogleFonts.bonaNova(textStyle: style);

TextStyle _bonaNovaSc(TextStyle style) => GoogleFonts.bonaNovaSc(textStyle: style);

TextStyle _bonbon(TextStyle style) => GoogleFonts.bonbon(textStyle: style);

TextStyle _bonheurRoyale(TextStyle style) => GoogleFonts.bonheurRoyale(textStyle: style);

TextStyle _boogaloo(TextStyle style) => GoogleFonts.boogaloo(textStyle: style);

TextStyle _borel(TextStyle style) => GoogleFonts.borel(textStyle: style);

TextStyle _bowlbyOne(TextStyle style) => GoogleFonts.bowlbyOne(textStyle: style);

TextStyle _bowlbyOneSc(TextStyle style) => GoogleFonts.bowlbyOneSc(textStyle: style);

TextStyle _braahOne(TextStyle style) => GoogleFonts.braahOne(textStyle: style);

TextStyle _brawler(TextStyle style) => GoogleFonts.brawler(textStyle: style);

TextStyle _breeSerif(TextStyle style) => GoogleFonts.breeSerif(textStyle: style);

TextStyle _bricolageGrotesque(TextStyle style) => GoogleFonts.bricolageGrotesque(textStyle: style);

TextStyle _brunoAce(TextStyle style) => GoogleFonts.brunoAce(textStyle: style);

TextStyle _brunoAceSc(TextStyle style) => GoogleFonts.brunoAceSc(textStyle: style);

TextStyle _brygada1918(TextStyle style) => GoogleFonts.brygada1918(textStyle: style);

TextStyle _bubblegumSans(TextStyle style) => GoogleFonts.bubblegumSans(textStyle: style);

TextStyle _bubblerOne(TextStyle style) => GoogleFonts.bubblerOne(textStyle: style);

TextStyle _buda(TextStyle style) => GoogleFonts.buda(textStyle: style);

TextStyle _buenard(TextStyle style) => GoogleFonts.buenard(textStyle: style);

TextStyle _bungee(TextStyle style) => GoogleFonts.bungee(textStyle: style);

TextStyle _bungeeHairline(TextStyle style) => GoogleFonts.bungeeHairline(textStyle: style);

TextStyle _bungeeInline(TextStyle style) => GoogleFonts.bungeeInline(textStyle: style);

TextStyle _bungeeOutline(TextStyle style) => GoogleFonts.bungeeOutline(textStyle: style);

TextStyle _bungeeShade(TextStyle style) => GoogleFonts.bungeeShade(textStyle: style);

TextStyle _bungeeSpice(TextStyle style) => GoogleFonts.bungeeSpice(textStyle: style);

TextStyle _butcherman(TextStyle style) => GoogleFonts.butcherman(textStyle: style);

TextStyle _butterflyKids(TextStyle style) => GoogleFonts.butterflyKids(textStyle: style);

TextStyle _cabin(TextStyle style) => GoogleFonts.cabin(textStyle: style);

TextStyle _cabinSketch(TextStyle style) => GoogleFonts.cabinSketch(textStyle: style);

TextStyle _cactusClassicalSerif(TextStyle style) => GoogleFonts.cactusClassicalSerif(textStyle: style);

TextStyle _caesarDressing(TextStyle style) => GoogleFonts.caesarDressing(textStyle: style);

TextStyle _cagliostro(TextStyle style) => GoogleFonts.cagliostro(textStyle: style);

TextStyle _cairo(TextStyle style) => GoogleFonts.cairo(textStyle: style);

TextStyle _cairoPlay(TextStyle style) => GoogleFonts.cairoPlay(textStyle: style);

TextStyle _caladea(TextStyle style) => GoogleFonts.caladea(textStyle: style);

TextStyle _calistoga(TextStyle style) => GoogleFonts.calistoga(textStyle: style);

TextStyle _calligraffitti(TextStyle style) => GoogleFonts.calligraffitti(textStyle: style);

TextStyle _cambay(TextStyle style) => GoogleFonts.cambay(textStyle: style);

TextStyle _cambo(TextStyle style) => GoogleFonts.cambo(textStyle: style);

TextStyle _candal(TextStyle style) => GoogleFonts.candal(textStyle: style);

TextStyle _cantarell(TextStyle style) => GoogleFonts.cantarell(textStyle: style);

TextStyle _cantataOne(TextStyle style) => GoogleFonts.cantataOne(textStyle: style);

TextStyle _cantoraOne(TextStyle style) => GoogleFonts.cantoraOne(textStyle: style);

TextStyle _caprasimo(TextStyle style) => GoogleFonts.caprasimo(textStyle: style);

TextStyle _capriola(TextStyle style) => GoogleFonts.capriola(textStyle: style);

TextStyle _caramel(TextStyle style) => GoogleFonts.caramel(textStyle: style);

TextStyle _carattere(TextStyle style) => GoogleFonts.carattere(textStyle: style);

TextStyle _cardo(TextStyle style) => GoogleFonts.cardo(textStyle: style);

TextStyle _carlito(TextStyle style) => GoogleFonts.carlito(textStyle: style);

TextStyle _carme(TextStyle style) => GoogleFonts.carme(textStyle: style);

TextStyle _carroisGothic(TextStyle style) => GoogleFonts.carroisGothic(textStyle: style);

TextStyle _carroisGothicSc(TextStyle style) => GoogleFonts.carroisGothicSc(textStyle: style);

TextStyle _carterOne(TextStyle style) => GoogleFonts.carterOne(textStyle: style);

TextStyle _castoro(TextStyle style) => GoogleFonts.castoro(textStyle: style);

TextStyle _castoroTitling(TextStyle style) => GoogleFonts.castoroTitling(textStyle: style);

TextStyle _catamaran(TextStyle style) => GoogleFonts.catamaran(textStyle: style);

TextStyle _caudex(TextStyle style) => GoogleFonts.caudex(textStyle: style);

TextStyle _caveat(TextStyle style) => GoogleFonts.caveat(textStyle: style);

TextStyle _caveatBrush(TextStyle style) => GoogleFonts.caveatBrush(textStyle: style);

TextStyle _cedarvilleCursive(TextStyle style) => GoogleFonts.cedarvilleCursive(textStyle: style);

TextStyle _cevicheOne(TextStyle style) => GoogleFonts.cevicheOne(textStyle: style);

TextStyle _chakraPetch(TextStyle style) => GoogleFonts.chakraPetch(textStyle: style);

TextStyle _changa(TextStyle style) => GoogleFonts.changa(textStyle: style);

TextStyle _changaOne(TextStyle style) => GoogleFonts.changaOne(textStyle: style);

TextStyle _chango(TextStyle style) => GoogleFonts.chango(textStyle: style);

TextStyle _charisSil(TextStyle style) => GoogleFonts.charisSil(textStyle: style);

TextStyle _charm(TextStyle style) => GoogleFonts.charm(textStyle: style);

TextStyle _charmonman(TextStyle style) => GoogleFonts.charmonman(textStyle: style);

TextStyle _chathura(TextStyle style) => GoogleFonts.chathura(textStyle: style);

TextStyle _chauPhilomeneOne(TextStyle style) => GoogleFonts.chauPhilomeneOne(textStyle: style);

TextStyle _chelaOne(TextStyle style) => GoogleFonts.chelaOne(textStyle: style);

TextStyle _chelseaMarket(TextStyle style) => GoogleFonts.chelseaMarket(textStyle: style);

TextStyle _chenla(TextStyle style) => GoogleFonts.chenla(textStyle: style);

TextStyle _cherish(TextStyle style) => GoogleFonts.cherish(textStyle: style);

TextStyle _cherryBombOne(TextStyle style) => GoogleFonts.cherryBombOne(textStyle: style);

TextStyle _cherryCreamSoda(TextStyle style) => GoogleFonts.cherryCreamSoda(textStyle: style);

TextStyle _cherrySwash(TextStyle style) => GoogleFonts.cherrySwash(textStyle: style);

TextStyle _chewy(TextStyle style) => GoogleFonts.chewy(textStyle: style);

TextStyle _chicle(TextStyle style) => GoogleFonts.chicle(textStyle: style);

TextStyle _chilanka(TextStyle style) => GoogleFonts.chilanka(textStyle: style);

TextStyle _chivo(TextStyle style) => GoogleFonts.chivo(textStyle: style);

TextStyle _chivoMono(TextStyle style) => GoogleFonts.chivoMono(textStyle: style);

TextStyle _chocolateClassicalSans(TextStyle style) => GoogleFonts.chocolateClassicalSans(textStyle: style);

TextStyle _chokokutai(TextStyle style) => GoogleFonts.chokokutai(textStyle: style);

TextStyle _chonburi(TextStyle style) => GoogleFonts.chonburi(textStyle: style);

TextStyle _cinzel(TextStyle style) => GoogleFonts.cinzel(textStyle: style);

TextStyle _cinzelDecorative(TextStyle style) => GoogleFonts.cinzelDecorative(textStyle: style);

TextStyle _clickerScript(TextStyle style) => GoogleFonts.clickerScript(textStyle: style);

TextStyle _climateCrisis(TextStyle style) => GoogleFonts.climateCrisis(textStyle: style);

TextStyle _coda(TextStyle style) => GoogleFonts.coda(textStyle: style);

TextStyle _codystar(TextStyle style) => GoogleFonts.codystar(textStyle: style);

TextStyle _coiny(TextStyle style) => GoogleFonts.coiny(textStyle: style);

TextStyle _combo(TextStyle style) => GoogleFonts.combo(textStyle: style);

TextStyle _comfortaa(TextStyle style) => GoogleFonts.comfortaa(textStyle: style);

TextStyle _comforter(TextStyle style) => GoogleFonts.comforter(textStyle: style);

TextStyle _comforterBrush(TextStyle style) => GoogleFonts.comforterBrush(textStyle: style);

TextStyle _comicNeue(TextStyle style) => GoogleFonts.comicNeue(textStyle: style);

TextStyle _comingSoon(TextStyle style) => GoogleFonts.comingSoon(textStyle: style);

TextStyle _comme(TextStyle style) => GoogleFonts.comme(textStyle: style);

TextStyle _commissioner(TextStyle style) => GoogleFonts.commissioner(textStyle: style);

TextStyle _concertOne(TextStyle style) => GoogleFonts.concertOne(textStyle: style);

TextStyle _condiment(TextStyle style) => GoogleFonts.condiment(textStyle: style);

TextStyle _content(TextStyle style) => GoogleFonts.content(textStyle: style);

TextStyle _contrailOne(TextStyle style) => GoogleFonts.contrailOne(textStyle: style);

TextStyle _convergence(TextStyle style) => GoogleFonts.convergence(textStyle: style);

TextStyle _cookie(TextStyle style) => GoogleFonts.cookie(textStyle: style);

TextStyle _copse(TextStyle style) => GoogleFonts.copse(textStyle: style);

TextStyle _corben(TextStyle style) => GoogleFonts.corben(textStyle: style);

TextStyle _corinthia(TextStyle style) => GoogleFonts.corinthia(textStyle: style);

TextStyle _cormorant(TextStyle style) => GoogleFonts.cormorant(textStyle: style);

TextStyle _cormorantGaramond(TextStyle style) => GoogleFonts.cormorantGaramond(textStyle: style);

TextStyle _cormorantInfant(TextStyle style) => GoogleFonts.cormorantInfant(textStyle: style);

TextStyle _cormorantSc(TextStyle style) => GoogleFonts.cormorantSc(textStyle: style);

TextStyle _cormorantUnicase(TextStyle style) => GoogleFonts.cormorantUnicase(textStyle: style);

TextStyle _cormorantUpright(TextStyle style) => GoogleFonts.cormorantUpright(textStyle: style);

TextStyle _courgette(TextStyle style) => GoogleFonts.courgette(textStyle: style);

TextStyle _courierPrime(TextStyle style) => GoogleFonts.courierPrime(textStyle: style);

TextStyle _cousine(TextStyle style) => GoogleFonts.cousine(textStyle: style);

TextStyle _coustard(TextStyle style) => GoogleFonts.coustard(textStyle: style);

TextStyle _coveredByYourGrace(TextStyle style) => GoogleFonts.coveredByYourGrace(textStyle: style);

TextStyle _craftyGirls(TextStyle style) => GoogleFonts.craftyGirls(textStyle: style);

TextStyle _creepster(TextStyle style) => GoogleFonts.creepster(textStyle: style);

TextStyle _creteRound(TextStyle style) => GoogleFonts.creteRound(textStyle: style);

TextStyle _crimsonPro(TextStyle style) => GoogleFonts.crimsonPro(textStyle: style);

TextStyle _crimsonText(TextStyle style) => GoogleFonts.crimsonText(textStyle: style);

TextStyle _croissantOne(TextStyle style) => GoogleFonts.croissantOne(textStyle: style);

TextStyle _crushed(TextStyle style) => GoogleFonts.crushed(textStyle: style);

TextStyle _cuprum(TextStyle style) => GoogleFonts.cuprum(textStyle: style);

TextStyle _cuteFont(TextStyle style) => GoogleFonts.cuteFont(textStyle: style);

TextStyle _cutive(TextStyle style) => GoogleFonts.cutive(textStyle: style);

TextStyle _cutiveMono(TextStyle style) => GoogleFonts.cutiveMono(textStyle: style);

TextStyle _dmMono(TextStyle style) => GoogleFonts.dmMono(textStyle: style);

TextStyle _dmSans(TextStyle style) => GoogleFonts.dmSans(textStyle: style);

TextStyle _dmSerifDisplay(TextStyle style) => GoogleFonts.dmSerifDisplay(textStyle: style);

TextStyle _dmSerifText(TextStyle style) => GoogleFonts.dmSerifText(textStyle: style);

TextStyle _daiBannaSil(TextStyle style) => GoogleFonts.daiBannaSil(textStyle: style);

TextStyle _damion(TextStyle style) => GoogleFonts.damion(textStyle: style);

TextStyle _dancingScript(TextStyle style) => GoogleFonts.dancingScript(textStyle: style);

TextStyle _danfo(TextStyle style) => GoogleFonts.danfo(textStyle: style);

TextStyle _dangrek(TextStyle style) => GoogleFonts.dangrek(textStyle: style);

TextStyle _darkerGrotesque(TextStyle style) => GoogleFonts.darkerGrotesque(textStyle: style);

TextStyle _darumadropOne(TextStyle style) => GoogleFonts.darumadropOne(textStyle: style);

TextStyle _davidLibre(TextStyle style) => GoogleFonts.davidLibre(textStyle: style);

TextStyle _dawningOfANewDay(TextStyle style) => GoogleFonts.dawningOfANewDay(textStyle: style);

TextStyle _daysOne(TextStyle style) => GoogleFonts.daysOne(textStyle: style);

TextStyle _dekko(TextStyle style) => GoogleFonts.dekko(textStyle: style);

TextStyle _delaGothicOne(TextStyle style) => GoogleFonts.delaGothicOne(textStyle: style);

TextStyle _deliciousHandrawn(TextStyle style) => GoogleFonts.deliciousHandrawn(textStyle: style);

TextStyle _delius(TextStyle style) => GoogleFonts.delius(textStyle: style);

TextStyle _deliusSwashCaps(TextStyle style) => GoogleFonts.deliusSwashCaps(textStyle: style);

TextStyle _deliusUnicase(TextStyle style) => GoogleFonts.deliusUnicase(textStyle: style);

TextStyle _dellaRespira(TextStyle style) => GoogleFonts.dellaRespira(textStyle: style);

TextStyle _denkOne(TextStyle style) => GoogleFonts.denkOne(textStyle: style);

TextStyle _devonshire(TextStyle style) => GoogleFonts.devonshire(textStyle: style);

TextStyle _dhurjati(TextStyle style) => GoogleFonts.dhurjati(textStyle: style);

TextStyle _didactGothic(TextStyle style) => GoogleFonts.didactGothic(textStyle: style);

TextStyle _diphylleia(TextStyle style) => GoogleFonts.diphylleia(textStyle: style);

TextStyle _diplomata(TextStyle style) => GoogleFonts.diplomata(textStyle: style);

TextStyle _diplomataSc(TextStyle style) => GoogleFonts.diplomataSc(textStyle: style);

TextStyle _doHyeon(TextStyle style) => GoogleFonts.doHyeon(textStyle: style);

TextStyle _dokdo(TextStyle style) => GoogleFonts.dokdo(textStyle: style);

TextStyle _domine(TextStyle style) => GoogleFonts.domine(textStyle: style);

TextStyle _donegalOne(TextStyle style) => GoogleFonts.donegalOne(textStyle: style);

TextStyle _dongle(TextStyle style) => GoogleFonts.dongle(textStyle: style);

TextStyle _doppioOne(TextStyle style) => GoogleFonts.doppioOne(textStyle: style);

TextStyle _dorsa(TextStyle style) => GoogleFonts.dorsa(textStyle: style);

TextStyle _dosis(TextStyle style) => GoogleFonts.dosis(textStyle: style);

TextStyle _dotGothic16(TextStyle style) => GoogleFonts.dotGothic16(textStyle: style);

TextStyle _drSugiyama(TextStyle style) => GoogleFonts.drSugiyama(textStyle: style);

TextStyle _duruSans(TextStyle style) => GoogleFonts.duruSans(textStyle: style);

TextStyle _dynaPuff(TextStyle style) => GoogleFonts.dynaPuff(textStyle: style);

TextStyle _dynalight(TextStyle style) => GoogleFonts.dynalight(textStyle: style);

TextStyle _ebGaramond(TextStyle style) => GoogleFonts.ebGaramond(textStyle: style);

TextStyle _eagleLake(TextStyle style) => GoogleFonts.eagleLake(textStyle: style);

TextStyle _eastSeaDokdo(TextStyle style) => GoogleFonts.eastSeaDokdo(textStyle: style);

TextStyle _eater(TextStyle style) => GoogleFonts.eater(textStyle: style);

TextStyle _economica(TextStyle style) => GoogleFonts.economica(textStyle: style);

TextStyle _eczar(TextStyle style) => GoogleFonts.eczar(textStyle: style);

TextStyle _eduAuVicWaNtHand(TextStyle style) => GoogleFonts.eduAuVicWaNtHand(textStyle: style);

TextStyle _eduNswActFoundation(TextStyle style) => GoogleFonts.eduNswActFoundation(textStyle: style);

TextStyle _eduQldBeginner(TextStyle style) => GoogleFonts.eduQldBeginner(textStyle: style);

TextStyle _eduSaBeginner(TextStyle style) => GoogleFonts.eduSaBeginner(textStyle: style);

TextStyle _eduTasBeginner(TextStyle style) => GoogleFonts.eduTasBeginner(textStyle: style);

TextStyle _eduVicWaNtBeginner(TextStyle style) => GoogleFonts.eduVicWaNtBeginner(textStyle: style);

TextStyle _elMessiri(TextStyle style) => GoogleFonts.elMessiri(textStyle: style);

TextStyle _electrolize(TextStyle style) => GoogleFonts.electrolize(textStyle: style);

TextStyle _elsie(TextStyle style) => GoogleFonts.elsie(textStyle: style);

TextStyle _elsieSwashCaps(TextStyle style) => GoogleFonts.elsieSwashCaps(textStyle: style);

TextStyle _emblemaOne(TextStyle style) => GoogleFonts.emblemaOne(textStyle: style);

TextStyle _emilysCandy(TextStyle style) => GoogleFonts.emilysCandy(textStyle: style);

TextStyle _encodeSans(TextStyle style) => GoogleFonts.encodeSans(textStyle: style);

TextStyle _encodeSansSc(TextStyle style) => GoogleFonts.encodeSansSc(textStyle: style);

TextStyle _engagement(TextStyle style) => GoogleFonts.engagement(textStyle: style);

TextStyle _englebert(TextStyle style) => GoogleFonts.englebert(textStyle: style);

TextStyle _enriqueta(TextStyle style) => GoogleFonts.enriqueta(textStyle: style);

TextStyle _ephesis(TextStyle style) => GoogleFonts.ephesis(textStyle: style);

TextStyle _epilogue(TextStyle style) => GoogleFonts.epilogue(textStyle: style);

TextStyle _ericaOne(TextStyle style) => GoogleFonts.ericaOne(textStyle: style);

TextStyle _esteban(TextStyle style) => GoogleFonts.esteban(textStyle: style);

TextStyle _estonia(TextStyle style) => GoogleFonts.estonia(textStyle: style);

TextStyle _euphoriaScript(TextStyle style) => GoogleFonts.euphoriaScript(textStyle: style);

TextStyle _ewert(TextStyle style) => GoogleFonts.ewert(textStyle: style);

TextStyle _exo(TextStyle style) => GoogleFonts.exo(textStyle: style);

TextStyle _exo2(TextStyle style) => GoogleFonts.exo2(textStyle: style);

TextStyle _expletusSans(TextStyle style) => GoogleFonts.expletusSans(textStyle: style);

TextStyle _explora(TextStyle style) => GoogleFonts.explora(textStyle: style);

TextStyle _fahkwang(TextStyle style) => GoogleFonts.fahkwang(textStyle: style);

TextStyle _familjenGrotesk(TextStyle style) => GoogleFonts.familjenGrotesk(textStyle: style);

TextStyle _fanwoodText(TextStyle style) => GoogleFonts.fanwoodText(textStyle: style);

TextStyle _farro(TextStyle style) => GoogleFonts.farro(textStyle: style);

TextStyle _farsan(TextStyle style) => GoogleFonts.farsan(textStyle: style);

TextStyle _fascinate(TextStyle style) => GoogleFonts.fascinate(textStyle: style);

TextStyle _fascinateInline(TextStyle style) => GoogleFonts.fascinateInline(textStyle: style);

TextStyle _fasterOne(TextStyle style) => GoogleFonts.fasterOne(textStyle: style);

TextStyle _fasthand(TextStyle style) => GoogleFonts.fasthand(textStyle: style);

TextStyle _faunaOne(TextStyle style) => GoogleFonts.faunaOne(textStyle: style);

TextStyle _faustina(TextStyle style) => GoogleFonts.faustina(textStyle: style);

TextStyle _federant(TextStyle style) => GoogleFonts.federant(textStyle: style);

TextStyle _federo(TextStyle style) => GoogleFonts.federo(textStyle: style);

TextStyle _felipa(TextStyle style) => GoogleFonts.felipa(textStyle: style);

TextStyle _fenix(TextStyle style) => GoogleFonts.fenix(textStyle: style);

TextStyle _festive(TextStyle style) => GoogleFonts.festive(textStyle: style);

TextStyle _figtree(TextStyle style) => GoogleFonts.figtree(textStyle: style);

TextStyle _fingerPaint(TextStyle style) => GoogleFonts.fingerPaint(textStyle: style);

TextStyle _firaCode(TextStyle style) => GoogleFonts.firaCode(textStyle: style);

TextStyle _firaMono(TextStyle style) => GoogleFonts.firaMono(textStyle: style);

TextStyle _firaSans(TextStyle style) => GoogleFonts.firaSans(textStyle: style);

TextStyle _firaSansCondensed(TextStyle style) => GoogleFonts.firaSansCondensed(textStyle: style);

TextStyle _firaSansExtraCondensed(TextStyle style) => GoogleFonts.firaSansExtraCondensed(textStyle: style);

TextStyle _fjallaOne(TextStyle style) => GoogleFonts.fjallaOne(textStyle: style);

TextStyle _fjordOne(TextStyle style) => GoogleFonts.fjordOne(textStyle: style);

TextStyle _flamenco(TextStyle style) => GoogleFonts.flamenco(textStyle: style);

TextStyle _flavors(TextStyle style) => GoogleFonts.flavors(textStyle: style);

TextStyle _fleurDeLeah(TextStyle style) => GoogleFonts.fleurDeLeah(textStyle: style);

TextStyle _flowBlock(TextStyle style) => GoogleFonts.flowBlock(textStyle: style);

TextStyle _flowCircular(TextStyle style) => GoogleFonts.flowCircular(textStyle: style);

TextStyle _flowRounded(TextStyle style) => GoogleFonts.flowRounded(textStyle: style);

TextStyle _foldit(TextStyle style) => GoogleFonts.foldit(textStyle: style);

TextStyle _fondamento(TextStyle style) => GoogleFonts.fondamento(textStyle: style);

TextStyle _fontdinerSwanky(TextStyle style) => GoogleFonts.fontdinerSwanky(textStyle: style);

TextStyle _forum(TextStyle style) => GoogleFonts.forum(textStyle: style);

TextStyle _fragmentMono(TextStyle style) => GoogleFonts.fragmentMono(textStyle: style);

TextStyle _francoisOne(TextStyle style) => GoogleFonts.francoisOne(textStyle: style);

TextStyle _frankRuhlLibre(TextStyle style) => GoogleFonts.frankRuhlLibre(textStyle: style);

TextStyle _fraunces(TextStyle style) => GoogleFonts.fraunces(textStyle: style);

TextStyle _freckleFace(TextStyle style) => GoogleFonts.freckleFace(textStyle: style);

TextStyle _frederickaTheGreat(TextStyle style) => GoogleFonts.frederickaTheGreat(textStyle: style);

TextStyle _fredoka(TextStyle style) => GoogleFonts.fredoka(textStyle: style);

TextStyle _freehand(TextStyle style) => GoogleFonts.freehand(textStyle: style);

TextStyle _freeman(TextStyle style) => GoogleFonts.freeman(textStyle: style);

TextStyle _fresca(TextStyle style) => GoogleFonts.fresca(textStyle: style);

TextStyle _frijole(TextStyle style) => GoogleFonts.frijole(textStyle: style);

TextStyle _fruktur(TextStyle style) => GoogleFonts.fruktur(textStyle: style);

TextStyle _fugazOne(TextStyle style) => GoogleFonts.fugazOne(textStyle: style);

TextStyle _fuggles(TextStyle style) => GoogleFonts.fuggles(textStyle: style);

TextStyle _fustat(TextStyle style) => GoogleFonts.fustat(textStyle: style);

TextStyle _fuzzyBubbles(TextStyle style) => GoogleFonts.fuzzyBubbles(textStyle: style);

TextStyle _gfsDidot(TextStyle style) => GoogleFonts.gfsDidot(textStyle: style);

TextStyle _gfsNeohellenic(TextStyle style) => GoogleFonts.gfsNeohellenic(textStyle: style);

TextStyle _gaMaamli(TextStyle style) => GoogleFonts.gaMaamli(textStyle: style);

TextStyle _gabarito(TextStyle style) => GoogleFonts.gabarito(textStyle: style);

TextStyle _gabriela(TextStyle style) => GoogleFonts.gabriela(textStyle: style);

TextStyle _gaegu(TextStyle style) => GoogleFonts.gaegu(textStyle: style);

TextStyle _gafata(TextStyle style) => GoogleFonts.gafata(textStyle: style);

TextStyle _gajrajOne(TextStyle style) => GoogleFonts.gajrajOne(textStyle: style);

TextStyle _galada(TextStyle style) => GoogleFonts.galada(textStyle: style);

TextStyle _galdeano(TextStyle style) => GoogleFonts.galdeano(textStyle: style);

TextStyle _galindo(TextStyle style) => GoogleFonts.galindo(textStyle: style);

TextStyle _gamjaFlower(TextStyle style) => GoogleFonts.gamjaFlower(textStyle: style);

TextStyle _gantari(TextStyle style) => GoogleFonts.gantari(textStyle: style);

TextStyle _gasoekOne(TextStyle style) => GoogleFonts.gasoekOne(textStyle: style);

TextStyle _gayathri(TextStyle style) => GoogleFonts.gayathri(textStyle: style);

TextStyle _gelasio(TextStyle style) => GoogleFonts.gelasio(textStyle: style);

TextStyle _gemunuLibre(TextStyle style) => GoogleFonts.gemunuLibre(textStyle: style);

TextStyle _genos(TextStyle style) => GoogleFonts.genos(textStyle: style);

TextStyle _gentiumBookPlus(TextStyle style) => GoogleFonts.gentiumBookPlus(textStyle: style);

TextStyle _gentiumPlus(TextStyle style) => GoogleFonts.gentiumPlus(textStyle: style);

TextStyle _geo(TextStyle style) => GoogleFonts.geo(textStyle: style);

TextStyle _geologica(TextStyle style) => GoogleFonts.geologica(textStyle: style);

TextStyle _georama(TextStyle style) => GoogleFonts.georama(textStyle: style);

TextStyle _geostar(TextStyle style) => GoogleFonts.geostar(textStyle: style);

TextStyle _geostarFill(TextStyle style) => GoogleFonts.geostarFill(textStyle: style);

TextStyle _germaniaOne(TextStyle style) => GoogleFonts.germaniaOne(textStyle: style);

TextStyle _gideonRoman(TextStyle style) => GoogleFonts.gideonRoman(textStyle: style);

TextStyle _gidugu(TextStyle style) => GoogleFonts.gidugu(textStyle: style);

TextStyle _gildaDisplay(TextStyle style) => GoogleFonts.gildaDisplay(textStyle: style);

TextStyle _girassol(TextStyle style) => GoogleFonts.girassol(textStyle: style);

TextStyle _giveYouGlory(TextStyle style) => GoogleFonts.giveYouGlory(textStyle: style);

TextStyle _glassAntiqua(TextStyle style) => GoogleFonts.glassAntiqua(textStyle: style);

TextStyle _glegoo(TextStyle style) => GoogleFonts.glegoo(textStyle: style);

TextStyle _gloock(TextStyle style) => GoogleFonts.gloock(textStyle: style);

TextStyle _gloriaHallelujah(TextStyle style) => GoogleFonts.gloriaHallelujah(textStyle: style);

TextStyle _glory(TextStyle style) => GoogleFonts.glory(textStyle: style);

TextStyle _gluten(TextStyle style) => GoogleFonts.gluten(textStyle: style);

TextStyle _goblinOne(TextStyle style) => GoogleFonts.goblinOne(textStyle: style);

TextStyle _gochiHand(TextStyle style) => GoogleFonts.gochiHand(textStyle: style);

TextStyle _goldman(TextStyle style) => GoogleFonts.goldman(textStyle: style);

TextStyle _golosText(TextStyle style) => GoogleFonts.golosText(textStyle: style);

TextStyle _gorditas(TextStyle style) => GoogleFonts.gorditas(textStyle: style);

TextStyle _gothicA1(TextStyle style) => GoogleFonts.gothicA1(textStyle: style);

TextStyle _gotu(TextStyle style) => GoogleFonts.gotu(textStyle: style);

TextStyle _goudyBookletter1911(TextStyle style) => GoogleFonts.goudyBookletter1911(textStyle: style);

TextStyle _gowunBatang(TextStyle style) => GoogleFonts.gowunBatang(textStyle: style);

TextStyle _gowunDodum(TextStyle style) => GoogleFonts.gowunDodum(textStyle: style);

TextStyle _graduate(TextStyle style) => GoogleFonts.graduate(textStyle: style);

TextStyle _grandHotel(TextStyle style) => GoogleFonts.grandHotel(textStyle: style);

TextStyle _grandifloraOne(TextStyle style) => GoogleFonts.grandifloraOne(textStyle: style);

TextStyle _grandstander(TextStyle style) => GoogleFonts.grandstander(textStyle: style);

TextStyle _grapeNuts(TextStyle style) => GoogleFonts.grapeNuts(textStyle: style);

TextStyle _gravitasOne(TextStyle style) => GoogleFonts.gravitasOne(textStyle: style);

TextStyle _greatVibes(TextStyle style) => GoogleFonts.greatVibes(textStyle: style);

TextStyle _grechenFuemen(TextStyle style) => GoogleFonts.grechenFuemen(textStyle: style);

TextStyle _grenze(TextStyle style) => GoogleFonts.grenze(textStyle: style);

TextStyle _grenzeGotisch(TextStyle style) => GoogleFonts.grenzeGotisch(textStyle: style);

TextStyle _greyQo(TextStyle style) => GoogleFonts.greyQo(textStyle: style);

TextStyle _griffy(TextStyle style) => GoogleFonts.griffy(textStyle: style);

TextStyle _gruppo(TextStyle style) => GoogleFonts.gruppo(textStyle: style);

TextStyle _gudea(TextStyle style) => GoogleFonts.gudea(textStyle: style);

TextStyle _gugi(TextStyle style) => GoogleFonts.gugi(textStyle: style);

TextStyle _gulzar(TextStyle style) => GoogleFonts.gulzar(textStyle: style);

TextStyle _gupter(TextStyle style) => GoogleFonts.gupter(textStyle: style);

TextStyle _gurajada(TextStyle style) => GoogleFonts.gurajada(textStyle: style);

TextStyle _gwendolyn(TextStyle style) => GoogleFonts.gwendolyn(textStyle: style);

TextStyle _habibi(TextStyle style) => GoogleFonts.habibi(textStyle: style);

TextStyle _hachiMaruPop(TextStyle style) => GoogleFonts.hachiMaruPop(textStyle: style);

TextStyle _hahmlet(TextStyle style) => GoogleFonts.hahmlet(textStyle: style);

TextStyle _halant(TextStyle style) => GoogleFonts.halant(textStyle: style);

TextStyle _hammersmithOne(TextStyle style) => GoogleFonts.hammersmithOne(textStyle: style);

TextStyle _hanalei(TextStyle style) => GoogleFonts.hanalei(textStyle: style);

TextStyle _hanaleiFill(TextStyle style) => GoogleFonts.hanaleiFill(textStyle: style);

TextStyle _handjet(TextStyle style) => GoogleFonts.handjet(textStyle: style);

TextStyle _handlee(TextStyle style) => GoogleFonts.handlee(textStyle: style);

TextStyle _hankenGrotesk(TextStyle style) => GoogleFonts.hankenGrotesk(textStyle: style);

TextStyle _hanuman(TextStyle style) => GoogleFonts.hanuman(textStyle: style);

TextStyle _happyMonkey(TextStyle style) => GoogleFonts.happyMonkey(textStyle: style);

TextStyle _harmattan(TextStyle style) => GoogleFonts.harmattan(textStyle: style);

TextStyle _headlandOne(TextStyle style) => GoogleFonts.headlandOne(textStyle: style);

TextStyle _hedvigLettersSans(TextStyle style) => GoogleFonts.hedvigLettersSans(textStyle: style);

TextStyle _hedvigLettersSerif(TextStyle style) => GoogleFonts.hedvigLettersSerif(textStyle: style);

TextStyle _heebo(TextStyle style) => GoogleFonts.heebo(textStyle: style);

TextStyle _hennyPenny(TextStyle style) => GoogleFonts.hennyPenny(textStyle: style);

TextStyle _heptaSlab(TextStyle style) => GoogleFonts.heptaSlab(textStyle: style);

TextStyle _herrVonMuellerhoff(TextStyle style) => GoogleFonts.herrVonMuellerhoff(textStyle: style);

TextStyle _hiMelody(TextStyle style) => GoogleFonts.hiMelody(textStyle: style);

TextStyle _hinaMincho(TextStyle style) => GoogleFonts.hinaMincho(textStyle: style);

TextStyle _hind(TextStyle style) => GoogleFonts.hind(textStyle: style);

TextStyle _hindGuntur(TextStyle style) => GoogleFonts.hindGuntur(textStyle: style);

TextStyle _hindMadurai(TextStyle style) => GoogleFonts.hindMadurai(textStyle: style);

TextStyle _hindSiliguri(TextStyle style) => GoogleFonts.hindSiliguri(textStyle: style);

TextStyle _hindVadodara(TextStyle style) => GoogleFonts.hindVadodara(textStyle: style);

TextStyle _holtwoodOneSc(TextStyle style) => GoogleFonts.holtwoodOneSc(textStyle: style);

TextStyle _homemadeApple(TextStyle style) => GoogleFonts.homemadeApple(textStyle: style);

TextStyle _homenaje(TextStyle style) => GoogleFonts.homenaje(textStyle: style);

TextStyle _honk(TextStyle style) => GoogleFonts.honk(textStyle: style);

TextStyle _hubballi(TextStyle style) => GoogleFonts.hubballi(textStyle: style);

TextStyle _hurricane(TextStyle style) => GoogleFonts.hurricane(textStyle: style);

TextStyle _ibmPlexMono(TextStyle style) => GoogleFonts.ibmPlexMono(textStyle: style);

TextStyle _ibmPlexSans(TextStyle style) => GoogleFonts.ibmPlexSans(textStyle: style);

TextStyle _ibmPlexSansArabic(TextStyle style) => GoogleFonts.ibmPlexSansArabic(textStyle: style);

TextStyle _ibmPlexSansDevanagari(TextStyle style) => GoogleFonts.ibmPlexSansDevanagari(textStyle: style);

TextStyle _ibmPlexSansHebrew(TextStyle style) => GoogleFonts.ibmPlexSansHebrew(textStyle: style);

TextStyle _ibmPlexSansJp(TextStyle style) => GoogleFonts.ibmPlexSansJp(textStyle: style);

TextStyle _ibmPlexSansKr(TextStyle style) => GoogleFonts.ibmPlexSansKr(textStyle: style);

TextStyle _ibmPlexSansThai(TextStyle style) => GoogleFonts.ibmPlexSansThai(textStyle: style);

TextStyle _ibmPlexSansThaiLooped(TextStyle style) => GoogleFonts.ibmPlexSansThaiLooped(textStyle: style);

TextStyle _ibmPlexSerif(TextStyle style) => GoogleFonts.ibmPlexSerif(textStyle: style);

TextStyle _imFellDwPica(TextStyle style) => GoogleFonts.imFellDwPica(textStyle: style);

TextStyle _imFellDwPicaSc(TextStyle style) => GoogleFonts.imFellDwPicaSc(textStyle: style);

TextStyle _imFellDoublePica(TextStyle style) => GoogleFonts.imFellDoublePica(textStyle: style);

TextStyle _imFellDoublePicaSc(TextStyle style) => GoogleFonts.imFellDoublePicaSc(textStyle: style);

TextStyle _imFellEnglish(TextStyle style) => GoogleFonts.imFellEnglish(textStyle: style);

TextStyle _imFellEnglishSc(TextStyle style) => GoogleFonts.imFellEnglishSc(textStyle: style);

TextStyle _imFellFrenchCanon(TextStyle style) => GoogleFonts.imFellFrenchCanon(textStyle: style);

TextStyle _imFellFrenchCanonSc(TextStyle style) => GoogleFonts.imFellFrenchCanonSc(textStyle: style);

TextStyle _imFellGreatPrimer(TextStyle style) => GoogleFonts.imFellGreatPrimer(textStyle: style);

TextStyle _imFellGreatPrimerSc(TextStyle style) => GoogleFonts.imFellGreatPrimerSc(textStyle: style);

TextStyle _ibarraRealNova(TextStyle style) => GoogleFonts.ibarraRealNova(textStyle: style);

TextStyle _iceberg(TextStyle style) => GoogleFonts.iceberg(textStyle: style);

TextStyle _iceland(TextStyle style) => GoogleFonts.iceland(textStyle: style);

TextStyle _imbue(TextStyle style) => GoogleFonts.imbue(textStyle: style);

TextStyle _imperialScript(TextStyle style) => GoogleFonts.imperialScript(textStyle: style);

TextStyle _imprima(TextStyle style) => GoogleFonts.imprima(textStyle: style);

TextStyle _inclusiveSans(TextStyle style) => GoogleFonts.inclusiveSans(textStyle: style);

TextStyle _inconsolata(TextStyle style) => GoogleFonts.inconsolata(textStyle: style);

TextStyle _inder(TextStyle style) => GoogleFonts.inder(textStyle: style);

TextStyle _indieFlower(TextStyle style) => GoogleFonts.indieFlower(textStyle: style);

TextStyle _ingridDarling(TextStyle style) => GoogleFonts.ingridDarling(textStyle: style);

TextStyle _inika(TextStyle style) => GoogleFonts.inika(textStyle: style);

TextStyle _inknutAntiqua(TextStyle style) => GoogleFonts.inknutAntiqua(textStyle: style);

TextStyle _inriaSans(TextStyle style) => GoogleFonts.inriaSans(textStyle: style);

TextStyle _inriaSerif(TextStyle style) => GoogleFonts.inriaSerif(textStyle: style);

TextStyle _inspiration(TextStyle style) => GoogleFonts.inspiration(textStyle: style);

TextStyle _instrumentSans(TextStyle style) => GoogleFonts.instrumentSans(textStyle: style);

TextStyle _instrumentSerif(TextStyle style) => GoogleFonts.instrumentSerif(textStyle: style);

TextStyle _inter(TextStyle style) => GoogleFonts.inter(textStyle: style);

TextStyle _interTight(TextStyle style) => GoogleFonts.interTight(textStyle: style);

TextStyle _irishGrover(TextStyle style) => GoogleFonts.irishGrover(textStyle: style);

TextStyle _islandMoments(TextStyle style) => GoogleFonts.islandMoments(textStyle: style);

TextStyle _istokWeb(TextStyle style) => GoogleFonts.istokWeb(textStyle: style);

TextStyle _italiana(TextStyle style) => GoogleFonts.italiana(textStyle: style);

TextStyle _italianno(TextStyle style) => GoogleFonts.italianno(textStyle: style);

TextStyle _itim(TextStyle style) => GoogleFonts.itim(textStyle: style);

TextStyle _jacquard12(TextStyle style) => GoogleFonts.jacquard12(textStyle: style);

TextStyle _jacquard12Charted(TextStyle style) => GoogleFonts.jacquard12Charted(textStyle: style);

TextStyle _jacquard24(TextStyle style) => GoogleFonts.jacquard24(textStyle: style);

TextStyle _jacquard24Charted(TextStyle style) => GoogleFonts.jacquard24Charted(textStyle: style);

TextStyle _jacquardaBastarda9(TextStyle style) => GoogleFonts.jacquardaBastarda9(textStyle: style);

TextStyle _jacquardaBastarda9Charted(TextStyle style) => GoogleFonts.jacquardaBastarda9Charted(textStyle: style);

TextStyle _jacquesFrancois(TextStyle style) => GoogleFonts.jacquesFrancois(textStyle: style);

TextStyle _jacquesFrancoisShadow(TextStyle style) => GoogleFonts.jacquesFrancoisShadow(textStyle: style);

TextStyle _jaini(TextStyle style) => GoogleFonts.jaini(textStyle: style);

TextStyle _jainiPurva(TextStyle style) => GoogleFonts.jainiPurva(textStyle: style);

TextStyle _jaldi(TextStyle style) => GoogleFonts.jaldi(textStyle: style);

TextStyle _jaro(TextStyle style) => GoogleFonts.jaro(textStyle: style);

TextStyle _jersey10(TextStyle style) => GoogleFonts.jersey10(textStyle: style);

TextStyle _jersey10Charted(TextStyle style) => GoogleFonts.jersey10Charted(textStyle: style);

TextStyle _jersey15(TextStyle style) => GoogleFonts.jersey15(textStyle: style);

TextStyle _jersey15Charted(TextStyle style) => GoogleFonts.jersey15Charted(textStyle: style);

TextStyle _jersey20(TextStyle style) => GoogleFonts.jersey20(textStyle: style);

TextStyle _jersey20Charted(TextStyle style) => GoogleFonts.jersey20Charted(textStyle: style);

TextStyle _jersey25(TextStyle style) => GoogleFonts.jersey25(textStyle: style);

TextStyle _jersey25Charted(TextStyle style) => GoogleFonts.jersey25Charted(textStyle: style);

TextStyle _jetBrainsMono(TextStyle style) => GoogleFonts.jetBrainsMono(textStyle: style);

TextStyle _jimNightshade(TextStyle style) => GoogleFonts.jimNightshade(textStyle: style);

TextStyle _joan(TextStyle style) => GoogleFonts.joan(textStyle: style);

TextStyle _jockeyOne(TextStyle style) => GoogleFonts.jockeyOne(textStyle: style);

TextStyle _jollyLodger(TextStyle style) => GoogleFonts.jollyLodger(textStyle: style);

TextStyle _jomhuria(TextStyle style) => GoogleFonts.jomhuria(textStyle: style);

TextStyle _jomolhari(TextStyle style) => GoogleFonts.jomolhari(textStyle: style);

TextStyle _josefinSans(TextStyle style) => GoogleFonts.josefinSans(textStyle: style);

TextStyle _josefinSlab(TextStyle style) => GoogleFonts.josefinSlab(textStyle: style);

TextStyle _jost(TextStyle style) => GoogleFonts.jost(textStyle: style);

TextStyle _jotiOne(TextStyle style) => GoogleFonts.jotiOne(textStyle: style);

TextStyle _jua(TextStyle style) => GoogleFonts.jua(textStyle: style);

TextStyle _judson(TextStyle style) => GoogleFonts.judson(textStyle: style);

TextStyle _julee(TextStyle style) => GoogleFonts.julee(textStyle: style);

TextStyle _juliusSansOne(TextStyle style) => GoogleFonts.juliusSansOne(textStyle: style);

TextStyle _junge(TextStyle style) => GoogleFonts.junge(textStyle: style);

TextStyle _jura(TextStyle style) => GoogleFonts.jura(textStyle: style);

TextStyle _justAnotherHand(TextStyle style) => GoogleFonts.justAnotherHand(textStyle: style);

TextStyle _justMeAgainDownHere(TextStyle style) => GoogleFonts.justMeAgainDownHere(textStyle: style);

TextStyle _k2d(TextStyle style) => GoogleFonts.k2d(textStyle: style);

TextStyle _kablammo(TextStyle style) => GoogleFonts.kablammo(textStyle: style);

TextStyle _kadwa(TextStyle style) => GoogleFonts.kadwa(textStyle: style);

TextStyle _kaiseiDecol(TextStyle style) => GoogleFonts.kaiseiDecol(textStyle: style);

TextStyle _kaiseiHarunoUmi(TextStyle style) => GoogleFonts.kaiseiHarunoUmi(textStyle: style);

TextStyle _kaiseiOpti(TextStyle style) => GoogleFonts.kaiseiOpti(textStyle: style);

TextStyle _kaiseiTokumin(TextStyle style) => GoogleFonts.kaiseiTokumin(textStyle: style);

TextStyle _kalam(TextStyle style) => GoogleFonts.kalam(textStyle: style);

TextStyle _kalnia(TextStyle style) => GoogleFonts.kalnia(textStyle: style);

TextStyle _kalniaGlaze(TextStyle style) => GoogleFonts.kalniaGlaze(textStyle: style);

TextStyle _kameron(TextStyle style) => GoogleFonts.kameron(textStyle: style);

TextStyle _kanit(TextStyle style) => GoogleFonts.kanit(textStyle: style);

TextStyle _kantumruyPro(TextStyle style) => GoogleFonts.kantumruyPro(textStyle: style);

TextStyle _karantina(TextStyle style) => GoogleFonts.karantina(textStyle: style);

TextStyle _karla(TextStyle style) => GoogleFonts.karla(textStyle: style);

TextStyle _karma(TextStyle style) => GoogleFonts.karma(textStyle: style);

TextStyle _katibeh(TextStyle style) => GoogleFonts.katibeh(textStyle: style);

TextStyle _kaushanScript(TextStyle style) => GoogleFonts.kaushanScript(textStyle: style);

TextStyle _kavivanar(TextStyle style) => GoogleFonts.kavivanar(textStyle: style);

TextStyle _kavoon(TextStyle style) => GoogleFonts.kavoon(textStyle: style);

TextStyle _kayPhoDu(TextStyle style) => GoogleFonts.kayPhoDu(textStyle: style);

TextStyle _kdamThmorPro(TextStyle style) => GoogleFonts.kdamThmorPro(textStyle: style);

TextStyle _keaniaOne(TextStyle style) => GoogleFonts.keaniaOne(textStyle: style);

TextStyle _kellySlab(TextStyle style) => GoogleFonts.kellySlab(textStyle: style);

TextStyle _kenia(TextStyle style) => GoogleFonts.kenia(textStyle: style);

TextStyle _khand(TextStyle style) => GoogleFonts.khand(textStyle: style);

TextStyle _khmer(TextStyle style) => GoogleFonts.khmer(textStyle: style);

TextStyle _khula(TextStyle style) => GoogleFonts.khula(textStyle: style);

TextStyle _kings(TextStyle style) => GoogleFonts.kings(textStyle: style);

TextStyle _kirangHaerang(TextStyle style) => GoogleFonts.kirangHaerang(textStyle: style);

TextStyle _kiteOne(TextStyle style) => GoogleFonts.kiteOne(textStyle: style);

TextStyle _kiwiMaru(TextStyle style) => GoogleFonts.kiwiMaru(textStyle: style);

TextStyle _kleeOne(TextStyle style) => GoogleFonts.kleeOne(textStyle: style);

TextStyle _knewave(TextStyle style) => GoogleFonts.knewave(textStyle: style);

TextStyle _koHo(TextStyle style) => GoogleFonts.koHo(textStyle: style);

TextStyle _kodchasan(TextStyle style) => GoogleFonts.kodchasan(textStyle: style);

TextStyle _kodeMono(TextStyle style) => GoogleFonts.kodeMono(textStyle: style);

TextStyle _kohSantepheap(TextStyle style) => GoogleFonts.kohSantepheap(textStyle: style);

TextStyle _kolkerBrush(TextStyle style) => GoogleFonts.kolkerBrush(textStyle: style);

TextStyle _konkhmerSleokchher(TextStyle style) => GoogleFonts.konkhmerSleokchher(textStyle: style);

TextStyle _kosugi(TextStyle style) => GoogleFonts.kosugi(textStyle: style);

TextStyle _kosugiMaru(TextStyle style) => GoogleFonts.kosugiMaru(textStyle: style);

TextStyle _kottaOne(TextStyle style) => GoogleFonts.kottaOne(textStyle: style);

TextStyle _koulen(TextStyle style) => GoogleFonts.koulen(textStyle: style);

TextStyle _kranky(TextStyle style) => GoogleFonts.kranky(textStyle: style);

TextStyle _kreon(TextStyle style) => GoogleFonts.kreon(textStyle: style);

TextStyle _kristi(TextStyle style) => GoogleFonts.kristi(textStyle: style);

TextStyle _kronaOne(TextStyle style) => GoogleFonts.kronaOne(textStyle: style);

TextStyle _krub(TextStyle style) => GoogleFonts.krub(textStyle: style);

TextStyle _kufam(TextStyle style) => GoogleFonts.kufam(textStyle: style);

TextStyle _kulimPark(TextStyle style) => GoogleFonts.kulimPark(textStyle: style);

TextStyle _kumarOne(TextStyle style) => GoogleFonts.kumarOne(textStyle: style);

TextStyle _kumarOneOutline(TextStyle style) => GoogleFonts.kumarOneOutline(textStyle: style);

TextStyle _kumbhSans(TextStyle style) => GoogleFonts.kumbhSans(textStyle: style);

TextStyle _kurale(TextStyle style) => GoogleFonts.kurale(textStyle: style);

TextStyle _lxgwWenKaiMonoTc(TextStyle style) => GoogleFonts.lxgwWenKaiMonoTc(textStyle: style);

TextStyle _lxgwWenKaiTc(TextStyle style) => GoogleFonts.lxgwWenKaiTc(textStyle: style);

TextStyle _laBelleAurore(TextStyle style) => GoogleFonts.laBelleAurore(textStyle: style);

TextStyle _labrada(TextStyle style) => GoogleFonts.labrada(textStyle: style);

TextStyle _lacquer(TextStyle style) => GoogleFonts.lacquer(textStyle: style);

TextStyle _laila(TextStyle style) => GoogleFonts.laila(textStyle: style);

TextStyle _lakkiReddy(TextStyle style) => GoogleFonts.lakkiReddy(textStyle: style);

TextStyle _lalezar(TextStyle style) => GoogleFonts.lalezar(textStyle: style);

TextStyle _lancelot(TextStyle style) => GoogleFonts.lancelot(textStyle: style);

TextStyle _langar(TextStyle style) => GoogleFonts.langar(textStyle: style);

TextStyle _lateef(TextStyle style) => GoogleFonts.lateef(textStyle: style);

TextStyle _lato(TextStyle style) => GoogleFonts.lato(textStyle: style);

TextStyle _lavishlyYours(TextStyle style) => GoogleFonts.lavishlyYours(textStyle: style);

TextStyle _leagueGothic(TextStyle style) => GoogleFonts.leagueGothic(textStyle: style);

TextStyle _leagueScript(TextStyle style) => GoogleFonts.leagueScript(textStyle: style);

TextStyle _leagueSpartan(TextStyle style) => GoogleFonts.leagueSpartan(textStyle: style);

TextStyle _leckerliOne(TextStyle style) => GoogleFonts.leckerliOne(textStyle: style);

TextStyle _ledger(TextStyle style) => GoogleFonts.ledger(textStyle: style);

TextStyle _lekton(TextStyle style) => GoogleFonts.lekton(textStyle: style);

TextStyle _lemon(TextStyle style) => GoogleFonts.lemon(textStyle: style);

TextStyle _lemonada(TextStyle style) => GoogleFonts.lemonada(textStyle: style);

TextStyle _lexend(TextStyle style) => GoogleFonts.lexend(textStyle: style);

TextStyle _lexendDeca(TextStyle style) => GoogleFonts.lexendDeca(textStyle: style);

TextStyle _lexendExa(TextStyle style) => GoogleFonts.lexendExa(textStyle: style);

TextStyle _lexendGiga(TextStyle style) => GoogleFonts.lexendGiga(textStyle: style);

TextStyle _lexendMega(TextStyle style) => GoogleFonts.lexendMega(textStyle: style);

TextStyle _lexendPeta(TextStyle style) => GoogleFonts.lexendPeta(textStyle: style);

TextStyle _lexendTera(TextStyle style) => GoogleFonts.lexendTera(textStyle: style);

TextStyle _lexendZetta(TextStyle style) => GoogleFonts.lexendZetta(textStyle: style);

TextStyle _libreBarcode128(TextStyle style) => GoogleFonts.libreBarcode128(textStyle: style);

TextStyle _libreBarcode128Text(TextStyle style) => GoogleFonts.libreBarcode128Text(textStyle: style);

TextStyle _libreBarcode39(TextStyle style) => GoogleFonts.libreBarcode39(textStyle: style);

TextStyle _libreBarcode39Extended(TextStyle style) => GoogleFonts.libreBarcode39Extended(textStyle: style);

TextStyle _libreBarcode39ExtendedText(TextStyle style) => GoogleFonts.libreBarcode39ExtendedText(textStyle: style);

TextStyle _libreBarcode39Text(TextStyle style) => GoogleFonts.libreBarcode39Text(textStyle: style);

TextStyle _libreBarcodeEan13Text(TextStyle style) => GoogleFonts.libreBarcodeEan13Text(textStyle: style);

TextStyle _libreBaskerville(TextStyle style) => GoogleFonts.libreBaskerville(textStyle: style);

TextStyle _libreBodoni(TextStyle style) => GoogleFonts.libreBodoni(textStyle: style);

TextStyle _libreCaslonDisplay(TextStyle style) => GoogleFonts.libreCaslonDisplay(textStyle: style);

TextStyle _libreCaslonText(TextStyle style) => GoogleFonts.libreCaslonText(textStyle: style);

TextStyle _libreFranklin(TextStyle style) => GoogleFonts.libreFranklin(textStyle: style);

TextStyle _licorice(TextStyle style) => GoogleFonts.licorice(textStyle: style);

TextStyle _lifeSavers(TextStyle style) => GoogleFonts.lifeSavers(textStyle: style);

TextStyle _lilitaOne(TextStyle style) => GoogleFonts.lilitaOne(textStyle: style);

TextStyle _lilyScriptOne(TextStyle style) => GoogleFonts.lilyScriptOne(textStyle: style);

TextStyle _limelight(TextStyle style) => GoogleFonts.limelight(textStyle: style);

TextStyle _lindenHill(TextStyle style) => GoogleFonts.lindenHill(textStyle: style);

TextStyle _linefont(TextStyle style) => GoogleFonts.linefont(textStyle: style);

TextStyle _lisuBosa(TextStyle style) => GoogleFonts.lisuBosa(textStyle: style);

TextStyle _literata(TextStyle style) => GoogleFonts.literata(textStyle: style);

TextStyle _liuJianMaoCao(TextStyle style) => GoogleFonts.liuJianMaoCao(textStyle: style);

TextStyle _livvic(TextStyle style) => GoogleFonts.livvic(textStyle: style);

TextStyle _lobster(TextStyle style) => GoogleFonts.lobster(textStyle: style);

TextStyle _lobsterTwo(TextStyle style) => GoogleFonts.lobsterTwo(textStyle: style);

TextStyle _londrinaOutline(TextStyle style) => GoogleFonts.londrinaOutline(textStyle: style);

TextStyle _londrinaShadow(TextStyle style) => GoogleFonts.londrinaShadow(textStyle: style);

TextStyle _londrinaSketch(TextStyle style) => GoogleFonts.londrinaSketch(textStyle: style);

TextStyle _londrinaSolid(TextStyle style) => GoogleFonts.londrinaSolid(textStyle: style);

TextStyle _longCang(TextStyle style) => GoogleFonts.longCang(textStyle: style);

TextStyle _lora(TextStyle style) => GoogleFonts.lora(textStyle: style);

TextStyle _loveLight(TextStyle style) => GoogleFonts.loveLight(textStyle: style);

TextStyle _loveYaLikeASister(TextStyle style) => GoogleFonts.loveYaLikeASister(textStyle: style);

TextStyle _lovedByTheKing(TextStyle style) => GoogleFonts.lovedByTheKing(textStyle: style);

TextStyle _loversQuarrel(TextStyle style) => GoogleFonts.loversQuarrel(textStyle: style);

TextStyle _luckiestGuy(TextStyle style) => GoogleFonts.luckiestGuy(textStyle: style);

TextStyle _lugrasimo(TextStyle style) => GoogleFonts.lugrasimo(textStyle: style);

TextStyle _lumanosimo(TextStyle style) => GoogleFonts.lumanosimo(textStyle: style);

TextStyle _lunasima(TextStyle style) => GoogleFonts.lunasima(textStyle: style);

TextStyle _lusitana(TextStyle style) => GoogleFonts.lusitana(textStyle: style);

TextStyle _lustria(TextStyle style) => GoogleFonts.lustria(textStyle: style);

TextStyle _luxuriousRoman(TextStyle style) => GoogleFonts.luxuriousRoman(textStyle: style);

TextStyle _luxuriousScript(TextStyle style) => GoogleFonts.luxuriousScript(textStyle: style);

TextStyle _mPlus1(TextStyle style) => GoogleFonts.mPlus1(textStyle: style);

TextStyle _mPlus1Code(TextStyle style) => GoogleFonts.mPlus1Code(textStyle: style);

TextStyle _mPlus1p(TextStyle style) => GoogleFonts.mPlus1p(textStyle: style);

TextStyle _mPlus2(TextStyle style) => GoogleFonts.mPlus2(textStyle: style);

TextStyle _mPlusCodeLatin(TextStyle style) => GoogleFonts.mPlusCodeLatin(textStyle: style);

TextStyle _mPlusRounded1c(TextStyle style) => GoogleFonts.mPlusRounded1c(textStyle: style);

TextStyle _maShanZheng(TextStyle style) => GoogleFonts.maShanZheng(textStyle: style);

TextStyle _macondo(TextStyle style) => GoogleFonts.macondo(textStyle: style);

TextStyle _macondoSwashCaps(TextStyle style) => GoogleFonts.macondoSwashCaps(textStyle: style);

TextStyle _mada(TextStyle style) => GoogleFonts.mada(textStyle: style);

TextStyle _madimiOne(TextStyle style) => GoogleFonts.madimiOne(textStyle: style);

TextStyle _magra(TextStyle style) => GoogleFonts.magra(textStyle: style);

TextStyle _maidenOrange(TextStyle style) => GoogleFonts.maidenOrange(textStyle: style);

TextStyle _maitree(TextStyle style) => GoogleFonts.maitree(textStyle: style);

TextStyle _majorMonoDisplay(TextStyle style) => GoogleFonts.majorMonoDisplay(textStyle: style);

TextStyle _mako(TextStyle style) => GoogleFonts.mako(textStyle: style);

TextStyle _mali(TextStyle style) => GoogleFonts.mali(textStyle: style);

TextStyle _mallanna(TextStyle style) => GoogleFonts.mallanna(textStyle: style);

TextStyle _maname(TextStyle style) => GoogleFonts.maname(textStyle: style);

TextStyle _mandali(TextStyle style) => GoogleFonts.mandali(textStyle: style);

TextStyle _manjari(TextStyle style) => GoogleFonts.manjari(textStyle: style);

TextStyle _manrope(TextStyle style) => GoogleFonts.manrope(textStyle: style);

TextStyle _mansalva(TextStyle style) => GoogleFonts.mansalva(textStyle: style);

TextStyle _manuale(TextStyle style) => GoogleFonts.manuale(textStyle: style);

TextStyle _marcellus(TextStyle style) => GoogleFonts.marcellus(textStyle: style);

TextStyle _marcellusSc(TextStyle style) => GoogleFonts.marcellusSc(textStyle: style);

TextStyle _marckScript(TextStyle style) => GoogleFonts.marckScript(textStyle: style);

TextStyle _margarine(TextStyle style) => GoogleFonts.margarine(textStyle: style);

TextStyle _marhey(TextStyle style) => GoogleFonts.marhey(textStyle: style);

TextStyle _markaziText(TextStyle style) => GoogleFonts.markaziText(textStyle: style);

TextStyle _markoOne(TextStyle style) => GoogleFonts.markoOne(textStyle: style);

TextStyle _marmelad(TextStyle style) => GoogleFonts.marmelad(textStyle: style);

TextStyle _martel(TextStyle style) => GoogleFonts.martel(textStyle: style);

TextStyle _martelSans(TextStyle style) => GoogleFonts.martelSans(textStyle: style);

TextStyle _martianMono(TextStyle style) => GoogleFonts.martianMono(textStyle: style);

TextStyle _marvel(TextStyle style) => GoogleFonts.marvel(textStyle: style);

TextStyle _mate(TextStyle style) => GoogleFonts.mate(textStyle: style);

TextStyle _mateSc(TextStyle style) => GoogleFonts.mateSc(textStyle: style);

TextStyle _mavenPro(TextStyle style) => GoogleFonts.mavenPro(textStyle: style);

TextStyle _mcLaren(TextStyle style) => GoogleFonts.mcLaren(textStyle: style);

TextStyle _meaCulpa(TextStyle style) => GoogleFonts.meaCulpa(textStyle: style);

TextStyle _meddon(TextStyle style) => GoogleFonts.meddon(textStyle: style);

TextStyle _medievalSharp(TextStyle style) => GoogleFonts.medievalSharp(textStyle: style);

TextStyle _medulaOne(TextStyle style) => GoogleFonts.medulaOne(textStyle: style);

TextStyle _meeraInimai(TextStyle style) => GoogleFonts.meeraInimai(textStyle: style);

TextStyle _megrim(TextStyle style) => GoogleFonts.megrim(textStyle: style);

TextStyle _meieScript(TextStyle style) => GoogleFonts.meieScript(textStyle: style);

TextStyle _meowScript(TextStyle style) => GoogleFonts.meowScript(textStyle: style);

TextStyle _merienda(TextStyle style) => GoogleFonts.merienda(textStyle: style);

TextStyle _merriweather(TextStyle style) => GoogleFonts.merriweather(textStyle: style);

TextStyle _merriweatherSans(TextStyle style) => GoogleFonts.merriweatherSans(textStyle: style);

TextStyle _metal(TextStyle style) => GoogleFonts.metal(textStyle: style);

TextStyle _metalMania(TextStyle style) => GoogleFonts.metalMania(textStyle: style);

TextStyle _metamorphous(TextStyle style) => GoogleFonts.metamorphous(textStyle: style);

TextStyle _metrophobic(TextStyle style) => GoogleFonts.metrophobic(textStyle: style);

TextStyle _michroma(TextStyle style) => GoogleFonts.michroma(textStyle: style);

TextStyle _micro5(TextStyle style) => GoogleFonts.micro5(textStyle: style);

TextStyle _micro5Charted(TextStyle style) => GoogleFonts.micro5Charted(textStyle: style);

TextStyle _milonga(TextStyle style) => GoogleFonts.milonga(textStyle: style);

TextStyle _miltonian(TextStyle style) => GoogleFonts.miltonian(textStyle: style);

TextStyle _miltonianTattoo(TextStyle style) => GoogleFonts.miltonianTattoo(textStyle: style);

TextStyle _mina(TextStyle style) => GoogleFonts.mina(textStyle: style);

TextStyle _mingzat(TextStyle style) => GoogleFonts.mingzat(textStyle: style);

TextStyle _miniver(TextStyle style) => GoogleFonts.miniver(textStyle: style);

TextStyle _miriamLibre(TextStyle style) => GoogleFonts.miriamLibre(textStyle: style);

TextStyle _mirza(TextStyle style) => GoogleFonts.mirza(textStyle: style);

TextStyle _missFajardose(TextStyle style) => GoogleFonts.missFajardose(textStyle: style);

TextStyle _mitr(TextStyle style) => GoogleFonts.mitr(textStyle: style);

TextStyle _mochiyPopOne(TextStyle style) => GoogleFonts.mochiyPopOne(textStyle: style);

TextStyle _mochiyPopPOne(TextStyle style) => GoogleFonts.mochiyPopPOne(textStyle: style);

TextStyle _modak(TextStyle style) => GoogleFonts.modak(textStyle: style);

TextStyle _modernAntiqua(TextStyle style) => GoogleFonts.modernAntiqua(textStyle: style);

TextStyle _mogra(TextStyle style) => GoogleFonts.mogra(textStyle: style);

TextStyle _mohave(TextStyle style) => GoogleFonts.mohave(textStyle: style);

TextStyle _moiraiOne(TextStyle style) => GoogleFonts.moiraiOne(textStyle: style);

TextStyle _molengo(TextStyle style) => GoogleFonts.molengo(textStyle: style);

TextStyle _molle(TextStyle style) => GoogleFonts.molle(textStyle: style);

TextStyle _monda(TextStyle style) => GoogleFonts.monda(textStyle: style);

TextStyle _monofett(TextStyle style) => GoogleFonts.monofett(textStyle: style);

TextStyle _monomaniacOne(TextStyle style) => GoogleFonts.monomaniacOne(textStyle: style);

TextStyle _monoton(TextStyle style) => GoogleFonts.monoton(textStyle: style);

TextStyle _monsieurLaDoulaise(TextStyle style) => GoogleFonts.monsieurLaDoulaise(textStyle: style);

TextStyle _montaga(TextStyle style) => GoogleFonts.montaga(textStyle: style);

TextStyle _montaguSlab(TextStyle style) => GoogleFonts.montaguSlab(textStyle: style);

TextStyle _monteCarlo(TextStyle style) => GoogleFonts.monteCarlo(textStyle: style);

TextStyle _montez(TextStyle style) => GoogleFonts.montez(textStyle: style);

TextStyle _montserrat(TextStyle style) => GoogleFonts.montserrat(textStyle: style);

TextStyle _montserratAlternates(TextStyle style) => GoogleFonts.montserratAlternates(textStyle: style);

TextStyle _mooLahLah(TextStyle style) => GoogleFonts.mooLahLah(textStyle: style);

TextStyle _mooli(TextStyle style) => GoogleFonts.mooli(textStyle: style);

TextStyle _moonDance(TextStyle style) => GoogleFonts.moonDance(textStyle: style);

TextStyle _moul(TextStyle style) => GoogleFonts.moul(textStyle: style);

TextStyle _moulpali(TextStyle style) => GoogleFonts.moulpali(textStyle: style);

TextStyle _mountainsOfChristmas(TextStyle style) => GoogleFonts.mountainsOfChristmas(textStyle: style);

TextStyle _mouseMemoirs(TextStyle style) => GoogleFonts.mouseMemoirs(textStyle: style);

TextStyle _mrBedfort(TextStyle style) => GoogleFonts.mrBedfort(textStyle: style);

TextStyle _mrDafoe(TextStyle style) => GoogleFonts.mrDafoe(textStyle: style);

TextStyle _mrDeHaviland(TextStyle style) => GoogleFonts.mrDeHaviland(textStyle: style);

TextStyle _mrsSaintDelafield(TextStyle style) => GoogleFonts.mrsSaintDelafield(textStyle: style);

TextStyle _mrsSheppards(TextStyle style) => GoogleFonts.mrsSheppards(textStyle: style);

TextStyle _msMadi(TextStyle style) => GoogleFonts.msMadi(textStyle: style);

TextStyle _mukta(TextStyle style) => GoogleFonts.mukta(textStyle: style);

TextStyle _muktaMahee(TextStyle style) => GoogleFonts.muktaMahee(textStyle: style);

TextStyle _muktaMalar(TextStyle style) => GoogleFonts.muktaMalar(textStyle: style);

TextStyle _muktaVaani(TextStyle style) => GoogleFonts.muktaVaani(textStyle: style);

TextStyle _mulish(TextStyle style) => GoogleFonts.mulish(textStyle: style);

TextStyle _murecho(TextStyle style) => GoogleFonts.murecho(textStyle: style);

TextStyle _museoModerno(TextStyle style) => GoogleFonts.museoModerno(textStyle: style);

TextStyle _mySoul(TextStyle style) => GoogleFonts.mySoul(textStyle: style);

TextStyle _mynerve(TextStyle style) => GoogleFonts.mynerve(textStyle: style);

TextStyle _mysteryQuest(TextStyle style) => GoogleFonts.mysteryQuest(textStyle: style);

TextStyle _ntr(TextStyle style) => GoogleFonts.ntr(textStyle: style);

TextStyle _nabla(TextStyle style) => GoogleFonts.nabla(textStyle: style);

TextStyle _namdhinggo(TextStyle style) => GoogleFonts.namdhinggo(textStyle: style);

TextStyle _nanumBrushScript(TextStyle style) => GoogleFonts.nanumBrushScript(textStyle: style);

TextStyle _nanumGothic(TextStyle style) => GoogleFonts.nanumGothic(textStyle: style);

TextStyle _nanumGothicCoding(TextStyle style) => GoogleFonts.nanumGothicCoding(textStyle: style);

TextStyle _nanumMyeongjo(TextStyle style) => GoogleFonts.nanumMyeongjo(textStyle: style);

TextStyle _nanumPenScript(TextStyle style) => GoogleFonts.nanumPenScript(textStyle: style);

TextStyle _narnoor(TextStyle style) => GoogleFonts.narnoor(textStyle: style);

TextStyle _neonderthaw(TextStyle style) => GoogleFonts.neonderthaw(textStyle: style);

TextStyle _nerkoOne(TextStyle style) => GoogleFonts.nerkoOne(textStyle: style);

TextStyle _neucha(TextStyle style) => GoogleFonts.neucha(textStyle: style);

TextStyle _neuton(TextStyle style) => GoogleFonts.neuton(textStyle: style);

TextStyle _newRocker(TextStyle style) => GoogleFonts.newRocker(textStyle: style);

TextStyle _newTegomin(TextStyle style) => GoogleFonts.newTegomin(textStyle: style);

TextStyle _newsCycle(TextStyle style) => GoogleFonts.newsCycle(textStyle: style);

TextStyle _newsreader(TextStyle style) => GoogleFonts.newsreader(textStyle: style);

TextStyle _niconne(TextStyle style) => GoogleFonts.niconne(textStyle: style);

TextStyle _niramit(TextStyle style) => GoogleFonts.niramit(textStyle: style);

TextStyle _nixieOne(TextStyle style) => GoogleFonts.nixieOne(textStyle: style);

TextStyle _nobile(TextStyle style) => GoogleFonts.nobile(textStyle: style);

TextStyle _nokora(TextStyle style) => GoogleFonts.nokora(textStyle: style);

TextStyle _norican(TextStyle style) => GoogleFonts.norican(textStyle: style);

TextStyle _nosifer(TextStyle style) => GoogleFonts.nosifer(textStyle: style);

TextStyle _notable(TextStyle style) => GoogleFonts.notable(textStyle: style);

TextStyle _nothingYouCouldDo(TextStyle style) => GoogleFonts.nothingYouCouldDo(textStyle: style);

TextStyle _noticiaText(TextStyle style) => GoogleFonts.noticiaText(textStyle: style);

TextStyle _notoColorEmoji(TextStyle style) => GoogleFonts.notoColorEmoji(textStyle: style);

TextStyle _notoEmoji(TextStyle style) => GoogleFonts.notoEmoji(textStyle: style);

TextStyle _notoKufiArabic(TextStyle style) => GoogleFonts.notoKufiArabic(textStyle: style);

TextStyle _notoMusic(TextStyle style) => GoogleFonts.notoMusic(textStyle: style);

TextStyle _notoNaskhArabic(TextStyle style) => GoogleFonts.notoNaskhArabic(textStyle: style);

TextStyle _notoNastaliqUrdu(TextStyle style) => GoogleFonts.notoNastaliqUrdu(textStyle: style);

TextStyle _notoRashiHebrew(TextStyle style) => GoogleFonts.notoRashiHebrew(textStyle: style);

TextStyle _notoSans(TextStyle style) => GoogleFonts.notoSans(textStyle: style);

TextStyle _notoSansAdlam(TextStyle style) => GoogleFonts.notoSansAdlam(textStyle: style);

TextStyle _notoSansAdlamUnjoined(TextStyle style) => GoogleFonts.notoSansAdlamUnjoined(textStyle: style);

TextStyle _notoSansAnatolianHieroglyphs(TextStyle style) => GoogleFonts.notoSansAnatolianHieroglyphs(textStyle: style);

TextStyle _notoSansArabic(TextStyle style) => GoogleFonts.notoSansArabic(textStyle: style);

TextStyle _notoSansArmenian(TextStyle style) => GoogleFonts.notoSansArmenian(textStyle: style);

TextStyle _notoSansAvestan(TextStyle style) => GoogleFonts.notoSansAvestan(textStyle: style);

TextStyle _notoSansBalinese(TextStyle style) => GoogleFonts.notoSansBalinese(textStyle: style);

TextStyle _notoSansBamum(TextStyle style) => GoogleFonts.notoSansBamum(textStyle: style);

TextStyle _notoSansBassaVah(TextStyle style) => GoogleFonts.notoSansBassaVah(textStyle: style);

TextStyle _notoSansBatak(TextStyle style) => GoogleFonts.notoSansBatak(textStyle: style);

TextStyle _notoSansBengali(TextStyle style) => GoogleFonts.notoSansBengali(textStyle: style);

TextStyle _notoSansBhaiksuki(TextStyle style) => GoogleFonts.notoSansBhaiksuki(textStyle: style);

TextStyle _notoSansBrahmi(TextStyle style) => GoogleFonts.notoSansBrahmi(textStyle: style);

TextStyle _notoSansBuginese(TextStyle style) => GoogleFonts.notoSansBuginese(textStyle: style);

TextStyle _notoSansBuhid(TextStyle style) => GoogleFonts.notoSansBuhid(textStyle: style);

TextStyle _notoSansCanadianAboriginal(TextStyle style) => GoogleFonts.notoSansCanadianAboriginal(textStyle: style);

TextStyle _notoSansCarian(TextStyle style) => GoogleFonts.notoSansCarian(textStyle: style);

TextStyle _notoSansCaucasianAlbanian(TextStyle style) => GoogleFonts.notoSansCaucasianAlbanian(textStyle: style);

TextStyle _notoSansChakma(TextStyle style) => GoogleFonts.notoSansChakma(textStyle: style);

TextStyle _notoSansCham(TextStyle style) => GoogleFonts.notoSansCham(textStyle: style);

TextStyle _notoSansCherokee(TextStyle style) => GoogleFonts.notoSansCherokee(textStyle: style);

TextStyle _notoSansChorasmian(TextStyle style) => GoogleFonts.notoSansChorasmian(textStyle: style);

TextStyle _notoSansCoptic(TextStyle style) => GoogleFonts.notoSansCoptic(textStyle: style);

TextStyle _notoSansCuneiform(TextStyle style) => GoogleFonts.notoSansCuneiform(textStyle: style);

TextStyle _notoSansCypriot(TextStyle style) => GoogleFonts.notoSansCypriot(textStyle: style);

TextStyle _notoSansCyproMinoan(TextStyle style) => GoogleFonts.notoSansCyproMinoan(textStyle: style);

TextStyle _notoSansDeseret(TextStyle style) => GoogleFonts.notoSansDeseret(textStyle: style);

TextStyle _notoSansDevanagari(TextStyle style) => GoogleFonts.notoSansDevanagari(textStyle: style);

TextStyle _notoSansDisplay(TextStyle style) => GoogleFonts.notoSansDisplay(textStyle: style);

TextStyle _notoSansDuployan(TextStyle style) => GoogleFonts.notoSansDuployan(textStyle: style);

TextStyle _notoSansEgyptianHieroglyphs(TextStyle style) => GoogleFonts.notoSansEgyptianHieroglyphs(textStyle: style);

TextStyle _notoSansElbasan(TextStyle style) => GoogleFonts.notoSansElbasan(textStyle: style);

TextStyle _notoSansElymaic(TextStyle style) => GoogleFonts.notoSansElymaic(textStyle: style);

TextStyle _notoSansEthiopic(TextStyle style) => GoogleFonts.notoSansEthiopic(textStyle: style);

TextStyle _notoSansGeorgian(TextStyle style) => GoogleFonts.notoSansGeorgian(textStyle: style);

TextStyle _notoSansGlagolitic(TextStyle style) => GoogleFonts.notoSansGlagolitic(textStyle: style);

TextStyle _notoSansGothic(TextStyle style) => GoogleFonts.notoSansGothic(textStyle: style);

TextStyle _notoSansGrantha(TextStyle style) => GoogleFonts.notoSansGrantha(textStyle: style);

TextStyle _notoSansGujarati(TextStyle style) => GoogleFonts.notoSansGujarati(textStyle: style);

TextStyle _notoSansGunjalaGondi(TextStyle style) => GoogleFonts.notoSansGunjalaGondi(textStyle: style);

TextStyle _notoSansGurmukhi(TextStyle style) => GoogleFonts.notoSansGurmukhi(textStyle: style);

TextStyle _notoSansHk(TextStyle style) => GoogleFonts.notoSansHk(textStyle: style);

TextStyle _notoSansHanifiRohingya(TextStyle style) => GoogleFonts.notoSansHanifiRohingya(textStyle: style);

TextStyle _notoSansHanunoo(TextStyle style) => GoogleFonts.notoSansHanunoo(textStyle: style);

TextStyle _notoSansHatran(TextStyle style) => GoogleFonts.notoSansHatran(textStyle: style);

TextStyle _notoSansHebrew(TextStyle style) => GoogleFonts.notoSansHebrew(textStyle: style);

TextStyle _notoSansImperialAramaic(TextStyle style) => GoogleFonts.notoSansImperialAramaic(textStyle: style);

TextStyle _notoSansIndicSiyaqNumbers(TextStyle style) => GoogleFonts.notoSansIndicSiyaqNumbers(textStyle: style);

TextStyle _notoSansInscriptionalPahlavi(TextStyle style) => GoogleFonts.notoSansInscriptionalPahlavi(textStyle: style);

TextStyle _notoSansInscriptionalParthian(TextStyle style) =>
    GoogleFonts.notoSansInscriptionalParthian(textStyle: style);

TextStyle _notoSansJp(TextStyle style) => GoogleFonts.notoSansJp(textStyle: style);

TextStyle _notoSansJavanese(TextStyle style) => GoogleFonts.notoSansJavanese(textStyle: style);

TextStyle _notoSansKr(TextStyle style) => GoogleFonts.notoSansKr(textStyle: style);

TextStyle _notoSansKaithi(TextStyle style) => GoogleFonts.notoSansKaithi(textStyle: style);

TextStyle _notoSansKannada(TextStyle style) => GoogleFonts.notoSansKannada(textStyle: style);

TextStyle _notoSansKawi(TextStyle style) => GoogleFonts.notoSansKawi(textStyle: style);

TextStyle _notoSansKayahLi(TextStyle style) => GoogleFonts.notoSansKayahLi(textStyle: style);

TextStyle _notoSansKharoshthi(TextStyle style) => GoogleFonts.notoSansKharoshthi(textStyle: style);

TextStyle _notoSansKhmer(TextStyle style) => GoogleFonts.notoSansKhmer(textStyle: style);

TextStyle _notoSansKhojki(TextStyle style) => GoogleFonts.notoSansKhojki(textStyle: style);

TextStyle _notoSansKhudawadi(TextStyle style) => GoogleFonts.notoSansKhudawadi(textStyle: style);

TextStyle _notoSansLao(TextStyle style) => GoogleFonts.notoSansLao(textStyle: style);

TextStyle _notoSansLaoLooped(TextStyle style) => GoogleFonts.notoSansLaoLooped(textStyle: style);

TextStyle _notoSansLepcha(TextStyle style) => GoogleFonts.notoSansLepcha(textStyle: style);

TextStyle _notoSansLimbu(TextStyle style) => GoogleFonts.notoSansLimbu(textStyle: style);

TextStyle _notoSansLinearA(TextStyle style) => GoogleFonts.notoSansLinearA(textStyle: style);

TextStyle _notoSansLinearB(TextStyle style) => GoogleFonts.notoSansLinearB(textStyle: style);

TextStyle _notoSansLisu(TextStyle style) => GoogleFonts.notoSansLisu(textStyle: style);

TextStyle _notoSansLycian(TextStyle style) => GoogleFonts.notoSansLycian(textStyle: style);

TextStyle _notoSansLydian(TextStyle style) => GoogleFonts.notoSansLydian(textStyle: style);

TextStyle _notoSansMahajani(TextStyle style) => GoogleFonts.notoSansMahajani(textStyle: style);

TextStyle _notoSansMalayalam(TextStyle style) => GoogleFonts.notoSansMalayalam(textStyle: style);

TextStyle _notoSansMandaic(TextStyle style) => GoogleFonts.notoSansMandaic(textStyle: style);

TextStyle _notoSansManichaean(TextStyle style) => GoogleFonts.notoSansManichaean(textStyle: style);

TextStyle _notoSansMarchen(TextStyle style) => GoogleFonts.notoSansMarchen(textStyle: style);

TextStyle _notoSansMasaramGondi(TextStyle style) => GoogleFonts.notoSansMasaramGondi(textStyle: style);

TextStyle _notoSansMath(TextStyle style) => GoogleFonts.notoSansMath(textStyle: style);

TextStyle _notoSansMayanNumerals(TextStyle style) => GoogleFonts.notoSansMayanNumerals(textStyle: style);

TextStyle _notoSansMedefaidrin(TextStyle style) => GoogleFonts.notoSansMedefaidrin(textStyle: style);

TextStyle _notoSansMeeteiMayek(TextStyle style) => GoogleFonts.notoSansMeeteiMayek(textStyle: style);

TextStyle _notoSansMendeKikakui(TextStyle style) => GoogleFonts.notoSansMendeKikakui(textStyle: style);

TextStyle _notoSansMeroitic(TextStyle style) => GoogleFonts.notoSansMeroitic(textStyle: style);

TextStyle _notoSansMiao(TextStyle style) => GoogleFonts.notoSansMiao(textStyle: style);

TextStyle _notoSansModi(TextStyle style) => GoogleFonts.notoSansModi(textStyle: style);

TextStyle _notoSansMongolian(TextStyle style) => GoogleFonts.notoSansMongolian(textStyle: style);

TextStyle _notoSansMono(TextStyle style) => GoogleFonts.notoSansMono(textStyle: style);

TextStyle _notoSansMro(TextStyle style) => GoogleFonts.notoSansMro(textStyle: style);

TextStyle _notoSansMultani(TextStyle style) => GoogleFonts.notoSansMultani(textStyle: style);

TextStyle _notoSansMyanmar(TextStyle style) => GoogleFonts.notoSansMyanmar(textStyle: style);

TextStyle _notoSansNKo(TextStyle style) => GoogleFonts.notoSansNKo(textStyle: style);

TextStyle _notoSansNKoUnjoined(TextStyle style) => GoogleFonts.notoSansNKoUnjoined(textStyle: style);

TextStyle _notoSansNabataean(TextStyle style) => GoogleFonts.notoSansNabataean(textStyle: style);

TextStyle _notoSansNagMundari(TextStyle style) => GoogleFonts.notoSansNagMundari(textStyle: style);

TextStyle _notoSansNandinagari(TextStyle style) => GoogleFonts.notoSansNandinagari(textStyle: style);

TextStyle _notoSansNewTaiLue(TextStyle style) => GoogleFonts.notoSansNewTaiLue(textStyle: style);

TextStyle _notoSansNewa(TextStyle style) => GoogleFonts.notoSansNewa(textStyle: style);

TextStyle _notoSansNushu(TextStyle style) => GoogleFonts.notoSansNushu(textStyle: style);

TextStyle _notoSansOgham(TextStyle style) => GoogleFonts.notoSansOgham(textStyle: style);

TextStyle _notoSansOlChiki(TextStyle style) => GoogleFonts.notoSansOlChiki(textStyle: style);

TextStyle _notoSansOldHungarian(TextStyle style) => GoogleFonts.notoSansOldHungarian(textStyle: style);

TextStyle _notoSansOldItalic(TextStyle style) => GoogleFonts.notoSansOldItalic(textStyle: style);

TextStyle _notoSansOldNorthArabian(TextStyle style) => GoogleFonts.notoSansOldNorthArabian(textStyle: style);

TextStyle _notoSansOldPermic(TextStyle style) => GoogleFonts.notoSansOldPermic(textStyle: style);

TextStyle _notoSansOldPersian(TextStyle style) => GoogleFonts.notoSansOldPersian(textStyle: style);

TextStyle _notoSansOldSogdian(TextStyle style) => GoogleFonts.notoSansOldSogdian(textStyle: style);

TextStyle _notoSansOldSouthArabian(TextStyle style) => GoogleFonts.notoSansOldSouthArabian(textStyle: style);

TextStyle _notoSansOldTurkic(TextStyle style) => GoogleFonts.notoSansOldTurkic(textStyle: style);

TextStyle _notoSansOriya(TextStyle style) => GoogleFonts.notoSansOriya(textStyle: style);

TextStyle _notoSansOsage(TextStyle style) => GoogleFonts.notoSansOsage(textStyle: style);

TextStyle _notoSansOsmanya(TextStyle style) => GoogleFonts.notoSansOsmanya(textStyle: style);

TextStyle _notoSansPahawhHmong(TextStyle style) => GoogleFonts.notoSansPahawhHmong(textStyle: style);

TextStyle _notoSansPalmyrene(TextStyle style) => GoogleFonts.notoSansPalmyrene(textStyle: style);

TextStyle _notoSansPauCinHau(TextStyle style) => GoogleFonts.notoSansPauCinHau(textStyle: style);

TextStyle _notoSansPhagsPa(TextStyle style) => GoogleFonts.notoSansPhagsPa(textStyle: style);

TextStyle _notoSansPhoenician(TextStyle style) => GoogleFonts.notoSansPhoenician(textStyle: style);

TextStyle _notoSansPsalterPahlavi(TextStyle style) => GoogleFonts.notoSansPsalterPahlavi(textStyle: style);

TextStyle _notoSansRejang(TextStyle style) => GoogleFonts.notoSansRejang(textStyle: style);

TextStyle _notoSansRunic(TextStyle style) => GoogleFonts.notoSansRunic(textStyle: style);

TextStyle _notoSansSc(TextStyle style) => GoogleFonts.notoSansSc(textStyle: style);

TextStyle _notoSansSamaritan(TextStyle style) => GoogleFonts.notoSansSamaritan(textStyle: style);

TextStyle _notoSansSaurashtra(TextStyle style) => GoogleFonts.notoSansSaurashtra(textStyle: style);

TextStyle _notoSansSharada(TextStyle style) => GoogleFonts.notoSansSharada(textStyle: style);

TextStyle _notoSansShavian(TextStyle style) => GoogleFonts.notoSansShavian(textStyle: style);

TextStyle _notoSansSiddham(TextStyle style) => GoogleFonts.notoSansSiddham(textStyle: style);

TextStyle _notoSansSignWriting(TextStyle style) => GoogleFonts.notoSansSignWriting(textStyle: style);

TextStyle _notoSansSinhala(TextStyle style) => GoogleFonts.notoSansSinhala(textStyle: style);

TextStyle _notoSansSogdian(TextStyle style) => GoogleFonts.notoSansSogdian(textStyle: style);

TextStyle _notoSansSoraSompeng(TextStyle style) => GoogleFonts.notoSansSoraSompeng(textStyle: style);

TextStyle _notoSansSoyombo(TextStyle style) => GoogleFonts.notoSansSoyombo(textStyle: style);

TextStyle _notoSansSundanese(TextStyle style) => GoogleFonts.notoSansSundanese(textStyle: style);

TextStyle _notoSansSylotiNagri(TextStyle style) => GoogleFonts.notoSansSylotiNagri(textStyle: style);

TextStyle _notoSansSymbols(TextStyle style) => GoogleFonts.notoSansSymbols(textStyle: style);

TextStyle _notoSansSymbols2(TextStyle style) => GoogleFonts.notoSansSymbols2(textStyle: style);

TextStyle _notoSansSyriac(TextStyle style) => GoogleFonts.notoSansSyriac(textStyle: style);

TextStyle _notoSansSyriacEastern(TextStyle style) => GoogleFonts.notoSansSyriacEastern(textStyle: style);

TextStyle _notoSansTc(TextStyle style) => GoogleFonts.notoSansTc(textStyle: style);

TextStyle _notoSansTagalog(TextStyle style) => GoogleFonts.notoSansTagalog(textStyle: style);

TextStyle _notoSansTagbanwa(TextStyle style) => GoogleFonts.notoSansTagbanwa(textStyle: style);

TextStyle _notoSansTaiLe(TextStyle style) => GoogleFonts.notoSansTaiLe(textStyle: style);

TextStyle _notoSansTaiTham(TextStyle style) => GoogleFonts.notoSansTaiTham(textStyle: style);

TextStyle _notoSansTaiViet(TextStyle style) => GoogleFonts.notoSansTaiViet(textStyle: style);

TextStyle _notoSansTakri(TextStyle style) => GoogleFonts.notoSansTakri(textStyle: style);

TextStyle _notoSansTamil(TextStyle style) => GoogleFonts.notoSansTamil(textStyle: style);

TextStyle _notoSansTamilSupplement(TextStyle style) => GoogleFonts.notoSansTamilSupplement(textStyle: style);

TextStyle _notoSansTangsa(TextStyle style) => GoogleFonts.notoSansTangsa(textStyle: style);

TextStyle _notoSansTelugu(TextStyle style) => GoogleFonts.notoSansTelugu(textStyle: style);

TextStyle _notoSansThaana(TextStyle style) => GoogleFonts.notoSansThaana(textStyle: style);

TextStyle _notoSansThai(TextStyle style) => GoogleFonts.notoSansThai(textStyle: style);

TextStyle _notoSansThaiLooped(TextStyle style) => GoogleFonts.notoSansThaiLooped(textStyle: style);

TextStyle _notoSansTifinagh(TextStyle style) => GoogleFonts.notoSansTifinagh(textStyle: style);

TextStyle _notoSansTirhuta(TextStyle style) => GoogleFonts.notoSansTirhuta(textStyle: style);

TextStyle _notoSansUgaritic(TextStyle style) => GoogleFonts.notoSansUgaritic(textStyle: style);

TextStyle _notoSansVai(TextStyle style) => GoogleFonts.notoSansVai(textStyle: style);

TextStyle _notoSansVithkuqi(TextStyle style) => GoogleFonts.notoSansVithkuqi(textStyle: style);

TextStyle _notoSansWancho(TextStyle style) => GoogleFonts.notoSansWancho(textStyle: style);

TextStyle _notoSansWarangCiti(TextStyle style) => GoogleFonts.notoSansWarangCiti(textStyle: style);

TextStyle _notoSansYi(TextStyle style) => GoogleFonts.notoSansYi(textStyle: style);

TextStyle _notoSansZanabazarSquare(TextStyle style) => GoogleFonts.notoSansZanabazarSquare(textStyle: style);

TextStyle _notoSerif(TextStyle style) => GoogleFonts.notoSerif(textStyle: style);

TextStyle _notoSerifAhom(TextStyle style) => GoogleFonts.notoSerifAhom(textStyle: style);

TextStyle _notoSerifArmenian(TextStyle style) => GoogleFonts.notoSerifArmenian(textStyle: style);

TextStyle _notoSerifBalinese(TextStyle style) => GoogleFonts.notoSerifBalinese(textStyle: style);

TextStyle _notoSerifBengali(TextStyle style) => GoogleFonts.notoSerifBengali(textStyle: style);

TextStyle _notoSerifDevanagari(TextStyle style) => GoogleFonts.notoSerifDevanagari(textStyle: style);

TextStyle _notoSerifDisplay(TextStyle style) => GoogleFonts.notoSerifDisplay(textStyle: style);

TextStyle _notoSerifDogra(TextStyle style) => GoogleFonts.notoSerifDogra(textStyle: style);

TextStyle _notoSerifEthiopic(TextStyle style) => GoogleFonts.notoSerifEthiopic(textStyle: style);

TextStyle _notoSerifGeorgian(TextStyle style) => GoogleFonts.notoSerifGeorgian(textStyle: style);

TextStyle _notoSerifGrantha(TextStyle style) => GoogleFonts.notoSerifGrantha(textStyle: style);

TextStyle _notoSerifGujarati(TextStyle style) => GoogleFonts.notoSerifGujarati(textStyle: style);

TextStyle _notoSerifGurmukhi(TextStyle style) => GoogleFonts.notoSerifGurmukhi(textStyle: style);

TextStyle _notoSerifHk(TextStyle style) => GoogleFonts.notoSerifHk(textStyle: style);

TextStyle _notoSerifHebrew(TextStyle style) => GoogleFonts.notoSerifHebrew(textStyle: style);

TextStyle _notoSerifJp(TextStyle style) => GoogleFonts.notoSerifJp(textStyle: style);

TextStyle _notoSerifKr(TextStyle style) => GoogleFonts.notoSerifKr(textStyle: style);

TextStyle _notoSerifKannada(TextStyle style) => GoogleFonts.notoSerifKannada(textStyle: style);

TextStyle _notoSerifKhitanSmallScript(TextStyle style) => GoogleFonts.notoSerifKhitanSmallScript(textStyle: style);

TextStyle _notoSerifKhmer(TextStyle style) => GoogleFonts.notoSerifKhmer(textStyle: style);

TextStyle _notoSerifKhojki(TextStyle style) => GoogleFonts.notoSerifKhojki(textStyle: style);

TextStyle _notoSerifLao(TextStyle style) => GoogleFonts.notoSerifLao(textStyle: style);

TextStyle _notoSerifMakasar(TextStyle style) => GoogleFonts.notoSerifMakasar(textStyle: style);

TextStyle _notoSerifMalayalam(TextStyle style) => GoogleFonts.notoSerifMalayalam(textStyle: style);

TextStyle _notoSerifMyanmar(TextStyle style) => GoogleFonts.notoSerifMyanmar(textStyle: style);

TextStyle _notoSerifNpHmong(TextStyle style) => GoogleFonts.notoSerifNpHmong(textStyle: style);

TextStyle _notoSerifOldUyghur(TextStyle style) => GoogleFonts.notoSerifOldUyghur(textStyle: style);

TextStyle _notoSerifOriya(TextStyle style) => GoogleFonts.notoSerifOriya(textStyle: style);

TextStyle _notoSerifOttomanSiyaq(TextStyle style) => GoogleFonts.notoSerifOttomanSiyaq(textStyle: style);

TextStyle _notoSerifSc(TextStyle style) => GoogleFonts.notoSerifSc(textStyle: style);

TextStyle _notoSerifSinhala(TextStyle style) => GoogleFonts.notoSerifSinhala(textStyle: style);

TextStyle _notoSerifTc(TextStyle style) => GoogleFonts.notoSerifTc(textStyle: style);

TextStyle _notoSerifTamil(TextStyle style) => GoogleFonts.notoSerifTamil(textStyle: style);

TextStyle _notoSerifTangut(TextStyle style) => GoogleFonts.notoSerifTangut(textStyle: style);

TextStyle _notoSerifTelugu(TextStyle style) => GoogleFonts.notoSerifTelugu(textStyle: style);

TextStyle _notoSerifThai(TextStyle style) => GoogleFonts.notoSerifThai(textStyle: style);

TextStyle _notoSerifTibetan(TextStyle style) => GoogleFonts.notoSerifTibetan(textStyle: style);

TextStyle _notoSerifToto(TextStyle style) => GoogleFonts.notoSerifToto(textStyle: style);

TextStyle _notoSerifVithkuqi(TextStyle style) => GoogleFonts.notoSerifVithkuqi(textStyle: style);

TextStyle _notoSerifYezidi(TextStyle style) => GoogleFonts.notoSerifYezidi(textStyle: style);

TextStyle _notoTraditionalNushu(TextStyle style) => GoogleFonts.notoTraditionalNushu(textStyle: style);

TextStyle _notoZnamennyMusicalNotation(TextStyle style) => GoogleFonts.notoZnamennyMusicalNotation(textStyle: style);

TextStyle _novaCut(TextStyle style) => GoogleFonts.novaCut(textStyle: style);

TextStyle _novaFlat(TextStyle style) => GoogleFonts.novaFlat(textStyle: style);

TextStyle _novaMono(TextStyle style) => GoogleFonts.novaMono(textStyle: style);

TextStyle _novaOval(TextStyle style) => GoogleFonts.novaOval(textStyle: style);

TextStyle _novaRound(TextStyle style) => GoogleFonts.novaRound(textStyle: style);

TextStyle _novaScript(TextStyle style) => GoogleFonts.novaScript(textStyle: style);

TextStyle _novaSlim(TextStyle style) => GoogleFonts.novaSlim(textStyle: style);

TextStyle _novaSquare(TextStyle style) => GoogleFonts.novaSquare(textStyle: style);

TextStyle _numans(TextStyle style) => GoogleFonts.numans(textStyle: style);

TextStyle _nunito(TextStyle style) => GoogleFonts.nunito(textStyle: style);

TextStyle _nunitoSans(TextStyle style) => GoogleFonts.nunitoSans(textStyle: style);

TextStyle _nuosuSil(TextStyle style) => GoogleFonts.nuosuSil(textStyle: style);

TextStyle _odibeeSans(TextStyle style) => GoogleFonts.odibeeSans(textStyle: style);

TextStyle _odorMeanChey(TextStyle style) => GoogleFonts.odorMeanChey(textStyle: style);

TextStyle _offside(TextStyle style) => GoogleFonts.offside(textStyle: style);

TextStyle _oi(TextStyle style) => GoogleFonts.oi(textStyle: style);

TextStyle _ojuju(TextStyle style) => GoogleFonts.ojuju(textStyle: style);

TextStyle _oldStandardTt(TextStyle style) => GoogleFonts.oldStandardTt(textStyle: style);

TextStyle _oldenburg(TextStyle style) => GoogleFonts.oldenburg(textStyle: style);

TextStyle _ole(TextStyle style) => GoogleFonts.ole(textStyle: style);

TextStyle _oleoScript(TextStyle style) => GoogleFonts.oleoScript(textStyle: style);

TextStyle _oleoScriptSwashCaps(TextStyle style) => GoogleFonts.oleoScriptSwashCaps(textStyle: style);

TextStyle _onest(TextStyle style) => GoogleFonts.onest(textStyle: style);

TextStyle _ooohBaby(TextStyle style) => GoogleFonts.ooohBaby(textStyle: style);

TextStyle _openSans(TextStyle style) => GoogleFonts.openSans(textStyle: style);

TextStyle _oranienbaum(TextStyle style) => GoogleFonts.oranienbaum(textStyle: style);

TextStyle _orbit(TextStyle style) => GoogleFonts.orbit(textStyle: style);

TextStyle _orbitron(TextStyle style) => GoogleFonts.orbitron(textStyle: style);

TextStyle _oregano(TextStyle style) => GoogleFonts.oregano(textStyle: style);

TextStyle _orelegaOne(TextStyle style) => GoogleFonts.orelegaOne(textStyle: style);

TextStyle _orienta(TextStyle style) => GoogleFonts.orienta(textStyle: style);

TextStyle _originalSurfer(TextStyle style) => GoogleFonts.originalSurfer(textStyle: style);

TextStyle _oswald(TextStyle style) => GoogleFonts.oswald(textStyle: style);

TextStyle _outfit(TextStyle style) => GoogleFonts.outfit(textStyle: style);

TextStyle _overTheRainbow(TextStyle style) => GoogleFonts.overTheRainbow(textStyle: style);

TextStyle _overlock(TextStyle style) => GoogleFonts.overlock(textStyle: style);

TextStyle _overlockSc(TextStyle style) => GoogleFonts.overlockSc(textStyle: style);

TextStyle _overpass(TextStyle style) => GoogleFonts.overpass(textStyle: style);

TextStyle _overpassMono(TextStyle style) => GoogleFonts.overpassMono(textStyle: style);

TextStyle _ovo(TextStyle style) => GoogleFonts.ovo(textStyle: style);

TextStyle _oxanium(TextStyle style) => GoogleFonts.oxanium(textStyle: style);

TextStyle _oxygen(TextStyle style) => GoogleFonts.oxygen(textStyle: style);

TextStyle _oxygenMono(TextStyle style) => GoogleFonts.oxygenMono(textStyle: style);

TextStyle _ptMono(TextStyle style) => GoogleFonts.ptMono(textStyle: style);

TextStyle _ptSans(TextStyle style) => GoogleFonts.ptSans(textStyle: style);

TextStyle _ptSansCaption(TextStyle style) => GoogleFonts.ptSansCaption(textStyle: style);

TextStyle _ptSansNarrow(TextStyle style) => GoogleFonts.ptSansNarrow(textStyle: style);

TextStyle _ptSerif(TextStyle style) => GoogleFonts.ptSerif(textStyle: style);

TextStyle _ptSerifCaption(TextStyle style) => GoogleFonts.ptSerifCaption(textStyle: style);

TextStyle _pacifico(TextStyle style) => GoogleFonts.pacifico(textStyle: style);

TextStyle _padauk(TextStyle style) => GoogleFonts.padauk(textStyle: style);

TextStyle _padyakkeExpandedOne(TextStyle style) => GoogleFonts.padyakkeExpandedOne(textStyle: style);

TextStyle _palanquin(TextStyle style) => GoogleFonts.palanquin(textStyle: style);

TextStyle _palanquinDark(TextStyle style) => GoogleFonts.palanquinDark(textStyle: style);

TextStyle _paletteMosaic(TextStyle style) => GoogleFonts.paletteMosaic(textStyle: style);

TextStyle _pangolin(TextStyle style) => GoogleFonts.pangolin(textStyle: style);

TextStyle _paprika(TextStyle style) => GoogleFonts.paprika(textStyle: style);

TextStyle _parisienne(TextStyle style) => GoogleFonts.parisienne(textStyle: style);

TextStyle _passeroOne(TextStyle style) => GoogleFonts.passeroOne(textStyle: style);

TextStyle _passionOne(TextStyle style) => GoogleFonts.passionOne(textStyle: style);

TextStyle _passionsConflict(TextStyle style) => GoogleFonts.passionsConflict(textStyle: style);

TextStyle _pathwayExtreme(TextStyle style) => GoogleFonts.pathwayExtreme(textStyle: style);

TextStyle _pathwayGothicOne(TextStyle style) => GoogleFonts.pathwayGothicOne(textStyle: style);

TextStyle _patrickHand(TextStyle style) => GoogleFonts.patrickHand(textStyle: style);

TextStyle _patrickHandSc(TextStyle style) => GoogleFonts.patrickHandSc(textStyle: style);

TextStyle _pattaya(TextStyle style) => GoogleFonts.pattaya(textStyle: style);

TextStyle _patuaOne(TextStyle style) => GoogleFonts.patuaOne(textStyle: style);

TextStyle _pavanam(TextStyle style) => GoogleFonts.pavanam(textStyle: style);

TextStyle _paytoneOne(TextStyle style) => GoogleFonts.paytoneOne(textStyle: style);

TextStyle _peddana(TextStyle style) => GoogleFonts.peddana(textStyle: style);

TextStyle _peralta(TextStyle style) => GoogleFonts.peralta(textStyle: style);

TextStyle _permanentMarker(TextStyle style) => GoogleFonts.permanentMarker(textStyle: style);

TextStyle _petemoss(TextStyle style) => GoogleFonts.petemoss(textStyle: style);

TextStyle _petitFormalScript(TextStyle style) => GoogleFonts.petitFormalScript(textStyle: style);

TextStyle _petrona(TextStyle style) => GoogleFonts.petrona(textStyle: style);

TextStyle _philosopher(TextStyle style) => GoogleFonts.philosopher(textStyle: style);

TextStyle _phudu(TextStyle style) => GoogleFonts.phudu(textStyle: style);

TextStyle _piazzolla(TextStyle style) => GoogleFonts.piazzolla(textStyle: style);

TextStyle _piedra(TextStyle style) => GoogleFonts.piedra(textStyle: style);

TextStyle _pinyonScript(TextStyle style) => GoogleFonts.pinyonScript(textStyle: style);

TextStyle _pirataOne(TextStyle style) => GoogleFonts.pirataOne(textStyle: style);

TextStyle _pixelifySans(TextStyle style) => GoogleFonts.pixelifySans(textStyle: style);

TextStyle _plaster(TextStyle style) => GoogleFonts.plaster(textStyle: style);

TextStyle _platypi(TextStyle style) => GoogleFonts.platypi(textStyle: style);

TextStyle _play(TextStyle style) => GoogleFonts.play(textStyle: style);

TextStyle _playball(TextStyle style) => GoogleFonts.playball(textStyle: style);

TextStyle _playfair(TextStyle style) => GoogleFonts.playfair(textStyle: style);

TextStyle _playfairDisplay(TextStyle style) => GoogleFonts.playfairDisplay(textStyle: style);

TextStyle _playfairDisplaySc(TextStyle style) => GoogleFonts.playfairDisplaySc(textStyle: style);

TextStyle _playpenSans(TextStyle style) => GoogleFonts.playpenSans(textStyle: style);

TextStyle _playwriteAr(TextStyle style) => GoogleFonts.playwriteAr(textStyle: style);

TextStyle _playwriteAt(TextStyle style) => GoogleFonts.playwriteAt(textStyle: style);

TextStyle _playwriteAuNsw(TextStyle style) => GoogleFonts.playwriteAuNsw(textStyle: style);

TextStyle _playwriteAuQld(TextStyle style) => GoogleFonts.playwriteAuQld(textStyle: style);

TextStyle _playwriteAuSa(TextStyle style) => GoogleFonts.playwriteAuSa(textStyle: style);

TextStyle _playwriteAuTas(TextStyle style) => GoogleFonts.playwriteAuTas(textStyle: style);

TextStyle _playwriteAuVic(TextStyle style) => GoogleFonts.playwriteAuVic(textStyle: style);

TextStyle _playwriteBeVlg(TextStyle style) => GoogleFonts.playwriteBeVlg(textStyle: style);

TextStyle _playwriteBeWal(TextStyle style) => GoogleFonts.playwriteBeWal(textStyle: style);

TextStyle _playwriteBr(TextStyle style) => GoogleFonts.playwriteBr(textStyle: style);

TextStyle _playwriteCa(TextStyle style) => GoogleFonts.playwriteCa(textStyle: style);

TextStyle _playwriteCl(TextStyle style) => GoogleFonts.playwriteCl(textStyle: style);

TextStyle _playwriteCo(TextStyle style) => GoogleFonts.playwriteCo(textStyle: style);

TextStyle _playwriteCu(TextStyle style) => GoogleFonts.playwriteCu(textStyle: style);

TextStyle _playwriteCz(TextStyle style) => GoogleFonts.playwriteCz(textStyle: style);

TextStyle _playwriteDeGrund(TextStyle style) => GoogleFonts.playwriteDeGrund(textStyle: style);

TextStyle _playwriteDeLa(TextStyle style) => GoogleFonts.playwriteDeLa(textStyle: style);

TextStyle _playwriteDeSas(TextStyle style) => GoogleFonts.playwriteDeSas(textStyle: style);

TextStyle _playwriteDeVa(TextStyle style) => GoogleFonts.playwriteDeVa(textStyle: style);

TextStyle _playwriteDkLoopet(TextStyle style) => GoogleFonts.playwriteDkLoopet(textStyle: style);

TextStyle _playwriteDkUloopet(TextStyle style) => GoogleFonts.playwriteDkUloopet(textStyle: style);

TextStyle _playwriteEs(TextStyle style) => GoogleFonts.playwriteEs(textStyle: style);

TextStyle _playwriteEsDeco(TextStyle style) => GoogleFonts.playwriteEsDeco(textStyle: style);

TextStyle _playwriteFrModerne(TextStyle style) => GoogleFonts.playwriteFrModerne(textStyle: style);

TextStyle _playwriteFrTrad(TextStyle style) => GoogleFonts.playwriteFrTrad(textStyle: style);

TextStyle _playwriteGbJ(TextStyle style) => GoogleFonts.playwriteGbJ(textStyle: style);

TextStyle _playwriteGbS(TextStyle style) => GoogleFonts.playwriteGbS(textStyle: style);

TextStyle _playwriteHr(TextStyle style) => GoogleFonts.playwriteHr(textStyle: style);

TextStyle _playwriteHrLijeva(TextStyle style) => GoogleFonts.playwriteHrLijeva(textStyle: style);

TextStyle _playwriteHu(TextStyle style) => GoogleFonts.playwriteHu(textStyle: style);

TextStyle _playwriteId(TextStyle style) => GoogleFonts.playwriteId(textStyle: style);

TextStyle _playwriteIe(TextStyle style) => GoogleFonts.playwriteIe(textStyle: style);

TextStyle _playwriteIn(TextStyle style) => GoogleFonts.playwriteIn(textStyle: style);

TextStyle _playwriteIs(TextStyle style) => GoogleFonts.playwriteIs(textStyle: style);

TextStyle _playwriteItModerna(TextStyle style) => GoogleFonts.playwriteItModerna(textStyle: style);

TextStyle _playwriteItTrad(TextStyle style) => GoogleFonts.playwriteItTrad(textStyle: style);

TextStyle _playwriteMx(TextStyle style) => GoogleFonts.playwriteMx(textStyle: style);

TextStyle _playwriteNgModern(TextStyle style) => GoogleFonts.playwriteNgModern(textStyle: style);

TextStyle _playwriteNl(TextStyle style) => GoogleFonts.playwriteNl(textStyle: style);

TextStyle _playwriteNo(TextStyle style) => GoogleFonts.playwriteNo(textStyle: style);

TextStyle _playwriteNz(TextStyle style) => GoogleFonts.playwriteNz(textStyle: style);

TextStyle _playwritePe(TextStyle style) => GoogleFonts.playwritePe(textStyle: style);

TextStyle _playwritePl(TextStyle style) => GoogleFonts.playwritePl(textStyle: style);

TextStyle _playwritePt(TextStyle style) => GoogleFonts.playwritePt(textStyle: style);

TextStyle _playwriteRo(TextStyle style) => GoogleFonts.playwriteRo(textStyle: style);

TextStyle _playwriteSk(TextStyle style) => GoogleFonts.playwriteSk(textStyle: style);

TextStyle _playwriteTz(TextStyle style) => GoogleFonts.playwriteTz(textStyle: style);

TextStyle _playwriteUsModern(TextStyle style) => GoogleFonts.playwriteUsModern(textStyle: style);

TextStyle _playwriteUsTrad(TextStyle style) => GoogleFonts.playwriteUsTrad(textStyle: style);

TextStyle _playwriteVn(TextStyle style) => GoogleFonts.playwriteVn(textStyle: style);

TextStyle _playwriteZa(TextStyle style) => GoogleFonts.playwriteZa(textStyle: style);

TextStyle _plusJakartaSans(TextStyle style) => GoogleFonts.plusJakartaSans(textStyle: style);

TextStyle _podkova(TextStyle style) => GoogleFonts.podkova(textStyle: style);

TextStyle _poetsenOne(TextStyle style) => GoogleFonts.poetsenOne(textStyle: style);

TextStyle _poiretOne(TextStyle style) => GoogleFonts.poiretOne(textStyle: style);

TextStyle _pollerOne(TextStyle style) => GoogleFonts.pollerOne(textStyle: style);

TextStyle _poltawskiNowy(TextStyle style) => GoogleFonts.poltawskiNowy(textStyle: style);

TextStyle _poly(TextStyle style) => GoogleFonts.poly(textStyle: style);

TextStyle _pompiere(TextStyle style) => GoogleFonts.pompiere(textStyle: style);

TextStyle _pontanoSans(TextStyle style) => GoogleFonts.pontanoSans(textStyle: style);

TextStyle _poorStory(TextStyle style) => GoogleFonts.poorStory(textStyle: style);

TextStyle _poppins(TextStyle style) => GoogleFonts.poppins(textStyle: style);

TextStyle _portLligatSans(TextStyle style) => GoogleFonts.portLligatSans(textStyle: style);

TextStyle _portLligatSlab(TextStyle style) => GoogleFonts.portLligatSlab(textStyle: style);

TextStyle _pottaOne(TextStyle style) => GoogleFonts.pottaOne(textStyle: style);

TextStyle _pragatiNarrow(TextStyle style) => GoogleFonts.pragatiNarrow(textStyle: style);

TextStyle _praise(TextStyle style) => GoogleFonts.praise(textStyle: style);

TextStyle _prata(TextStyle style) => GoogleFonts.prata(textStyle: style);

TextStyle _preahvihear(TextStyle style) => GoogleFonts.preahvihear(textStyle: style);

TextStyle _pressStart2p(TextStyle style) => GoogleFonts.pressStart2p(textStyle: style);

TextStyle _pridi(TextStyle style) => GoogleFonts.pridi(textStyle: style);

TextStyle _princessSofia(TextStyle style) => GoogleFonts.princessSofia(textStyle: style);

TextStyle _prociono(TextStyle style) => GoogleFonts.prociono(textStyle: style);

TextStyle _prompt(TextStyle style) => GoogleFonts.prompt(textStyle: style);

TextStyle _prostoOne(TextStyle style) => GoogleFonts.prostoOne(textStyle: style);

TextStyle _protestGuerrilla(TextStyle style) => GoogleFonts.protestGuerrilla(textStyle: style);

TextStyle _protestRevolution(TextStyle style) => GoogleFonts.protestRevolution(textStyle: style);

TextStyle _protestRiot(TextStyle style) => GoogleFonts.protestRiot(textStyle: style);

TextStyle _protestStrike(TextStyle style) => GoogleFonts.protestStrike(textStyle: style);

TextStyle _prozaLibre(TextStyle style) => GoogleFonts.prozaLibre(textStyle: style);

TextStyle _publicSans(TextStyle style) => GoogleFonts.publicSans(textStyle: style);

TextStyle _puppiesPlay(TextStyle style) => GoogleFonts.puppiesPlay(textStyle: style);

TextStyle _puritan(TextStyle style) => GoogleFonts.puritan(textStyle: style);

TextStyle _purplePurse(TextStyle style) => GoogleFonts.purplePurse(textStyle: style);

TextStyle _qahiri(TextStyle style) => GoogleFonts.qahiri(textStyle: style);

TextStyle _quando(TextStyle style) => GoogleFonts.quando(textStyle: style);

TextStyle _quantico(TextStyle style) => GoogleFonts.quantico(textStyle: style);

TextStyle _quattrocento(TextStyle style) => GoogleFonts.quattrocento(textStyle: style);

TextStyle _quattrocentoSans(TextStyle style) => GoogleFonts.quattrocentoSans(textStyle: style);

TextStyle _questrial(TextStyle style) => GoogleFonts.questrial(textStyle: style);

TextStyle _quicksand(TextStyle style) => GoogleFonts.quicksand(textStyle: style);

TextStyle _quintessential(TextStyle style) => GoogleFonts.quintessential(textStyle: style);

TextStyle _qwigley(TextStyle style) => GoogleFonts.qwigley(textStyle: style);

TextStyle _qwitcherGrypen(TextStyle style) => GoogleFonts.qwitcherGrypen(textStyle: style);

TextStyle _rem(TextStyle style) => GoogleFonts.rem(textStyle: style);

TextStyle _racingSansOne(TextStyle style) => GoogleFonts.racingSansOne(textStyle: style);

TextStyle _radioCanada(TextStyle style) => GoogleFonts.radioCanada(textStyle: style);

TextStyle _radioCanadaBig(TextStyle style) => GoogleFonts.radioCanadaBig(textStyle: style);

TextStyle _radley(TextStyle style) => GoogleFonts.radley(textStyle: style);

TextStyle _rajdhani(TextStyle style) => GoogleFonts.rajdhani(textStyle: style);

TextStyle _rakkas(TextStyle style) => GoogleFonts.rakkas(textStyle: style);

TextStyle _raleway(TextStyle style) => GoogleFonts.raleway(textStyle: style);

TextStyle _ralewayDots(TextStyle style) => GoogleFonts.ralewayDots(textStyle: style);

TextStyle _ramabhadra(TextStyle style) => GoogleFonts.ramabhadra(textStyle: style);

TextStyle _ramaraja(TextStyle style) => GoogleFonts.ramaraja(textStyle: style);

TextStyle _rambla(TextStyle style) => GoogleFonts.rambla(textStyle: style);

TextStyle _rammettoOne(TextStyle style) => GoogleFonts.rammettoOne(textStyle: style);

TextStyle _rampartOne(TextStyle style) => GoogleFonts.rampartOne(textStyle: style);

TextStyle _ranchers(TextStyle style) => GoogleFonts.ranchers(textStyle: style);

TextStyle _rancho(TextStyle style) => GoogleFonts.rancho(textStyle: style);

TextStyle _ranga(TextStyle style) => GoogleFonts.ranga(textStyle: style);

TextStyle _rasa(TextStyle style) => GoogleFonts.rasa(textStyle: style);

TextStyle _rationale(TextStyle style) => GoogleFonts.rationale(textStyle: style);

TextStyle _raviPrakash(TextStyle style) => GoogleFonts.raviPrakash(textStyle: style);

TextStyle _readexPro(TextStyle style) => GoogleFonts.readexPro(textStyle: style);

TextStyle _recursive(TextStyle style) => GoogleFonts.recursive(textStyle: style);

TextStyle _redHatDisplay(TextStyle style) => GoogleFonts.redHatDisplay(textStyle: style);

TextStyle _redHatMono(TextStyle style) => GoogleFonts.redHatMono(textStyle: style);

TextStyle _redHatText(TextStyle style) => GoogleFonts.redHatText(textStyle: style);

TextStyle _redRose(TextStyle style) => GoogleFonts.redRose(textStyle: style);

TextStyle _redacted(TextStyle style) => GoogleFonts.redacted(textStyle: style);

TextStyle _redactedScript(TextStyle style) => GoogleFonts.redactedScript(textStyle: style);

TextStyle _redditMono(TextStyle style) => GoogleFonts.redditMono(textStyle: style);

TextStyle _redditSans(TextStyle style) => GoogleFonts.redditSans(textStyle: style);

TextStyle _redditSansCondensed(TextStyle style) => GoogleFonts.redditSansCondensed(textStyle: style);

TextStyle _redressed(TextStyle style) => GoogleFonts.redressed(textStyle: style);

TextStyle _reemKufi(TextStyle style) => GoogleFonts.reemKufi(textStyle: style);

TextStyle _reemKufiFun(TextStyle style) => GoogleFonts.reemKufiFun(textStyle: style);

TextStyle _reemKufiInk(TextStyle style) => GoogleFonts.reemKufiInk(textStyle: style);

TextStyle _reenieBeanie(TextStyle style) => GoogleFonts.reenieBeanie(textStyle: style);

TextStyle _reggaeOne(TextStyle style) => GoogleFonts.reggaeOne(textStyle: style);

TextStyle _rethinkSans(TextStyle style) => GoogleFonts.rethinkSans(textStyle: style);

TextStyle _revalia(TextStyle style) => GoogleFonts.revalia(textStyle: style);

TextStyle _rhodiumLibre(TextStyle style) => GoogleFonts.rhodiumLibre(textStyle: style);

TextStyle _ribeye(TextStyle style) => GoogleFonts.ribeye(textStyle: style);

TextStyle _ribeyeMarrow(TextStyle style) => GoogleFonts.ribeyeMarrow(textStyle: style);

TextStyle _righteous(TextStyle style) => GoogleFonts.righteous(textStyle: style);

TextStyle _risque(TextStyle style) => GoogleFonts.risque(textStyle: style);

TextStyle _roadRage(TextStyle style) => GoogleFonts.roadRage(textStyle: style);

TextStyle _roboto(TextStyle style) => GoogleFonts.roboto(textStyle: style);

TextStyle _robotoFlex(TextStyle style) => GoogleFonts.robotoFlex(textStyle: style);

TextStyle _robotoMono(TextStyle style) => GoogleFonts.robotoMono(textStyle: style);

TextStyle _robotoSerif(TextStyle style) => GoogleFonts.robotoSerif(textStyle: style);

TextStyle _robotoSlab(TextStyle style) => GoogleFonts.robotoSlab(textStyle: style);

TextStyle _rochester(TextStyle style) => GoogleFonts.rochester(textStyle: style);

TextStyle _rock3d(TextStyle style) => GoogleFonts.rock3d(textStyle: style);

TextStyle _rockSalt(TextStyle style) => GoogleFonts.rockSalt(textStyle: style);

TextStyle _rocknRollOne(TextStyle style) => GoogleFonts.rocknRollOne(textStyle: style);

TextStyle _rokkitt(TextStyle style) => GoogleFonts.rokkitt(textStyle: style);

TextStyle _romanesco(TextStyle style) => GoogleFonts.romanesco(textStyle: style);

TextStyle _ropaSans(TextStyle style) => GoogleFonts.ropaSans(textStyle: style);

TextStyle _rosario(TextStyle style) => GoogleFonts.rosario(textStyle: style);

TextStyle _rosarivo(TextStyle style) => GoogleFonts.rosarivo(textStyle: style);

TextStyle _rougeScript(TextStyle style) => GoogleFonts.rougeScript(textStyle: style);

TextStyle _rowdies(TextStyle style) => GoogleFonts.rowdies(textStyle: style);

TextStyle _rozhaOne(TextStyle style) => GoogleFonts.rozhaOne(textStyle: style);

TextStyle _rubik(TextStyle style) => GoogleFonts.rubik(textStyle: style);

TextStyle _rubik80sFade(TextStyle style) => GoogleFonts.rubik80sFade(textStyle: style);

TextStyle _rubikBeastly(TextStyle style) => GoogleFonts.rubikBeastly(textStyle: style);

TextStyle _rubikBrokenFax(TextStyle style) => GoogleFonts.rubikBrokenFax(textStyle: style);

TextStyle _rubikBubbles(TextStyle style) => GoogleFonts.rubikBubbles(textStyle: style);

TextStyle _rubikBurned(TextStyle style) => GoogleFonts.rubikBurned(textStyle: style);

TextStyle _rubikDirt(TextStyle style) => GoogleFonts.rubikDirt(textStyle: style);

TextStyle _rubikDistressed(TextStyle style) => GoogleFonts.rubikDistressed(textStyle: style);

TextStyle _rubikDoodleShadow(TextStyle style) => GoogleFonts.rubikDoodleShadow(textStyle: style);

TextStyle _rubikDoodleTriangles(TextStyle style) => GoogleFonts.rubikDoodleTriangles(textStyle: style);

TextStyle _rubikGemstones(TextStyle style) => GoogleFonts.rubikGemstones(textStyle: style);

TextStyle _rubikGlitch(TextStyle style) => GoogleFonts.rubikGlitch(textStyle: style);

TextStyle _rubikGlitchPop(TextStyle style) => GoogleFonts.rubikGlitchPop(textStyle: style);

TextStyle _rubikIso(TextStyle style) => GoogleFonts.rubikIso(textStyle: style);

TextStyle _rubikLines(TextStyle style) => GoogleFonts.rubikLines(textStyle: style);

TextStyle _rubikMaps(TextStyle style) => GoogleFonts.rubikMaps(textStyle: style);

TextStyle _rubikMarkerHatch(TextStyle style) => GoogleFonts.rubikMarkerHatch(textStyle: style);

TextStyle _rubikMaze(TextStyle style) => GoogleFonts.rubikMaze(textStyle: style);

TextStyle _rubikMicrobe(TextStyle style) => GoogleFonts.rubikMicrobe(textStyle: style);

TextStyle _rubikMonoOne(TextStyle style) => GoogleFonts.rubikMonoOne(textStyle: style);

TextStyle _rubikMoonrocks(TextStyle style) => GoogleFonts.rubikMoonrocks(textStyle: style);

TextStyle _rubikPixels(TextStyle style) => GoogleFonts.rubikPixels(textStyle: style);

TextStyle _rubikPuddles(TextStyle style) => GoogleFonts.rubikPuddles(textStyle: style);

TextStyle _rubikScribble(TextStyle style) => GoogleFonts.rubikScribble(textStyle: style);

TextStyle _rubikSprayPaint(TextStyle style) => GoogleFonts.rubikSprayPaint(textStyle: style);

TextStyle _rubikStorm(TextStyle style) => GoogleFonts.rubikStorm(textStyle: style);

TextStyle _rubikVinyl(TextStyle style) => GoogleFonts.rubikVinyl(textStyle: style);

TextStyle _rubikWetPaint(TextStyle style) => GoogleFonts.rubikWetPaint(textStyle: style);

TextStyle _ruda(TextStyle style) => GoogleFonts.ruda(textStyle: style);

TextStyle _rufina(TextStyle style) => GoogleFonts.rufina(textStyle: style);

TextStyle _rugeBoogie(TextStyle style) => GoogleFonts.rugeBoogie(textStyle: style);

TextStyle _ruluko(TextStyle style) => GoogleFonts.ruluko(textStyle: style);

TextStyle _rumRaisin(TextStyle style) => GoogleFonts.rumRaisin(textStyle: style);

TextStyle _ruslanDisplay(TextStyle style) => GoogleFonts.ruslanDisplay(textStyle: style);

TextStyle _russoOne(TextStyle style) => GoogleFonts.russoOne(textStyle: style);

TextStyle _ruthie(TextStyle style) => GoogleFonts.ruthie(textStyle: style);

TextStyle _ruwudu(TextStyle style) => GoogleFonts.ruwudu(textStyle: style);

TextStyle _rye(TextStyle style) => GoogleFonts.rye(textStyle: style);

TextStyle _stixTwoText(TextStyle style) => GoogleFonts.stixTwoText(textStyle: style);

TextStyle _sacramento(TextStyle style) => GoogleFonts.sacramento(textStyle: style);

TextStyle _sahitya(TextStyle style) => GoogleFonts.sahitya(textStyle: style);

TextStyle _sail(TextStyle style) => GoogleFonts.sail(textStyle: style);

TextStyle _saira(TextStyle style) => GoogleFonts.saira(textStyle: style);

TextStyle _salsa(TextStyle style) => GoogleFonts.salsa(textStyle: style);

TextStyle _sanchez(TextStyle style) => GoogleFonts.sanchez(textStyle: style);

TextStyle _sancreek(TextStyle style) => GoogleFonts.sancreek(textStyle: style);

TextStyle _sansita(TextStyle style) => GoogleFonts.sansita(textStyle: style);

TextStyle _sansitaSwashed(TextStyle style) => GoogleFonts.sansitaSwashed(textStyle: style);

TextStyle _sarabun(TextStyle style) => GoogleFonts.sarabun(textStyle: style);

TextStyle _sarala(TextStyle style) => GoogleFonts.sarala(textStyle: style);

TextStyle _sarina(TextStyle style) => GoogleFonts.sarina(textStyle: style);

TextStyle _sarpanch(TextStyle style) => GoogleFonts.sarpanch(textStyle: style);

TextStyle _sassyFrass(TextStyle style) => GoogleFonts.sassyFrass(textStyle: style);

TextStyle _satisfy(TextStyle style) => GoogleFonts.satisfy(textStyle: style);

TextStyle _sawarabiGothic(TextStyle style) => GoogleFonts.sawarabiGothic(textStyle: style);

TextStyle _sawarabiMincho(TextStyle style) => GoogleFonts.sawarabiMincho(textStyle: style);

TextStyle _scada(TextStyle style) => GoogleFonts.scada(textStyle: style);

TextStyle _scheherazadeNew(TextStyle style) => GoogleFonts.scheherazadeNew(textStyle: style);

TextStyle _schibstedGrotesk(TextStyle style) => GoogleFonts.schibstedGrotesk(textStyle: style);

TextStyle _schoolbell(TextStyle style) => GoogleFonts.schoolbell(textStyle: style);

TextStyle _scopeOne(TextStyle style) => GoogleFonts.scopeOne(textStyle: style);

TextStyle _seaweedScript(TextStyle style) => GoogleFonts.seaweedScript(textStyle: style);

TextStyle _secularOne(TextStyle style) => GoogleFonts.secularOne(textStyle: style);

TextStyle _sedan(TextStyle style) => GoogleFonts.sedan(textStyle: style);

TextStyle _sedanSc(TextStyle style) => GoogleFonts.sedanSc(textStyle: style);

TextStyle _sedgwickAve(TextStyle style) => GoogleFonts.sedgwickAve(textStyle: style);

TextStyle _sedgwickAveDisplay(TextStyle style) => GoogleFonts.sedgwickAveDisplay(textStyle: style);

TextStyle _sen(TextStyle style) => GoogleFonts.sen(textStyle: style);

TextStyle _sendFlowers(TextStyle style) => GoogleFonts.sendFlowers(textStyle: style);

TextStyle _sevillana(TextStyle style) => GoogleFonts.sevillana(textStyle: style);

TextStyle _seymourOne(TextStyle style) => GoogleFonts.seymourOne(textStyle: style);

TextStyle _shadowsIntoLight(TextStyle style) => GoogleFonts.shadowsIntoLight(textStyle: style);

TextStyle _shadowsIntoLightTwo(TextStyle style) => GoogleFonts.shadowsIntoLightTwo(textStyle: style);

TextStyle _shalimar(TextStyle style) => GoogleFonts.shalimar(textStyle: style);

TextStyle _shantellSans(TextStyle style) => GoogleFonts.shantellSans(textStyle: style);

TextStyle _shanti(TextStyle style) => GoogleFonts.shanti(textStyle: style);

TextStyle _share(TextStyle style) => GoogleFonts.share(textStyle: style);

TextStyle _shareTech(TextStyle style) => GoogleFonts.shareTech(textStyle: style);

TextStyle _shareTechMono(TextStyle style) => GoogleFonts.shareTechMono(textStyle: style);

TextStyle _shipporiAntique(TextStyle style) => GoogleFonts.shipporiAntique(textStyle: style);

TextStyle _shipporiAntiqueB1(TextStyle style) => GoogleFonts.shipporiAntiqueB1(textStyle: style);

TextStyle _shipporiMincho(TextStyle style) => GoogleFonts.shipporiMincho(textStyle: style);

TextStyle _shipporiMinchoB1(TextStyle style) => GoogleFonts.shipporiMinchoB1(textStyle: style);

TextStyle _shizuru(TextStyle style) => GoogleFonts.shizuru(textStyle: style);

TextStyle _shojumaru(TextStyle style) => GoogleFonts.shojumaru(textStyle: style);

TextStyle _shortStack(TextStyle style) => GoogleFonts.shortStack(textStyle: style);

TextStyle _shrikhand(TextStyle style) => GoogleFonts.shrikhand(textStyle: style);

TextStyle _siemreap(TextStyle style) => GoogleFonts.siemreap(textStyle: style);

TextStyle _sigmar(TextStyle style) => GoogleFonts.sigmar(textStyle: style);

TextStyle _sigmarOne(TextStyle style) => GoogleFonts.sigmarOne(textStyle: style);

TextStyle _signika(TextStyle style) => GoogleFonts.signika(textStyle: style);

TextStyle _signikaNegative(TextStyle style) => GoogleFonts.signikaNegative(textStyle: style);

TextStyle _silkscreen(TextStyle style) => GoogleFonts.silkscreen(textStyle: style);

TextStyle _simonetta(TextStyle style) => GoogleFonts.simonetta(textStyle: style);

TextStyle _singleDay(TextStyle style) => GoogleFonts.singleDay(textStyle: style);

TextStyle _sintony(TextStyle style) => GoogleFonts.sintony(textStyle: style);

TextStyle _sirinStencil(TextStyle style) => GoogleFonts.sirinStencil(textStyle: style);

TextStyle _sixCaps(TextStyle style) => GoogleFonts.sixCaps(textStyle: style);

TextStyle _sixtyfour(TextStyle style) => GoogleFonts.sixtyfour(textStyle: style);

TextStyle _skranji(TextStyle style) => GoogleFonts.skranji(textStyle: style);

TextStyle _slabo13px(TextStyle style) => GoogleFonts.slabo13px(textStyle: style);

TextStyle _slabo27px(TextStyle style) => GoogleFonts.slabo27px(textStyle: style);

TextStyle _slackey(TextStyle style) => GoogleFonts.slackey(textStyle: style);

TextStyle _slacksideOne(TextStyle style) => GoogleFonts.slacksideOne(textStyle: style);

TextStyle _smokum(TextStyle style) => GoogleFonts.smokum(textStyle: style);

TextStyle _smooch(TextStyle style) => GoogleFonts.smooch(textStyle: style);

TextStyle _smoochSans(TextStyle style) => GoogleFonts.smoochSans(textStyle: style);

TextStyle _smythe(TextStyle style) => GoogleFonts.smythe(textStyle: style);

TextStyle _sniglet(TextStyle style) => GoogleFonts.sniglet(textStyle: style);

TextStyle _snippet(TextStyle style) => GoogleFonts.snippet(textStyle: style);

TextStyle _snowburstOne(TextStyle style) => GoogleFonts.snowburstOne(textStyle: style);

TextStyle _sofadiOne(TextStyle style) => GoogleFonts.sofadiOne(textStyle: style);

TextStyle _sofia(TextStyle style) => GoogleFonts.sofia(textStyle: style);

TextStyle _sofiaSans(TextStyle style) => GoogleFonts.sofiaSans(textStyle: style);

TextStyle _sofiaSansCondensed(TextStyle style) => GoogleFonts.sofiaSansCondensed(textStyle: style);

TextStyle _sofiaSansExtraCondensed(TextStyle style) => GoogleFonts.sofiaSansExtraCondensed(textStyle: style);

TextStyle _sofiaSansSemiCondensed(TextStyle style) => GoogleFonts.sofiaSansSemiCondensed(textStyle: style);

TextStyle _solitreo(TextStyle style) => GoogleFonts.solitreo(textStyle: style);

TextStyle _solway(TextStyle style) => GoogleFonts.solway(textStyle: style);

TextStyle _sometypeMono(TextStyle style) => GoogleFonts.sometypeMono(textStyle: style);

TextStyle _songMyung(TextStyle style) => GoogleFonts.songMyung(textStyle: style);

TextStyle _sono(TextStyle style) => GoogleFonts.sono(textStyle: style);

TextStyle _sonsieOne(TextStyle style) => GoogleFonts.sonsieOne(textStyle: style);

TextStyle _sora(TextStyle style) => GoogleFonts.sora(textStyle: style);

TextStyle _sortsMillGoudy(TextStyle style) => GoogleFonts.sortsMillGoudy(textStyle: style);

TextStyle _sourceCodePro(TextStyle style) => GoogleFonts.sourceCodePro(textStyle: style);

TextStyle _sourceSans3(TextStyle style) => GoogleFonts.sourceSans3(textStyle: style);

TextStyle _sourceSerif4(TextStyle style) => GoogleFonts.sourceSerif4(textStyle: style);

TextStyle _spaceGrotesk(TextStyle style) => GoogleFonts.spaceGrotesk(textStyle: style);

TextStyle _spaceMono(TextStyle style) => GoogleFonts.spaceMono(textStyle: style);

TextStyle _specialElite(TextStyle style) => GoogleFonts.specialElite(textStyle: style);

TextStyle _spectral(TextStyle style) => GoogleFonts.spectral(textStyle: style);

TextStyle _spectralSc(TextStyle style) => GoogleFonts.spectralSc(textStyle: style);

TextStyle _spicyRice(TextStyle style) => GoogleFonts.spicyRice(textStyle: style);

TextStyle _spinnaker(TextStyle style) => GoogleFonts.spinnaker(textStyle: style);

TextStyle _spirax(TextStyle style) => GoogleFonts.spirax(textStyle: style);

TextStyle _splash(TextStyle style) => GoogleFonts.splash(textStyle: style);

TextStyle _splineSans(TextStyle style) => GoogleFonts.splineSans(textStyle: style);

TextStyle _splineSansMono(TextStyle style) => GoogleFonts.splineSansMono(textStyle: style);

TextStyle _squadaOne(TextStyle style) => GoogleFonts.squadaOne(textStyle: style);

TextStyle _squarePeg(TextStyle style) => GoogleFonts.squarePeg(textStyle: style);

TextStyle _sreeKrushnadevaraya(TextStyle style) => GoogleFonts.sreeKrushnadevaraya(textStyle: style);

TextStyle _sriracha(TextStyle style) => GoogleFonts.sriracha(textStyle: style);

TextStyle _srisakdi(TextStyle style) => GoogleFonts.srisakdi(textStyle: style);

TextStyle _staatliches(TextStyle style) => GoogleFonts.staatliches(textStyle: style);

TextStyle _stalemate(TextStyle style) => GoogleFonts.stalemate(textStyle: style);

TextStyle _stalinistOne(TextStyle style) => GoogleFonts.stalinistOne(textStyle: style);

TextStyle _stardosStencil(TextStyle style) => GoogleFonts.stardosStencil(textStyle: style);

TextStyle _stick(TextStyle style) => GoogleFonts.stick(textStyle: style);

TextStyle _stickNoBills(TextStyle style) => GoogleFonts.stickNoBills(textStyle: style);

TextStyle _stintUltraCondensed(TextStyle style) => GoogleFonts.stintUltraCondensed(textStyle: style);

TextStyle _stintUltraExpanded(TextStyle style) => GoogleFonts.stintUltraExpanded(textStyle: style);

TextStyle _stoke(TextStyle style) => GoogleFonts.stoke(textStyle: style);

TextStyle _strait(TextStyle style) => GoogleFonts.strait(textStyle: style);

TextStyle _styleScript(TextStyle style) => GoogleFonts.styleScript(textStyle: style);

TextStyle _stylish(TextStyle style) => GoogleFonts.stylish(textStyle: style);

TextStyle _sueEllenFrancisco(TextStyle style) => GoogleFonts.sueEllenFrancisco(textStyle: style);

TextStyle _suezOne(TextStyle style) => GoogleFonts.suezOne(textStyle: style);

TextStyle _sulphurPoint(TextStyle style) => GoogleFonts.sulphurPoint(textStyle: style);

TextStyle _sumana(TextStyle style) => GoogleFonts.sumana(textStyle: style);

TextStyle _sunflower(TextStyle style) => GoogleFonts.sunflower(textStyle: style);

TextStyle _sunshiney(TextStyle style) => GoogleFonts.sunshiney(textStyle: style);

TextStyle _supermercadoOne(TextStyle style) => GoogleFonts.supermercadoOne(textStyle: style);

TextStyle _sura(TextStyle style) => GoogleFonts.sura(textStyle: style);

TextStyle _suranna(TextStyle style) => GoogleFonts.suranna(textStyle: style);

TextStyle _suravaram(TextStyle style) => GoogleFonts.suravaram(textStyle: style);

TextStyle _suwannaphum(TextStyle style) => GoogleFonts.suwannaphum(textStyle: style);

TextStyle _swankyAndMooMoo(TextStyle style) => GoogleFonts.swankyAndMooMoo(textStyle: style);

TextStyle _syncopate(TextStyle style) => GoogleFonts.syncopate(textStyle: style);

TextStyle _syne(TextStyle style) => GoogleFonts.syne(textStyle: style);

TextStyle _syneMono(TextStyle style) => GoogleFonts.syneMono(textStyle: style);

TextStyle _syneTactile(TextStyle style) => GoogleFonts.syneTactile(textStyle: style);

TextStyle _tacOne(TextStyle style) => GoogleFonts.tacOne(textStyle: style);

TextStyle _taiHeritagePro(TextStyle style) => GoogleFonts.taiHeritagePro(textStyle: style);

TextStyle _tajawal(TextStyle style) => GoogleFonts.tajawal(textStyle: style);

TextStyle _tangerine(TextStyle style) => GoogleFonts.tangerine(textStyle: style);

TextStyle _tapestry(TextStyle style) => GoogleFonts.tapestry(textStyle: style);

TextStyle _taprom(TextStyle style) => GoogleFonts.taprom(textStyle: style);

TextStyle _tauri(TextStyle style) => GoogleFonts.tauri(textStyle: style);

TextStyle _taviraj(TextStyle style) => GoogleFonts.taviraj(textStyle: style);

TextStyle _teachers(TextStyle style) => GoogleFonts.teachers(textStyle: style);

TextStyle _teko(TextStyle style) => GoogleFonts.teko(textStyle: style);

TextStyle _tektur(TextStyle style) => GoogleFonts.tektur(textStyle: style);

TextStyle _telex(TextStyle style) => GoogleFonts.telex(textStyle: style);

TextStyle _tenaliRamakrishna(TextStyle style) => GoogleFonts.tenaliRamakrishna(textStyle: style);

TextStyle _tenorSans(TextStyle style) => GoogleFonts.tenorSans(textStyle: style);

TextStyle _textMeOne(TextStyle style) => GoogleFonts.textMeOne(textStyle: style);

TextStyle _texturina(TextStyle style) => GoogleFonts.texturina(textStyle: style);

TextStyle _thasadith(TextStyle style) => GoogleFonts.thasadith(textStyle: style);

TextStyle _theGirlNextDoor(TextStyle style) => GoogleFonts.theGirlNextDoor(textStyle: style);

TextStyle _theNautigal(TextStyle style) => GoogleFonts.theNautigal(textStyle: style);

TextStyle _tienne(TextStyle style) => GoogleFonts.tienne(textStyle: style);

TextStyle _tillana(TextStyle style) => GoogleFonts.tillana(textStyle: style);

TextStyle _tiltNeon(TextStyle style) => GoogleFonts.tiltNeon(textStyle: style);

TextStyle _tiltPrism(TextStyle style) => GoogleFonts.tiltPrism(textStyle: style);

TextStyle _tiltWarp(TextStyle style) => GoogleFonts.tiltWarp(textStyle: style);

TextStyle _timmana(TextStyle style) => GoogleFonts.timmana(textStyle: style);

TextStyle _tinos(TextStyle style) => GoogleFonts.tinos(textStyle: style);

TextStyle _tiny5(TextStyle style) => GoogleFonts.tiny5(textStyle: style);

TextStyle _tiroBangla(TextStyle style) => GoogleFonts.tiroBangla(textStyle: style);

TextStyle _tiroDevanagariHindi(TextStyle style) => GoogleFonts.tiroDevanagariHindi(textStyle: style);

TextStyle _tiroDevanagariMarathi(TextStyle style) => GoogleFonts.tiroDevanagariMarathi(textStyle: style);

TextStyle _tiroDevanagariSanskrit(TextStyle style) => GoogleFonts.tiroDevanagariSanskrit(textStyle: style);

TextStyle _tiroGurmukhi(TextStyle style) => GoogleFonts.tiroGurmukhi(textStyle: style);

TextStyle _tiroKannada(TextStyle style) => GoogleFonts.tiroKannada(textStyle: style);

TextStyle _tiroTamil(TextStyle style) => GoogleFonts.tiroTamil(textStyle: style);

TextStyle _tiroTelugu(TextStyle style) => GoogleFonts.tiroTelugu(textStyle: style);

TextStyle _titanOne(TextStyle style) => GoogleFonts.titanOne(textStyle: style);

TextStyle _titilliumWeb(TextStyle style) => GoogleFonts.titilliumWeb(textStyle: style);

TextStyle _tomorrow(TextStyle style) => GoogleFonts.tomorrow(textStyle: style);

TextStyle _tourney(TextStyle style) => GoogleFonts.tourney(textStyle: style);

TextStyle _tradeWinds(TextStyle style) => GoogleFonts.tradeWinds(textStyle: style);

TextStyle _trainOne(TextStyle style) => GoogleFonts.trainOne(textStyle: style);

TextStyle _trirong(TextStyle style) => GoogleFonts.trirong(textStyle: style);

TextStyle _trispace(TextStyle style) => GoogleFonts.trispace(textStyle: style);

TextStyle _trocchi(TextStyle style) => GoogleFonts.trocchi(textStyle: style);

TextStyle _trochut(TextStyle style) => GoogleFonts.trochut(textStyle: style);

TextStyle _truculenta(TextStyle style) => GoogleFonts.truculenta(textStyle: style);

TextStyle _trykker(TextStyle style) => GoogleFonts.trykker(textStyle: style);

TextStyle _tsukimiRounded(TextStyle style) => GoogleFonts.tsukimiRounded(textStyle: style);

TextStyle _tulpenOne(TextStyle style) => GoogleFonts.tulpenOne(textStyle: style);

TextStyle _turretRoad(TextStyle style) => GoogleFonts.turretRoad(textStyle: style);

TextStyle _twinkleStar(TextStyle style) => GoogleFonts.twinkleStar(textStyle: style);

TextStyle _ubuntu(TextStyle style) => GoogleFonts.ubuntu(textStyle: style);

TextStyle _ubuntuCondensed(TextStyle style) => GoogleFonts.ubuntuCondensed(textStyle: style);

TextStyle _ubuntuMono(TextStyle style) => GoogleFonts.ubuntuMono(textStyle: style);

TextStyle _ubuntuSans(TextStyle style) => GoogleFonts.ubuntuSans(textStyle: style);

TextStyle _ubuntuSansMono(TextStyle style) => GoogleFonts.ubuntuSansMono(textStyle: style);

TextStyle _uchen(TextStyle style) => GoogleFonts.uchen(textStyle: style);

TextStyle _ultra(TextStyle style) => GoogleFonts.ultra(textStyle: style);

TextStyle _unbounded(TextStyle style) => GoogleFonts.unbounded(textStyle: style);

TextStyle _uncialAntiqua(TextStyle style) => GoogleFonts.uncialAntiqua(textStyle: style);

TextStyle _underdog(TextStyle style) => GoogleFonts.underdog(textStyle: style);

TextStyle _unicaOne(TextStyle style) => GoogleFonts.unicaOne(textStyle: style);

TextStyle _unifrakturCook(TextStyle style) => GoogleFonts.unifrakturCook(textStyle: style);

TextStyle _unifrakturMaguntia(TextStyle style) => GoogleFonts.unifrakturMaguntia(textStyle: style);

TextStyle _unkempt(TextStyle style) => GoogleFonts.unkempt(textStyle: style);

TextStyle _unlock(TextStyle style) => GoogleFonts.unlock(textStyle: style);

TextStyle _unna(TextStyle style) => GoogleFonts.unna(textStyle: style);

TextStyle _updock(TextStyle style) => GoogleFonts.updock(textStyle: style);

TextStyle _urbanist(TextStyle style) => GoogleFonts.urbanist(textStyle: style);

TextStyle _vt323(TextStyle style) => GoogleFonts.vt323(textStyle: style);

TextStyle _vampiroOne(TextStyle style) => GoogleFonts.vampiroOne(textStyle: style);

TextStyle _varela(TextStyle style) => GoogleFonts.varela(textStyle: style);

TextStyle _varelaRound(TextStyle style) => GoogleFonts.varelaRound(textStyle: style);

TextStyle _varta(TextStyle style) => GoogleFonts.varta(textStyle: style);

TextStyle _vastShadow(TextStyle style) => GoogleFonts.vastShadow(textStyle: style);

TextStyle _vazirmatn(TextStyle style) => GoogleFonts.vazirmatn(textStyle: style);

TextStyle _vesperLibre(TextStyle style) => GoogleFonts.vesperLibre(textStyle: style);

TextStyle _viaodaLibre(TextStyle style) => GoogleFonts.viaodaLibre(textStyle: style);

TextStyle _vibes(TextStyle style) => GoogleFonts.vibes(textStyle: style);

TextStyle _vibur(TextStyle style) => GoogleFonts.vibur(textStyle: style);

TextStyle _victorMono(TextStyle style) => GoogleFonts.victorMono(textStyle: style);

TextStyle _vidaloka(TextStyle style) => GoogleFonts.vidaloka(textStyle: style);

TextStyle _viga(TextStyle style) => GoogleFonts.viga(textStyle: style);

TextStyle _vinaSans(TextStyle style) => GoogleFonts.vinaSans(textStyle: style);

TextStyle _voces(TextStyle style) => GoogleFonts.voces(textStyle: style);

TextStyle _volkhov(TextStyle style) => GoogleFonts.volkhov(textStyle: style);

TextStyle _vollkorn(TextStyle style) => GoogleFonts.vollkorn(textStyle: style);

TextStyle _vollkornSc(TextStyle style) => GoogleFonts.vollkornSc(textStyle: style);

TextStyle _voltaire(TextStyle style) => GoogleFonts.voltaire(textStyle: style);

TextStyle _vujahdayScript(TextStyle style) => GoogleFonts.vujahdayScript(textStyle: style);

TextStyle _waitingForTheSunrise(TextStyle style) => GoogleFonts.waitingForTheSunrise(textStyle: style);

TextStyle _wallpoet(TextStyle style) => GoogleFonts.wallpoet(textStyle: style);

TextStyle _walterTurncoat(TextStyle style) => GoogleFonts.walterTurncoat(textStyle: style);

TextStyle _warnes(TextStyle style) => GoogleFonts.warnes(textStyle: style);

TextStyle _waterBrush(TextStyle style) => GoogleFonts.waterBrush(textStyle: style);

TextStyle _waterfall(TextStyle style) => GoogleFonts.waterfall(textStyle: style);

TextStyle _wavefont(TextStyle style) => GoogleFonts.wavefont(textStyle: style);

TextStyle _wellfleet(TextStyle style) => GoogleFonts.wellfleet(textStyle: style);

TextStyle _wendyOne(TextStyle style) => GoogleFonts.wendyOne(textStyle: style);

TextStyle _whisper(TextStyle style) => GoogleFonts.whisper(textStyle: style);

TextStyle _windSong(TextStyle style) => GoogleFonts.windSong(textStyle: style);

TextStyle _wireOne(TextStyle style) => GoogleFonts.wireOne(textStyle: style);

TextStyle _wittgenstein(TextStyle style) => GoogleFonts.wittgenstein(textStyle: style);

TextStyle _wixMadeforDisplay(TextStyle style) => GoogleFonts.wixMadeforDisplay(textStyle: style);

TextStyle _wixMadeforText(TextStyle style) => GoogleFonts.wixMadeforText(textStyle: style);

TextStyle _workSans(TextStyle style) => GoogleFonts.workSans(textStyle: style);

TextStyle _workbench(TextStyle style) => GoogleFonts.workbench(textStyle: style);

TextStyle _xanhMono(TextStyle style) => GoogleFonts.xanhMono(textStyle: style);

TextStyle _yaldevi(TextStyle style) => GoogleFonts.yaldevi(textStyle: style);

TextStyle _yanoneKaffeesatz(TextStyle style) => GoogleFonts.yanoneKaffeesatz(textStyle: style);

TextStyle _yantramanav(TextStyle style) => GoogleFonts.yantramanav(textStyle: style);

TextStyle _yarndings12(TextStyle style) => GoogleFonts.yarndings12(textStyle: style);

TextStyle _yarndings12Charted(TextStyle style) => GoogleFonts.yarndings12Charted(textStyle: style);

TextStyle _yarndings20(TextStyle style) => GoogleFonts.yarndings20(textStyle: style);

TextStyle _yarndings20Charted(TextStyle style) => GoogleFonts.yarndings20Charted(textStyle: style);

TextStyle _yatraOne(TextStyle style) => GoogleFonts.yatraOne(textStyle: style);

TextStyle _yellowtail(TextStyle style) => GoogleFonts.yellowtail(textStyle: style);

TextStyle _yeonSung(TextStyle style) => GoogleFonts.yeonSung(textStyle: style);

TextStyle _yesevaOne(TextStyle style) => GoogleFonts.yesevaOne(textStyle: style);

TextStyle _yesteryear(TextStyle style) => GoogleFonts.yesteryear(textStyle: style);

TextStyle _yomogi(TextStyle style) => GoogleFonts.yomogi(textStyle: style);

TextStyle _youngSerif(TextStyle style) => GoogleFonts.youngSerif(textStyle: style);

TextStyle _yrsa(TextStyle style) => GoogleFonts.yrsa(textStyle: style);

TextStyle _ysabeau(TextStyle style) => GoogleFonts.ysabeau(textStyle: style);

TextStyle _ysabeauInfant(TextStyle style) => GoogleFonts.ysabeauInfant(textStyle: style);

TextStyle _ysabeauOffice(TextStyle style) => GoogleFonts.ysabeauOffice(textStyle: style);

TextStyle _ysabeauSc(TextStyle style) => GoogleFonts.ysabeauSc(textStyle: style);

TextStyle _yujiBoku(TextStyle style) => GoogleFonts.yujiBoku(textStyle: style);

TextStyle _yujiHentaiganaAkari(TextStyle style) => GoogleFonts.yujiHentaiganaAkari(textStyle: style);

TextStyle _yujiHentaiganaAkebono(TextStyle style) => GoogleFonts.yujiHentaiganaAkebono(textStyle: style);

TextStyle _yujiMai(TextStyle style) => GoogleFonts.yujiMai(textStyle: style);

TextStyle _yujiSyuku(TextStyle style) => GoogleFonts.yujiSyuku(textStyle: style);

TextStyle _yuseiMagic(TextStyle style) => GoogleFonts.yuseiMagic(textStyle: style);

TextStyle _zcoolKuaiLe(TextStyle style) => GoogleFonts.zcoolKuaiLe(textStyle: style);

TextStyle _zcoolQingKeHuangYou(TextStyle style) => GoogleFonts.zcoolQingKeHuangYou(textStyle: style);

TextStyle _zcoolXiaoWei(TextStyle style) => GoogleFonts.zcoolXiaoWei(textStyle: style);

TextStyle _zain(TextStyle style) => GoogleFonts.zain(textStyle: style);

TextStyle _zenAntique(TextStyle style) => GoogleFonts.zenAntique(textStyle: style);

TextStyle _zenAntiqueSoft(TextStyle style) => GoogleFonts.zenAntiqueSoft(textStyle: style);

TextStyle _zenDots(TextStyle style) => GoogleFonts.zenDots(textStyle: style);

TextStyle _zenKakuGothicAntique(TextStyle style) => GoogleFonts.zenKakuGothicAntique(textStyle: style);

TextStyle _zenKakuGothicNew(TextStyle style) => GoogleFonts.zenKakuGothicNew(textStyle: style);

TextStyle _zenKurenaido(TextStyle style) => GoogleFonts.zenKurenaido(textStyle: style);

TextStyle _zenLoop(TextStyle style) => GoogleFonts.zenLoop(textStyle: style);

TextStyle _zenMaruGothic(TextStyle style) => GoogleFonts.zenMaruGothic(textStyle: style);

TextStyle _zenOldMincho(TextStyle style) => GoogleFonts.zenOldMincho(textStyle: style);

TextStyle _zenTokyoZoo(TextStyle style) => GoogleFonts.zenTokyoZoo(textStyle: style);

TextStyle _zeyada(TextStyle style) => GoogleFonts.zeyada(textStyle: style);

TextStyle _zhiMangXing(TextStyle style) => GoogleFonts.zhiMangXing(textStyle: style);

TextStyle _zillaSlab(TextStyle style) => GoogleFonts.zillaSlab(textStyle: style);

TextStyle _zillaSlabHighlight(TextStyle style) => GoogleFonts.zillaSlabHighlight(textStyle: style);
