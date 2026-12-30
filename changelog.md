# Ændringslog

## 1.47.3 - 30. december 2026

- Et brands navn på et fremmed topdomæne (fx `brobizz.fr`) med brandet som afsendernavn genkendes nu også uden ord om konto eller betaling. Gælder brands med `reject_on_spoof`.
- BroBizz: forfalskninger afvises nu direkte (`reject_on_spoof`), og `storebaelt.dk` er tilføjet som ægte domæne.

## 1.47.2 - 29. december 2026

- Lagerpladssvindel: den bløde udgave uden trusler ("Se lagerpladsmuligheder", "lagerforbrug", "fylde lageret", "nye uploads") genkendes.

## 1.47.1 - 28. december 2026

- Butikkers egne pakkebeskeder (fx Gucca.dk med DAO) rammes ikke længere, fordi de linker til deres profil på Facebook, Instagram, Trustpilot m.fl. i bunden. Viderestillinger som `l.facebook.com` tæller stadig som fremmede links.

## 1.47.0 - 28. december 2026

- Nyt brand `ONECOM`: falske hostingfakturaer i one.com's navn ("onedk.com", "Onekundeservice.com") afvises.
- Nyt symbol `ORG_PHISHING_HOSTING_SCAM`: betalingskrav for domæne eller hosting med mindst tre typiske vendinger og uden link til afsenderens eget domæne, uanset hvilket udbydernavn der bruges.
- Nye brands: Microsoft, Simply.com, DanDomain, Meta (Facebook og Instagram), Amazon, Norton, McAfee, Disney+ og HBO Max. De kræver snævre vendinger om konto eller betaling, så almindelig omtale (fx "Følg os på Facebook") ikke rammer.

## 1.46.0 - 26. december 2026

- Ny forfalskningsgrund `signature-spoof`: mailen er underskrevet af et brand ("Med venlig hilsen, Postnord"), men sendt fra et fremmed domæne og med link til et tredje. Afvises for alle brands. Svar, videresendte mails og mails med links til brandet selv er undtaget.

## 1.45.2 - 26. december 2026

- Lagerpladssvindel: varianter med "lagring i skyen" i stedet for "lagerplads" ("overskredet din lagringsplan", "brugt lagring", "0 bytes ledig", "data vil gå tabt" m.fl.) genkendes og afvises, når de sendes via Google autogen fra Gmail.

## 1.45.1 - 25. december 2026

- BAUHAUS: `bauhaus.se`, `bauhaus.no` og `bauhaus.info` er kendt som kædens egne domæner, så fælles nordiske kundemails ikke længere tæller som forfalskning.

## 1.45.0 - 20. december 2026

- Usynlige tegn (U+FEFF, U+200B, U+200D, U+2060, blødt bindestreg) fjernes før matching, så brandnavne med et usynligt tegn mellem hvert bogstav (fx PostNord-svindel) genkendes.
- Nyt symbol `ORG_PHISHING_INVISIBLE_TEXT`: tekst med usynlige tegn mellem bogstaverne. Sammen med et brandmatch afvises mailen (`invisible-text:<BRAND>`).
- Pakkesvindel: flere vendinger ("frigive forsendelsen", "tilhørende gebyrer", "returneres forsendelsen" m.fl.).
- Free hosting: Blogger-sider under landedomæner (fx `navn.blogspot.ro`).
- Forfalskning: et brand som mærke i starten af emnet (fx "[ Punktum dk A/S ] ...") fra en afsender uden for brandet tæller som forfalskning (`subject-tag-spoof`) og afvises for brands med `reject_on_spoof`.
- Free hosting: S3-kompatible buckets hos alle udbydere (fx `*.s3.ap-northeast-2.wasabisys.com`, `*.s3.eu-central-1.amazonaws.com`).
- Hastighed: emne og brødtekst renses (usynlige tegn, QP, sporingsparametre) og gøres til små bogstaver én gang pr. mail i stedet for én gang pr. vending. Store mails scannes omkring 10 gange hurtigere.
- Politiken: andre medier (Watch Medier, Berlingske, Børsen, DR, TV 2, Altinget, Zetland) må linke til avisens artikler, når afsenderen er godkendt.
- Ny indstilling `debug = true` i `org_phishing { }` (rspamd.conf.local): logger for hvert brand, hvis navn eller link findes i mailen, om brandnavn, kontekst og link blev fundet ("ORG_PHISHING debug: ...").

## 1.44.0 - 19. december 2026

- 3: "3.dk", "3 Danmark" og "Hi3G" genkendes som brandet, og mails med 3 som forfalsket afsendernavn (fx "3.dk Kundesupport") afvises.

## 1.43.0 - 15. december 2026

- Nets: falske advarsler om en "mistænkelig transaktion", der skal annulleres, fanges, og mails med Nets som forfalsket afsendernavn afvises. `nexigroup.com` (Nets' moderselskab) er godkendt afsender.
- Freemail: Zohos gratismail (`zohomail.com`, `zohomail.eu`, `zohomail.in`).
- Free hosting: viderestillinger via `google.com/share.google?q=...`.

## 1.42.0 - 11. december 2026

- Nyt brand POLITIKEN (JP/Politikens Hus: Politiken, Jyllands-Posten, Ekstra Bladet, Medielogin): falske "opdater dine oplysninger"-mails med avisen som afsendernavn afvises som forfalskning.
- Free hosting: DigitalOcean Spaces (`digitaloceanspaces.com`).

## 1.41.0 - 6. december 2026

- Punktum dk: generiske afsendernavne som "Domæneregistret" og "Domæneadministration" samt "domænegebyr" fanges og afvises som forfalskning.
- Lagerplads-svindel: flere danske vendinger ("lagerpladsen er fuld", "lagerplads er opbrugt", "ekstra lagerplads", "lagerpladsmuligheder").
- Forfalsket afsenderdomæne: mail fra et brands eget domæne (fx `mail@fedex.com`), der fejler domænets DMARC-politik (reject/quarantine), hvidlistes ikke længere og afvises som forfalskning (`sender-domain-forged`).

## 1.40.0 - 1. december 2026

- Misbrug af Jira-kundeinvitationer eller Google autogen fra Gmail afvises nu også uden kendt brand, når mailen lokker med betalings- eller kontooplysninger ("betalingsoplysninger", "bekræft din konto", "payment details" m.fl.) eller er lagerplads-/pakkesvindel. Fx "Politiken kundeservice" via politikenv938.atlassian.net.

## 1.39.1 - 27. november 2026

- `display-name-lookalike` ignorerer bøjninger, så fx "Service" ikke regnes som tastefejl af "services".
- Lagerplads-svindel på tysk ("Cloud-Speicher", "Speicherplatz ist vollständig belegt", "Speichergrenze") og engelsk Black Friday-variant ("cloud storage options", "explore storage plans") fanges nu af `ORG_PHISHING_CLOUDSERVICES` og `ORG_PHISHING_STORAGE_SCAM`.
- Sporingsparametre som `utm_source=chatgpt.com` tæller ikke længere som brandomtale, og OpenAI kræver nu målrettet kontekst også ved links til chatgpt.com (salgsmail fra Trustfeed fik fejlagtigt `ORG_PHISHING_OPENAI`).

## 1.39.0 - 20. november 2026

- Butikkers mails med transportør (fx Matas med Burd) undtages nu, selvom vedhæftede PDF'er indeholder links til andre domæner – links fra vedhæftede filer tæller ikke i transportør-undtagelsen.
- Ny forfalskningsgrund `display-name-lookalike`: et ord i visningsnavnet, der er én tastefejl fra brandnavnet (fx "Pumktum A/S"), regnes som forfalskning og afvises for brands med `reject_on_spoof`.
- `reject_on_spoof` på Telmore, Silvan og Digital Post. Digital Post har fået domænerne mit.dk, borger.dk, digst.dk og e-boks.dk/.com samt ekstra kontekst ("ny meddelelse", "digitale postkasse", "log ind", "mitid").
- `framer.app` og `share.google` tilføjet til gratis hosting/viderestilling.

## 1.38.3 - 17. november 2026

- `ORG_PHISHING_STORAGE_SCAM` kender også "lagerplads er næsten fuld", "brugt lagerplads", "gennemgå din lagerplads", "udvide lagerpladsen", "lageroversigt" og "modtage nye e-mails".

## 1.38.2 - 14. november 2026

- Klar til Rspamd 4.3: symbol-options sendes nu som separate værdier i stedet for én kommasepareret tekst, som Rspamd 4.3 ellers viser procent-kodet (`keywords%2Ccontext`). Flere brands i `ORG_PHISHING_REJECTED` adskilles med `+`. Virker fortsat på 4.2.

## 1.38.1 - 13. november 2026

- `ORG_PHISHING_STORAGE_SCAM` kender flere danske lagerplads-vendinger ("lagerplads brugt", "ingen ledig plads", "lagergrænse nået", "dit lager er dødt", "risiko for at blive slettet" m.fl.), så kortere HTML-only varianter også fanges.

## 1.38.0 - 11. november 2026

- Udvidet Punktum.dk med ekstra kontekst ("betalingspåmindelse", "betalingen", "betalingsstatus", "årlige gebyr", "domæneoplysninger" m.fl.), så blidere formulerede betalingspåmindelser også giver brandmatch.
- GLS afvises nu direkte ved forfalsket visningsnavn (`reject_on_spoof`), fx "GLS|Kundeservice" fra et fremmed domæne.
- `ORG_PHISHING_DELIVERY_SCAM` kender nu danske "betal og frigiv pakken"-vendinger ("frigiv din pakke", "afventer betaling", "betaling påkrævet", "kræver betaling", "importgebyr").

## 1.37.0 - 8. november 2026

- Tilføjet `ORG_PHISHING_DELIVERY_SCAM` (10.0) for generisk pakke-svindel uden navngiven transportør: mindst tre vendinger om mislykket levering fra en afsender, der ikke er en ægte transportør. Bandens visningsnavn "<Navn>Delivery" (JordanDelivery, SamuelDelivery) afviser.
- "Kun omtale"-undtagelsen gælder nu også mails helt uden links (fx privat korrespondance som "et tilbud fra Kvickly"), når der ikke er persona-vendinger eller forfalskning.

## 1.36.0 - 7. november 2026

- "Kun omtale"-undtagelsen gælder ikke for gratis mailadresser (fx Yahoo med DMARC `reject`).
- Tilføjet Trustpilot-detektering for spam om anmeldelsesmanipulation ("remove bad reviews", "permanent reviews") og phishing mod virksomhedsprofiler, med krav om målrettet kontekst og `reject_on_spoof`. Almindelige invitationer til at skrive en anmeldelse rammer ikke.
- Tilføjet `ORG_PHISHING_MESSENGER_LURE` (7.0) for kold mail fra freemail-afsendere til skjulte modtagere, hvor de eneste links går til WhatsApp, Telegram e.l. (fx falske Trustpilot-anmeldelser).

## 1.35.0 - 7. november 2026

- Betroede undtagelser (transportører, betroede afsendere m.fl.) accepterer nu også en gyldig DKIM-signatur fra afsenderens eget domæne, når domænet ikke har en DMARC-post (fx GLS' pakkeshop.dk med "PakkeShoppen hos Meny").

## 1.34.1 - 7. november 2026

- Udvidet Cloud Services og `ORG_PHISHING_STORAGE_SCAM` med "Dit lager er fyldt"-varianten ("maksimale kapacitet", "sikkerhedskopiering", "rydde op i dit lager").
- Rettet fejl i "kun omtale"-undtagelsen (`invalid value (userdata) ... for 'concat'`): tekstdelenes indhold er et `rspamd_text`-objekt og konverteres nu til streng. Fejlen gjorde, at brandsymbolerne ikke gav resultat.
- Den simulerede Rspamd i testene returnerer nu også et tekstobjekt fra `get_content()`, så denne type fejl fanges.

## 1.34.0 - 6. november 2026

- Tilføjet "kun omtale"-undtagelse: brandmatch ignoreres automatisk, når afsenderen består DMARC med `reject`/`quarantine` og kun nævner brandet uden links til det, forfalskning, persona-vendinger ("din …", "hilsen …", "… kundeservice", "© … ") eller tegn på misbrug. Generiske svindeltyper kan undtages med `no_mention_exemption`.
- Regressionstesten kører nu hver sag ekstra med streng DMARC.
- Tilføjet Computershare (generalforsamlinger med MitID-login) og danske nyhedsmedier (Watch Medier, Børsen, Berlingske, Jyllands-Posten, Politiken, DR) som betroede afsendere, så omtale af MitID, banker og selskaber ikke giver brandmatch.
- "login" alene tæller ikke længere som risikokontekst for transportører, så butikkers ordrebekræftelser med fx "Nemt og uden login" (MrPerfect.dk med GLS) ikke giver transportør-match.

## 1.33.0 - 6. november 2026

- Tilføjet `ORG_PHISHING_STORAGE_SCAM` (10.0) for lagerplads-svindel uden brand: mindst tre forskellige trusler om sletning fra en afsender, der ikke er en rigtig lagerudbyder (Google, Apple, Microsoft, Dropbox m.fl. med DMARC undtages).
- Udvidet Cloud Services med "Cloudplads", "Filer i skyen" og nye kontekstfraser; rigtige lagerudbydere er betroede afsendere for tekstomtale.
- Brandmatch fra kendte kaprede afsenderdomæner (`reviewmgr.com`) afvises nu for alle brands.
- Tilføjet `coopbank.dk` og `coopbankinvestering.dk` som legitime Coop-domæner, så nyhedsbreve fra Coop Bank ikke giver Coop-forfalskning.
- OpenAI kræver nu målrettet kontekst (fx ChatGPT Plus, mislykket betaling, kontosuspension), så nyhedsbreve, der blot nævner ChatGPT eller AI, ikke giver brandmatch.
- Tilføjet `ORG_PHISHING_HEADER_MISMATCH` (5.0) for spam, der genbruger Reply-To og List-Unsubscribe fra rigtige nyhedsbreve, så afsender, Reply-To og afmeldingsdomæne er tre uafhængige domæner, og ingen links går til nogen af dem.

## 1.32.0 - 2. november 2026

- Tilføjet `minvaccination.dk` som betroet afsender, så vaccinationspåmindelser, der henviser til e-Boks eller MitID, ikke giver brandmatch.
- Udvidet Punktum.dk med "Punktum dk" og ".dk-domæne" (også som `spoof_keywords`).
- `ORG_PHISHING_HACKED_SITE` genkender nu også phishingkits i tre tilfældige mapper på 7 tegn (fx `/public_html/ndysmgz/kiwxlym/pmdvkor`).
- Tilføjet `beacons.ai` og `linktr.ee` til listen over gratis hosting.

## 1.31.0 - 31. oktober 2026

- Tilføjet `ORG_PHISHING_QR_LURE` (6.0) for QR-phishing: mails, der beder om at scanne en kode, ikke har rigtige links og har bekræftelses-, leverings- eller betalingskontekst. Ægte transportører med DMARC undtages.
- Tilføjet kampagnefingeraftrykket `UPS_FOOTER_CLONE` for falske transportører, der kopierer UPS' footer ("the colour brown are trademarks").

## 1.30.0 - 31. oktober 2026

- Brandmatch sammen med `GOOGLE_AUTOGEN_FREEMAIL` afvises nu for alle brands, ligesom hackede websites og Jira-misbrug.
- Udvidet Cloud Services med "Cloudlager" og kontekst fra den variant ("dit cloudlager er fyldt op", "0 byte ledig" m.fl.).

## 1.29.0 - 30. oktober 2026

- Tilføjet kampagnefingeraftrykket `MISSED_DELIVERY_EN` for en generisk engelsk pakkesvindel uden navngivet transportør ("We missed you today … Our courier stopped by"). Ægte transportørers domæner er undtaget.
- Butikkers ordrebekræftelser, der nævner transportøren (fx Webapoteket med DAO og Vivara med PostNord), giver ikke længere transportør-match: "betaling"/"payment" alene tæller ikke som risikokontekst, og undtagelsen gælder også, når transportøren kun nævnes uden link.
- TRYG kræver nu forsikringskontekst, så "føler dig tryg" ikke giver et Tryg-match.

## 1.28.0 - 30. oktober 2026

- Tilføjet `ORG_PHISHING_LOOKALIKE_DOMAIN` (4.0) for afsenderdomæner, der indeholder et brands navn eller er ét bogstav fra det (fx `streamingpotify.dk`). Sammen med et brandmatch tæller det som forfalskning (`sender-domain-lookalike`) og afviser for brands med `reject_on_spoof`.
- Tilføjet `ORG_PHISHING_FREE_HOSTING` (5.0) for brandmatch med links til gratis hosting eller viderestilling (fx `storage.googleapis.com`, `systeme.io`, `google.com/goto`).

## 1.27.0 - 30. oktober 2026

- Tilføjet regressionstest i `tests/` (`lua tests/run.lua`), der kører modulet mod en simuleret Rspamd med sager for alle kendte kampagner og tidligere falske markeringer.

## 1.26.0 - 30. oktober 2026

- Slået `reject_on_spoof` til for e-Boks og MitID, så falske "E-Boks"-afsendere med MitID-lokkemidler afvises.
- Tilføjet kampagnefingeraftrykket `EBOKS_HOPVINNA` for den falske e-Boks/MitID Business-skabelon.

## 1.25.0 - 30. oktober 2026

- Tilføjet `ORG_PHISHING_JIRA_ABUSE` (6.0) for phishing sendt via Jira Service Managements kundeinvitationer fra gratis `*.atlassian.net`-sider. Sammen med et brandmatch afvises mailen for alle brands.
- Tilføjet Saphe-detektering (inkl. stavefejlen "Saphe Pemium") med `reject_on_spoof`.

## 1.24.0 - 28. oktober 2026

- Tilføjet `ORG_PHISHING_HACKED_SITE` (6.0) for mails sendt af scripts i typiske webshell-mapper på hackede websites (`X-Source-Dir` i `wp-includes`, `wp-content/uploads` m.fl.). Sammen med et brandmatch afvises mailen for alle brands.

## 1.23.0 - 25. oktober 2026

- Automatisk fuzzy-læring sker nu direkte via `fuzzy_check` i stedet for `metadata_exporter` (backend `pipe` findes ikke i Rspamd 4.2). Slås til med `org_phishing { auto_fuzzy_flag = 6; }` i `rspamd.conf.local`. `examples/metadata_exporter.conf` er erstattet af `examples/rspamd.conf.local`.

## 1.22.0 - 25. oktober 2026

- Tilføjet markøren `ORG_PHISHING_REJECTED`, når modulet selv afviser en mail, samt eksempelkonfiguration i `examples/` til automatisk fuzzy-læring via `metadata_exporter` under et separat fuzzy-flag (`LOCAL_FUZZY_ORG`).

## 1.21.0 - 25. oktober 2026

- Tilføjet `GOOGLE_AUTOGEN_FREEMAIL` (6.0) for mails med Googles `autogen-java`-Message-ID fra freemail-afsendere med links uden for Google.
- Udvidet Cloud Services med "Cloud®"/"Cloud-abonnement" og kontekst fra betalingsvarianten, og tilføjet kampagnefingeraftrykket `CLOUD_REG_DK`.

## 1.20.0 - 24. oktober 2026

- Tilføjet `ORG_PHISHING_HOMOGLYPH` (6.0), der rammer visningsnavne, emner og ord skrevet med forvekslelige tegn (fx "ᏢɑуΡɑI" og "Кοnto"), også når intet brand nævnes i teksten.
- Tilføjet kampagnefingeraftrykket `VERIFICER_KONTO_HOMOGLYPH` for den spansk-hostede kampagne med "Verificer Кοnto"-knappen (Klarna, PayPal m.fl.).

## 1.19.0 - 24. oktober 2026

- Kampagnefingeraftryk kan nu matche på en header (`header = "Reply-To"`). Tilføjet fingeraftrykket `REPLYTO_SCOTTSDALE` for EasyPark-kampagnen med Reply-To til `scottsdalerheumatologycenter.com`, som afvises via `ORG_PHISHING_CAMPAIGN`.

## 1.18.0 - 24. oktober 2026

- Butikkers fakturaer, der nævner transportøren (fx JYSK med GLS), giver ikke længere transportør-match: "faktura" alene tæller ikke som risikokontekst, og links til samme domænenavn under et andet topdomæne (jysk.com/jysk.dk) accepteres.

## 1.17.0 - 22. oktober 2026

- Udvidet Cloud Services-detektering med "100% fyldt op"-varianten af den danske lagerplads-kampagne og slået `reject_on_spoof` til (fx visningsnavnet "Cloud Storage Support" fra fremmede domæner).

## 1.16.0 - 21. oktober 2026

- Udvidet Cloud Services-detektering med "bevar dine filer"-varianten af den danske lagerplads-kampagne.
- Tilføjet kampagnefingeraftrykket `CLOUD_STORAGE_DK` ("Lagerplads i skyen" med felterne "Dine billeder", "Dine filer" og "Dine e-mails"), som afvises via `ORG_PHISHING_CAMPAIGN`.
- Visningsnavne genkendes nu også, når brandnavnet er skrevet sammen med skilletegn eller ekstra tegn (fx "Butik-Harald-Nyborgdk"). Gælder nøgleord på mindst 7 tegn.
- Slået `reject_on_spoof` til for Harald Nyborg.

## 1.15.0 - 20. oktober 2026

- Tilføjet forfalskningsgrunden `display-name-homoglyph`: visningsnavne med forvekslelige tegn (fx "𝖪ɑr𝗇ɑ") udløser `ORG_PHISHING_SPOOF`, og sammen med et brandmatch afvises mailen for alle brands.
- Tilføjet Magasin-detektering for spørgeskema-kampagner med gaveincitament (fx "gratis parfume"), med krav om målrettet kontekst.

## 1.14.0 - 20. oktober 2026

- Tilføjet Hetzner-detektering for betalingsphishing, inkl. stavevarianten "Hetznar" i visningsnavnet og `reject_on_spoof`.

## 1.13.0 - 20. oktober 2026

- Tilføjet `ORG_PHISHING_CAMPAIGN`, der genkender kendte kampagnefingeraftryk på tværs af brands og afviser mailen. Første fingeraftryk er Punktum dk A/S' ægte footer (CVR 24210375 og Ørestads Blvd. 108), som svindlere kopierer ind i både falske Punktum.dk- og Spotify-mails. Mails fra `punktum.dk` og `dk-hostmaster.dk` undtages.
- Tilføjet `dk-hostmaster.dk` som legitimt Punktum.dk-domæne.

## 1.12.0 - 19. oktober 2026

- Forbedret Cloud Services-detektering med danske kampagnefraser som "lagerplads i skyen", "din lagerplads er helt opbrugt" og "ingen ledig lagerplads".

## 1.11.0 - 19. oktober 2026

- Tilføjet `km.dk` som betroet afsender, så videresendte avisartikler, der nævner brands som Lidl i forbifarten, ikke giver brandmatch. Brand-links og afsenderforfalskning kontrolleres fortsat.

## 1.10.0 - 19. oktober 2026

- Butikkers DMARC-godkendte ordrebekræftelser, der nævner transportøren og linker til den (fx Matas med Burd), giver ikke længere transportør-match. Links til andre underdomæner af afsenderens domæne accepteres, og "konto" alene tæller ikke som risikokontekst for transportører.

## 1.9.0 - 18. oktober 2026

- Tilføjet `extra_context_keywords`, der supplerer den fælles mistænkelige kontekst for et brand i stedet for at erstatte den.
- Forbedret SKAT-detektering med skatteord som "skattekonto", "skatteopgørelse" og "årsopgørelse", tilføjet `sktst.dk` som legitimt domæne og slået `reject_on_spoof` til.

## 1.8.0 - 18. oktober 2026

- Slået `reject_on_spoof` til for Spotify, så betalingsphishing med visningsnavnet "Spotify" fra fremmede domæner afvises.
- `ORG_PHISHING_REJECT` afviser nu kun ved forfalsket visningsnavn eller Reply-To; `subject-spoof` giver fortsat kun score.

## 1.7.0 - 18. oktober 2026

- Tilføjet forfalskningsgrunden `subject-spoof`: et emne, der starter med brandnavnet (fx "EasyPark AB-Opdater dine betalingsoplysninger") fra et fremmed domæne, udløser nu `ORG_PHISHING_SPOOF`.
- Undtaget brandomtale i DMARC-godkendte meddelelser fra transportørernes egne domæner (PostNord, GLS, DAO m.fl.), så pakkeshops som "Pakkeshop Meny" ikke giver et Meny-match.
- Udvidet Punktum.dk-detektering med visningsnavne som ".dk Registreringsafdeling" og "Domæneafdelingen" samt kampagnens CVR-nummer i footeren.
- Apple kræver nu målrettet kontekst, før links til Apples domæner tæller, så App Store-links i fx Strava-mails ikke giver et Apple-match.
- Tilføjet `ORG_PHISHING_FREEMAIL` (5.0), der rammer brandmatch fra freemail-afsendere som gmail.com, når mailen linker til andre domæner end brandets egne.

## 1.6.0 - 16. oktober 2026

- Spotify og TV 2 Play kræver nu mistænkelig kontekst, før links til brandets eget domæne tæller, så artikler og nyhedsbreve med links til `open.spotify.com` og `tv2.dk` ikke markeres.
- Undtaget brandomtale i DMARC-godkendte meddelelser fra `e-boks.dk` for alle brands (fx "Du har fået ny post fra Andel Energi"). Brand-links og afsenderforfalskning kontrolleres fortsat.
- Rettet `ORG_PHISHING_SPOOF`, der gav 4-5 gange for høj score, fordi vægten 4.0 blev ganget med symbolets score. Vægten er nu 1.0.
- Tilføjet `reject_on_spoof`-flag og postfilteret `ORG_PHISHING_REJECT`, der afviser mails ved brandmatch kombineret med forfalskning. Aktiveret for Punktum.dk.
- Forbedret Punktum.dk-detektering: visningsnavne som "Domænefornyelse" udløser nu brandforfalskning, og Punktum dk's adresse (Ørestads Blvd. 108) i footeren tæller som brandmatch.
- Udvidet mistænkelig kontekst med konto-på-hold og betalingsverifikation for at fange flere abonnement- og betalingsphishing-varianter.
- Tilføjet JYSK-detektering for spørgeskema-kampagner med gaveincitament.
- Udvidet mistænkelig kontekst med YouSee-kampagnefraser som netværkssikkerhed, suspenderet trafik og aktivering af beskyttelse.
- Forbedret Cloud Services-detektering for kampagner om planlagt sletning og permanent datatab med opfordring til at forny lagringsplan.

## 1.5.0 - 12. oktober 2026

- Tilføjet Punktum.dk-detektering for phishingmails om domænefornyelse og hastebetaling.
- Tilføjet Telmore-detektering for phishing med abonnements- og betalingskontekst.
- Tilføjet Hiper-, Fastspeed- og Waoo-detektering med krav om mistænkelig kontekst.
- Forbedret Andel Energi-detektering med ekstra keyword- og spoof-varianter (`andel energi`, `andel-energi`) for bedre opdagelse af visningsnavn-forfalskning.

## 1.4.0 - 6. oktober 2026

- Forbedret detektion af Saxo-phishing på fransk ved at udvide den mistænkelige kontekst med fraser som kontobekræftelse og sikkerhedsopdatering.
- Udvidet Klarna-reglen til at genkende den blandede Unicode- og HTML-entitetstavning fra en phishing-mail om kontoverificering.
- Reduceret falske TV 2 Play- og Bilka-matches i DMARC-godkendte TV 2 Kosmopol-nyhedsbreve uden at ignorere brand-links eller afsenderforfalskning.
- Undtaget tekstomtale af Coop i DMARC-godkendte meddelelser fra `advisering.e-boks.dk` uden at ignorere Coop-links eller afsenderforfalskning.
- Begrænset Apple-match til målrettede konto- og sikkerhedsfraser for at undgå falske positiver fra almindelige produktomtaler.
- Begrænset Cloud Services-match til specifikke cloud-risikofraser og fjernet generiske Google-, Dropbox- og OneDrive-domæner fra branddefinitionen.
- Reduceret falske positive fra generiske brandnavne som Power, Nets, Steam, Booking.com, UPS og Bring med brand-specifikke kontekstkrav.

## 1.3.0 - 2. oktober 2026

- Undtaget tekstomtale af NyKredit i DMARC-godkendte e-Boks-meddelelser uden at ignorere NyKredit-links eller afsenderforfalskning.
- Tilføjet branddefinition for Interactive Brokers med match på konto- og skatteformularrelateret phishing.
- Undtaget sikre, DMARC-godkendte forsendelsesmeddelelser fra transportørbrands uden at kræve en butiksliste.
- Tilføjet branddefinitioner for Wolt, MENY, CBB, OiSTER, EWII og NRGi.
- Undtaget Apple-app-links i DMARC-godkendte PostNord-meddelelser fra `postnord.com` for at undgå falske positive.
- Undtaget tekstomtale af MitID i DMARC-godkendte YouSee-meddelelser uden at ignorere MitID-links eller afsenderforfalskning.

## 1.2.0 - 1. oktober 2026

- Forbedret MitID-match for efterligninger, der bruger stavemåden `MitlD` og beder modtageren om at logge på.
- Tilføjet branddefinition for BroBizz med match på betalings- og loginrelateret phishing.
- Tilføjet branddefinition for Burd med match på leveringsrelateret phishing.
- Tilladt DMARC-godkendte Burd-meddelelser at omtale leverandørbrands som Matas uden fejlagtigt brandmatch.
- Undtaget godkendte `digitalt.tv`-nyhedsbreve fra tekstmatch på streamingbrands som Viaplay.
- Forbedret genkendelse af `MitlD`, `Appie`, `TV 2` og `PayPal.dk`.
- Fjernet det brede keyword `three` fra Three-brandet for at reducere falske positive.
- Justeret Bring-scoren til 9.0.
- Begrænset `ORG_PHISHING_SPOOF` til ét resultat pr. meddelelse og krævet DMARC-godkendelse for brandafhængigheder.

## 1.1.0 - 22. september 2026

- Tilføjet branddefinitioner for Bauhaus, Silvan, STARK, XL-BYG, Bygma, Davidsen, Jem & Fix, Harald Nyborg, 10-4 og Johannes Fog.
- Forbedret håndtering af legitime kampagneafsendere, herunder `activehosted.com`.
- Opdateret afsenderkontrol til at bruge den viste MIME-afsender ved kontrol af brandforfalskning.
- Flyttet metadata-symboler til en separat Rspamd-gruppe, så deres score ikke påvirkes af brandgruppens maksimumsscore.
- Justeret Bring-scoren til 24.0.

## 1.0.0 - 21. september 2026

- Omlagt brandmatch, så der kræves brand-keywords sammen med mistænkelig kontekst eller en URL, der matcher brandet.
- Tilføjet en godkendt undtagelse for betroede afsendere ved tekstomtale af andre brands, mens URL- og forfalskningskontrol bevares.
- Fjernet det brede keyword `nemlig` for at undgå match på det almindelige danske ord.
- Tilføjet UTF-8-sikre ordgrænser for at reducere falske positive på korte keywords inde i andre ord.
- Erstattet separate hastelister pr. brand med fælles mønstre for betaling, konto, login, identitet, levering og abonnement.
- Tilføjet branddefinitioner for MitID, e-Boks, Digital Post, Danske Bank, Nordea, Nets, PayPal, Elgiganten, Skat, offentlige tjenester, teleselskaber, detailhandel og flere organisationer.
- Tilføjet en branddefinition for TV 2 Play.
- Tilføjet branddefinitioner for Jyske Bank, Sydbank, Lunar, Tryg, Topdanmark, Alm. Brand, DSB, Rejsekort, Matas, Netto, REMA 1000, OK og Clever.
- Opdateret README og eksempler på brandkonfiguration med den nye matchadfærd og de tilgængelige brands.
- Dokumenteret validering med `rspamadm configtest` efter ændringer.

## 0.1.0 - Første udgivelse

- Tilføjet modulær Rspamd-phishingdetektering i `org_phishing.lua`.
- Tilføjet separate branddefinitioner i `org_phishing_brands.lua`.
- Tilføjet kontrol af keywords, URL'er, hastighedsfraser og afsenderforfalskning.
- Registreret individuelle brandsymboler, `ORG_PHISHING_SPOOF` og det samlede symbol `ORG_PHISHING`.
- Tilføjet definitioner for YouSee, PostNord, Coop, Netflix, MobilePay, EasyPark, Klarna, DAO, GLS, DHL, FedEx, Saxo Bank, Andel Energi og Bring.
