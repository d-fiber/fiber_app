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
  aBeeZee(GoogleFonts.aBeeZee),

  /// ADLaMDisplay.
  aDLaMDisplay(GoogleFonts.aDLaMDisplay),

  /// AROneSans.
  arOneSans(GoogleFonts.arOneSans),

  /// Abel.
  abel(GoogleFonts.abel),

  /// AbhayaLibre.
  abhayaLibre(GoogleFonts.abhayaLibre),

  /// Aboreto.
  aboreto(GoogleFonts.aboreto),

  /// AbrilFatface.
  abrilFatface(GoogleFonts.abrilFatface),

  /// AbyssinicaSIL.
  abyssinicaSil(GoogleFonts.abyssinicaSil),

  /// Aclonica.
  aclonica(GoogleFonts.aclonica),

  /// Acme.
  acme(GoogleFonts.acme),

  /// Actor.
  actor(GoogleFonts.actor),

  /// Adamina.
  adamina(GoogleFonts.adamina),

  /// AdventPro.
  adventPro(GoogleFonts.adventPro),

  /// Afacad.
  afacad(GoogleFonts.afacad),

  /// Agbalumo.
  agbalumo(GoogleFonts.agbalumo),

  /// Agdasima.
  agdasima(GoogleFonts.agdasima),

  /// AguafinaScript.
  aguafinaScript(GoogleFonts.aguafinaScript),

  /// Akatab.
  akatab(GoogleFonts.akatab),

  /// AkayaKanadaka.
  akayaKanadaka(GoogleFonts.akayaKanadaka),

  /// AkayaTelivigala.
  akayaTelivigala(GoogleFonts.akayaTelivigala),

  /// Akronim.
  akronim(GoogleFonts.akronim),

  /// Akshar.
  akshar(GoogleFonts.akshar),

  /// Aladin.
  aladin(GoogleFonts.aladin),

  /// Alata.
  alata(GoogleFonts.alata),

  /// Alatsi.
  alatsi(GoogleFonts.alatsi),

  /// AlbertSans.
  albertSans(GoogleFonts.albertSans),

  /// Aldrich.
  aldrich(GoogleFonts.aldrich),

  /// Alef.
  alef(GoogleFonts.alef),

  /// Alegreya.
  alegreya(GoogleFonts.alegreya),

  /// AlegreyaSC.
  alegreyaSc(GoogleFonts.alegreyaSc),

  /// AlegreyaSans.
  alegreyaSans(GoogleFonts.alegreyaSans),

  /// AlegreyaSansSC.
  alegreyaSansSc(GoogleFonts.alegreyaSansSc),

  /// Aleo.
  aleo(GoogleFonts.aleo),

  /// AlexBrush.
  alexBrush(GoogleFonts.alexBrush),

  /// Alexandria.
  alexandria(GoogleFonts.alexandria),

  /// AlfaSlabOne.
  alfaSlabOne(GoogleFonts.alfaSlabOne),

  /// Alice.
  alice(GoogleFonts.alice),

  /// Alike.
  alike(GoogleFonts.alike),

  /// AlikeAngular.
  alikeAngular(GoogleFonts.alikeAngular),

  /// Alkalami.
  alkalami(GoogleFonts.alkalami),

  /// Alkatra.
  alkatra(GoogleFonts.alkatra),

  /// Allan.
  allan(GoogleFonts.allan),

  /// Allerta.
  allerta(GoogleFonts.allerta),

  /// AllertaStencil.
  allertaStencil(GoogleFonts.allertaStencil),

  /// Allison.
  allison(GoogleFonts.allison),

  /// Allura.
  allura(GoogleFonts.allura),

  /// Almarai.
  almarai(GoogleFonts.almarai),

  /// Almendra.
  almendra(GoogleFonts.almendra),

  /// AlmendraDisplay.
  almendraDisplay(GoogleFonts.almendraDisplay),

  /// AlmendraSC.
  almendraSc(GoogleFonts.almendraSc),

  /// AlumniSans.
  alumniSans(GoogleFonts.alumniSans),

  /// AlumniSansCollegiateOne.
  alumniSansCollegiateOne(GoogleFonts.alumniSansCollegiateOne),

  /// AlumniSansInlineOne.
  alumniSansInlineOne(GoogleFonts.alumniSansInlineOne),

  /// AlumniSansPinstripe.
  alumniSansPinstripe(GoogleFonts.alumniSansPinstripe),

  /// Amarante.
  amarante(GoogleFonts.amarante),

  /// Amaranth.
  amaranth(GoogleFonts.amaranth),

  /// AmaticSC.
  amaticSc(GoogleFonts.amaticSc),

  /// Amethysta.
  amethysta(GoogleFonts.amethysta),

  /// Amiko.
  amiko(GoogleFonts.amiko),

  /// Amiri.
  amiri(GoogleFonts.amiri),

  /// AmiriQuran.
  amiriQuran(GoogleFonts.amiriQuran),

  /// Amita.
  amita(GoogleFonts.amita),

  /// Anaheim.
  anaheim(GoogleFonts.anaheim),

  /// AndadaPro.
  andadaPro(GoogleFonts.andadaPro),

  /// Andika.
  andika(GoogleFonts.andika),

  /// AnekBangla.
  anekBangla(GoogleFonts.anekBangla),

  /// AnekDevanagari.
  anekDevanagari(GoogleFonts.anekDevanagari),

  /// AnekGujarati.
  anekGujarati(GoogleFonts.anekGujarati),

  /// AnekGurmukhi.
  anekGurmukhi(GoogleFonts.anekGurmukhi),

  /// AnekKannada.
  anekKannada(GoogleFonts.anekKannada),

  /// AnekLatin.
  anekLatin(GoogleFonts.anekLatin),

  /// AnekMalayalam.
  anekMalayalam(GoogleFonts.anekMalayalam),

  /// AnekOdia.
  anekOdia(GoogleFonts.anekOdia),

  /// AnekTamil.
  anekTamil(GoogleFonts.anekTamil),

  /// AnekTelugu.
  anekTelugu(GoogleFonts.anekTelugu),

  /// Angkor.
  angkor(GoogleFonts.angkor),

  /// AnnapurnaSIL.
  annapurnaSil(GoogleFonts.annapurnaSil),

  /// AnnieUseYourTelescope.
  annieUseYourTelescope(GoogleFonts.annieUseYourTelescope),

  /// AnonymousPro.
  anonymousPro(GoogleFonts.anonymousPro),

  /// Anta.
  anta(GoogleFonts.anta),

  /// Antic.
  antic(GoogleFonts.antic),

  /// AnticDidone.
  anticDidone(GoogleFonts.anticDidone),

  /// AnticSlab.
  anticSlab(GoogleFonts.anticSlab),

  /// Anton.
  anton(GoogleFonts.anton),

  /// AntonSC.
  antonSc(GoogleFonts.antonSc),

  /// Antonio.
  antonio(GoogleFonts.antonio),

  /// Anuphan.
  anuphan(GoogleFonts.anuphan),

  /// Anybody.
  anybody(GoogleFonts.anybody),

  /// AoboshiOne.
  aoboshiOne(GoogleFonts.aoboshiOne),

  /// Arapey.
  arapey(GoogleFonts.arapey),

  /// Arbutus.
  arbutus(GoogleFonts.arbutus),

  /// ArbutusSlab.
  arbutusSlab(GoogleFonts.arbutusSlab),

  /// ArchitectsDaughter.
  architectsDaughter(GoogleFonts.architectsDaughter),

  /// Archivo.
  archivo(GoogleFonts.archivo),

  /// ArchivoBlack.
  archivoBlack(GoogleFonts.archivoBlack),

  /// ArchivoNarrow.
  archivoNarrow(GoogleFonts.archivoNarrow),

  /// AreYouSerious.
  areYouSerious(GoogleFonts.areYouSerious),

  /// ArefRuqaa.
  arefRuqaa(GoogleFonts.arefRuqaa),

  /// ArefRuqaaInk.
  arefRuqaaInk(GoogleFonts.arefRuqaaInk),

  /// Arima.
  arima(GoogleFonts.arima),

  /// Arimo.
  arimo(GoogleFonts.arimo),

  /// Arizonia.
  arizonia(GoogleFonts.arizonia),

  /// Armata.
  armata(GoogleFonts.armata),

  /// Arsenal.
  arsenal(GoogleFonts.arsenal),

  /// ArsenalSC.
  arsenalSc(GoogleFonts.arsenalSc),

  /// Artifika.
  artifika(GoogleFonts.artifika),

  /// Arvo.
  arvo(GoogleFonts.arvo),

  /// Arya.
  arya(GoogleFonts.arya),

  /// Asap.
  asap(GoogleFonts.asap),

  /// Asar.
  asar(GoogleFonts.asar),

  /// Asset.
  asset(GoogleFonts.asset),

  /// Assistant.
  assistant(GoogleFonts.assistant),

  /// Astloch.
  astloch(GoogleFonts.astloch),

  /// Asul.
  asul(GoogleFonts.asul),

  /// Athiti.
  athiti(GoogleFonts.athiti),

  /// AtkinsonHyperlegible.
  atkinsonHyperlegible(GoogleFonts.atkinsonHyperlegible),

  /// Atma.
  atma(GoogleFonts.atma),

  /// AtomicAge.
  atomicAge(GoogleFonts.atomicAge),

  /// Aubrey.
  aubrey(GoogleFonts.aubrey),

  /// Audiowide.
  audiowide(GoogleFonts.audiowide),

  /// AutourOne.
  autourOne(GoogleFonts.autourOne),

  /// Average.
  average(GoogleFonts.average),

  /// AverageSans.
  averageSans(GoogleFonts.averageSans),

  /// AveriaGruesaLibre.
  averiaGruesaLibre(GoogleFonts.averiaGruesaLibre),

  /// AveriaLibre.
  averiaLibre(GoogleFonts.averiaLibre),

  /// AveriaSansLibre.
  averiaSansLibre(GoogleFonts.averiaSansLibre),

  /// AveriaSerifLibre.
  averiaSerifLibre(GoogleFonts.averiaSerifLibre),

  /// AzeretMono.
  azeretMono(GoogleFonts.azeretMono),

  /// B612.
  b612(GoogleFonts.b612),

  /// B612Mono.
  b612Mono(GoogleFonts.b612Mono),

  /// BIZUDGothic.
  bizUDGothic(GoogleFonts.bizUDGothic),

  /// BIZUDMincho.
  bizUDMincho(GoogleFonts.bizUDMincho),

  /// BIZUDPGothic.
  bizUDPGothic(GoogleFonts.bizUDPGothic),

  /// BIZUDPMincho.
  bizUDPMincho(GoogleFonts.bizUDPMincho),

  /// Babylonica.
  babylonica(GoogleFonts.babylonica),

  /// BacasimeAntique.
  bacasimeAntique(GoogleFonts.bacasimeAntique),

  /// BadScript.
  badScript(GoogleFonts.badScript),

  /// BagelFatOne.
  bagelFatOne(GoogleFonts.bagelFatOne),

  /// Bahiana.
  bahiana(GoogleFonts.bahiana),

  /// Bahianita.
  bahianita(GoogleFonts.bahianita),

  /// BaiJamjuree.
  baiJamjuree(GoogleFonts.baiJamjuree),

  /// BakbakOne.
  bakbakOne(GoogleFonts.bakbakOne),

  /// Ballet.
  ballet(GoogleFonts.ballet),

  /// Baloo2.
  baloo2(GoogleFonts.baloo2),

  /// BalooBhai2.
  balooBhai2(GoogleFonts.balooBhai2),

  /// BalooBhaijaan2.
  balooBhaijaan2(GoogleFonts.balooBhaijaan2),

  /// BalooBhaina2.
  balooBhaina2(GoogleFonts.balooBhaina2),

  /// BalooChettan2.
  balooChettan2(GoogleFonts.balooChettan2),

  /// BalooDa2.
  balooDa2(GoogleFonts.balooDa2),

  /// BalooPaaji2.
  balooPaaji2(GoogleFonts.balooPaaji2),

  /// BalooTamma2.
  balooTamma2(GoogleFonts.balooTamma2),

  /// BalooTammudu2.
  balooTammudu2(GoogleFonts.balooTammudu2),

  /// BalooThambi2.
  balooThambi2(GoogleFonts.balooThambi2),

  /// BalsamiqSans.
  balsamiqSans(GoogleFonts.balsamiqSans),

  /// Balthazar.
  balthazar(GoogleFonts.balthazar),

  /// Bangers.
  bangers(GoogleFonts.bangers),

  /// Barlow.
  barlow(GoogleFonts.barlow),

  /// BarlowCondensed.
  barlowCondensed(GoogleFonts.barlowCondensed),

  /// BarlowSemiCondensed.
  barlowSemiCondensed(GoogleFonts.barlowSemiCondensed),

  /// Barriecito.
  barriecito(GoogleFonts.barriecito),

  /// Barrio.
  barrio(GoogleFonts.barrio),

  /// Basic.
  basic(GoogleFonts.basic),

  /// Baskervville.
  baskervville(GoogleFonts.baskervville),

  /// BaskervvilleSC.
  baskervvilleSc(GoogleFonts.baskervvilleSc),

  /// Battambang.
  battambang(GoogleFonts.battambang),

  /// Baumans.
  baumans(GoogleFonts.baumans),

  /// Bayon.
  bayon(GoogleFonts.bayon),

  /// BeVietnamPro.
  beVietnamPro(GoogleFonts.beVietnamPro),

  /// BeauRivage.
  beauRivage(GoogleFonts.beauRivage),

  /// BebasNeue.
  bebasNeue(GoogleFonts.bebasNeue),

  /// Beiruti.
  beiruti(GoogleFonts.beiruti),

  /// Belanosima.
  belanosima(GoogleFonts.belanosima),

  /// Belgrano.
  belgrano(GoogleFonts.belgrano),

  /// Bellefair.
  bellefair(GoogleFonts.bellefair),

  /// Belleza.
  belleza(GoogleFonts.belleza),

  /// Bellota.
  bellota(GoogleFonts.bellota),

  /// BellotaText.
  bellotaText(GoogleFonts.bellotaText),

  /// BenchNine.
  benchNine(GoogleFonts.benchNine),

  /// Benne.
  benne(GoogleFonts.benne),

  /// Bentham.
  bentham(GoogleFonts.bentham),

  /// BerkshireSwash.
  berkshireSwash(GoogleFonts.berkshireSwash),

  /// Besley.
  besley(GoogleFonts.besley),

  /// BethEllen.
  bethEllen(GoogleFonts.bethEllen),

  /// Bevan.
  bevan(GoogleFonts.bevan),

  /// BhuTukaExpandedOne.
  bhuTukaExpandedOne(GoogleFonts.bhuTukaExpandedOne),

  /// BigelowRules.
  bigelowRules(GoogleFonts.bigelowRules),

  /// BigshotOne.
  bigshotOne(GoogleFonts.bigshotOne),

  /// Bilbo.
  bilbo(GoogleFonts.bilbo),

  /// BilboSwashCaps.
  bilboSwashCaps(GoogleFonts.bilboSwashCaps),

  /// BioRhyme.
  bioRhyme(GoogleFonts.bioRhyme),

  /// Birthstone.
  birthstone(GoogleFonts.birthstone),

  /// BirthstoneBounce.
  birthstoneBounce(GoogleFonts.birthstoneBounce),

  /// Biryani.
  biryani(GoogleFonts.biryani),

  /// Bitter.
  bitter(GoogleFonts.bitter),

  /// BlackAndWhitePicture.
  blackAndWhitePicture(GoogleFonts.blackAndWhitePicture),

  /// BlackHanSans.
  blackHanSans(GoogleFonts.blackHanSans),

  /// BlackOpsOne.
  blackOpsOne(GoogleFonts.blackOpsOne),

  /// Blaka.
  blaka(GoogleFonts.blaka),

  /// BlakaHollow.
  blakaHollow(GoogleFonts.blakaHollow),

  /// BlakaInk.
  blakaInk(GoogleFonts.blakaInk),

  /// Blinker.
  blinker(GoogleFonts.blinker),

  /// BodoniModa.
  bodoniModa(GoogleFonts.bodoniModa),

  /// BodoniModaSC.
  bodoniModaSc(GoogleFonts.bodoniModaSc),

  /// Bokor.
  bokor(GoogleFonts.bokor),

  /// BonaNova.
  bonaNova(GoogleFonts.bonaNova),

  /// BonaNovaSC.
  bonaNovaSc(GoogleFonts.bonaNovaSc),

  /// Bonbon.
  bonbon(GoogleFonts.bonbon),

  /// BonheurRoyale.
  bonheurRoyale(GoogleFonts.bonheurRoyale),

  /// Boogaloo.
  boogaloo(GoogleFonts.boogaloo),

  /// Borel.
  borel(GoogleFonts.borel),

  /// BowlbyOne.
  bowlbyOne(GoogleFonts.bowlbyOne),

  /// BowlbyOneSC.
  bowlbyOneSc(GoogleFonts.bowlbyOneSc),

  /// BraahOne.
  braahOne(GoogleFonts.braahOne),

  /// Brawler.
  brawler(GoogleFonts.brawler),

  /// BreeSerif.
  breeSerif(GoogleFonts.breeSerif),

  /// BricolageGrotesque.
  bricolageGrotesque(GoogleFonts.bricolageGrotesque),

  /// BrunoAce.
  brunoAce(GoogleFonts.brunoAce),

  /// BrunoAceSC.
  brunoAceSc(GoogleFonts.brunoAceSc),

  /// Brygada1918.
  brygada1918(GoogleFonts.brygada1918),

  /// BubblegumSans.
  bubblegumSans(GoogleFonts.bubblegumSans),

  /// BubblerOne.
  bubblerOne(GoogleFonts.bubblerOne),

  /// Buda.
  buda(GoogleFonts.buda),

  /// Buenard.
  buenard(GoogleFonts.buenard),

  /// Bungee.
  bungee(GoogleFonts.bungee),

  /// BungeeHairline.
  bungeeHairline(GoogleFonts.bungeeHairline),

  /// BungeeInline.
  bungeeInline(GoogleFonts.bungeeInline),

  /// BungeeOutline.
  bungeeOutline(GoogleFonts.bungeeOutline),

  /// BungeeShade.
  bungeeShade(GoogleFonts.bungeeShade),

  /// BungeeSpice.
  bungeeSpice(GoogleFonts.bungeeSpice),

  /// Butcherman.
  butcherman(GoogleFonts.butcherman),

  /// ButterflyKids.
  butterflyKids(GoogleFonts.butterflyKids),

  /// Cabin.
  cabin(GoogleFonts.cabin),

  /// CabinSketch.
  cabinSketch(GoogleFonts.cabinSketch),

  /// CactusClassicalSerif.
  cactusClassicalSerif(GoogleFonts.cactusClassicalSerif),

  /// CaesarDressing.
  caesarDressing(GoogleFonts.caesarDressing),

  /// Cagliostro.
  cagliostro(GoogleFonts.cagliostro),

  /// Cairo.
  cairo(GoogleFonts.cairo),

  /// CairoPlay.
  cairoPlay(GoogleFonts.cairoPlay),

  /// Caladea.
  caladea(GoogleFonts.caladea),

  /// Calistoga.
  calistoga(GoogleFonts.calistoga),

  /// Calligraffitti.
  calligraffitti(GoogleFonts.calligraffitti),

  /// Cambay.
  cambay(GoogleFonts.cambay),

  /// Cambo.
  cambo(GoogleFonts.cambo),

  /// Candal.
  candal(GoogleFonts.candal),

  /// Cantarell.
  cantarell(GoogleFonts.cantarell),

  /// CantataOne.
  cantataOne(GoogleFonts.cantataOne),

  /// CantoraOne.
  cantoraOne(GoogleFonts.cantoraOne),

  /// Caprasimo.
  caprasimo(GoogleFonts.caprasimo),

  /// Capriola.
  capriola(GoogleFonts.capriola),

  /// Caramel.
  caramel(GoogleFonts.caramel),

  /// Carattere.
  carattere(GoogleFonts.carattere),

  /// Cardo.
  cardo(GoogleFonts.cardo),

  /// Carlito.
  carlito(GoogleFonts.carlito),

  /// Carme.
  carme(GoogleFonts.carme),

  /// CarroisGothic.
  carroisGothic(GoogleFonts.carroisGothic),

  /// CarroisGothicSC.
  carroisGothicSc(GoogleFonts.carroisGothicSc),

  /// CarterOne.
  carterOne(GoogleFonts.carterOne),

  /// Castoro.
  castoro(GoogleFonts.castoro),

  /// CastoroTitling.
  castoroTitling(GoogleFonts.castoroTitling),

  /// Catamaran.
  catamaran(GoogleFonts.catamaran),

  /// Caudex.
  caudex(GoogleFonts.caudex),

  /// Caveat.
  caveat(GoogleFonts.caveat),

  /// CaveatBrush.
  caveatBrush(GoogleFonts.caveatBrush),

  /// CedarvilleCursive.
  cedarvilleCursive(GoogleFonts.cedarvilleCursive),

  /// CevicheOne.
  cevicheOne(GoogleFonts.cevicheOne),

  /// ChakraPetch.
  chakraPetch(GoogleFonts.chakraPetch),

  /// Changa.
  changa(GoogleFonts.changa),

  /// ChangaOne.
  changaOne(GoogleFonts.changaOne),

  /// Chango.
  chango(GoogleFonts.chango),

  /// CharisSIL.
  charisSil(GoogleFonts.charisSil),

  /// Charm.
  charm(GoogleFonts.charm),

  /// Charmonman.
  charmonman(GoogleFonts.charmonman),

  /// Chathura.
  chathura(GoogleFonts.chathura),

  /// ChauPhilomeneOne.
  chauPhilomeneOne(GoogleFonts.chauPhilomeneOne),

  /// ChelaOne.
  chelaOne(GoogleFonts.chelaOne),

  /// ChelseaMarket.
  chelseaMarket(GoogleFonts.chelseaMarket),

  /// Chenla.
  chenla(GoogleFonts.chenla),

  /// Cherish.
  cherish(GoogleFonts.cherish),

  /// CherryBombOne.
  cherryBombOne(GoogleFonts.cherryBombOne),

  /// CherryCreamSoda.
  cherryCreamSoda(GoogleFonts.cherryCreamSoda),

  /// CherrySwash.
  cherrySwash(GoogleFonts.cherrySwash),

  /// Chewy.
  chewy(GoogleFonts.chewy),

  /// Chicle.
  chicle(GoogleFonts.chicle),

  /// Chilanka.
  chilanka(GoogleFonts.chilanka),

  /// Chivo.
  chivo(GoogleFonts.chivo),

  /// ChivoMono.
  chivoMono(GoogleFonts.chivoMono),

  /// ChocolateClassicalSans.
  chocolateClassicalSans(GoogleFonts.chocolateClassicalSans),

  /// Chokokutai.
  chokokutai(GoogleFonts.chokokutai),

  /// Chonburi.
  chonburi(GoogleFonts.chonburi),

  /// Cinzel.
  cinzel(GoogleFonts.cinzel),

  /// CinzelDecorative.
  cinzelDecorative(GoogleFonts.cinzelDecorative),

  /// ClickerScript.
  clickerScript(GoogleFonts.clickerScript),

  /// ClimateCrisis.
  climateCrisis(GoogleFonts.climateCrisis),

  /// Coda.
  coda(GoogleFonts.coda),

  /// Codystar.
  codystar(GoogleFonts.codystar),

  /// Coiny.
  coiny(GoogleFonts.coiny),

  /// Combo.
  combo(GoogleFonts.combo),

  /// Comfortaa.
  comfortaa(GoogleFonts.comfortaa),

  /// Comforter.
  comforter(GoogleFonts.comforter),

  /// ComforterBrush.
  comforterBrush(GoogleFonts.comforterBrush),

  /// ComicNeue.
  comicNeue(GoogleFonts.comicNeue),

  /// ComingSoon.
  comingSoon(GoogleFonts.comingSoon),

  /// Comme.
  comme(GoogleFonts.comme),

  /// Commissioner.
  commissioner(GoogleFonts.commissioner),

  /// ConcertOne.
  concertOne(GoogleFonts.concertOne),

  /// Condiment.
  condiment(GoogleFonts.condiment),

  /// Content.
  content(GoogleFonts.content),

  /// ContrailOne.
  contrailOne(GoogleFonts.contrailOne),

  /// Convergence.
  convergence(GoogleFonts.convergence),

  /// Cookie.
  cookie(GoogleFonts.cookie),

  /// Copse.
  copse(GoogleFonts.copse),

  /// Corben.
  corben(GoogleFonts.corben),

  /// Corinthia.
  corinthia(GoogleFonts.corinthia),

  /// Cormorant.
  cormorant(GoogleFonts.cormorant),

  /// CormorantGaramond.
  cormorantGaramond(GoogleFonts.cormorantGaramond),

  /// CormorantInfant.
  cormorantInfant(GoogleFonts.cormorantInfant),

  /// CormorantSC.
  cormorantSc(GoogleFonts.cormorantSc),

  /// CormorantUnicase.
  cormorantUnicase(GoogleFonts.cormorantUnicase),

  /// CormorantUpright.
  cormorantUpright(GoogleFonts.cormorantUpright),

  /// Courgette.
  courgette(GoogleFonts.courgette),

  /// CourierPrime.
  courierPrime(GoogleFonts.courierPrime),

  /// Cousine.
  cousine(GoogleFonts.cousine),

  /// Coustard.
  coustard(GoogleFonts.coustard),

  /// CoveredByYourGrace.
  coveredByYourGrace(GoogleFonts.coveredByYourGrace),

  /// CraftyGirls.
  craftyGirls(GoogleFonts.craftyGirls),

  /// Creepster.
  creepster(GoogleFonts.creepster),

  /// CreteRound.
  creteRound(GoogleFonts.creteRound),

  /// CrimsonPro.
  crimsonPro(GoogleFonts.crimsonPro),

  /// CrimsonText.
  crimsonText(GoogleFonts.crimsonText),

  /// CroissantOne.
  croissantOne(GoogleFonts.croissantOne),

  /// Crushed.
  crushed(GoogleFonts.crushed),

  /// Cuprum.
  cuprum(GoogleFonts.cuprum),

  /// CuteFont.
  cuteFont(GoogleFonts.cuteFont),

  /// Cutive.
  cutive(GoogleFonts.cutive),

  /// CutiveMono.
  cutiveMono(GoogleFonts.cutiveMono),

  /// DMMono.
  dmMono(GoogleFonts.dmMono),

  /// DMSans.
  dmSans(GoogleFonts.dmSans),

  /// DMSerifDisplay.
  dmSerifDisplay(GoogleFonts.dmSerifDisplay),

  /// DMSerifText.
  dmSerifText(GoogleFonts.dmSerifText),

  /// DaiBannaSIL.
  daiBannaSil(GoogleFonts.daiBannaSil),

  /// Damion.
  damion(GoogleFonts.damion),

  /// DancingScript.
  dancingScript(GoogleFonts.dancingScript),

  /// Danfo.
  danfo(GoogleFonts.danfo),

  /// Dangrek.
  dangrek(GoogleFonts.dangrek),

  /// DarkerGrotesque.
  darkerGrotesque(GoogleFonts.darkerGrotesque),

  /// DarumadropOne.
  darumadropOne(GoogleFonts.darumadropOne),

  /// DavidLibre.
  davidLibre(GoogleFonts.davidLibre),

  /// DawningofaNewDay.
  dawningOfANewDay(GoogleFonts.dawningOfANewDay),

  /// DaysOne.
  daysOne(GoogleFonts.daysOne),

  /// Dekko.
  dekko(GoogleFonts.dekko),

  /// DelaGothicOne.
  delaGothicOne(GoogleFonts.delaGothicOne),

  /// DeliciousHandrawn.
  deliciousHandrawn(GoogleFonts.deliciousHandrawn),

  /// Delius.
  delius(GoogleFonts.delius),

  /// DeliusSwashCaps.
  deliusSwashCaps(GoogleFonts.deliusSwashCaps),

  /// DeliusUnicase.
  deliusUnicase(GoogleFonts.deliusUnicase),

  /// DellaRespira.
  dellaRespira(GoogleFonts.dellaRespira),

  /// DenkOne.
  denkOne(GoogleFonts.denkOne),

  /// Devonshire.
  devonshire(GoogleFonts.devonshire),

  /// Dhurjati.
  dhurjati(GoogleFonts.dhurjati),

  /// DidactGothic.
  didactGothic(GoogleFonts.didactGothic),

  /// Diphylleia.
  diphylleia(GoogleFonts.diphylleia),

  /// Diplomata.
  diplomata(GoogleFonts.diplomata),

  /// DiplomataSC.
  diplomataSc(GoogleFonts.diplomataSc),

  /// DoHyeon.
  doHyeon(GoogleFonts.doHyeon),

  /// Dokdo.
  dokdo(GoogleFonts.dokdo),

  /// Domine.
  domine(GoogleFonts.domine),

  /// DonegalOne.
  donegalOne(GoogleFonts.donegalOne),

  /// Dongle.
  dongle(GoogleFonts.dongle),

  /// DoppioOne.
  doppioOne(GoogleFonts.doppioOne),

  /// Dorsa.
  dorsa(GoogleFonts.dorsa),

  /// Dosis.
  dosis(GoogleFonts.dosis),

  /// DotGothic16.
  dotGothic16(GoogleFonts.dotGothic16),

  /// DrSugiyama.
  drSugiyama(GoogleFonts.drSugiyama),

  /// DuruSans.
  duruSans(GoogleFonts.duruSans),

  /// DynaPuff.
  dynaPuff(GoogleFonts.dynaPuff),

  /// Dynalight.
  dynalight(GoogleFonts.dynalight),

  /// EBGaramond.
  ebGaramond(GoogleFonts.ebGaramond),

  /// EagleLake.
  eagleLake(GoogleFonts.eagleLake),

  /// EastSeaDokdo.
  eastSeaDokdo(GoogleFonts.eastSeaDokdo),

  /// Eater.
  eater(GoogleFonts.eater),

  /// Economica.
  economica(GoogleFonts.economica),

  /// Eczar.
  eczar(GoogleFonts.eczar),

  /// EduAUVICWANTHand.
  eduAuVicWaNtHand(GoogleFonts.eduAuVicWaNtHand),

  /// EduNSWACTFoundation.
  eduNswActFoundation(GoogleFonts.eduNswActFoundation),

  /// EduQLDBeginner.
  eduQldBeginner(GoogleFonts.eduQldBeginner),

  /// EduSABeginner.
  eduSaBeginner(GoogleFonts.eduSaBeginner),

  /// EduTASBeginner.
  eduTasBeginner(GoogleFonts.eduTasBeginner),

  /// EduVICWANTBeginner.
  eduVicWaNtBeginner(GoogleFonts.eduVicWaNtBeginner),

  /// ElMessiri.
  elMessiri(GoogleFonts.elMessiri),

  /// Electrolize.
  electrolize(GoogleFonts.electrolize),

  /// Elsie.
  elsie(GoogleFonts.elsie),

  /// ElsieSwashCaps.
  elsieSwashCaps(GoogleFonts.elsieSwashCaps),

  /// EmblemaOne.
  emblemaOne(GoogleFonts.emblemaOne),

  /// EmilysCandy.
  emilysCandy(GoogleFonts.emilysCandy),

  /// EncodeSans.
  encodeSans(GoogleFonts.encodeSans),

  /// EncodeSansSC.
  encodeSansSc(GoogleFonts.encodeSansSc),

  /// Engagement.
  engagement(GoogleFonts.engagement),

  /// Englebert.
  englebert(GoogleFonts.englebert),

  /// Enriqueta.
  enriqueta(GoogleFonts.enriqueta),

  /// Ephesis.
  ephesis(GoogleFonts.ephesis),

  /// Epilogue.
  epilogue(GoogleFonts.epilogue),

  /// EricaOne.
  ericaOne(GoogleFonts.ericaOne),

  /// Esteban.
  esteban(GoogleFonts.esteban),

  /// Estonia.
  estonia(GoogleFonts.estonia),

  /// EuphoriaScript.
  euphoriaScript(GoogleFonts.euphoriaScript),

  /// Ewert.
  ewert(GoogleFonts.ewert),

  /// Exo.
  exo(GoogleFonts.exo),

  /// Exo2.
  exo2(GoogleFonts.exo2),

  /// ExpletusSans.
  expletusSans(GoogleFonts.expletusSans),

  /// Explora.
  explora(GoogleFonts.explora),

  /// Fahkwang.
  fahkwang(GoogleFonts.fahkwang),

  /// FamiljenGrotesk.
  familjenGrotesk(GoogleFonts.familjenGrotesk),

  /// FanwoodText.
  fanwoodText(GoogleFonts.fanwoodText),

  /// Farro.
  farro(GoogleFonts.farro),

  /// Farsan.
  farsan(GoogleFonts.farsan),

  /// Fascinate.
  fascinate(GoogleFonts.fascinate),

  /// FascinateInline.
  fascinateInline(GoogleFonts.fascinateInline),

  /// FasterOne.
  fasterOne(GoogleFonts.fasterOne),

  /// Fasthand.
  fasthand(GoogleFonts.fasthand),

  /// FaunaOne.
  faunaOne(GoogleFonts.faunaOne),

  /// Faustina.
  faustina(GoogleFonts.faustina),

  /// Federant.
  federant(GoogleFonts.federant),

  /// Federo.
  federo(GoogleFonts.federo),

  /// Felipa.
  felipa(GoogleFonts.felipa),

  /// Fenix.
  fenix(GoogleFonts.fenix),

  /// Festive.
  festive(GoogleFonts.festive),

  /// Figtree.
  figtree(GoogleFonts.figtree),

  /// FingerPaint.
  fingerPaint(GoogleFonts.fingerPaint),

  /// FiraCode.
  firaCode(GoogleFonts.firaCode),

  /// FiraMono.
  firaMono(GoogleFonts.firaMono),

  /// FiraSans.
  firaSans(GoogleFonts.firaSans),

  /// FiraSansCondensed.
  firaSansCondensed(GoogleFonts.firaSansCondensed),

  /// FiraSansExtraCondensed.
  firaSansExtraCondensed(GoogleFonts.firaSansExtraCondensed),

  /// FjallaOne.
  fjallaOne(GoogleFonts.fjallaOne),

  /// FjordOne.
  fjordOne(GoogleFonts.fjordOne),

  /// Flamenco.
  flamenco(GoogleFonts.flamenco),

  /// Flavors.
  flavors(GoogleFonts.flavors),

  /// FleurDeLeah.
  fleurDeLeah(GoogleFonts.fleurDeLeah),

  /// FlowBlock.
  flowBlock(GoogleFonts.flowBlock),

  /// FlowCircular.
  flowCircular(GoogleFonts.flowCircular),

  /// FlowRounded.
  flowRounded(GoogleFonts.flowRounded),

  /// Foldit.
  foldit(GoogleFonts.foldit),

  /// Fondamento.
  fondamento(GoogleFonts.fondamento),

  /// FontdinerSwanky.
  fontdinerSwanky(GoogleFonts.fontdinerSwanky),

  /// Forum.
  forum(GoogleFonts.forum),

  /// FragmentMono.
  fragmentMono(GoogleFonts.fragmentMono),

  /// FrancoisOne.
  francoisOne(GoogleFonts.francoisOne),

  /// FrankRuhlLibre.
  frankRuhlLibre(GoogleFonts.frankRuhlLibre),

  /// Fraunces.
  fraunces(GoogleFonts.fraunces),

  /// FreckleFace.
  freckleFace(GoogleFonts.freckleFace),

  /// FrederickatheGreat.
  frederickaTheGreat(GoogleFonts.frederickaTheGreat),

  /// Fredoka.
  fredoka(GoogleFonts.fredoka),

  /// Freehand.
  freehand(GoogleFonts.freehand),

  /// Freeman.
  freeman(GoogleFonts.freeman),

  /// Fresca.
  fresca(GoogleFonts.fresca),

  /// Frijole.
  frijole(GoogleFonts.frijole),

  /// Fruktur.
  fruktur(GoogleFonts.fruktur),

  /// FugazOne.
  fugazOne(GoogleFonts.fugazOne),

  /// Fuggles.
  fuggles(GoogleFonts.fuggles),

  /// Fustat.
  fustat(GoogleFonts.fustat),

  /// FuzzyBubbles.
  fuzzyBubbles(GoogleFonts.fuzzyBubbles),

  /// GFSDidot.
  gfsDidot(GoogleFonts.gfsDidot),

  /// GFSNeohellenic.
  gfsNeohellenic(GoogleFonts.gfsNeohellenic),

  /// GaMaamli.
  gaMaamli(GoogleFonts.gaMaamli),

  /// Gabarito.
  gabarito(GoogleFonts.gabarito),

  /// Gabriela.
  gabriela(GoogleFonts.gabriela),

  /// Gaegu.
  gaegu(GoogleFonts.gaegu),

  /// Gafata.
  gafata(GoogleFonts.gafata),

  /// GajrajOne.
  gajrajOne(GoogleFonts.gajrajOne),

  /// Galada.
  galada(GoogleFonts.galada),

  /// Galdeano.
  galdeano(GoogleFonts.galdeano),

  /// Galindo.
  galindo(GoogleFonts.galindo),

  /// GamjaFlower.
  gamjaFlower(GoogleFonts.gamjaFlower),

  /// Gantari.
  gantari(GoogleFonts.gantari),

  /// GasoekOne.
  gasoekOne(GoogleFonts.gasoekOne),

  /// Gayathri.
  gayathri(GoogleFonts.gayathri),

  /// Gelasio.
  gelasio(GoogleFonts.gelasio),

  /// GemunuLibre.
  gemunuLibre(GoogleFonts.gemunuLibre),

  /// Genos.
  genos(GoogleFonts.genos),

  /// GentiumBookPlus.
  gentiumBookPlus(GoogleFonts.gentiumBookPlus),

  /// GentiumPlus.
  gentiumPlus(GoogleFonts.gentiumPlus),

  /// Geo.
  geo(GoogleFonts.geo),

  /// Geologica.
  geologica(GoogleFonts.geologica),

  /// Georama.
  georama(GoogleFonts.georama),

  /// Geostar.
  geostar(GoogleFonts.geostar),

  /// GeostarFill.
  geostarFill(GoogleFonts.geostarFill),

  /// GermaniaOne.
  germaniaOne(GoogleFonts.germaniaOne),

  /// GideonRoman.
  gideonRoman(GoogleFonts.gideonRoman),

  /// Gidugu.
  gidugu(GoogleFonts.gidugu),

  /// GildaDisplay.
  gildaDisplay(GoogleFonts.gildaDisplay),

  /// Girassol.
  girassol(GoogleFonts.girassol),

  /// GiveYouGlory.
  giveYouGlory(GoogleFonts.giveYouGlory),

  /// GlassAntiqua.
  glassAntiqua(GoogleFonts.glassAntiqua),

  /// Glegoo.
  glegoo(GoogleFonts.glegoo),

  /// Gloock.
  gloock(GoogleFonts.gloock),

  /// GloriaHallelujah.
  gloriaHallelujah(GoogleFonts.gloriaHallelujah),

  /// Glory.
  glory(GoogleFonts.glory),

  /// Gluten.
  gluten(GoogleFonts.gluten),

  /// GoblinOne.
  goblinOne(GoogleFonts.goblinOne),

  /// GochiHand.
  gochiHand(GoogleFonts.gochiHand),

  /// Goldman.
  goldman(GoogleFonts.goldman),

  /// GolosText.
  golosText(GoogleFonts.golosText),

  /// Gorditas.
  gorditas(GoogleFonts.gorditas),

  /// GothicA1.
  gothicA1(GoogleFonts.gothicA1),

  /// Gotu.
  gotu(GoogleFonts.gotu),

  /// GoudyBookletter1911.
  goudyBookletter1911(GoogleFonts.goudyBookletter1911),

  /// GowunBatang.
  gowunBatang(GoogleFonts.gowunBatang),

  /// GowunDodum.
  gowunDodum(GoogleFonts.gowunDodum),

  /// Graduate.
  graduate(GoogleFonts.graduate),

  /// GrandHotel.
  grandHotel(GoogleFonts.grandHotel),

  /// GrandifloraOne.
  grandifloraOne(GoogleFonts.grandifloraOne),

  /// Grandstander.
  grandstander(GoogleFonts.grandstander),

  /// GrapeNuts.
  grapeNuts(GoogleFonts.grapeNuts),

  /// GravitasOne.
  gravitasOne(GoogleFonts.gravitasOne),

  /// GreatVibes.
  greatVibes(GoogleFonts.greatVibes),

  /// GrechenFuemen.
  grechenFuemen(GoogleFonts.grechenFuemen),

  /// Grenze.
  grenze(GoogleFonts.grenze),

  /// GrenzeGotisch.
  grenzeGotisch(GoogleFonts.grenzeGotisch),

  /// GreyQo.
  greyQo(GoogleFonts.greyQo),

  /// Griffy.
  griffy(GoogleFonts.griffy),

  /// Gruppo.
  gruppo(GoogleFonts.gruppo),

  /// Gudea.
  gudea(GoogleFonts.gudea),

  /// Gugi.
  gugi(GoogleFonts.gugi),

  /// Gulzar.
  gulzar(GoogleFonts.gulzar),

  /// Gupter.
  gupter(GoogleFonts.gupter),

  /// Gurajada.
  gurajada(GoogleFonts.gurajada),

  /// Gwendolyn.
  gwendolyn(GoogleFonts.gwendolyn),

  /// Habibi.
  habibi(GoogleFonts.habibi),

  /// HachiMaruPop.
  hachiMaruPop(GoogleFonts.hachiMaruPop),

  /// Hahmlet.
  hahmlet(GoogleFonts.hahmlet),

  /// Halant.
  halant(GoogleFonts.halant),

  /// HammersmithOne.
  hammersmithOne(GoogleFonts.hammersmithOne),

  /// Hanalei.
  hanalei(GoogleFonts.hanalei),

  /// HanaleiFill.
  hanaleiFill(GoogleFonts.hanaleiFill),

  /// Handjet.
  handjet(GoogleFonts.handjet),

  /// Handlee.
  handlee(GoogleFonts.handlee),

  /// HankenGrotesk.
  hankenGrotesk(GoogleFonts.hankenGrotesk),

  /// Hanuman.
  hanuman(GoogleFonts.hanuman),

  /// HappyMonkey.
  happyMonkey(GoogleFonts.happyMonkey),

  /// Harmattan.
  harmattan(GoogleFonts.harmattan),

  /// HeadlandOne.
  headlandOne(GoogleFonts.headlandOne),

  /// HedvigLettersSans.
  hedvigLettersSans(GoogleFonts.hedvigLettersSans),

  /// HedvigLettersSerif.
  hedvigLettersSerif(GoogleFonts.hedvigLettersSerif),

  /// Heebo.
  heebo(GoogleFonts.heebo),

  /// HennyPenny.
  hennyPenny(GoogleFonts.hennyPenny),

  /// HeptaSlab.
  heptaSlab(GoogleFonts.heptaSlab),

  /// HerrVonMuellerhoff.
  herrVonMuellerhoff(GoogleFonts.herrVonMuellerhoff),

  /// HiMelody.
  hiMelody(GoogleFonts.hiMelody),

  /// HinaMincho.
  hinaMincho(GoogleFonts.hinaMincho),

  /// Hind.
  hind(GoogleFonts.hind),

  /// HindGuntur.
  hindGuntur(GoogleFonts.hindGuntur),

  /// HindMadurai.
  hindMadurai(GoogleFonts.hindMadurai),

  /// HindSiliguri.
  hindSiliguri(GoogleFonts.hindSiliguri),

  /// HindVadodara.
  hindVadodara(GoogleFonts.hindVadodara),

  /// HoltwoodOneSC.
  holtwoodOneSc(GoogleFonts.holtwoodOneSc),

  /// HomemadeApple.
  homemadeApple(GoogleFonts.homemadeApple),

  /// Homenaje.
  homenaje(GoogleFonts.homenaje),

  /// Honk.
  honk(GoogleFonts.honk),

  /// Hubballi.
  hubballi(GoogleFonts.hubballi),

  /// Hurricane.
  hurricane(GoogleFonts.hurricane),

  /// IBMPlexMono.
  ibmPlexMono(GoogleFonts.ibmPlexMono),

  /// IBMPlexSans.
  ibmPlexSans(GoogleFonts.ibmPlexSans),

  /// IBMPlexSansArabic.
  ibmPlexSansArabic(GoogleFonts.ibmPlexSansArabic),

  /// IBMPlexSansDevanagari.
  ibmPlexSansDevanagari(GoogleFonts.ibmPlexSansDevanagari),

  /// IBMPlexSansHebrew.
  ibmPlexSansHebrew(GoogleFonts.ibmPlexSansHebrew),

  /// IBMPlexSansJP.
  ibmPlexSansJp(GoogleFonts.ibmPlexSansJp),

  /// IBMPlexSansKR.
  ibmPlexSansKr(GoogleFonts.ibmPlexSansKr),

  /// IBMPlexSansThai.
  ibmPlexSansThai(GoogleFonts.ibmPlexSansThai),

  /// IBMPlexSansThaiLooped.
  ibmPlexSansThaiLooped(GoogleFonts.ibmPlexSansThaiLooped),

  /// IBMPlexSerif.
  ibmPlexSerif(GoogleFonts.ibmPlexSerif),

  /// IMFellDWPica.
  imFellDwPica(GoogleFonts.imFellDwPica),

  /// IMFellDWPicaSC.
  imFellDwPicaSc(GoogleFonts.imFellDwPicaSc),

  /// IMFellDoublePica.
  imFellDoublePica(GoogleFonts.imFellDoublePica),

  /// IMFellDoublePicaSC.
  imFellDoublePicaSc(GoogleFonts.imFellDoublePicaSc),

  /// IMFellEnglish.
  imFellEnglish(GoogleFonts.imFellEnglish),

  /// IMFellEnglishSC.
  imFellEnglishSc(GoogleFonts.imFellEnglishSc),

  /// IMFellFrenchCanon.
  imFellFrenchCanon(GoogleFonts.imFellFrenchCanon),

  /// IMFellFrenchCanonSC.
  imFellFrenchCanonSc(GoogleFonts.imFellFrenchCanonSc),

  /// IMFellGreatPrimer.
  imFellGreatPrimer(GoogleFonts.imFellGreatPrimer),

  /// IMFellGreatPrimerSC.
  imFellGreatPrimerSc(GoogleFonts.imFellGreatPrimerSc),

  /// IbarraRealNova.
  ibarraRealNova(GoogleFonts.ibarraRealNova),

  /// Iceberg.
  iceberg(GoogleFonts.iceberg),

  /// Iceland.
  iceland(GoogleFonts.iceland),

  /// Imbue.
  imbue(GoogleFonts.imbue),

  /// ImperialScript.
  imperialScript(GoogleFonts.imperialScript),

  /// Imprima.
  imprima(GoogleFonts.imprima),

  /// InclusiveSans.
  inclusiveSans(GoogleFonts.inclusiveSans),

  /// Inconsolata.
  inconsolata(GoogleFonts.inconsolata),

  /// Inder.
  inder(GoogleFonts.inder),

  /// IndieFlower.
  indieFlower(GoogleFonts.indieFlower),

  /// IngridDarling.
  ingridDarling(GoogleFonts.ingridDarling),

  /// Inika.
  inika(GoogleFonts.inika),

  /// InknutAntiqua.
  inknutAntiqua(GoogleFonts.inknutAntiqua),

  /// InriaSans.
  inriaSans(GoogleFonts.inriaSans),

  /// InriaSerif.
  inriaSerif(GoogleFonts.inriaSerif),

  /// Inspiration.
  inspiration(GoogleFonts.inspiration),

  /// InstrumentSans.
  instrumentSans(GoogleFonts.instrumentSans),

  /// InstrumentSerif.
  instrumentSerif(GoogleFonts.instrumentSerif),

  /// Inter.
  inter(GoogleFonts.inter),

  /// InterTight.
  interTight(GoogleFonts.interTight),

  /// IrishGrover.
  irishGrover(GoogleFonts.irishGrover),

  /// IslandMoments.
  islandMoments(GoogleFonts.islandMoments),

  /// IstokWeb.
  istokWeb(GoogleFonts.istokWeb),

  /// Italiana.
  italiana(GoogleFonts.italiana),

  /// Italianno.
  italianno(GoogleFonts.italianno),

  /// Itim.
  itim(GoogleFonts.itim),

  /// Jacquard12.
  jacquard12(GoogleFonts.jacquard12),

  /// Jacquard12Charted.
  jacquard12Charted(GoogleFonts.jacquard12Charted),

  /// Jacquard24.
  jacquard24(GoogleFonts.jacquard24),

  /// Jacquard24Charted.
  jacquard24Charted(GoogleFonts.jacquard24Charted),

  /// JacquardaBastarda9.
  jacquardaBastarda9(GoogleFonts.jacquardaBastarda9),

  /// JacquardaBastarda9Charted.
  jacquardaBastarda9Charted(GoogleFonts.jacquardaBastarda9Charted),

  /// JacquesFrancois.
  jacquesFrancois(GoogleFonts.jacquesFrancois),

  /// JacquesFrancoisShadow.
  jacquesFrancoisShadow(GoogleFonts.jacquesFrancoisShadow),

  /// Jaini.
  jaini(GoogleFonts.jaini),

  /// JainiPurva.
  jainiPurva(GoogleFonts.jainiPurva),

  /// Jaldi.
  jaldi(GoogleFonts.jaldi),

  /// Jaro.
  jaro(GoogleFonts.jaro),

  /// Jersey10.
  jersey10(GoogleFonts.jersey10),

  /// Jersey10Charted.
  jersey10Charted(GoogleFonts.jersey10Charted),

  /// Jersey15.
  jersey15(GoogleFonts.jersey15),

  /// Jersey15Charted.
  jersey15Charted(GoogleFonts.jersey15Charted),

  /// Jersey20.
  jersey20(GoogleFonts.jersey20),

  /// Jersey20Charted.
  jersey20Charted(GoogleFonts.jersey20Charted),

  /// Jersey25.
  jersey25(GoogleFonts.jersey25),

  /// Jersey25Charted.
  jersey25Charted(GoogleFonts.jersey25Charted),

  /// JetBrainsMono.
  jetBrainsMono(GoogleFonts.jetBrainsMono),

  /// JimNightshade.
  jimNightshade(GoogleFonts.jimNightshade),

  /// Joan.
  joan(GoogleFonts.joan),

  /// JockeyOne.
  jockeyOne(GoogleFonts.jockeyOne),

  /// JollyLodger.
  jollyLodger(GoogleFonts.jollyLodger),

  /// Jomhuria.
  jomhuria(GoogleFonts.jomhuria),

  /// Jomolhari.
  jomolhari(GoogleFonts.jomolhari),

  /// JosefinSans.
  josefinSans(GoogleFonts.josefinSans),

  /// JosefinSlab.
  josefinSlab(GoogleFonts.josefinSlab),

  /// Jost.
  jost(GoogleFonts.jost),

  /// JotiOne.
  jotiOne(GoogleFonts.jotiOne),

  /// Jua.
  jua(GoogleFonts.jua),

  /// Judson.
  judson(GoogleFonts.judson),

  /// Julee.
  julee(GoogleFonts.julee),

  /// JuliusSansOne.
  juliusSansOne(GoogleFonts.juliusSansOne),

  /// Junge.
  junge(GoogleFonts.junge),

  /// Jura.
  jura(GoogleFonts.jura),

  /// JustAnotherHand.
  justAnotherHand(GoogleFonts.justAnotherHand),

  /// JustMeAgainDownHere.
  justMeAgainDownHere(GoogleFonts.justMeAgainDownHere),

  /// K2D.
  k2d(GoogleFonts.k2d),

  /// Kablammo.
  kablammo(GoogleFonts.kablammo),

  /// Kadwa.
  kadwa(GoogleFonts.kadwa),

  /// KaiseiDecol.
  kaiseiDecol(GoogleFonts.kaiseiDecol),

  /// KaiseiHarunoUmi.
  kaiseiHarunoUmi(GoogleFonts.kaiseiHarunoUmi),

  /// KaiseiOpti.
  kaiseiOpti(GoogleFonts.kaiseiOpti),

  /// KaiseiTokumin.
  kaiseiTokumin(GoogleFonts.kaiseiTokumin),

  /// Kalam.
  kalam(GoogleFonts.kalam),

  /// Kalnia.
  kalnia(GoogleFonts.kalnia),

  /// KalniaGlaze.
  kalniaGlaze(GoogleFonts.kalniaGlaze),

  /// Kameron.
  kameron(GoogleFonts.kameron),

  /// Kanit.
  kanit(GoogleFonts.kanit),

  /// KantumruyPro.
  kantumruyPro(GoogleFonts.kantumruyPro),

  /// Karantina.
  karantina(GoogleFonts.karantina),

  /// Karla.
  karla(GoogleFonts.karla),

  /// Karma.
  karma(GoogleFonts.karma),

  /// Katibeh.
  katibeh(GoogleFonts.katibeh),

  /// KaushanScript.
  kaushanScript(GoogleFonts.kaushanScript),

  /// Kavivanar.
  kavivanar(GoogleFonts.kavivanar),

  /// Kavoon.
  kavoon(GoogleFonts.kavoon),

  /// KayPhoDu.
  kayPhoDu(GoogleFonts.kayPhoDu),

  /// KdamThmorPro.
  kdamThmorPro(GoogleFonts.kdamThmorPro),

  /// KeaniaOne.
  keaniaOne(GoogleFonts.keaniaOne),

  /// KellySlab.
  kellySlab(GoogleFonts.kellySlab),

  /// Kenia.
  kenia(GoogleFonts.kenia),

  /// Khand.
  khand(GoogleFonts.khand),

  /// Khmer.
  khmer(GoogleFonts.khmer),

  /// Khula.
  khula(GoogleFonts.khula),

  /// Kings.
  kings(GoogleFonts.kings),

  /// KirangHaerang.
  kirangHaerang(GoogleFonts.kirangHaerang),

  /// KiteOne.
  kiteOne(GoogleFonts.kiteOne),

  /// KiwiMaru.
  kiwiMaru(GoogleFonts.kiwiMaru),

  /// KleeOne.
  kleeOne(GoogleFonts.kleeOne),

  /// Knewave.
  knewave(GoogleFonts.knewave),

  /// KoHo.
  koHo(GoogleFonts.koHo),

  /// Kodchasan.
  kodchasan(GoogleFonts.kodchasan),

  /// KodeMono.
  kodeMono(GoogleFonts.kodeMono),

  /// KohSantepheap.
  kohSantepheap(GoogleFonts.kohSantepheap),

  /// KolkerBrush.
  kolkerBrush(GoogleFonts.kolkerBrush),

  /// KonkhmerSleokchher.
  konkhmerSleokchher(GoogleFonts.konkhmerSleokchher),

  /// Kosugi.
  kosugi(GoogleFonts.kosugi),

  /// KosugiMaru.
  kosugiMaru(GoogleFonts.kosugiMaru),

  /// KottaOne.
  kottaOne(GoogleFonts.kottaOne),

  /// Koulen.
  koulen(GoogleFonts.koulen),

  /// Kranky.
  kranky(GoogleFonts.kranky),

  /// Kreon.
  kreon(GoogleFonts.kreon),

  /// Kristi.
  kristi(GoogleFonts.kristi),

  /// KronaOne.
  kronaOne(GoogleFonts.kronaOne),

  /// Krub.
  krub(GoogleFonts.krub),

  /// Kufam.
  kufam(GoogleFonts.kufam),

  /// KulimPark.
  kulimPark(GoogleFonts.kulimPark),

  /// KumarOne.
  kumarOne(GoogleFonts.kumarOne),

  /// KumarOneOutline.
  kumarOneOutline(GoogleFonts.kumarOneOutline),

  /// KumbhSans.
  kumbhSans(GoogleFonts.kumbhSans),

  /// Kurale.
  kurale(GoogleFonts.kurale),

  /// LXGWWenKaiMonoTC.
  lxgwWenKaiMonoTc(GoogleFonts.lxgwWenKaiMonoTc),

  /// LXGWWenKaiTC.
  lxgwWenKaiTc(GoogleFonts.lxgwWenKaiTc),

  /// LaBelleAurore.
  laBelleAurore(GoogleFonts.laBelleAurore),

  /// Labrada.
  labrada(GoogleFonts.labrada),

  /// Lacquer.
  lacquer(GoogleFonts.lacquer),

  /// Laila.
  laila(GoogleFonts.laila),

  /// LakkiReddy.
  lakkiReddy(GoogleFonts.lakkiReddy),

  /// Lalezar.
  lalezar(GoogleFonts.lalezar),

  /// Lancelot.
  lancelot(GoogleFonts.lancelot),

  /// Langar.
  langar(GoogleFonts.langar),

  /// Lateef.
  lateef(GoogleFonts.lateef),

  /// Lato.
  lato(GoogleFonts.lato),

  /// LavishlyYours.
  lavishlyYours(GoogleFonts.lavishlyYours),

  /// LeagueGothic.
  leagueGothic(GoogleFonts.leagueGothic),

  /// LeagueScript.
  leagueScript(GoogleFonts.leagueScript),

  /// LeagueSpartan.
  leagueSpartan(GoogleFonts.leagueSpartan),

  /// LeckerliOne.
  leckerliOne(GoogleFonts.leckerliOne),

  /// Ledger.
  ledger(GoogleFonts.ledger),

  /// Lekton.
  lekton(GoogleFonts.lekton),

  /// Lemon.
  lemon(GoogleFonts.lemon),

  /// Lemonada.
  lemonada(GoogleFonts.lemonada),

  /// Lexend.
  lexend(GoogleFonts.lexend),

  /// LexendDeca.
  lexendDeca(GoogleFonts.lexendDeca),

  /// LexendExa.
  lexendExa(GoogleFonts.lexendExa),

  /// LexendGiga.
  lexendGiga(GoogleFonts.lexendGiga),

  /// LexendMega.
  lexendMega(GoogleFonts.lexendMega),

  /// LexendPeta.
  lexendPeta(GoogleFonts.lexendPeta),

  /// LexendTera.
  lexendTera(GoogleFonts.lexendTera),

  /// LexendZetta.
  lexendZetta(GoogleFonts.lexendZetta),

  /// LibreBarcode128.
  libreBarcode128(GoogleFonts.libreBarcode128),

  /// LibreBarcode128Text.
  libreBarcode128Text(GoogleFonts.libreBarcode128Text),

  /// LibreBarcode39.
  libreBarcode39(GoogleFonts.libreBarcode39),

  /// LibreBarcode39Extended.
  libreBarcode39Extended(GoogleFonts.libreBarcode39Extended),

  /// LibreBarcode39ExtendedText.
  libreBarcode39ExtendedText(GoogleFonts.libreBarcode39ExtendedText),

  /// LibreBarcode39Text.
  libreBarcode39Text(GoogleFonts.libreBarcode39Text),

  /// LibreBarcodeEAN13Text.
  libreBarcodeEan13Text(GoogleFonts.libreBarcodeEan13Text),

  /// LibreBaskerville.
  libreBaskerville(GoogleFonts.libreBaskerville),

  /// LibreBodoni.
  libreBodoni(GoogleFonts.libreBodoni),

  /// LibreCaslonDisplay.
  libreCaslonDisplay(GoogleFonts.libreCaslonDisplay),

  /// LibreCaslonText.
  libreCaslonText(GoogleFonts.libreCaslonText),

  /// LibreFranklin.
  libreFranklin(GoogleFonts.libreFranklin),

  /// Licorice.
  licorice(GoogleFonts.licorice),

  /// LifeSavers.
  lifeSavers(GoogleFonts.lifeSavers),

  /// LilitaOne.
  lilitaOne(GoogleFonts.lilitaOne),

  /// LilyScriptOne.
  lilyScriptOne(GoogleFonts.lilyScriptOne),

  /// Limelight.
  limelight(GoogleFonts.limelight),

  /// LindenHill.
  lindenHill(GoogleFonts.lindenHill),

  /// Linefont.
  linefont(GoogleFonts.linefont),

  /// LisuBosa.
  lisuBosa(GoogleFonts.lisuBosa),

  /// Literata.
  literata(GoogleFonts.literata),

  /// LiuJianMaoCao.
  liuJianMaoCao(GoogleFonts.liuJianMaoCao),

  /// Livvic.
  livvic(GoogleFonts.livvic),

  /// Lobster.
  lobster(GoogleFonts.lobster),

  /// LobsterTwo.
  lobsterTwo(GoogleFonts.lobsterTwo),

  /// LondrinaOutline.
  londrinaOutline(GoogleFonts.londrinaOutline),

  /// LondrinaShadow.
  londrinaShadow(GoogleFonts.londrinaShadow),

  /// LondrinaSketch.
  londrinaSketch(GoogleFonts.londrinaSketch),

  /// LondrinaSolid.
  londrinaSolid(GoogleFonts.londrinaSolid),

  /// LongCang.
  longCang(GoogleFonts.longCang),

  /// Lora.
  lora(GoogleFonts.lora),

  /// LoveLight.
  loveLight(GoogleFonts.loveLight),

  /// LoveYaLikeASister.
  loveYaLikeASister(GoogleFonts.loveYaLikeASister),

  /// LovedbytheKing.
  lovedByTheKing(GoogleFonts.lovedByTheKing),

  /// LoversQuarrel.
  loversQuarrel(GoogleFonts.loversQuarrel),

  /// LuckiestGuy.
  luckiestGuy(GoogleFonts.luckiestGuy),

  /// Lugrasimo.
  lugrasimo(GoogleFonts.lugrasimo),

  /// Lumanosimo.
  lumanosimo(GoogleFonts.lumanosimo),

  /// Lunasima.
  lunasima(GoogleFonts.lunasima),

  /// Lusitana.
  lusitana(GoogleFonts.lusitana),

  /// Lustria.
  lustria(GoogleFonts.lustria),

  /// LuxuriousRoman.
  luxuriousRoman(GoogleFonts.luxuriousRoman),

  /// LuxuriousScript.
  luxuriousScript(GoogleFonts.luxuriousScript),

  /// MPLUS1.
  mPlus1(GoogleFonts.mPlus1),

  /// MPLUS1Code.
  mPlus1Code(GoogleFonts.mPlus1Code),

  /// MPLUS1p.
  mPlus1p(GoogleFonts.mPlus1p),

  /// MPLUS2.
  mPlus2(GoogleFonts.mPlus2),

  /// MPLUSCodeLatin.
  mPlusCodeLatin(GoogleFonts.mPlusCodeLatin),

  /// MPLUSRounded1c.
  mPlusRounded1c(GoogleFonts.mPlusRounded1c),

  /// MaShanZheng.
  maShanZheng(GoogleFonts.maShanZheng),

  /// Macondo.
  macondo(GoogleFonts.macondo),

  /// MacondoSwashCaps.
  macondoSwashCaps(GoogleFonts.macondoSwashCaps),

  /// Mada.
  mada(GoogleFonts.mada),

  /// MadimiOne.
  madimiOne(GoogleFonts.madimiOne),

  /// Magra.
  magra(GoogleFonts.magra),

  /// MaidenOrange.
  maidenOrange(GoogleFonts.maidenOrange),

  /// Maitree.
  maitree(GoogleFonts.maitree),

  /// MajorMonoDisplay.
  majorMonoDisplay(GoogleFonts.majorMonoDisplay),

  /// Mako.
  mako(GoogleFonts.mako),

  /// Mali.
  mali(GoogleFonts.mali),

  /// Mallanna.
  mallanna(GoogleFonts.mallanna),

  /// Maname.
  maname(GoogleFonts.maname),

  /// Mandali.
  mandali(GoogleFonts.mandali),

  /// Manjari.
  manjari(GoogleFonts.manjari),

  /// Manrope.
  manrope(GoogleFonts.manrope),

  /// Mansalva.
  mansalva(GoogleFonts.mansalva),

  /// Manuale.
  manuale(GoogleFonts.manuale),

  /// Marcellus.
  marcellus(GoogleFonts.marcellus),

  /// MarcellusSC.
  marcellusSc(GoogleFonts.marcellusSc),

  /// MarckScript.
  marckScript(GoogleFonts.marckScript),

  /// Margarine.
  margarine(GoogleFonts.margarine),

  /// Marhey.
  marhey(GoogleFonts.marhey),

  /// MarkaziText.
  markaziText(GoogleFonts.markaziText),

  /// MarkoOne.
  markoOne(GoogleFonts.markoOne),

  /// Marmelad.
  marmelad(GoogleFonts.marmelad),

  /// Martel.
  martel(GoogleFonts.martel),

  /// MartelSans.
  martelSans(GoogleFonts.martelSans),

  /// MartianMono.
  martianMono(GoogleFonts.martianMono),

  /// Marvel.
  marvel(GoogleFonts.marvel),

  /// Mate.
  mate(GoogleFonts.mate),

  /// MateSC.
  mateSc(GoogleFonts.mateSc),

  /// MavenPro.
  mavenPro(GoogleFonts.mavenPro),

  /// McLaren.
  mcLaren(GoogleFonts.mcLaren),

  /// MeaCulpa.
  meaCulpa(GoogleFonts.meaCulpa),

  /// Meddon.
  meddon(GoogleFonts.meddon),

  /// MedievalSharp.
  medievalSharp(GoogleFonts.medievalSharp),

  /// MedulaOne.
  medulaOne(GoogleFonts.medulaOne),

  /// MeeraInimai.
  meeraInimai(GoogleFonts.meeraInimai),

  /// Megrim.
  megrim(GoogleFonts.megrim),

  /// MeieScript.
  meieScript(GoogleFonts.meieScript),

  /// MeowScript.
  meowScript(GoogleFonts.meowScript),

  /// Merienda.
  merienda(GoogleFonts.merienda),

  /// Merriweather.
  merriweather(GoogleFonts.merriweather),

  /// MerriweatherSans.
  merriweatherSans(GoogleFonts.merriweatherSans),

  /// Metal.
  metal(GoogleFonts.metal),

  /// MetalMania.
  metalMania(GoogleFonts.metalMania),

  /// Metamorphous.
  metamorphous(GoogleFonts.metamorphous),

  /// Metrophobic.
  metrophobic(GoogleFonts.metrophobic),

  /// Michroma.
  michroma(GoogleFonts.michroma),

  /// Micro5.
  micro5(GoogleFonts.micro5),

  /// Micro5Charted.
  micro5Charted(GoogleFonts.micro5Charted),

  /// Milonga.
  milonga(GoogleFonts.milonga),

  /// Miltonian.
  miltonian(GoogleFonts.miltonian),

  /// MiltonianTattoo.
  miltonianTattoo(GoogleFonts.miltonianTattoo),

  /// Mina.
  mina(GoogleFonts.mina),

  /// Mingzat.
  mingzat(GoogleFonts.mingzat),

  /// Miniver.
  miniver(GoogleFonts.miniver),

  /// MiriamLibre.
  miriamLibre(GoogleFonts.miriamLibre),

  /// Mirza.
  mirza(GoogleFonts.mirza),

  /// MissFajardose.
  missFajardose(GoogleFonts.missFajardose),

  /// Mitr.
  mitr(GoogleFonts.mitr),

  /// MochiyPopOne.
  mochiyPopOne(GoogleFonts.mochiyPopOne),

  /// MochiyPopPOne.
  mochiyPopPOne(GoogleFonts.mochiyPopPOne),

  /// Modak.
  modak(GoogleFonts.modak),

  /// ModernAntiqua.
  modernAntiqua(GoogleFonts.modernAntiqua),

  /// Mogra.
  mogra(GoogleFonts.mogra),

  /// Mohave.
  mohave(GoogleFonts.mohave),

  /// MoiraiOne.
  moiraiOne(GoogleFonts.moiraiOne),

  /// Molengo.
  molengo(GoogleFonts.molengo),

  /// Molle.
  molle(GoogleFonts.molle),

  /// Monda.
  monda(GoogleFonts.monda),

  /// Monofett.
  monofett(GoogleFonts.monofett),

  /// MonomaniacOne.
  monomaniacOne(GoogleFonts.monomaniacOne),

  /// Monoton.
  monoton(GoogleFonts.monoton),

  /// MonsieurLaDoulaise.
  monsieurLaDoulaise(GoogleFonts.monsieurLaDoulaise),

  /// Montaga.
  montaga(GoogleFonts.montaga),

  /// MontaguSlab.
  montaguSlab(GoogleFonts.montaguSlab),

  /// MonteCarlo.
  monteCarlo(GoogleFonts.monteCarlo),

  /// Montez.
  montez(GoogleFonts.montez),

  /// Montserrat.
  montserrat(GoogleFonts.montserrat),

  /// MontserratAlternates.
  montserratAlternates(GoogleFonts.montserratAlternates),

  /// MooLahLah.
  mooLahLah(GoogleFonts.mooLahLah),

  /// Mooli.
  mooli(GoogleFonts.mooli),

  /// MoonDance.
  moonDance(GoogleFonts.moonDance),

  /// Moul.
  moul(GoogleFonts.moul),

  /// Moulpali.
  moulpali(GoogleFonts.moulpali),

  /// MountainsofChristmas.
  mountainsOfChristmas(GoogleFonts.mountainsOfChristmas),

  /// MouseMemoirs.
  mouseMemoirs(GoogleFonts.mouseMemoirs),

  /// MrBedfort.
  mrBedfort(GoogleFonts.mrBedfort),

  /// MrDafoe.
  mrDafoe(GoogleFonts.mrDafoe),

  /// MrDeHaviland.
  mrDeHaviland(GoogleFonts.mrDeHaviland),

  /// MrsSaintDelafield.
  mrsSaintDelafield(GoogleFonts.mrsSaintDelafield),

  /// MrsSheppards.
  mrsSheppards(GoogleFonts.mrsSheppards),

  /// MsMadi.
  msMadi(GoogleFonts.msMadi),

  /// Mukta.
  mukta(GoogleFonts.mukta),

  /// MuktaMahee.
  muktaMahee(GoogleFonts.muktaMahee),

  /// MuktaMalar.
  muktaMalar(GoogleFonts.muktaMalar),

  /// MuktaVaani.
  muktaVaani(GoogleFonts.muktaVaani),

  /// Mulish.
  mulish(GoogleFonts.mulish),

  /// Murecho.
  murecho(GoogleFonts.murecho),

  /// MuseoModerno.
  museoModerno(GoogleFonts.museoModerno),

  /// MySoul.
  mySoul(GoogleFonts.mySoul),

  /// Mynerve.
  mynerve(GoogleFonts.mynerve),

  /// MysteryQuest.
  mysteryQuest(GoogleFonts.mysteryQuest),

  /// NTR.
  ntr(GoogleFonts.ntr),

  /// Nabla.
  nabla(GoogleFonts.nabla),

  /// Namdhinggo.
  namdhinggo(GoogleFonts.namdhinggo),

  /// NanumBrushScript.
  nanumBrushScript(GoogleFonts.nanumBrushScript),

  /// NanumGothic.
  nanumGothic(GoogleFonts.nanumGothic),

  /// NanumGothicCoding.
  nanumGothicCoding(GoogleFonts.nanumGothicCoding),

  /// NanumMyeongjo.
  nanumMyeongjo(GoogleFonts.nanumMyeongjo),

  /// NanumPenScript.
  nanumPenScript(GoogleFonts.nanumPenScript),

  /// Narnoor.
  narnoor(GoogleFonts.narnoor),

  /// Neonderthaw.
  neonderthaw(GoogleFonts.neonderthaw),

  /// NerkoOne.
  nerkoOne(GoogleFonts.nerkoOne),

  /// Neucha.
  neucha(GoogleFonts.neucha),

  /// Neuton.
  neuton(GoogleFonts.neuton),

  /// NewRocker.
  newRocker(GoogleFonts.newRocker),

  /// NewTegomin.
  newTegomin(GoogleFonts.newTegomin),

  /// NewsCycle.
  newsCycle(GoogleFonts.newsCycle),

  /// Newsreader.
  newsreader(GoogleFonts.newsreader),

  /// Niconne.
  niconne(GoogleFonts.niconne),

  /// Niramit.
  niramit(GoogleFonts.niramit),

  /// NixieOne.
  nixieOne(GoogleFonts.nixieOne),

  /// Nobile.
  nobile(GoogleFonts.nobile),

  /// Nokora.
  nokora(GoogleFonts.nokora),

  /// Norican.
  norican(GoogleFonts.norican),

  /// Nosifer.
  nosifer(GoogleFonts.nosifer),

  /// Notable.
  notable(GoogleFonts.notable),

  /// NothingYouCouldDo.
  nothingYouCouldDo(GoogleFonts.nothingYouCouldDo),

  /// NoticiaText.
  noticiaText(GoogleFonts.noticiaText),

  /// NotoColorEmoji.
  notoColorEmoji(GoogleFonts.notoColorEmoji),

  /// NotoEmoji.
  notoEmoji(GoogleFonts.notoEmoji),

  /// NotoKufiArabic.
  notoKufiArabic(GoogleFonts.notoKufiArabic),

  /// NotoMusic.
  notoMusic(GoogleFonts.notoMusic),

  /// NotoNaskhArabic.
  notoNaskhArabic(GoogleFonts.notoNaskhArabic),

  /// NotoNastaliqUrdu.
  notoNastaliqUrdu(GoogleFonts.notoNastaliqUrdu),

  /// NotoRashiHebrew.
  notoRashiHebrew(GoogleFonts.notoRashiHebrew),

  /// NotoSans.
  notoSans(GoogleFonts.notoSans),

  /// NotoSansAdlam.
  notoSansAdlam(GoogleFonts.notoSansAdlam),

  /// NotoSansAdlamUnjoined.
  notoSansAdlamUnjoined(GoogleFonts.notoSansAdlamUnjoined),

  /// NotoSansAnatolianHieroglyphs.
  notoSansAnatolianHieroglyphs(GoogleFonts.notoSansAnatolianHieroglyphs),

  /// NotoSansArabic.
  notoSansArabic(GoogleFonts.notoSansArabic),

  /// NotoSansArmenian.
  notoSansArmenian(GoogleFonts.notoSansArmenian),

  /// NotoSansAvestan.
  notoSansAvestan(GoogleFonts.notoSansAvestan),

  /// NotoSansBalinese.
  notoSansBalinese(GoogleFonts.notoSansBalinese),

  /// NotoSansBamum.
  notoSansBamum(GoogleFonts.notoSansBamum),

  /// NotoSansBassaVah.
  notoSansBassaVah(GoogleFonts.notoSansBassaVah),

  /// NotoSansBatak.
  notoSansBatak(GoogleFonts.notoSansBatak),

  /// NotoSansBengali.
  notoSansBengali(GoogleFonts.notoSansBengali),

  /// NotoSansBhaiksuki.
  notoSansBhaiksuki(GoogleFonts.notoSansBhaiksuki),

  /// NotoSansBrahmi.
  notoSansBrahmi(GoogleFonts.notoSansBrahmi),

  /// NotoSansBuginese.
  notoSansBuginese(GoogleFonts.notoSansBuginese),

  /// NotoSansBuhid.
  notoSansBuhid(GoogleFonts.notoSansBuhid),

  /// NotoSansCanadianAboriginal.
  notoSansCanadianAboriginal(GoogleFonts.notoSansCanadianAboriginal),

  /// NotoSansCarian.
  notoSansCarian(GoogleFonts.notoSansCarian),

  /// NotoSansCaucasianAlbanian.
  notoSansCaucasianAlbanian(GoogleFonts.notoSansCaucasianAlbanian),

  /// NotoSansChakma.
  notoSansChakma(GoogleFonts.notoSansChakma),

  /// NotoSansCham.
  notoSansCham(GoogleFonts.notoSansCham),

  /// NotoSansCherokee.
  notoSansCherokee(GoogleFonts.notoSansCherokee),

  /// NotoSansChorasmian.
  notoSansChorasmian(GoogleFonts.notoSansChorasmian),

  /// NotoSansCoptic.
  notoSansCoptic(GoogleFonts.notoSansCoptic),

  /// NotoSansCuneiform.
  notoSansCuneiform(GoogleFonts.notoSansCuneiform),

  /// NotoSansCypriot.
  notoSansCypriot(GoogleFonts.notoSansCypriot),

  /// NotoSansCyproMinoan.
  notoSansCyproMinoan(GoogleFonts.notoSansCyproMinoan),

  /// NotoSansDeseret.
  notoSansDeseret(GoogleFonts.notoSansDeseret),

  /// NotoSansDevanagari.
  notoSansDevanagari(GoogleFonts.notoSansDevanagari),

  /// NotoSansDisplay.
  notoSansDisplay(GoogleFonts.notoSansDisplay),

  /// NotoSansDuployan.
  notoSansDuployan(GoogleFonts.notoSansDuployan),

  /// NotoSansEgyptianHieroglyphs.
  notoSansEgyptianHieroglyphs(GoogleFonts.notoSansEgyptianHieroglyphs),

  /// NotoSansElbasan.
  notoSansElbasan(GoogleFonts.notoSansElbasan),

  /// NotoSansElymaic.
  notoSansElymaic(GoogleFonts.notoSansElymaic),

  /// NotoSansEthiopic.
  notoSansEthiopic(GoogleFonts.notoSansEthiopic),

  /// NotoSansGeorgian.
  notoSansGeorgian(GoogleFonts.notoSansGeorgian),

  /// NotoSansGlagolitic.
  notoSansGlagolitic(GoogleFonts.notoSansGlagolitic),

  /// NotoSansGothic.
  notoSansGothic(GoogleFonts.notoSansGothic),

  /// NotoSansGrantha.
  notoSansGrantha(GoogleFonts.notoSansGrantha),

  /// NotoSansGujarati.
  notoSansGujarati(GoogleFonts.notoSansGujarati),

  /// NotoSansGunjalaGondi.
  notoSansGunjalaGondi(GoogleFonts.notoSansGunjalaGondi),

  /// NotoSansGurmukhi.
  notoSansGurmukhi(GoogleFonts.notoSansGurmukhi),

  /// NotoSansHK.
  notoSansHk(GoogleFonts.notoSansHk),

  /// NotoSansHanifiRohingya.
  notoSansHanifiRohingya(GoogleFonts.notoSansHanifiRohingya),

  /// NotoSansHanunoo.
  notoSansHanunoo(GoogleFonts.notoSansHanunoo),

  /// NotoSansHatran.
  notoSansHatran(GoogleFonts.notoSansHatran),

  /// NotoSansHebrew.
  notoSansHebrew(GoogleFonts.notoSansHebrew),

  /// NotoSansImperialAramaic.
  notoSansImperialAramaic(GoogleFonts.notoSansImperialAramaic),

  /// NotoSansIndicSiyaqNumbers.
  notoSansIndicSiyaqNumbers(GoogleFonts.notoSansIndicSiyaqNumbers),

  /// NotoSansInscriptionalPahlavi.
  notoSansInscriptionalPahlavi(GoogleFonts.notoSansInscriptionalPahlavi),

  /// NotoSansInscriptionalParthian.
  notoSansInscriptionalParthian(GoogleFonts.notoSansInscriptionalParthian),

  /// NotoSansJP.
  notoSansJp(GoogleFonts.notoSansJp),

  /// NotoSansJavanese.
  notoSansJavanese(GoogleFonts.notoSansJavanese),

  /// NotoSansKR.
  notoSansKr(GoogleFonts.notoSansKr),

  /// NotoSansKaithi.
  notoSansKaithi(GoogleFonts.notoSansKaithi),

  /// NotoSansKannada.
  notoSansKannada(GoogleFonts.notoSansKannada),

  /// NotoSansKawi.
  notoSansKawi(GoogleFonts.notoSansKawi),

  /// NotoSansKayahLi.
  notoSansKayahLi(GoogleFonts.notoSansKayahLi),

  /// NotoSansKharoshthi.
  notoSansKharoshthi(GoogleFonts.notoSansKharoshthi),

  /// NotoSansKhmer.
  notoSansKhmer(GoogleFonts.notoSansKhmer),

  /// NotoSansKhojki.
  notoSansKhojki(GoogleFonts.notoSansKhojki),

  /// NotoSansKhudawadi.
  notoSansKhudawadi(GoogleFonts.notoSansKhudawadi),

  /// NotoSansLao.
  notoSansLao(GoogleFonts.notoSansLao),

  /// NotoSansLaoLooped.
  notoSansLaoLooped(GoogleFonts.notoSansLaoLooped),

  /// NotoSansLepcha.
  notoSansLepcha(GoogleFonts.notoSansLepcha),

  /// NotoSansLimbu.
  notoSansLimbu(GoogleFonts.notoSansLimbu),

  /// NotoSansLinearA.
  notoSansLinearA(GoogleFonts.notoSansLinearA),

  /// NotoSansLinearB.
  notoSansLinearB(GoogleFonts.notoSansLinearB),

  /// NotoSansLisu.
  notoSansLisu(GoogleFonts.notoSansLisu),

  /// NotoSansLycian.
  notoSansLycian(GoogleFonts.notoSansLycian),

  /// NotoSansLydian.
  notoSansLydian(GoogleFonts.notoSansLydian),

  /// NotoSansMahajani.
  notoSansMahajani(GoogleFonts.notoSansMahajani),

  /// NotoSansMalayalam.
  notoSansMalayalam(GoogleFonts.notoSansMalayalam),

  /// NotoSansMandaic.
  notoSansMandaic(GoogleFonts.notoSansMandaic),

  /// NotoSansManichaean.
  notoSansManichaean(GoogleFonts.notoSansManichaean),

  /// NotoSansMarchen.
  notoSansMarchen(GoogleFonts.notoSansMarchen),

  /// NotoSansMasaramGondi.
  notoSansMasaramGondi(GoogleFonts.notoSansMasaramGondi),

  /// NotoSansMath.
  notoSansMath(GoogleFonts.notoSansMath),

  /// NotoSansMayanNumerals.
  notoSansMayanNumerals(GoogleFonts.notoSansMayanNumerals),

  /// NotoSansMedefaidrin.
  notoSansMedefaidrin(GoogleFonts.notoSansMedefaidrin),

  /// NotoSansMeeteiMayek.
  notoSansMeeteiMayek(GoogleFonts.notoSansMeeteiMayek),

  /// NotoSansMendeKikakui.
  notoSansMendeKikakui(GoogleFonts.notoSansMendeKikakui),

  /// NotoSansMeroitic.
  notoSansMeroitic(GoogleFonts.notoSansMeroitic),

  /// NotoSansMiao.
  notoSansMiao(GoogleFonts.notoSansMiao),

  /// NotoSansModi.
  notoSansModi(GoogleFonts.notoSansModi),

  /// NotoSansMongolian.
  notoSansMongolian(GoogleFonts.notoSansMongolian),

  /// NotoSansMono.
  notoSansMono(GoogleFonts.notoSansMono),

  /// NotoSansMro.
  notoSansMro(GoogleFonts.notoSansMro),

  /// NotoSansMultani.
  notoSansMultani(GoogleFonts.notoSansMultani),

  /// NotoSansMyanmar.
  notoSansMyanmar(GoogleFonts.notoSansMyanmar),

  /// NotoSansNKo.
  notoSansNKo(GoogleFonts.notoSansNKo),

  /// NotoSansNKoUnjoined.
  notoSansNKoUnjoined(GoogleFonts.notoSansNKoUnjoined),

  /// NotoSansNabataean.
  notoSansNabataean(GoogleFonts.notoSansNabataean),

  /// NotoSansNagMundari.
  notoSansNagMundari(GoogleFonts.notoSansNagMundari),

  /// NotoSansNandinagari.
  notoSansNandinagari(GoogleFonts.notoSansNandinagari),

  /// NotoSansNewTaiLue.
  notoSansNewTaiLue(GoogleFonts.notoSansNewTaiLue),

  /// NotoSansNewa.
  notoSansNewa(GoogleFonts.notoSansNewa),

  /// NotoSansNushu.
  notoSansNushu(GoogleFonts.notoSansNushu),

  /// NotoSansOgham.
  notoSansOgham(GoogleFonts.notoSansOgham),

  /// NotoSansOlChiki.
  notoSansOlChiki(GoogleFonts.notoSansOlChiki),

  /// NotoSansOldHungarian.
  notoSansOldHungarian(GoogleFonts.notoSansOldHungarian),

  /// NotoSansOldItalic.
  notoSansOldItalic(GoogleFonts.notoSansOldItalic),

  /// NotoSansOldNorthArabian.
  notoSansOldNorthArabian(GoogleFonts.notoSansOldNorthArabian),

  /// NotoSansOldPermic.
  notoSansOldPermic(GoogleFonts.notoSansOldPermic),

  /// NotoSansOldPersian.
  notoSansOldPersian(GoogleFonts.notoSansOldPersian),

  /// NotoSansOldSogdian.
  notoSansOldSogdian(GoogleFonts.notoSansOldSogdian),

  /// NotoSansOldSouthArabian.
  notoSansOldSouthArabian(GoogleFonts.notoSansOldSouthArabian),

  /// NotoSansOldTurkic.
  notoSansOldTurkic(GoogleFonts.notoSansOldTurkic),

  /// NotoSansOriya.
  notoSansOriya(GoogleFonts.notoSansOriya),

  /// NotoSansOsage.
  notoSansOsage(GoogleFonts.notoSansOsage),

  /// NotoSansOsmanya.
  notoSansOsmanya(GoogleFonts.notoSansOsmanya),

  /// NotoSansPahawhHmong.
  notoSansPahawhHmong(GoogleFonts.notoSansPahawhHmong),

  /// NotoSansPalmyrene.
  notoSansPalmyrene(GoogleFonts.notoSansPalmyrene),

  /// NotoSansPauCinHau.
  notoSansPauCinHau(GoogleFonts.notoSansPauCinHau),

  /// NotoSansPhagsPa.
  notoSansPhagsPa(GoogleFonts.notoSansPhagsPa),

  /// NotoSansPhoenician.
  notoSansPhoenician(GoogleFonts.notoSansPhoenician),

  /// NotoSansPsalterPahlavi.
  notoSansPsalterPahlavi(GoogleFonts.notoSansPsalterPahlavi),

  /// NotoSansRejang.
  notoSansRejang(GoogleFonts.notoSansRejang),

  /// NotoSansRunic.
  notoSansRunic(GoogleFonts.notoSansRunic),

  /// NotoSansSC.
  notoSansSc(GoogleFonts.notoSansSc),

  /// NotoSansSamaritan.
  notoSansSamaritan(GoogleFonts.notoSansSamaritan),

  /// NotoSansSaurashtra.
  notoSansSaurashtra(GoogleFonts.notoSansSaurashtra),

  /// NotoSansSharada.
  notoSansSharada(GoogleFonts.notoSansSharada),

  /// NotoSansShavian.
  notoSansShavian(GoogleFonts.notoSansShavian),

  /// NotoSansSiddham.
  notoSansSiddham(GoogleFonts.notoSansSiddham),

  /// NotoSansSignWriting.
  notoSansSignWriting(GoogleFonts.notoSansSignWriting),

  /// NotoSansSinhala.
  notoSansSinhala(GoogleFonts.notoSansSinhala),

  /// NotoSansSogdian.
  notoSansSogdian(GoogleFonts.notoSansSogdian),

  /// NotoSansSoraSompeng.
  notoSansSoraSompeng(GoogleFonts.notoSansSoraSompeng),

  /// NotoSansSoyombo.
  notoSansSoyombo(GoogleFonts.notoSansSoyombo),

  /// NotoSansSundanese.
  notoSansSundanese(GoogleFonts.notoSansSundanese),

  /// NotoSansSylotiNagri.
  notoSansSylotiNagri(GoogleFonts.notoSansSylotiNagri),

  /// NotoSansSymbols.
  notoSansSymbols(GoogleFonts.notoSansSymbols),

  /// NotoSansSymbols2.
  notoSansSymbols2(GoogleFonts.notoSansSymbols2),

  /// NotoSansSyriac.
  notoSansSyriac(GoogleFonts.notoSansSyriac),

  /// NotoSansSyriacEastern.
  notoSansSyriacEastern(GoogleFonts.notoSansSyriacEastern),

  /// NotoSansTC.
  notoSansTc(GoogleFonts.notoSansTc),

  /// NotoSansTagalog.
  notoSansTagalog(GoogleFonts.notoSansTagalog),

  /// NotoSansTagbanwa.
  notoSansTagbanwa(GoogleFonts.notoSansTagbanwa),

  /// NotoSansTaiLe.
  notoSansTaiLe(GoogleFonts.notoSansTaiLe),

  /// NotoSansTaiTham.
  notoSansTaiTham(GoogleFonts.notoSansTaiTham),

  /// NotoSansTaiViet.
  notoSansTaiViet(GoogleFonts.notoSansTaiViet),

  /// NotoSansTakri.
  notoSansTakri(GoogleFonts.notoSansTakri),

  /// NotoSansTamil.
  notoSansTamil(GoogleFonts.notoSansTamil),

  /// NotoSansTamilSupplement.
  notoSansTamilSupplement(GoogleFonts.notoSansTamilSupplement),

  /// NotoSansTangsa.
  notoSansTangsa(GoogleFonts.notoSansTangsa),

  /// NotoSansTelugu.
  notoSansTelugu(GoogleFonts.notoSansTelugu),

  /// NotoSansThaana.
  notoSansThaana(GoogleFonts.notoSansThaana),

  /// NotoSansThai.
  notoSansThai(GoogleFonts.notoSansThai),

  /// NotoSansThaiLooped.
  notoSansThaiLooped(GoogleFonts.notoSansThaiLooped),

  /// NotoSansTifinagh.
  notoSansTifinagh(GoogleFonts.notoSansTifinagh),

  /// NotoSansTirhuta.
  notoSansTirhuta(GoogleFonts.notoSansTirhuta),

  /// NotoSansUgaritic.
  notoSansUgaritic(GoogleFonts.notoSansUgaritic),

  /// NotoSansVai.
  notoSansVai(GoogleFonts.notoSansVai),

  /// NotoSansVithkuqi.
  notoSansVithkuqi(GoogleFonts.notoSansVithkuqi),

  /// NotoSansWancho.
  notoSansWancho(GoogleFonts.notoSansWancho),

  /// NotoSansWarangCiti.
  notoSansWarangCiti(GoogleFonts.notoSansWarangCiti),

  /// NotoSansYi.
  notoSansYi(GoogleFonts.notoSansYi),

  /// NotoSansZanabazarSquare.
  notoSansZanabazarSquare(GoogleFonts.notoSansZanabazarSquare),

  /// NotoSerif.
  notoSerif(GoogleFonts.notoSerif),

  /// NotoSerifAhom.
  notoSerifAhom(GoogleFonts.notoSerifAhom),

  /// NotoSerifArmenian.
  notoSerifArmenian(GoogleFonts.notoSerifArmenian),

  /// NotoSerifBalinese.
  notoSerifBalinese(GoogleFonts.notoSerifBalinese),

  /// NotoSerifBengali.
  notoSerifBengali(GoogleFonts.notoSerifBengali),

  /// NotoSerifDevanagari.
  notoSerifDevanagari(GoogleFonts.notoSerifDevanagari),

  /// NotoSerifDisplay.
  notoSerifDisplay(GoogleFonts.notoSerifDisplay),

  /// NotoSerifDogra.
  notoSerifDogra(GoogleFonts.notoSerifDogra),

  /// NotoSerifEthiopic.
  notoSerifEthiopic(GoogleFonts.notoSerifEthiopic),

  /// NotoSerifGeorgian.
  notoSerifGeorgian(GoogleFonts.notoSerifGeorgian),

  /// NotoSerifGrantha.
  notoSerifGrantha(GoogleFonts.notoSerifGrantha),

  /// NotoSerifGujarati.
  notoSerifGujarati(GoogleFonts.notoSerifGujarati),

  /// NotoSerifGurmukhi.
  notoSerifGurmukhi(GoogleFonts.notoSerifGurmukhi),

  /// NotoSerifHK.
  notoSerifHk(GoogleFonts.notoSerifHk),

  /// NotoSerifHebrew.
  notoSerifHebrew(GoogleFonts.notoSerifHebrew),

  /// NotoSerifJP.
  notoSerifJp(GoogleFonts.notoSerifJp),

  /// NotoSerifKR.
  notoSerifKr(GoogleFonts.notoSerifKr),

  /// NotoSerifKannada.
  notoSerifKannada(GoogleFonts.notoSerifKannada),

  /// NotoSerifKhitanSmallScript.
  notoSerifKhitanSmallScript(GoogleFonts.notoSerifKhitanSmallScript),

  /// NotoSerifKhmer.
  notoSerifKhmer(GoogleFonts.notoSerifKhmer),

  /// NotoSerifKhojki.
  notoSerifKhojki(GoogleFonts.notoSerifKhojki),

  /// NotoSerifLao.
  notoSerifLao(GoogleFonts.notoSerifLao),

  /// NotoSerifMakasar.
  notoSerifMakasar(GoogleFonts.notoSerifMakasar),

  /// NotoSerifMalayalam.
  notoSerifMalayalam(GoogleFonts.notoSerifMalayalam),

  /// NotoSerifMyanmar.
  notoSerifMyanmar(GoogleFonts.notoSerifMyanmar),

  /// NotoSerifNPHmong.
  notoSerifNpHmong(GoogleFonts.notoSerifNpHmong),

  /// NotoSerifOldUyghur.
  notoSerifOldUyghur(GoogleFonts.notoSerifOldUyghur),

  /// NotoSerifOriya.
  notoSerifOriya(GoogleFonts.notoSerifOriya),

  /// NotoSerifOttomanSiyaq.
  notoSerifOttomanSiyaq(GoogleFonts.notoSerifOttomanSiyaq),

  /// NotoSerifSC.
  notoSerifSc(GoogleFonts.notoSerifSc),

  /// NotoSerifSinhala.
  notoSerifSinhala(GoogleFonts.notoSerifSinhala),

  /// NotoSerifTC.
  notoSerifTc(GoogleFonts.notoSerifTc),

  /// NotoSerifTamil.
  notoSerifTamil(GoogleFonts.notoSerifTamil),

  /// NotoSerifTangut.
  notoSerifTangut(GoogleFonts.notoSerifTangut),

  /// NotoSerifTelugu.
  notoSerifTelugu(GoogleFonts.notoSerifTelugu),

  /// NotoSerifThai.
  notoSerifThai(GoogleFonts.notoSerifThai),

  /// NotoSerifTibetan.
  notoSerifTibetan(GoogleFonts.notoSerifTibetan),

  /// NotoSerifToto.
  notoSerifToto(GoogleFonts.notoSerifToto),

  /// NotoSerifVithkuqi.
  notoSerifVithkuqi(GoogleFonts.notoSerifVithkuqi),

  /// NotoSerifYezidi.
  notoSerifYezidi(GoogleFonts.notoSerifYezidi),

  /// NotoTraditionalNushu.
  notoTraditionalNushu(GoogleFonts.notoTraditionalNushu),

  /// NotoZnamennyMusicalNotation.
  notoZnamennyMusicalNotation(GoogleFonts.notoZnamennyMusicalNotation),

  /// NovaCut.
  novaCut(GoogleFonts.novaCut),

  /// NovaFlat.
  novaFlat(GoogleFonts.novaFlat),

  /// NovaMono.
  novaMono(GoogleFonts.novaMono),

  /// NovaOval.
  novaOval(GoogleFonts.novaOval),

  /// NovaRound.
  novaRound(GoogleFonts.novaRound),

  /// NovaScript.
  novaScript(GoogleFonts.novaScript),

  /// NovaSlim.
  novaSlim(GoogleFonts.novaSlim),

  /// NovaSquare.
  novaSquare(GoogleFonts.novaSquare),

  /// Numans.
  numans(GoogleFonts.numans),

  /// Nunito.
  nunito(GoogleFonts.nunito),

  /// NunitoSans.
  nunitoSans(GoogleFonts.nunitoSans),

  /// NuosuSIL.
  nuosuSil(GoogleFonts.nuosuSil),

  /// OdibeeSans.
  odibeeSans(GoogleFonts.odibeeSans),

  /// OdorMeanChey.
  odorMeanChey(GoogleFonts.odorMeanChey),

  /// Offside.
  offside(GoogleFonts.offside),

  /// Oi.
  oi(GoogleFonts.oi),

  /// Ojuju.
  ojuju(GoogleFonts.ojuju),

  /// OldStandardTT.
  oldStandardTt(GoogleFonts.oldStandardTt),

  /// Oldenburg.
  oldenburg(GoogleFonts.oldenburg),

  /// Ole.
  ole(GoogleFonts.ole),

  /// OleoScript.
  oleoScript(GoogleFonts.oleoScript),

  /// OleoScriptSwashCaps.
  oleoScriptSwashCaps(GoogleFonts.oleoScriptSwashCaps),

  /// Onest.
  onest(GoogleFonts.onest),

  /// OoohBaby.
  ooohBaby(GoogleFonts.ooohBaby),

  /// OpenSans.
  openSans(GoogleFonts.openSans),

  /// Oranienbaum.
  oranienbaum(GoogleFonts.oranienbaum),

  /// Orbit.
  orbit(GoogleFonts.orbit),

  /// Orbitron.
  orbitron(GoogleFonts.orbitron),

  /// Oregano.
  oregano(GoogleFonts.oregano),

  /// OrelegaOne.
  orelegaOne(GoogleFonts.orelegaOne),

  /// Orienta.
  orienta(GoogleFonts.orienta),

  /// OriginalSurfer.
  originalSurfer(GoogleFonts.originalSurfer),

  /// Oswald.
  oswald(GoogleFonts.oswald),

  /// Outfit.
  outfit(GoogleFonts.outfit),

  /// OvertheRainbow.
  overTheRainbow(GoogleFonts.overTheRainbow),

  /// Overlock.
  overlock(GoogleFonts.overlock),

  /// OverlockSC.
  overlockSc(GoogleFonts.overlockSc),

  /// Overpass.
  overpass(GoogleFonts.overpass),

  /// OverpassMono.
  overpassMono(GoogleFonts.overpassMono),

  /// Ovo.
  ovo(GoogleFonts.ovo),

  /// Oxanium.
  oxanium(GoogleFonts.oxanium),

  /// Oxygen.
  oxygen(GoogleFonts.oxygen),

  /// OxygenMono.
  oxygenMono(GoogleFonts.oxygenMono),

  /// PTMono.
  ptMono(GoogleFonts.ptMono),

  /// PTSans.
  ptSans(GoogleFonts.ptSans),

  /// PTSansCaption.
  ptSansCaption(GoogleFonts.ptSansCaption),

  /// PTSansNarrow.
  ptSansNarrow(GoogleFonts.ptSansNarrow),

  /// PTSerif.
  ptSerif(GoogleFonts.ptSerif),

  /// PTSerifCaption.
  ptSerifCaption(GoogleFonts.ptSerifCaption),

  /// Pacifico.
  pacifico(GoogleFonts.pacifico),

  /// Padauk.
  padauk(GoogleFonts.padauk),

  /// PadyakkeExpandedOne.
  padyakkeExpandedOne(GoogleFonts.padyakkeExpandedOne),

  /// Palanquin.
  palanquin(GoogleFonts.palanquin),

  /// PalanquinDark.
  palanquinDark(GoogleFonts.palanquinDark),

  /// PaletteMosaic.
  paletteMosaic(GoogleFonts.paletteMosaic),

  /// Pangolin.
  pangolin(GoogleFonts.pangolin),

  /// Paprika.
  paprika(GoogleFonts.paprika),

  /// Parisienne.
  parisienne(GoogleFonts.parisienne),

  /// PasseroOne.
  passeroOne(GoogleFonts.passeroOne),

  /// PassionOne.
  passionOne(GoogleFonts.passionOne),

  /// PassionsConflict.
  passionsConflict(GoogleFonts.passionsConflict),

  /// PathwayExtreme.
  pathwayExtreme(GoogleFonts.pathwayExtreme),

  /// PathwayGothicOne.
  pathwayGothicOne(GoogleFonts.pathwayGothicOne),

  /// PatrickHand.
  patrickHand(GoogleFonts.patrickHand),

  /// PatrickHandSC.
  patrickHandSc(GoogleFonts.patrickHandSc),

  /// Pattaya.
  pattaya(GoogleFonts.pattaya),

  /// PatuaOne.
  patuaOne(GoogleFonts.patuaOne),

  /// Pavanam.
  pavanam(GoogleFonts.pavanam),

  /// PaytoneOne.
  paytoneOne(GoogleFonts.paytoneOne),

  /// Peddana.
  peddana(GoogleFonts.peddana),

  /// Peralta.
  peralta(GoogleFonts.peralta),

  /// PermanentMarker.
  permanentMarker(GoogleFonts.permanentMarker),

  /// Petemoss.
  petemoss(GoogleFonts.petemoss),

  /// PetitFormalScript.
  petitFormalScript(GoogleFonts.petitFormalScript),

  /// Petrona.
  petrona(GoogleFonts.petrona),

  /// Philosopher.
  philosopher(GoogleFonts.philosopher),

  /// Phudu.
  phudu(GoogleFonts.phudu),

  /// Piazzolla.
  piazzolla(GoogleFonts.piazzolla),

  /// Piedra.
  piedra(GoogleFonts.piedra),

  /// PinyonScript.
  pinyonScript(GoogleFonts.pinyonScript),

  /// PirataOne.
  pirataOne(GoogleFonts.pirataOne),

  /// PixelifySans.
  pixelifySans(GoogleFonts.pixelifySans),

  /// Plaster.
  plaster(GoogleFonts.plaster),

  /// Platypi.
  platypi(GoogleFonts.platypi),

  /// Play.
  play(GoogleFonts.play),

  /// Playball.
  playball(GoogleFonts.playball),

  /// Playfair.
  playfair(GoogleFonts.playfair),

  /// PlayfairDisplay.
  playfairDisplay(GoogleFonts.playfairDisplay),

  /// PlayfairDisplaySC.
  playfairDisplaySc(GoogleFonts.playfairDisplaySc),

  /// PlaypenSans.
  playpenSans(GoogleFonts.playpenSans),

  /// PlaywriteAR.
  playwriteAr(GoogleFonts.playwriteAr),

  /// PlaywriteAT.
  playwriteAt(GoogleFonts.playwriteAt),

  /// PlaywriteAUNSW.
  playwriteAuNsw(GoogleFonts.playwriteAuNsw),

  /// PlaywriteAUQLD.
  playwriteAuQld(GoogleFonts.playwriteAuQld),

  /// PlaywriteAUSA.
  playwriteAuSa(GoogleFonts.playwriteAuSa),

  /// PlaywriteAUTAS.
  playwriteAuTas(GoogleFonts.playwriteAuTas),

  /// PlaywriteAUVIC.
  playwriteAuVic(GoogleFonts.playwriteAuVic),

  /// PlaywriteBEVLG.
  playwriteBeVlg(GoogleFonts.playwriteBeVlg),

  /// PlaywriteBEWAL.
  playwriteBeWal(GoogleFonts.playwriteBeWal),

  /// PlaywriteBR.
  playwriteBr(GoogleFonts.playwriteBr),

  /// PlaywriteCA.
  playwriteCa(GoogleFonts.playwriteCa),

  /// PlaywriteCL.
  playwriteCl(GoogleFonts.playwriteCl),

  /// PlaywriteCO.
  playwriteCo(GoogleFonts.playwriteCo),

  /// PlaywriteCU.
  playwriteCu(GoogleFonts.playwriteCu),

  /// PlaywriteCZ.
  playwriteCz(GoogleFonts.playwriteCz),

  /// PlaywriteDEGrund.
  playwriteDeGrund(GoogleFonts.playwriteDeGrund),

  /// PlaywriteDELA.
  playwriteDeLa(GoogleFonts.playwriteDeLa),

  /// PlaywriteDESAS.
  playwriteDeSas(GoogleFonts.playwriteDeSas),

  /// PlaywriteDEVA.
  playwriteDeVa(GoogleFonts.playwriteDeVa),

  /// PlaywriteDKLoopet.
  playwriteDkLoopet(GoogleFonts.playwriteDkLoopet),

  /// PlaywriteDKUloopet.
  playwriteDkUloopet(GoogleFonts.playwriteDkUloopet),

  /// PlaywriteES.
  playwriteEs(GoogleFonts.playwriteEs),

  /// PlaywriteESDeco.
  playwriteEsDeco(GoogleFonts.playwriteEsDeco),

  /// PlaywriteFRModerne.
  playwriteFrModerne(GoogleFonts.playwriteFrModerne),

  /// PlaywriteFRTrad.
  playwriteFrTrad(GoogleFonts.playwriteFrTrad),

  /// PlaywriteGBJ.
  playwriteGbJ(GoogleFonts.playwriteGbJ),

  /// PlaywriteGBS.
  playwriteGbS(GoogleFonts.playwriteGbS),

  /// PlaywriteHR.
  playwriteHr(GoogleFonts.playwriteHr),

  /// PlaywriteHRLijeva.
  playwriteHrLijeva(GoogleFonts.playwriteHrLijeva),

  /// PlaywriteHU.
  playwriteHu(GoogleFonts.playwriteHu),

  /// PlaywriteID.
  playwriteId(GoogleFonts.playwriteId),

  /// PlaywriteIE.
  playwriteIe(GoogleFonts.playwriteIe),

  /// PlaywriteIN.
  playwriteIn(GoogleFonts.playwriteIn),

  /// PlaywriteIS.
  playwriteIs(GoogleFonts.playwriteIs),

  /// PlaywriteITModerna.
  playwriteItModerna(GoogleFonts.playwriteItModerna),

  /// PlaywriteITTrad.
  playwriteItTrad(GoogleFonts.playwriteItTrad),

  /// PlaywriteMX.
  playwriteMx(GoogleFonts.playwriteMx),

  /// PlaywriteNGModern.
  playwriteNgModern(GoogleFonts.playwriteNgModern),

  /// PlaywriteNL.
  playwriteNl(GoogleFonts.playwriteNl),

  /// PlaywriteNO.
  playwriteNo(GoogleFonts.playwriteNo),

  /// PlaywriteNZ.
  playwriteNz(GoogleFonts.playwriteNz),

  /// PlaywritePE.
  playwritePe(GoogleFonts.playwritePe),

  /// PlaywritePL.
  playwritePl(GoogleFonts.playwritePl),

  /// PlaywritePT.
  playwritePt(GoogleFonts.playwritePt),

  /// PlaywriteRO.
  playwriteRo(GoogleFonts.playwriteRo),

  /// PlaywriteSK.
  playwriteSk(GoogleFonts.playwriteSk),

  /// PlaywriteTZ.
  playwriteTz(GoogleFonts.playwriteTz),

  /// PlaywriteUSModern.
  playwriteUsModern(GoogleFonts.playwriteUsModern),

  /// PlaywriteUSTrad.
  playwriteUsTrad(GoogleFonts.playwriteUsTrad),

  /// PlaywriteVN.
  playwriteVn(GoogleFonts.playwriteVn),

  /// PlaywriteZA.
  playwriteZa(GoogleFonts.playwriteZa),

  /// PlusJakartaSans.
  plusJakartaSans(GoogleFonts.plusJakartaSans),

  /// Podkova.
  podkova(GoogleFonts.podkova),

  /// PoetsenOne.
  poetsenOne(GoogleFonts.poetsenOne),

  /// PoiretOne.
  poiretOne(GoogleFonts.poiretOne),

  /// PollerOne.
  pollerOne(GoogleFonts.pollerOne),

  /// PoltawskiNowy.
  poltawskiNowy(GoogleFonts.poltawskiNowy),

  /// Poly.
  poly(GoogleFonts.poly),

  /// Pompiere.
  pompiere(GoogleFonts.pompiere),

  /// PontanoSans.
  pontanoSans(GoogleFonts.pontanoSans),

  /// PoorStory.
  poorStory(GoogleFonts.poorStory),

  /// Poppins.
  poppins(GoogleFonts.poppins),

  /// PortLligatSans.
  portLligatSans(GoogleFonts.portLligatSans),

  /// PortLligatSlab.
  portLligatSlab(GoogleFonts.portLligatSlab),

  /// PottaOne.
  pottaOne(GoogleFonts.pottaOne),

  /// PragatiNarrow.
  pragatiNarrow(GoogleFonts.pragatiNarrow),

  /// Praise.
  praise(GoogleFonts.praise),

  /// Prata.
  prata(GoogleFonts.prata),

  /// Preahvihear.
  preahvihear(GoogleFonts.preahvihear),

  /// PressStart2P.
  pressStart2p(GoogleFonts.pressStart2p),

  /// Pridi.
  pridi(GoogleFonts.pridi),

  /// PrincessSofia.
  princessSofia(GoogleFonts.princessSofia),

  /// Prociono.
  prociono(GoogleFonts.prociono),

  /// Prompt.
  prompt(GoogleFonts.prompt),

  /// ProstoOne.
  prostoOne(GoogleFonts.prostoOne),

  /// ProtestGuerrilla.
  protestGuerrilla(GoogleFonts.protestGuerrilla),

  /// ProtestRevolution.
  protestRevolution(GoogleFonts.protestRevolution),

  /// ProtestRiot.
  protestRiot(GoogleFonts.protestRiot),

  /// ProtestStrike.
  protestStrike(GoogleFonts.protestStrike),

  /// ProzaLibre.
  prozaLibre(GoogleFonts.prozaLibre),

  /// PublicSans.
  publicSans(GoogleFonts.publicSans),

  /// PuppiesPlay.
  puppiesPlay(GoogleFonts.puppiesPlay),

  /// Puritan.
  puritan(GoogleFonts.puritan),

  /// PurplePurse.
  purplePurse(GoogleFonts.purplePurse),

  /// Qahiri.
  qahiri(GoogleFonts.qahiri),

  /// Quando.
  quando(GoogleFonts.quando),

  /// Quantico.
  quantico(GoogleFonts.quantico),

  /// Quattrocento.
  quattrocento(GoogleFonts.quattrocento),

  /// QuattrocentoSans.
  quattrocentoSans(GoogleFonts.quattrocentoSans),

  /// Questrial.
  questrial(GoogleFonts.questrial),

  /// Quicksand.
  quicksand(GoogleFonts.quicksand),

  /// Quintessential.
  quintessential(GoogleFonts.quintessential),

  /// Qwigley.
  qwigley(GoogleFonts.qwigley),

  /// QwitcherGrypen.
  qwitcherGrypen(GoogleFonts.qwitcherGrypen),

  /// REM.
  rem(GoogleFonts.rem),

  /// RacingSansOne.
  racingSansOne(GoogleFonts.racingSansOne),

  /// RadioCanada.
  radioCanada(GoogleFonts.radioCanada),

  /// RadioCanadaBig.
  radioCanadaBig(GoogleFonts.radioCanadaBig),

  /// Radley.
  radley(GoogleFonts.radley),

  /// Rajdhani.
  rajdhani(GoogleFonts.rajdhani),

  /// Rakkas.
  rakkas(GoogleFonts.rakkas),

  /// Raleway.
  raleway(GoogleFonts.raleway),

  /// RalewayDots.
  ralewayDots(GoogleFonts.ralewayDots),

  /// Ramabhadra.
  ramabhadra(GoogleFonts.ramabhadra),

  /// Ramaraja.
  ramaraja(GoogleFonts.ramaraja),

  /// Rambla.
  rambla(GoogleFonts.rambla),

  /// RammettoOne.
  rammettoOne(GoogleFonts.rammettoOne),

  /// RampartOne.
  rampartOne(GoogleFonts.rampartOne),

  /// Ranchers.
  ranchers(GoogleFonts.ranchers),

  /// Rancho.
  rancho(GoogleFonts.rancho),

  /// Ranga.
  ranga(GoogleFonts.ranga),

  /// Rasa.
  rasa(GoogleFonts.rasa),

  /// Rationale.
  rationale(GoogleFonts.rationale),

  /// RaviPrakash.
  raviPrakash(GoogleFonts.raviPrakash),

  /// ReadexPro.
  readexPro(GoogleFonts.readexPro),

  /// Recursive.
  recursive(GoogleFonts.recursive),

  /// RedHatDisplay.
  redHatDisplay(GoogleFonts.redHatDisplay),

  /// RedHatMono.
  redHatMono(GoogleFonts.redHatMono),

  /// RedHatText.
  redHatText(GoogleFonts.redHatText),

  /// RedRose.
  redRose(GoogleFonts.redRose),

  /// Redacted.
  redacted(GoogleFonts.redacted),

  /// RedactedScript.
  redactedScript(GoogleFonts.redactedScript),

  /// RedditMono.
  redditMono(GoogleFonts.redditMono),

  /// RedditSans.
  redditSans(GoogleFonts.redditSans),

  /// RedditSansCondensed.
  redditSansCondensed(GoogleFonts.redditSansCondensed),

  /// Redressed.
  redressed(GoogleFonts.redressed),

  /// ReemKufi.
  reemKufi(GoogleFonts.reemKufi),

  /// ReemKufiFun.
  reemKufiFun(GoogleFonts.reemKufiFun),

  /// ReemKufiInk.
  reemKufiInk(GoogleFonts.reemKufiInk),

  /// ReenieBeanie.
  reenieBeanie(GoogleFonts.reenieBeanie),

  /// ReggaeOne.
  reggaeOne(GoogleFonts.reggaeOne),

  /// RethinkSans.
  rethinkSans(GoogleFonts.rethinkSans),

  /// Revalia.
  revalia(GoogleFonts.revalia),

  /// RhodiumLibre.
  rhodiumLibre(GoogleFonts.rhodiumLibre),

  /// Ribeye.
  ribeye(GoogleFonts.ribeye),

  /// RibeyeMarrow.
  ribeyeMarrow(GoogleFonts.ribeyeMarrow),

  /// Righteous.
  righteous(GoogleFonts.righteous),

  /// Risque.
  risque(GoogleFonts.risque),

  /// RoadRage.
  roadRage(GoogleFonts.roadRage),

  /// Roboto.
  roboto(GoogleFonts.roboto),

  /// RobotoFlex.
  robotoFlex(GoogleFonts.robotoFlex),

  /// RobotoMono.
  robotoMono(GoogleFonts.robotoMono),

  /// RobotoSerif.
  robotoSerif(GoogleFonts.robotoSerif),

  /// RobotoSlab.
  robotoSlab(GoogleFonts.robotoSlab),

  /// Rochester.
  rochester(GoogleFonts.rochester),

  /// Rock3D.
  rock3d(GoogleFonts.rock3d),

  /// RockSalt.
  rockSalt(GoogleFonts.rockSalt),

  /// RocknRollOne.
  rocknRollOne(GoogleFonts.rocknRollOne),

  /// Rokkitt.
  rokkitt(GoogleFonts.rokkitt),

  /// Romanesco.
  romanesco(GoogleFonts.romanesco),

  /// RopaSans.
  ropaSans(GoogleFonts.ropaSans),

  /// Rosario.
  rosario(GoogleFonts.rosario),

  /// Rosarivo.
  rosarivo(GoogleFonts.rosarivo),

  /// RougeScript.
  rougeScript(GoogleFonts.rougeScript),

  /// Rowdies.
  rowdies(GoogleFonts.rowdies),

  /// RozhaOne.
  rozhaOne(GoogleFonts.rozhaOne),

  /// Rubik.
  rubik(GoogleFonts.rubik),

  /// Rubik80sFade.
  rubik80sFade(GoogleFonts.rubik80sFade),

  /// RubikBeastly.
  rubikBeastly(GoogleFonts.rubikBeastly),

  /// RubikBrokenFax.
  rubikBrokenFax(GoogleFonts.rubikBrokenFax),

  /// RubikBubbles.
  rubikBubbles(GoogleFonts.rubikBubbles),

  /// RubikBurned.
  rubikBurned(GoogleFonts.rubikBurned),

  /// RubikDirt.
  rubikDirt(GoogleFonts.rubikDirt),

  /// RubikDistressed.
  rubikDistressed(GoogleFonts.rubikDistressed),

  /// RubikDoodleShadow.
  rubikDoodleShadow(GoogleFonts.rubikDoodleShadow),

  /// RubikDoodleTriangles.
  rubikDoodleTriangles(GoogleFonts.rubikDoodleTriangles),

  /// RubikGemstones.
  rubikGemstones(GoogleFonts.rubikGemstones),

  /// RubikGlitch.
  rubikGlitch(GoogleFonts.rubikGlitch),

  /// RubikGlitchPop.
  rubikGlitchPop(GoogleFonts.rubikGlitchPop),

  /// RubikIso.
  rubikIso(GoogleFonts.rubikIso),

  /// RubikLines.
  rubikLines(GoogleFonts.rubikLines),

  /// RubikMaps.
  rubikMaps(GoogleFonts.rubikMaps),

  /// RubikMarkerHatch.
  rubikMarkerHatch(GoogleFonts.rubikMarkerHatch),

  /// RubikMaze.
  rubikMaze(GoogleFonts.rubikMaze),

  /// RubikMicrobe.
  rubikMicrobe(GoogleFonts.rubikMicrobe),

  /// RubikMonoOne.
  rubikMonoOne(GoogleFonts.rubikMonoOne),

  /// RubikMoonrocks.
  rubikMoonrocks(GoogleFonts.rubikMoonrocks),

  /// RubikPixels.
  rubikPixels(GoogleFonts.rubikPixels),

  /// RubikPuddles.
  rubikPuddles(GoogleFonts.rubikPuddles),

  /// RubikScribble.
  rubikScribble(GoogleFonts.rubikScribble),

  /// RubikSprayPaint.
  rubikSprayPaint(GoogleFonts.rubikSprayPaint),

  /// RubikStorm.
  rubikStorm(GoogleFonts.rubikStorm),

  /// RubikVinyl.
  rubikVinyl(GoogleFonts.rubikVinyl),

  /// RubikWetPaint.
  rubikWetPaint(GoogleFonts.rubikWetPaint),

  /// Ruda.
  ruda(GoogleFonts.ruda),

  /// Rufina.
  rufina(GoogleFonts.rufina),

  /// RugeBoogie.
  rugeBoogie(GoogleFonts.rugeBoogie),

  /// Ruluko.
  ruluko(GoogleFonts.ruluko),

  /// RumRaisin.
  rumRaisin(GoogleFonts.rumRaisin),

  /// RuslanDisplay.
  ruslanDisplay(GoogleFonts.ruslanDisplay),

  /// RussoOne.
  russoOne(GoogleFonts.russoOne),

  /// Ruthie.
  ruthie(GoogleFonts.ruthie),

  /// Ruwudu.
  ruwudu(GoogleFonts.ruwudu),

  /// Rye.
  rye(GoogleFonts.rye),

  /// STIXTwoText.
  stixTwoText(GoogleFonts.stixTwoText),

  /// Sacramento.
  sacramento(GoogleFonts.sacramento),

  /// Sahitya.
  sahitya(GoogleFonts.sahitya),

  /// Sail.
  sail(GoogleFonts.sail),

  /// Saira.
  saira(GoogleFonts.saira),

  /// Salsa.
  salsa(GoogleFonts.salsa),

  /// Sanchez.
  sanchez(GoogleFonts.sanchez),

  /// Sancreek.
  sancreek(GoogleFonts.sancreek),

  /// Sansita.
  sansita(GoogleFonts.sansita),

  /// SansitaSwashed.
  sansitaSwashed(GoogleFonts.sansitaSwashed),

  /// Sarabun.
  sarabun(GoogleFonts.sarabun),

  /// Sarala.
  sarala(GoogleFonts.sarala),

  /// Sarina.
  sarina(GoogleFonts.sarina),

  /// Sarpanch.
  sarpanch(GoogleFonts.sarpanch),

  /// SassyFrass.
  sassyFrass(GoogleFonts.sassyFrass),

  /// Satisfy.
  satisfy(GoogleFonts.satisfy),

  /// SawarabiGothic.
  sawarabiGothic(GoogleFonts.sawarabiGothic),

  /// SawarabiMincho.
  sawarabiMincho(GoogleFonts.sawarabiMincho),

  /// Scada.
  scada(GoogleFonts.scada),

  /// ScheherazadeNew.
  scheherazadeNew(GoogleFonts.scheherazadeNew),

  /// SchibstedGrotesk.
  schibstedGrotesk(GoogleFonts.schibstedGrotesk),

  /// Schoolbell.
  schoolbell(GoogleFonts.schoolbell),

  /// ScopeOne.
  scopeOne(GoogleFonts.scopeOne),

  /// SeaweedScript.
  seaweedScript(GoogleFonts.seaweedScript),

  /// SecularOne.
  secularOne(GoogleFonts.secularOne),

  /// Sedan.
  sedan(GoogleFonts.sedan),

  /// SedanSC.
  sedanSc(GoogleFonts.sedanSc),

  /// SedgwickAve.
  sedgwickAve(GoogleFonts.sedgwickAve),

  /// SedgwickAveDisplay.
  sedgwickAveDisplay(GoogleFonts.sedgwickAveDisplay),

  /// Sen.
  sen(GoogleFonts.sen),

  /// SendFlowers.
  sendFlowers(GoogleFonts.sendFlowers),

  /// Sevillana.
  sevillana(GoogleFonts.sevillana),

  /// SeymourOne.
  seymourOne(GoogleFonts.seymourOne),

  /// ShadowsIntoLight.
  shadowsIntoLight(GoogleFonts.shadowsIntoLight),

  /// ShadowsIntoLightTwo.
  shadowsIntoLightTwo(GoogleFonts.shadowsIntoLightTwo),

  /// Shalimar.
  shalimar(GoogleFonts.shalimar),

  /// ShantellSans.
  shantellSans(GoogleFonts.shantellSans),

  /// Shanti.
  shanti(GoogleFonts.shanti),

  /// Share.
  share(GoogleFonts.share),

  /// ShareTech.
  shareTech(GoogleFonts.shareTech),

  /// ShareTechMono.
  shareTechMono(GoogleFonts.shareTechMono),

  /// ShipporiAntique.
  shipporiAntique(GoogleFonts.shipporiAntique),

  /// ShipporiAntiqueB1.
  shipporiAntiqueB1(GoogleFonts.shipporiAntiqueB1),

  /// ShipporiMincho.
  shipporiMincho(GoogleFonts.shipporiMincho),

  /// ShipporiMinchoB1.
  shipporiMinchoB1(GoogleFonts.shipporiMinchoB1),

  /// Shizuru.
  shizuru(GoogleFonts.shizuru),

  /// Shojumaru.
  shojumaru(GoogleFonts.shojumaru),

  /// ShortStack.
  shortStack(GoogleFonts.shortStack),

  /// Shrikhand.
  shrikhand(GoogleFonts.shrikhand),

  /// Siemreap.
  siemreap(GoogleFonts.siemreap),

  /// Sigmar.
  sigmar(GoogleFonts.sigmar),

  /// SigmarOne.
  sigmarOne(GoogleFonts.sigmarOne),

  /// Signika.
  signika(GoogleFonts.signika),

  /// SignikaNegative.
  signikaNegative(GoogleFonts.signikaNegative),

  /// Silkscreen.
  silkscreen(GoogleFonts.silkscreen),

  /// Simonetta.
  simonetta(GoogleFonts.simonetta),

  /// SingleDay.
  singleDay(GoogleFonts.singleDay),

  /// Sintony.
  sintony(GoogleFonts.sintony),

  /// SirinStencil.
  sirinStencil(GoogleFonts.sirinStencil),

  /// SixCaps.
  sixCaps(GoogleFonts.sixCaps),

  /// Sixtyfour.
  sixtyfour(GoogleFonts.sixtyfour),

  /// Skranji.
  skranji(GoogleFonts.skranji),

  /// Slabo13px.
  slabo13px(GoogleFonts.slabo13px),

  /// Slabo27px.
  slabo27px(GoogleFonts.slabo27px),

  /// Slackey.
  slackey(GoogleFonts.slackey),

  /// SlacksideOne.
  slacksideOne(GoogleFonts.slacksideOne),

  /// Smokum.
  smokum(GoogleFonts.smokum),

  /// Smooch.
  smooch(GoogleFonts.smooch),

  /// SmoochSans.
  smoochSans(GoogleFonts.smoochSans),

  /// Smythe.
  smythe(GoogleFonts.smythe),

  /// Sniglet.
  sniglet(GoogleFonts.sniglet),

  /// Snippet.
  snippet(GoogleFonts.snippet),

  /// SnowburstOne.
  snowburstOne(GoogleFonts.snowburstOne),

  /// SofadiOne.
  sofadiOne(GoogleFonts.sofadiOne),

  /// Sofia.
  sofia(GoogleFonts.sofia),

  /// SofiaSans.
  sofiaSans(GoogleFonts.sofiaSans),

  /// SofiaSansCondensed.
  sofiaSansCondensed(GoogleFonts.sofiaSansCondensed),

  /// SofiaSansExtraCondensed.
  sofiaSansExtraCondensed(GoogleFonts.sofiaSansExtraCondensed),

  /// SofiaSansSemiCondensed.
  sofiaSansSemiCondensed(GoogleFonts.sofiaSansSemiCondensed),

  /// Solitreo.
  solitreo(GoogleFonts.solitreo),

  /// Solway.
  solway(GoogleFonts.solway),

  /// SometypeMono.
  sometypeMono(GoogleFonts.sometypeMono),

  /// SongMyung.
  songMyung(GoogleFonts.songMyung),

  /// Sono.
  sono(GoogleFonts.sono),

  /// SonsieOne.
  sonsieOne(GoogleFonts.sonsieOne),

  /// Sora.
  sora(GoogleFonts.sora),

  /// SortsMillGoudy.
  sortsMillGoudy(GoogleFonts.sortsMillGoudy),

  /// SourceCodePro.
  sourceCodePro(GoogleFonts.sourceCodePro),

  /// SourceSans3.
  sourceSans3(GoogleFonts.sourceSans3),

  /// SourceSerif4.
  sourceSerif4(GoogleFonts.sourceSerif4),

  /// SpaceGrotesk.
  spaceGrotesk(GoogleFonts.spaceGrotesk),

  /// SpaceMono.
  spaceMono(GoogleFonts.spaceMono),

  /// SpecialElite.
  specialElite(GoogleFonts.specialElite),

  /// Spectral.
  spectral(GoogleFonts.spectral),

  /// SpectralSC.
  spectralSc(GoogleFonts.spectralSc),

  /// SpicyRice.
  spicyRice(GoogleFonts.spicyRice),

  /// Spinnaker.
  spinnaker(GoogleFonts.spinnaker),

  /// Spirax.
  spirax(GoogleFonts.spirax),

  /// Splash.
  splash(GoogleFonts.splash),

  /// SplineSans.
  splineSans(GoogleFonts.splineSans),

  /// SplineSansMono.
  splineSansMono(GoogleFonts.splineSansMono),

  /// SquadaOne.
  squadaOne(GoogleFonts.squadaOne),

  /// SquarePeg.
  squarePeg(GoogleFonts.squarePeg),

  /// SreeKrushnadevaraya.
  sreeKrushnadevaraya(GoogleFonts.sreeKrushnadevaraya),

  /// Sriracha.
  sriracha(GoogleFonts.sriracha),

  /// Srisakdi.
  srisakdi(GoogleFonts.srisakdi),

  /// Staatliches.
  staatliches(GoogleFonts.staatliches),

  /// Stalemate.
  stalemate(GoogleFonts.stalemate),

  /// StalinistOne.
  stalinistOne(GoogleFonts.stalinistOne),

  /// StardosStencil.
  stardosStencil(GoogleFonts.stardosStencil),

  /// Stick.
  stick(GoogleFonts.stick),

  /// StickNoBills.
  stickNoBills(GoogleFonts.stickNoBills),

  /// StintUltraCondensed.
  stintUltraCondensed(GoogleFonts.stintUltraCondensed),

  /// StintUltraExpanded.
  stintUltraExpanded(GoogleFonts.stintUltraExpanded),

  /// Stoke.
  stoke(GoogleFonts.stoke),

  /// Strait.
  strait(GoogleFonts.strait),

  /// StyleScript.
  styleScript(GoogleFonts.styleScript),

  /// Stylish.
  stylish(GoogleFonts.stylish),

  /// SueEllenFrancisco.
  sueEllenFrancisco(GoogleFonts.sueEllenFrancisco),

  /// SuezOne.
  suezOne(GoogleFonts.suezOne),

  /// SulphurPoint.
  sulphurPoint(GoogleFonts.sulphurPoint),

  /// Sumana.
  sumana(GoogleFonts.sumana),

  /// Sunflower.
  sunflower(GoogleFonts.sunflower),

  /// Sunshiney.
  sunshiney(GoogleFonts.sunshiney),

  /// SupermercadoOne.
  supermercadoOne(GoogleFonts.supermercadoOne),

  /// Sura.
  sura(GoogleFonts.sura),

  /// Suranna.
  suranna(GoogleFonts.suranna),

  /// Suravaram.
  suravaram(GoogleFonts.suravaram),

  /// Suwannaphum.
  suwannaphum(GoogleFonts.suwannaphum),

  /// SwankyandMooMoo.
  swankyAndMooMoo(GoogleFonts.swankyAndMooMoo),

  /// Syncopate.
  syncopate(GoogleFonts.syncopate),

  /// Syne.
  syne(GoogleFonts.syne),

  /// SyneMono.
  syneMono(GoogleFonts.syneMono),

  /// SyneTactile.
  syneTactile(GoogleFonts.syneTactile),

  /// TacOne.
  tacOne(GoogleFonts.tacOne),

  /// TaiHeritagePro.
  taiHeritagePro(GoogleFonts.taiHeritagePro),

  /// Tajawal.
  tajawal(GoogleFonts.tajawal),

  /// Tangerine.
  tangerine(GoogleFonts.tangerine),

  /// Tapestry.
  tapestry(GoogleFonts.tapestry),

  /// Taprom.
  taprom(GoogleFonts.taprom),

  /// Tauri.
  tauri(GoogleFonts.tauri),

  /// Taviraj.
  taviraj(GoogleFonts.taviraj),

  /// Teachers.
  teachers(GoogleFonts.teachers),

  /// Teko.
  teko(GoogleFonts.teko),

  /// Tektur.
  tektur(GoogleFonts.tektur),

  /// Telex.
  telex(GoogleFonts.telex),

  /// TenaliRamakrishna.
  tenaliRamakrishna(GoogleFonts.tenaliRamakrishna),

  /// TenorSans.
  tenorSans(GoogleFonts.tenorSans),

  /// TextMeOne.
  textMeOne(GoogleFonts.textMeOne),

  /// Texturina.
  texturina(GoogleFonts.texturina),

  /// Thasadith.
  thasadith(GoogleFonts.thasadith),

  /// TheGirlNextDoor.
  theGirlNextDoor(GoogleFonts.theGirlNextDoor),

  /// TheNautigal.
  theNautigal(GoogleFonts.theNautigal),

  /// Tienne.
  tienne(GoogleFonts.tienne),

  /// Tillana.
  tillana(GoogleFonts.tillana),

  /// TiltNeon.
  tiltNeon(GoogleFonts.tiltNeon),

  /// TiltPrism.
  tiltPrism(GoogleFonts.tiltPrism),

  /// TiltWarp.
  tiltWarp(GoogleFonts.tiltWarp),

  /// Timmana.
  timmana(GoogleFonts.timmana),

  /// Tinos.
  tinos(GoogleFonts.tinos),

  /// Tiny5.
  tiny5(GoogleFonts.tiny5),

  /// TiroBangla.
  tiroBangla(GoogleFonts.tiroBangla),

  /// TiroDevanagariHindi.
  tiroDevanagariHindi(GoogleFonts.tiroDevanagariHindi),

  /// TiroDevanagariMarathi.
  tiroDevanagariMarathi(GoogleFonts.tiroDevanagariMarathi),

  /// TiroDevanagariSanskrit.
  tiroDevanagariSanskrit(GoogleFonts.tiroDevanagariSanskrit),

  /// TiroGurmukhi.
  tiroGurmukhi(GoogleFonts.tiroGurmukhi),

  /// TiroKannada.
  tiroKannada(GoogleFonts.tiroKannada),

  /// TiroTamil.
  tiroTamil(GoogleFonts.tiroTamil),

  /// TiroTelugu.
  tiroTelugu(GoogleFonts.tiroTelugu),

  /// TitanOne.
  titanOne(GoogleFonts.titanOne),

  /// TitilliumWeb.
  titilliumWeb(GoogleFonts.titilliumWeb),

  /// Tomorrow.
  tomorrow(GoogleFonts.tomorrow),

  /// Tourney.
  tourney(GoogleFonts.tourney),

  /// TradeWinds.
  tradeWinds(GoogleFonts.tradeWinds),

  /// TrainOne.
  trainOne(GoogleFonts.trainOne),

  /// Trirong.
  trirong(GoogleFonts.trirong),

  /// Trispace.
  trispace(GoogleFonts.trispace),

  /// Trocchi.
  trocchi(GoogleFonts.trocchi),

  /// Trochut.
  trochut(GoogleFonts.trochut),

  /// Truculenta.
  truculenta(GoogleFonts.truculenta),

  /// Trykker.
  trykker(GoogleFonts.trykker),

  /// TsukimiRounded.
  tsukimiRounded(GoogleFonts.tsukimiRounded),

  /// TulpenOne.
  tulpenOne(GoogleFonts.tulpenOne),

  /// TurretRoad.
  turretRoad(GoogleFonts.turretRoad),

  /// TwinkleStar.
  twinkleStar(GoogleFonts.twinkleStar),

  /// Ubuntu.
  ubuntu(GoogleFonts.ubuntu),

  /// UbuntuCondensed.
  ubuntuCondensed(GoogleFonts.ubuntuCondensed),

  /// UbuntuMono.
  ubuntuMono(GoogleFonts.ubuntuMono),

  /// UbuntuSans.
  ubuntuSans(GoogleFonts.ubuntuSans),

  /// UbuntuSansMono.
  ubuntuSansMono(GoogleFonts.ubuntuSansMono),

  /// Uchen.
  uchen(GoogleFonts.uchen),

  /// Ultra.
  ultra(GoogleFonts.ultra),

  /// Unbounded.
  unbounded(GoogleFonts.unbounded),

  /// UncialAntiqua.
  uncialAntiqua(GoogleFonts.uncialAntiqua),

  /// Underdog.
  underdog(GoogleFonts.underdog),

  /// UnicaOne.
  unicaOne(GoogleFonts.unicaOne),

  /// UnifrakturCook.
  unifrakturCook(GoogleFonts.unifrakturCook),

  /// UnifrakturMaguntia.
  unifrakturMaguntia(GoogleFonts.unifrakturMaguntia),

  /// Unkempt.
  unkempt(GoogleFonts.unkempt),

  /// Unlock.
  unlock(GoogleFonts.unlock),

  /// Unna.
  unna(GoogleFonts.unna),

  /// Updock.
  updock(GoogleFonts.updock),

  /// Urbanist.
  urbanist(GoogleFonts.urbanist),

  /// VT323.
  vt323(GoogleFonts.vt323),

  /// VampiroOne.
  vampiroOne(GoogleFonts.vampiroOne),

  /// Varela.
  varela(GoogleFonts.varela),

  /// VarelaRound.
  varelaRound(GoogleFonts.varelaRound),

  /// Varta.
  varta(GoogleFonts.varta),

  /// VastShadow.
  vastShadow(GoogleFonts.vastShadow),

  /// Vazirmatn.
  vazirmatn(GoogleFonts.vazirmatn),

  /// VesperLibre.
  vesperLibre(GoogleFonts.vesperLibre),

  /// ViaodaLibre.
  viaodaLibre(GoogleFonts.viaodaLibre),

  /// Vibes.
  vibes(GoogleFonts.vibes),

  /// Vibur.
  vibur(GoogleFonts.vibur),

  /// VictorMono.
  victorMono(GoogleFonts.victorMono),

  /// Vidaloka.
  vidaloka(GoogleFonts.vidaloka),

  /// Viga.
  viga(GoogleFonts.viga),

  /// VinaSans.
  vinaSans(GoogleFonts.vinaSans),

  /// Voces.
  voces(GoogleFonts.voces),

  /// Volkhov.
  volkhov(GoogleFonts.volkhov),

  /// Vollkorn.
  vollkorn(GoogleFonts.vollkorn),

  /// VollkornSC.
  vollkornSc(GoogleFonts.vollkornSc),

  /// Voltaire.
  voltaire(GoogleFonts.voltaire),

  /// VujahdayScript.
  vujahdayScript(GoogleFonts.vujahdayScript),

  /// WaitingfortheSunrise.
  waitingForTheSunrise(GoogleFonts.waitingForTheSunrise),

  /// Wallpoet.
  wallpoet(GoogleFonts.wallpoet),

  /// WalterTurncoat.
  walterTurncoat(GoogleFonts.walterTurncoat),

  /// Warnes.
  warnes(GoogleFonts.warnes),

  /// WaterBrush.
  waterBrush(GoogleFonts.waterBrush),

  /// Waterfall.
  waterfall(GoogleFonts.waterfall),

  /// Wavefont.
  wavefont(GoogleFonts.wavefont),

  /// Wellfleet.
  wellfleet(GoogleFonts.wellfleet),

  /// WendyOne.
  wendyOne(GoogleFonts.wendyOne),

  /// Whisper.
  whisper(GoogleFonts.whisper),

  /// WindSong.
  windSong(GoogleFonts.windSong),

  /// WireOne.
  wireOne(GoogleFonts.wireOne),

  /// Wittgenstein.
  wittgenstein(GoogleFonts.wittgenstein),

  /// WixMadeforDisplay.
  wixMadeforDisplay(GoogleFonts.wixMadeforDisplay),

  /// WixMadeforText.
  wixMadeforText(GoogleFonts.wixMadeforText),

  /// WorkSans.
  workSans(GoogleFonts.workSans),

  /// Workbench.
  workbench(GoogleFonts.workbench),

  /// XanhMono.
  xanhMono(GoogleFonts.xanhMono),

  /// Yaldevi.
  yaldevi(GoogleFonts.yaldevi),

  /// YanoneKaffeesatz.
  yanoneKaffeesatz(GoogleFonts.yanoneKaffeesatz),

  /// Yantramanav.
  yantramanav(GoogleFonts.yantramanav),

  /// Yarndings12.
  yarndings12(GoogleFonts.yarndings12),

  /// Yarndings12Charted.
  yarndings12Charted(GoogleFonts.yarndings12Charted),

  /// Yarndings20.
  yarndings20(GoogleFonts.yarndings20),

  /// Yarndings20Charted.
  yarndings20Charted(GoogleFonts.yarndings20Charted),

  /// YatraOne.
  yatraOne(GoogleFonts.yatraOne),

  /// Yellowtail.
  yellowtail(GoogleFonts.yellowtail),

  /// YeonSung.
  yeonSung(GoogleFonts.yeonSung),

  /// YesevaOne.
  yesevaOne(GoogleFonts.yesevaOne),

  /// Yesteryear.
  yesteryear(GoogleFonts.yesteryear),

  /// Yomogi.
  yomogi(GoogleFonts.yomogi),

  /// YoungSerif.
  youngSerif(GoogleFonts.youngSerif),

  /// Yrsa.
  yrsa(GoogleFonts.yrsa),

  /// Ysabeau.
  ysabeau(GoogleFonts.ysabeau),

  /// YsabeauInfant.
  ysabeauInfant(GoogleFonts.ysabeauInfant),

  /// YsabeauOffice.
  ysabeauOffice(GoogleFonts.ysabeauOffice),

  /// YsabeauSC.
  ysabeauSc(GoogleFonts.ysabeauSc),

  /// YujiBoku.
  yujiBoku(GoogleFonts.yujiBoku),

  /// YujiHentaiganaAkari.
  yujiHentaiganaAkari(GoogleFonts.yujiHentaiganaAkari),

  /// YujiHentaiganaAkebono.
  yujiHentaiganaAkebono(GoogleFonts.yujiHentaiganaAkebono),

  /// YujiMai.
  yujiMai(GoogleFonts.yujiMai),

  /// YujiSyuku.
  yujiSyuku(GoogleFonts.yujiSyuku),

  /// YuseiMagic.
  yuseiMagic(GoogleFonts.yuseiMagic),

  /// ZCOOLKuaiLe.
  zcoolKuaiLe(GoogleFonts.zcoolKuaiLe),

  /// ZCOOLQingKeHuangYou.
  zcoolQingKeHuangYou(GoogleFonts.zcoolQingKeHuangYou),

  /// ZCOOLXiaoWei.
  zcoolXiaoWei(GoogleFonts.zcoolXiaoWei),

  /// Zain.
  zain(GoogleFonts.zain),

  /// ZenAntique.
  zenAntique(GoogleFonts.zenAntique),

  /// ZenAntiqueSoft.
  zenAntiqueSoft(GoogleFonts.zenAntiqueSoft),

  /// ZenDots.
  zenDots(GoogleFonts.zenDots),

  /// ZenKakuGothicAntique.
  zenKakuGothicAntique(GoogleFonts.zenKakuGothicAntique),

  /// ZenKakuGothicNew.
  zenKakuGothicNew(GoogleFonts.zenKakuGothicNew),

  /// ZenKurenaido.
  zenKurenaido(GoogleFonts.zenKurenaido),

  /// ZenLoop.
  zenLoop(GoogleFonts.zenLoop),

  /// ZenMaruGothic.
  zenMaruGothic(GoogleFonts.zenMaruGothic),

  /// ZenOldMincho.
  zenOldMincho(GoogleFonts.zenOldMincho),

  /// ZenTokyoZoo.
  zenTokyoZoo(GoogleFonts.zenTokyoZoo),

  /// Zeyada.
  zeyada(GoogleFonts.zeyada),

  /// ZhiMangXing.
  zhiMangXing(GoogleFonts.zhiMangXing),

  /// ZillaSlab.
  zillaSlab(GoogleFonts.zillaSlab),

  /// ZillaSlabHighlight.
  zillaSlabHighlight(GoogleFonts.zillaSlabHighlight);

  const FontFamily(this._font);

  /// The method of Google Fonts that writes a style in this family, none
  /// for [FontFamily.system].
  ///
  /// Each family holds its own method, rather than one `switch` over them
  /// all, so that a release build keeps the fonts the app names and drops
  /// the others with their files' list.
  final TextStyle Function({TextStyle? textStyle})? _font;

  @internal
  @override
  TextStyle styled(TextStyle style) => _font?.call(textStyle: style) ?? style;
}
