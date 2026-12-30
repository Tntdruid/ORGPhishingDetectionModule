-- Snævre kontekstvendinger til brands, som mange ægte mails nævner i forbifarten
-- (fx "Følg os på Facebook"). De erstatter den brede fælles kontekst i modulet.
local account_context = {
  "adgangskode udløber", "adgangskoden udløber", "adgangskode er udløbet",
  "behold den samme adgangskode", "behold nuværende adgangskode", "konto er låst",
  "konto er blevet låst", "konto er spærret", "konto er blevet spærret", "konto er suspenderet",
  "konto er blevet suspenderet", "konto vil blive suspenderet", "konto vil blive deaktiveret",
  "konto vil blive lukket", "konto vil blive slettet", "konto bliver slettet", "bekræft din konto",
  "verificer din konto", "bekræft din identitet", "usædvanlig aktivitet", "usædvanligt login",
  "mistænkelig aktivitet", "password expires", "password will expire", "password has expired",
  "password is about to expire", "keep current password", "keep same password",
  "account has been suspended", "account will be suspended", "account has been locked",
  "account will be deactivated", "account will be disabled", "verify your account",
  "confirm your identity", "unusual activity", "unusual sign-in activity", "suspicious activity",
}
local payment_context = {
  "abonnement er udløbet", "abonnement udløber", "abonnementet er udløbet", "abonnementet udløber",
  "abonnement er blevet suspenderet", "abonnement er sat på pause", "abonnement er blevet fornyet",
  "abonnementet er blevet fornyet", "medlemskab udløber", "medlemskab er udløbet",
  "forny dit abonnement", "betaling mislykkedes", "betalingen mislykkedes", "betaling blev afvist",
  "betalingen blev afvist", "kunne ikke behandle din betaling", "problem med din betaling",
  "betalingen kunne ikke gennemføres", "opdater din betaling", "opdater din betalingsmetode",
  "opdater dine betalingsoplysninger", "opdatere dine betalingsoplysninger", "subscription has expired",
  "subscription will expire", "subscription expired", "subscription has been renewed", "auto-renewal",
  "payment failed", "payment was declined", "payment declined", "update your payment",
}
local hosting_context = {
  "domæne udløber", "domænet udløber", "domæne er udløbet", "domænet er udløbet",
  "fornyelse af dit domæne", "forny dit domæne", "ubetalt faktura", "manglende betaling",
  "gemte betalingsmetode", "betalingsfristen", "afbrydelse af dine tjenester", "blive suspenderet",
  "blive deaktiveret", "betalingen mislykkedes", "betalingen kunne ikke gennemføres",
  "opdater dine betalingsoplysninger", "opdater din betalingsmetode", "postkasse er fuld",
  "adgangskode udløber", "bekræft din konto",
}

-- Samler flere kontekstlister til én
local function join(...)
  local all = {}
  for _, list in ipairs({ ... }) do
    for _, phrase in ipairs(list) do
      all[#all + 1] = phrase
    end
  end
  return all
end

-- Teleselskaber og butikker, der sælger streaming og antivirus med i pakken
local resellers = {
  "yousee.dk", "telenor.dk", "telia.dk", "3.dk", "telmore.dk", "cbb.dk", "oister.dk",
  "norlys.dk", "stofa.dk", "hiper.dk", "waoo.dk", "fastspeed.dk", "allente.dk",
  "elgiganten.dk", "power.dk", "proshop.dk", "komplett.dk",
}

return {

  YOUSEE = {
    symbol = "ORG_PHISHING_YOUSEE",
    score = 8.0,
    keywords = {
      "yousee",
      "you see",
      "you-see",
    },
    domains = {
      "yousee.dk",
      "yousee.tv",
      "yousee.mail",
      "klik.yousee.dk",
      "email.yousee.dk",
    },
  },

  POSTNORD = {
    symbol = "ORG_PHISHING_POSTNORD",
    score = 8.0,
    keywords = {
      "postnord",
      "post nord",
    },
    domains = {
      "postnord.dk",
      "postnord.com",
      "trk.postnord.com",
      "m.postnord.com",
    },
    carrier_notification = true,
  },

  COOP = {
    symbol = "ORG_PHISHING_COOP",
    score = 6.0,
    keywords = {
      "coop",
      "superbrugsen",
      "kvickly",
      "irma",
    },
    domains = {
      "coop.dk",
      "brugsen.dk",
      "kvickly.dk",
      "irma.dk",
      "email.coop.dk",
      "trk.coop.dk",
      "info.coop.dk",
      -- Coop Bank (fx nyhedsbreve via Klaviyo fra send.coopbank.dk)
      "coopbank.dk",
      "coopbankinvestering.dk",
    },
    trusted_mention_senders = {
      "advisering.e-boks.dk",
    },
  },

  NETFLIX = {
    symbol = "ORG_PHISHING_NETFLIX",
    score = 8.0,
    keywords = {
      "netflix",
    },
    domains = {
      "netflix.com",
      "email.netflix.com",
      "m.netflix.com",
    },
  },

  OPENAI = {
    symbol = "ORG_PHISHING_OPENAI",
    score = 9.0,
    keywords = {
      "openai",
      "chatgpt",
      "chat gpt",
      "gpt billing",
    },
    -- AI/ChatGPT nævnes i mange nyhedsbreve, så der kræves målrettet kontekst.
    -- chatgpt.com optræder også som "utm_source=chatgpt.com" i almindelige links
    url_requires_context = true,
    context_keywords = {
      "chatgpt plus", "chatgpt pro", "openai account", "openai-konto",
      "chatgpt-konto", "your chatgpt subscription", "dit chatgpt-abonnement",
      "payment failed", "betaling mislykkedes", "update your payment",
      "opdater din betaling", "subscription has been suspended",
      "verify your account", "bekræft din konto", "account suspended",
      "konto suspenderet", "billing information",
    },
    domains = {
      "openai.com",
      "chatgpt.com",
      "platform.openai.com",
    },
  },

  CLOUDSERVICES = {
    symbol = "ORG_PHISHING_CLOUDSERVICES",
    score = 8.0,
    reject_on_spoof = true,
    -- Svindeltype, ikke et firma: "kun omtale"-undtagelsen gælder ikke
    no_mention_exemption = true,
    keywords = {
      "cloud services",
      "cloud storage",
      "cloud backup",
      "cloud backups",
      "storage plan",
      "storage access",
      "subscription expired",
      "renew subscription",
      "cloud plan",
      "lagerplads i skyen",
      "skylagring",
      "cloud®",
      "cloud-abonnement",
      "cloudlager",
      "cloudplads",
      "filer i skyen",
      -- Tyske varianter (sendes også til danske modtagere)
      "cloud-speicher",
      "wolkenlager",
    },
    context_keywords = {
      "cloud storage is full",
      "cloud storage quota exceeded",
      "cloud account locked",
      "cloud account suspended",
      "cloud services subscription expired",
      "cloud storage subscription expired",
      "renew your cloud storage subscription",
      "verify your cloud account",
      "payment for cloud storage failed",
      "update your payment method to keep your cloud storage",
      "your cloud files will be deleted",
      "access to your cloud files has been suspended",
      "scheduled for deletion",
      "permanent data loss",
      "renew your storage plan",
      "your files are scheduled to be removed",
      "cloud backups",
      "keep my files",
      "din cloud konto er låst",
      "din skylagring er fuld",
      "abonnement på skylagring er udløbet",
      "i skyen er fuld",
      "din lagerplads er helt opbrugt",
      "ingen ledig lagerplads",
      "der er ikke mere ledig lagerplads",
      "mere lagerplads",
      "bevar dine filer",
      "bevar mine filer",
      "dine gemte filer",
      "sletning af dine gemte filer",
      "sletter udbyderen dine gemte filer",
      "100% fyldt op",
      "lagerplads er nået grænsen",
      "nye filer og e-mails kan ikke modtages",
      "se muligheder for mere plads",
      "nuværende lagerstatus",
      "lagerabonnement",
      "afbrydelser af din lagertjeneste",
      "dine filer, sikkert opbevaret",
      "dit cloudlager er fyldt op",
      "grænsen for din lagerplan",
      "ikke længere sikkerhedskopieret",
      "0 byte ledig",
      "0 bytes ledig",
      "overskredet din lagring",
      "rydde op i din skylagring",
      "brugt lagerplads",
      "rydde op i dit cloudlager",
      "lagergrænsen",
      "din lagerplads er fuld",
      "bliver dine filer slettet",
      "dine gemte filer kan blive slettet",
      "få mere lagerplads",
      "se muligheder for lagerplads",
      "nye uploads er stoppet",
      "dit lager er fyldt",
      "maksimale kapacitet",
      "rydde op i dit lager",
      "synkronisering af cloud-drev",
      "lageret er nået til 100 procent",
      "opgrader dit lager",
      "explore storage plans",
      "cloud storage options",
      "speicherplatz ist vollständig belegt",
      "speichergrenze ist erreicht",
      "maximale kapazität",
      "speicherplatz erhalten",
    },
    domains = {
      "cloudservices.com",
      "cloud-services.com",
    },
    url_requires_context = true,
    -- Rigtige lagerudbydere sender selv "din lagerplads er fuld"-beskeder
    trusted_mention_senders = {
      "google.com", "apple.com", "icloud.com", "microsoft.com",
      "onedrive.com", "dropbox.com", "dropboxmail.com", "box.com",
      "pcloud.com", "jottacloud.com", "proton.me",
    },
  },

  APPLE = {
    symbol = "ORG_PHISHING_APPLE",
    score = 8.0,
    keywords = {
      "apple",
      "appie",
      "apple id",
      "icloud",
    },
    context_keywords = {
      "apple id has been locked",
      "apple id is locked",
      "apple id locked",
      "apple id suspended",
      "apple id disabled",
      "verify your apple id",
      "verify apple id",
      "confirm your apple id",
      "reset your apple id password",
      "unusual activity on your apple id",
      "icloud account locked",
      "icloud account suspended",
      "dit apple id er låst",
      "apple-id er låst",
      "bekræft dit apple id",
      "bekræft apple id",
      "unormal aktivitet på dit apple id",
      "din icloud-konto er låst",
    },
    domains = {
      "apple.com",
      "icloud.com",
      "appleid.apple.com",
      "idmsa.apple.com",
    },
    -- App Store-links (itunes.apple.com, apps.apple.com) er normale i nyhedsbreve
    url_requires_context = true,
    trusted_senders = {
      "postnord.com",
    },
  },

  TV2PLAY = {
    symbol = "ORG_PHISHING_TV2PLAY",
    score = 8.0,
    keywords = {
      "tv2",
      "tv 2",
      "tv2 play",
      "tv2play",
      "tv 2 play",
    },
    spoof_keywords = {
      "tv2 play",
      "tv2play",
      "tv 2 play",
    },
    domains = {
      "tv2.dk",
      "play.tv2.dk",
      "tv2play.dk",
    },
    -- Artikler og nyhedsbreve linker ofte til tv2.dk uden at være phishing
    url_requires_context = true,
    trusted_mention_senders = {
      "tv2kosmopol.dk",
    },
  },

  JYSKEBANK = {
    symbol = "ORG_PHISHING_JYSKEBANK",
    score = 9.0,
    keywords = {
      "jyske bank",
      "jyskebank",
    },
    domains = {
      "jyskebank.dk",
      "jyskebank.com",
    },
  },

  JYSK = {
    symbol = "ORG_PHISHING_JYSK",
    score = 8.0,
    keywords = {
      "jysk",
    },
    context_keywords = {
      "besvar vores korte spørgeskema",
      "vælge en gave fra vores aktuelle kampagne",
    },
    domains = {
      "jysk.dk",
      "jysk.com",
    },
  },

  MAGASIN = {
    symbol = "ORG_PHISHING_MAGASIN",
    score = 8.0,
    -- "magasin" er også et almindeligt ord, så der kræves målrettet kontekst
    keywords = {
      "magasin",
      "magasin.dk",
      "magasin du nord",
    },
    context_keywords = {
      "kundetilfredshedsundersøgelse",
      "kundetilfredshedsundersøgelse hos magasin",
      "gratis parfume",
      "start undersøgelsen",
      "deltag i undersøgelsen",
      "som en tak for din deltagelse",
    },
    domains = {
      "magasin.dk",
    },
    url_requires_context = true,
  },

  SYDBANK = {
    symbol = "ORG_PHISHING_SYDBANK",
    score = 9.0,
    keywords = {
      "sydbank",
      "sydbank bank",
    },
    domains = {
      "sydbank.dk",
    },
  },

  LUNAR = {
    symbol = "ORG_PHISHING_LUNAR",
    score = 9.0,
    keywords = {
      "lunar",
      "lunar bank",
    },
    domains = {
      "lunar.app",
      "lunar.com",
    },
  },

  TRYG = {
    symbol = "ORG_PHISHING_TRYG",
    score = 8.0,
    keywords = {
      "tryg",
      "tryg forsikring",
    },
    -- "tryg" er også et almindeligt ord ("føler dig tryg"), så der kræves
    -- forsikringskontekst
    context_keywords = {
      "forsikring", "forsikringen", "police", "policen", "skadeanmeldelse",
      "anmeld skade", "selvrisiko", "forsikringspræmie", "præmie", "dækning",
      "erstatning", "udbetaling af erstatning",
    },
    domains = {
      "tryg.dk",
    },
  },

  TOPDANMARK = {
    symbol = "ORG_PHISHING_TOPDANMARK",
    score = 8.0,
    keywords = {
      "topdanmark",
      "top danmark",
    },
    domains = {
      "topdanmark.dk",
    },
  },

  ALMBRAND = {
    symbol = "ORG_PHISHING_ALMBRAND",
    score = 8.0,
    keywords = {
      "alm. brand",
      "alm brand",
      "almbrand",
    },
    domains = {
      "almbrand.dk",
    },
  },

  DSB = {
    symbol = "ORG_PHISHING_DSB",
    score = 8.0,
    keywords = {
      "dsb",
      "dsb billet",
    },
    domains = {
      "dsb.dk",
    },
  },

  REJSEKORT = {
    symbol = "ORG_PHISHING_REJSEKORT",
    score = 8.0,
    keywords = {
      "rejsekort",
      "rejse kort",
    },
    domains = {
      "rejsekort.dk",
    },
  },

  MATAS = {
    symbol = "ORG_PHISHING_MATAS",
    score = 8.0,
    keywords = {
      "matas",
      "matas kundeklub",
    },
    domains = {
      "matas.dk",
    },
  },

  NETTO = {
    symbol = "ORG_PHISHING_NETTO",
    score = 8.0,
    keywords = {
      "netto",
      "netto tilbud",
    },
    domains = {
      "netto.dk",
    },
  },

  REMA1000 = {
    symbol = "ORG_PHISHING_REMA1000",
    score = 8.0,
    keywords = {
      "rema 1000",
      "rema1000",
    },
    domains = {
      "rema1000.dk",
    },
  },

  OK = {
    symbol = "ORG_PHISHING_OK",
    score = 8.0,
    keywords = {
      "ok a.m.b.a.",
      "ok energi",
      "ok benzin",
    },
    domains = {
      "ok.dk",
    },
  },

  CLEVER = {
    symbol = "ORG_PHISHING_CLEVER",
    score = 8.0,
    keywords = {
      "clever",
      "clever ladestander",
      "clever abonnement",
    },
    domains = {
      "clever.dk",
    },
  },

  MOBILEPAY = {
    symbol = "ORG_PHISHING_MobilePay",
    score = 9.0,
    keywords = {
      "mobilepay",
    },
    domains = {
      "mobilepay.dk",
      "trk.mobilepay.dk",
      "email.mobilepay.dk",
    },
  },

  MITID = {
    symbol = "ORG_PHISHING_MITID",
    score = 9.0,
    reject_on_spoof = true,
    keywords = {
      "mitid",
      "mit id",
      "mitld",
      "nemid",
      "nem id",
    },
    domains = {
      "mitid.dk",
      "www.mitid.dk",
      "nemid.dk",
    },
    trusted_mention_senders = {
      "yousee.dk",
      "e.telenor.dk",
    },
  },

  EBOKS = {
    symbol = "ORG_PHISHING_EBOKS",
    score = 9.0,
    reject_on_spoof = true,
    keywords = {
      "e-boks",
      "eboks",
      "e boks",
    },
    domains = {
      "e-boks.dk",
      "e-boks.com",
      "eboks.dk",
      "eboks.com",
    },
  },

  DIGITALPOST = {
    symbol = "ORG_PHISHING_DIGITALPOST",
    score = 9.0,
    reject_on_spoof = true,
    keywords = {
      "digital post",
      "digitalpost",
    },
    domains = {
      "digitalpost.dk",
      "mit.dk",
      "borger.dk",
      "digst.dk",
      "e-boks.dk",
      "e-boks.com",
    },
    -- "Du har modtaget en ny meddelelse ... Log ind med MitID"
    extra_context_keywords = {
      "ny meddelelse", "digitale postkasse", "log ind", "mitid",
    },
  },

  ONECOM = {
    symbol = "ORG_PHISHING_ONECOM",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "one.com",
      -- Opdigtede navne fra falske hostingfakturaer
      "onedk.com",
      "onekundeservice",
      "one.com kundeservice",
    },
    extra_context_keywords = {
      "hostingtjenester", "webhotel", "gemte betalingsmetode",
      "betalingen", "betalingsfristen", "betalingsmetode", "manglende betaling",
    },
    -- group.one er udeladt: "group" ville ligne alt for mange afsenderdomæner
    domains = {
      "one.com",
    },
    url_requires_context = true,
  },
  MICROSOFT = {
    symbol = "ORG_PHISHING_MICROSOFT",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "microsoft", "office 365", "office365", "onedrive", "sharepoint",
      -- "outlook" alene er udeladt: "Hent Outlook til iOS" står i private mails
      "outlook support", "outlook web", "outlook-konto",
    },
    spoof_keywords = {
      "microsoft", "office 365", "office365", "onedrive", "sharepoint", "outlook support",
    },
    context_keywords = join(account_context, {
      "postkasse er fuld", "postkassen er fuld", "tilbageholdte beskeder", "mailbox is full",
      "mailbox is almost full", "undelivered messages", "messages are on hold",
    }),
    domains = {
      "microsoft.com", "microsoftonline.com", "office.com", "office365.com", "sharepoint.com",
      "sharepointonline.com", "onedrive.com", "azure.com", "xbox.com",
    },
    -- Kunders egne afsendere: hverken brandet selv eller en efterligning
    related_domains = {
      "onmicrosoft.com",
    },
    url_requires_context = true,
  },
  SIMPLY = {
    symbol = "ORG_PHISHING_SIMPLY",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "simply.com", "unoeuro",
    },
    spoof_keywords = {
      "simply.com", "simply kundeservice", "simply support", "unoeuro",
    },
    context_keywords = hosting_context,
    domains = {
      "simply.com", "unoeuro.com",
    },
    url_requires_context = true,
  },
  DANDOMAIN = {
    symbol = "ORG_PHISHING_DANDOMAIN",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "dandomain",
    },
    context_keywords = hosting_context,
    domains = {
      "dandomain.dk", "team.blue",
    },
    url_requires_context = true,
  },
  META = {
    symbol = "ORG_PHISHING_META",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "facebook", "instagram", "meta business", "meta support", "meta for business",
    },
    context_keywords = {
      "facebook-side vil", "facebook-side er", "facebook-konto vil", "facebook-konto er",
      "instagram-konto vil", "instagram-konto er", "din side vil blive", "siden vil blive slettet",
      "krænkelse af ophavsret", "overtrædelse af ophavsret", "krænker ophavsretten",
      "fællesskabsregler", "indsend en appel", "annoncekonto er", "facebook page has been",
      "facebook page will be", "facebook account has been", "facebook account will be",
      "instagram account has been", "instagram account will be", "your page will be",
      "your page has been", "community standards", "copyright infringement", "submit an appeal",
      "ad account has been",
    },
    domains = {
      "facebook.com", "facebookmail.com", "instagram.com", "meta.com", "metamail.com", "fb.com",
      "whatsapp.com",
    },
    url_requires_context = true,
  },
  AMAZON = {
    symbol = "ORG_PHISHING_AMAZON",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "amazon", "prime video",
    },
    context_keywords = join(account_context, payment_context, {
      "ordre er sat på hold", "order is on hold", "uautoriseret køb", "unauthorized purchase",
    }),
    domains = {
      "amazon.com", "amazon.de", "amazon.co.uk", "amazon.se", "amazon.dk", "amazon.fr", "amazon.it",
      "amazon.es", "amazon.nl", "amazon.pl", "primevideo.com",
    },
    -- Kunders egne afsendere: hverken brandet selv eller en efterligning
    related_domains = {
      "amazonaws.com", "amazonses.com",
    },
    url_requires_context = true,
  },
  NORTON = {
    symbol = "ORG_PHISHING_NORTON",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "norton", "nortonlifelock",
    },
    context_keywords = join(payment_context, {
      "enhed er ikke beskyttet", "computer er ikke beskyttet", "computer er i fare", "virus fundet",
      "device is at risk", "device is not protected", "viruses detected",
    }),
    domains = {
      "norton.com", "nortonlifelock.com", "lifelock.com", "gendigital.com",
    },
    trusted_mention_senders = resellers,
    url_requires_context = true,
  },
  MCAFEE = {
    symbol = "ORG_PHISHING_MCAFEE",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "mcafee",
    },
    context_keywords = join(payment_context, {
      "enhed er ikke beskyttet", "computer er ikke beskyttet", "computer er i fare", "virus fundet",
      "device is at risk", "device is not protected", "viruses detected",
    }),
    domains = {
      "mcafee.com",
    },
    trusted_mention_senders = resellers,
    url_requires_context = true,
  },
  DISNEYPLUS = {
    symbol = "ORG_PHISHING_DISNEYPLUS",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "disney+", "disney plus", "disneyplus",
    },
    context_keywords = join(account_context, payment_context),
    domains = {
      "disneyplus.com", "disney.com",
    },
    trusted_mention_senders = resellers,
    url_requires_context = true,
  },
  HBOMAX = {
    symbol = "ORG_PHISHING_HBOMAX",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "hbo max", "hbomax", "hbo",
    },
    context_keywords = join(account_context, payment_context),
    domains = {
      "hbomax.com", "max.com", "hbo.com",
    },
    trusted_mention_senders = resellers,
    url_requires_context = true,
  },
  PUNKTUMDK = {
    symbol = "ORG_PHISHING_PUNKTUMDK",
    score = 8.5,
    reject_on_spoof = true,
    keywords = {
      "punktum.dk",
      "domænegebyr",
      "domæneadministration",
      "Domæneadministration",
      "domæneregistret",
      "Domæneregistret",
      "punktum hosting",
      "punktumhosting",
      "domaeneservice",
      ".dk domæne",
      ".dk-domæne",
      "punktum dk",
      ".dk domæne & hosting",
      ".dk domaene & hosting",
      -- Punktum dk's adresse bruges i footeren på falske fornyelsesfakturaer
      "Ørestads Blvd. 108",
      "ørestads blvd. 108",
      "Ørestads Boulevard 108",
      "ørestads boulevard 108",
      -- Punktum dk A/S' ægte CVR-nummer, kopieret ind i falske footere
      "cvr 24210375",
    },
    -- Bøjede og sammensatte ord matcher ikke den fælles kontekst ("betaling")
    extra_context_keywords = {
      "betalingspåmindelse", "betalingen", "betalingsstatus", "årlige gebyr",
      "gebyr", "domæneoplysninger", "genaktivere", "fornyelse", "fornyelsen",
    },
    spoof_keywords = {
      "punktum.dk",
      "punktum dk",
      "punktum hosting",
      "punktumhosting",
      "domaeneservice",
      ".dk domæne",
      "domænefornyelse",
      "Domænefornyelse",
      "domaenefornyelse",
      ".dk registreringsafdeling",
      "registreringsafdeling",
      "domæneafdeling",
      "domæneafdelingen",
      "Domæneafdeling",
      "Domæneafdelingen",
      -- Generiske afsendernavne på falske gebyropkrævninger for .dk-domæner
      "domæneregistret",
      "Domæneregistret",
      "domæneregistreringen",
      "Domæneregistreringen",
      "domæneadministration",
      "Domæneadministration",
    },
    domains = {
      "punktum.dk",
      -- Punktum dk A/S hed tidligere DK Hostmaster
      "dk-hostmaster.dk",
    },
    url_requires_context = true,
  },

  HETZNER = {
    symbol = "ORG_PHISHING_HETZNER",
    score = 8.5,
    reject_on_spoof = true,
    keywords = {
      "hetzner",
      "hetzner online",
    },
    -- Inkl. stavevarianter, som svindlere bruger i visningsnavnet
    spoof_keywords = {
      "hetzner",
      "hetzner online",
      "hetznar",
      "hetzner gmbh",
      "hetznar online",
    },
    domains = {
      "hetzner.com",
      "hetzner.de",
      "hetzner.cloud",
      "your-server.de",
    },
  },

  SAPHE = {
    symbol = "ORG_PHISHING_SAPHE",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "saphe",
      "saphe premium",
      -- Stavefejl brugt i kampagner
      "saphe pemium",
      "saphe link",
    },
    domains = {
      "saphe.com",
    },
  },

  TRUSTPILOT = {
    symbol = "ORG_PHISHING_TRUSTPILOT",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "trustpilot",
    },
    -- Butikker beder ofte om anmeldelser på Trustpilot, så kun målrettet
    -- kontekst tæller: anmeldelsesmanipulation og virksomhedsphishing
    context_keywords = {
      "remove bad reviews", "remove trustpilot", "review removal",
      "negative reviews", "bad reviews", "permanent reviews",
      "permanent review", "fake reviews", "buy reviews",
      "fjern dårlige anmeldelser", "fjerne dårlige anmeldelser",
      "negative anmeldelser", "køb anmeldelser",
      "your business profile", "your trustpilot account",
      "verify your business", "claim your business",
      "business account has been suspended", "profile has been suspended",
      "din virksomhedsprofil", "din trustpilot-konto", "bekræft din virksomhed",
    },
    domains = {
      "trustpilot.com",
      "trustpilot.dk",
      "trustpilotmail.com",
    },
    url_requires_context = true,
  },

  DANSKEBANK = {
    symbol = "ORG_PHISHING_DANSKEBANK",
    score = 9.0,
    keywords = {
      "danske bank",
      "danskebank",
    },
    domains = {
      "danskebank.dk",
      "danskebank.com",
    },
  },

  NORDEA = {
    symbol = "ORG_PHISHING_NORDEA",
    score = 9.0,
    keywords = {
      "nordea",
      "nordea bank",
    },
    domains = {
      "nordea.dk",
      "nordea.com",
    },
  },

  NETS = {
    symbol = "ORG_PHISHING_NETS",
    score = 9.0,
    reject_on_spoof = true,
    keywords = {
      "nets",
      "nets betaling",
      "betalingsservice",
    },
    context_keywords = {
      "verify your nets account",
      "nets account locked",
      "nets card blocked",
      "nets payment failed",
      "nets password reset",
      "update your nets payment details",
      "bekræft dine betalingsoplysninger til nets",
      "nets-kontoen er spærret",
      "betalingsservice konto låst",
      -- Falske advarsler om en fremmed korttransaktion, der skal annulleres
      "kunde hos nets",
      "mistænkelig transaktion",
      "mistænkelige transaktioner",
      "annullere transaktionen",
      "annuller transaktionen",
      "betalingsanmodning med dit kreditkort",
      "sat betalingen i bero",
    },
    -- Ikke "betalingsservice": den drives i dag af Mastercard
    spoof_keywords = {
      "nets",
    },
    domains = {
      "nets.eu",
      "nets.dk",
      -- Nets er en del af Nexi Group
      "nexigroup.com",
      "betalingsservice.dk",
    },
    url_requires_context = true,
  },

  PAYPAL = {
    symbol = "ORG_PHISHING_PAYPAL",
    score = 9.0,
    keywords = {
      "paypal",
      "pay pal",
    },
    domains = {
      "paypal.com",
      "paypal.dk",
      "paypal.me",
    },
  },

  EASYPARK = {
    symbol = "ORG_PHISHING_EASYPARK",
    score = 8.0,
    keywords = {
      "easypark",
      "easy park",
      "easy-park",
    },
    domains = {
      "easypark.dk",
      "easypark.se",
      "easypark.no",
      "easypark.fi",
      "easypark.net",
    },
  },

  BROBIZZ = {
    symbol = "ORG_PHISHING_BROBIZZ",
    score = 8.0,
    keywords = {
      "brobizz",
      "bro bizz",
    },
    domains = {
      "brobizz.dk",
      "brobizz.com",
      -- Samme koncern (Sund & Bælt)
      "storebaelt.dk",
    },
    url_requires_context = true,
    reject_on_spoof = true,
  },

  KLARNA = {
    symbol = "ORG_PHISHING_KLARNA",
    score = 9.0,
    keywords = {
      "klarna",
      "klarna betaling",
      "klarna pay",
      "klarna invoice",
      "klarna faktura",
      "klarna konto",
      "&kappa;iarոɑ",
      "Κiarոɑ",
    },
    domains = {
      "klarna.com",
      "klarna.dk",
      "klarna.se",
      "klarna.no",
      "klarna.fi",
      "klarna.de",
      "klarna.co.uk",
      "email.klarna.com",
      "m.klarna.com",
      "klarna.mkt-mail.com",
    },
  },

  DAO = {
    symbol = "ORG_PHISHING_DAO",
    score = 8.0,
    keywords = {
      "dao",
      "dao365",
      "dao 365",
      "dao levering",
      "dao forsendelse",
      "dao tracking",
    },
    domains = {
      "dao.as",
      "dao365.dk",
      "email.dao.as",
      "trk.dao.as",
      "m.dao.as",
    },
    carrier_notification = true,
  },

  BURD = {
    symbol = "ORG_PHISHING_BURD",
    score = 8.0,
    keywords = {
      "burd",
      "burd delivery",
    },
    domains = {
      "burd.dk",
    },
    carrier_notification = true,
  },

  GLS = {
    symbol = "ORG_PHISHING_GLS",
    score = 8.0,
    keywords = {
      "gls",
      "gls pakke",
      "gls levering",
      "gls forsendelse",
      "gls tracking",
    },
    domains = {
      "gls.dk",
      "gls-group.eu",
      "gls.de",
      "gls.nl",
      "gls.at",
      "gls.it",
      "email.gls.dk",
      "trk.gls.dk",
      "m.gls.dk",
      "em3170.pakkeshop.dk",
      "pakkeshop.dk",
      "em4341.gls-denmark.com",
      "o1.email.gls.dk",
      "gls-denmark.com",
      "gls-denmark.dk",
    },
    carrier_notification = true,
    -- "GLS|Kundeservice" fra et fremmed domæne (nbrb.go.ug) med betalingskrav
    reject_on_spoof = true,
  },

  DHL = {
    symbol = "ORG_PHISHING_DHL",
    score = 8.5,
    keywords = {
      "dhl",
      "dhl express",
      "dhl pakke",
      "dhl tracking",
    },
    domains = {
      "dhl.com",
      "dhl.de",
      "dhl.dk",
      "dhl.se",
      "dhl.fi",
      "dhl.no",
      "email.dhl.com",
      "trk.dhl.com",
      "m.dhl.com",
    },
    carrier_notification = true,
  },

  FEDEX = {
    symbol = "ORG_PHISHING_FEDEX",
    score = 8.0,
    keywords = {
      "fedex",
      "fed ex",
      "fedex tracking",
      "fedex shipment",
    },
    domains = {
      "fedex.com",
      "fedex.com.cn",
      "fedex.com.au",
      "fedex.com.uk",
      "email.fedex.com",
      "trk.fedex.com",
      "m.fedex.com",
    },
    carrier_notification = true,
  },

  SAXOBANK = {
    symbol = "ORG_PHISHING_SAXOBANK",
    score = 9.0,
    keywords = {
      "saxo",
      "saxobank",
      "saxo bank",
      "saxotrader",
      "saxo trader",
      "saxo investor",
    },
    domains = {
      "saxobank.com",
      "saxobank.dk",
      "saxobank.se",
      "saxobank.ch",
      "saxobank.co.uk",
      "mail.saxobank.com",
      "m.saxobank.com",
    },
  },

  INTERACTIVEBROKERS = {
    symbol = "ORG_PHISHING_INTERACTIVEBROKERS",
    score = 9.0,
    keywords = {
      "interactive brokers",
      "interactivebrokers",
      "ibkr",
    },
    domains = {
      "interactivebrokers.com",
      "ibkr.com",
    },
  },

  ANDELENERGI = {
    symbol = "ORG_PHISHING_ANDELENERGI",
    score = 8.0,
    keywords = {
      "andelenergi",
      "andel energi",
      "andel-energi",
    },
    spoof_keywords = {
      "andelenergi",
      "andel energi",
      "andel-energi",
    },
    domains = {
      "kundecenter.andelenergi.dk",
      "andelenergi.dk",
      "em6544.kundecenter.andelenergi.dk",
    },
  },

  ELGIGANTEN = {
    symbol = "ORG_PHISHING_ELGIGANTEN",
    score = 8.0,
    keywords = {
      "elgiganten",
      "el giganten",
      "el-giganten",
    },
    domains = {
      "elgiganten.dk",
      "email.elgiganten.dk",
      "kundeservice.elgiganten.dk",
    },
  },

  SKAT = {
    symbol = "ORG_PHISHING_SKAT",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "skat",
      "skattestyrelsen",
      "tastselv",
      "tast selv",
    },
    -- Sammensatte skatteord matcher ikke den fælles kontekst (fx "konto")
    extra_context_keywords = {
      "skattekonto",
      "brugerkonto",
      "skatteopgørelse",
      "årsopgørelse",
      "årsopgørelsen",
      "skatterefusion",
      "tilbagebetaling",
      "overskydende skat",
      "restskat",
      "skatterevision",
      "skatterevisionskontor",
    },
    domains = {
      "skat.dk",
      "tastselv.skat.dk",
      "logon.skat.dk",
      "sktst.dk",
    },
  },

  SYGEFORSIKRING = {
    symbol = "ORG_PHISHING_SYGEFORSIKRING",
    score = 8.0,
    keywords = {
      "sygeforsikring",
      "sygeforsikringen danmark",
      "sygeforsikringen 'danmark'",
    },
    domains = {
      "sygeforsikring.dk",
    },
  },

  BORGER = {
    symbol = "ORG_PHISHING_BORGER",
    score = 8.0,
    keywords = {
      "borger.dk",
      "borger dk",
    },
    domains = {
      "borger.dk",
    },
  },

  SUNDHED = {
    symbol = "ORG_PHISHING_SUNDHED",
    score = 8.0,
    keywords = {
      "sundhed.dk",
      "sundhed dk",
    },
    domains = {
      "sundhed.dk",
    },
  },

  UDBETALINGDANMARK = {
    symbol = "ORG_PHISHING_UDBETALINGDANMARK",
    score = 8.0,
    keywords = {
      "udbetaling danmark",
      "udbetalingdanmark",
    },
    domains = {
      "udbetalingdanmark.dk",
    },
  },

  TELENOR = {
    symbol = "ORG_PHISHING_TELENOR",
    score = 8.0,
    keywords = {
      "telenor",
    },
    domains = {
      "telenor.dk",
    },
  },

  TELMORE = {
    symbol = "ORG_PHISHING_TELMORE",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "telmore",
    },
    domains = {
      "telmore.dk",
    },
  },

  TELIA = {
    symbol = "ORG_PHISHING_TELIA",
    score = 8.0,
    keywords = {
      "telia",
    },
    domains = {
      "telia.dk",
    },
  },

  CBB = {
    symbol = "ORG_PHISHING_CBB",
    score = 8.0,
    keywords = {
      "cbb",
      "cbb mobil",
      "mit cbb",
    },
    domains = {
      "cbb.dk",
    },
  },

  OISTER = {
    symbol = "ORG_PHISHING_OISTER",
    score = 8.0,
    keywords = {
      "oister",
      "oister mobil",
      "mit oister",
    },
    domains = {
      "oister.dk",
    },
  },

  THREE = {
    symbol = "ORG_PHISHING_THREE",
    score = 8.0,
    reject_on_spoof = true,
    -- Selskabet hedder bare "3": kun navne, der ikke forveksles med tallet
    keywords = {
      "3 mobil",
      "3.dk",
      "3 danmark",
      "hi3g",
    },
    domains = {
      "3.dk",
    },
  },

  NORLYS = {
    symbol = "ORG_PHISHING_NORLYS",
    score = 8.0,
    keywords = {
      "norlys",
    },
    domains = {
      "norlys.dk",
    },
  },

  WAOO = {
    symbol = "ORG_PHISHING_WAOO",
    score = 8.0,
    keywords = {
      "waoo",
    },
    domains = {
      "waoo.dk",
    },
    url_requires_context = true,
  },

  EWII = {
    symbol = "ORG_PHISHING_EWII",
    score = 8.0,
    keywords = {
      "ewii",
      "ewii energi",
    },
    domains = {
      "ewii.dk",
    },
  },

  FASTSPEED = {
    symbol = "ORG_PHISHING_FASTSPEED",
    score = 8.0,
    keywords = {
      "fastspeed",
    },
    domains = {
      "fastspeed.dk",
    },
    url_requires_context = true,
  },

  HIPER = {
    symbol = "ORG_PHISHING_HIPER",
    score = 8.0,
    keywords = {
      "hiper",
    },
    domains = {
      "hiper.dk",
    },
    url_requires_context = true,
  },

  NRGI = {
    symbol = "ORG_PHISHING_NRGI",
    score = 8.0,
    keywords = {
      "nrgi",
      "nrgi energi",
    },
    domains = {
      "nrgi.dk",
    },
  },

  SALLINGGROUP = {
    symbol = "ORG_PHISHING_SALLINGGROUP",
    score = 8.0,
    keywords = {
      "salling group",
      "sallinggroup",
    },
    domains = {
      "sallinggroup.com",
    },
  },

  MENY = {
    symbol = "ORG_PHISHING_MENY",
    score = 8.0,
    keywords = {
      "meny",
    },
    domains = {
      "meny.dk",
    },
  },

  BILKA = {
    symbol = "ORG_PHISHING_BILKA",
    score = 8.0,
    keywords = {
      "bilka",
    },
    domains = {
      "bilka.dk",
    },
    trusted_mention_senders = {
      "tv2kosmopol.dk",
    },
  },

  FOTEX = {
    symbol = "ORG_PHISHING_FOTEX",
    score = 8.0,
    keywords = {
      "føtex",
      "fotex",
    },
    domains = {
      "foetex.dk",
    },
  },

  LIDL = {
    symbol = "ORG_PHISHING_LIDL",
    score = 8.0,
    keywords = {
      "lidl",
    },
    domains = {
      "lidl.dk",
    },
  },

  POWER = {
    symbol = "ORG_PHISHING_POWER",
    score = 8.0,
    keywords = {
      "power",
      "power.dk",
    },
    context_keywords = {
      "verify your power account",
      "power account locked",
      "power account suspended",
      "power password reset",
      "power payment failed",
      "power order on hold",
      "power gift card expired",
      "bekræft din power konto",
      "din power konto er låst",
      "power gavekort er udløbet",
    },
    domains = {
      "power.dk",
    },
    url_requires_context = true,
  },

  BAUHAUS = {
    symbol = "ORG_PHISHING_BAUHAUS",
    score = 8.0,
    keywords = {
      "bauhaus",
    },
    domains = {
      "bauhaus.dk",
      -- Kæden sender fælles kundemails fra de andre landes domæner
      "bauhaus.se",
      "bauhaus.no",
      "bauhaus.info",
    },
  },

  SILVAN = {
    symbol = "ORG_PHISHING_SILVAN",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "silvan",
    },
    domains = {
      "silvan.dk",
    },
  },

  STARK = {
    symbol = "ORG_PHISHING_STARK",
    score = 8.0,
    keywords = {
      "stark",
    },
    domains = {
      "stark.dk",
    },
  },

  XL_BYG = {
    symbol = "ORG_PHISHING_XL_BYG",
    score = 8.0,
    keywords = {
      "xl-byg",
      "xl byg",
    },
    domains = {
      "xl-byg.dk",
    },
  },

  BYGMA = {
    symbol = "ORG_PHISHING_BYGMA",
    score = 8.0,
    keywords = {
      "bygma",
    },
    domains = {
      "bygma.dk",
    },
  },

  DAVIDSEN = {
    symbol = "ORG_PHISHING_DAVIDSEN",
    score = 8.0,
    keywords = {
      "davidsen",
    },
    domains = {
      "davidsen.dk",
    },
  },

  JEMOGFIX = {
    symbol = "ORG_PHISHING_JEMOGFIX",
    score = 8.0,
    keywords = {
      "jem & fix",
      "jem og fix",
      "jemfix",
      "jemogfix",
    },
    domains = {
      "jemogfix.dk",
    },
  },

  HARALDNYBORG = {
    symbol = "ORG_PHISHING_HARALDNYBORG",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "harald nyborg",
      "harald-nyborg",
    },
    domains = {
      "harald-nyborg.dk",
    },
  },

  TEN4 = {
    symbol = "ORG_PHISHING_TEN4",
    score = 8.0,
    keywords = {
      "10-4",
      "10 4",
    },
    domains = {
      "10-4.dk",
    },
  },

  JOHANNESFOG = {
    symbol = "ORG_PHISHING_JOHANNESFOG",
    score = 8.0,
    keywords = {
      "johannes fog",
      "johannesfog",
    },
    domains = {
      "johannesfog.dk",
    },
  },

  NEMLIG = {
    symbol = "ORG_PHISHING_NEMLIG",
    score = 8.0,
    keywords = {
      "nemlig.com",
    },
    domains = {
      "nemlig.com",
    },
  },

  -- JP/Politikens Hus (Politiken, Jyllands-Posten, Ekstra Bladet) med fælles
  -- Medielogin. Abonnentlister er lækket, så falske "opdater dine oplysninger"-mails
  -- med avisens navn som afsender er almindelige.
  POLITIKEN = {
    symbol = "ORG_PHISHING_POLITIKEN",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "politiken",
      "medielogin",
      "jyllands-posten",
      "jyllandsposten",
      "ekstra bladet",
      "ekstrabladet",
    },
    spoof_keywords = {
      "politiken",
      "medielogin",
      "jyllands-posten",
      "jyllandsposten",
      "ekstra bladet",
      "ekstrabladet",
    },
    domains = {
      "politiken.dk",
      "jp.dk",
      "jyllands-posten.dk",
      "ekstrabladet.dk",
      "eb.dk",
      "medielogin.dk",
      "jppol.dk",
    },
    -- Artikellinks til avisen er normale i nyhedsbreve og videresendte artikler
    url_requires_context = true,
    -- Andre medier linker til og citerer avisens artikler (med gyldig DMARC/DKIM)
    trusted_senders = {
      "watchmedier.dk",
      "berlingske.dk",
      "borsen.dk",
      "dr.dk",
      "tv2.dk",
      "altinget.dk",
      "zetland.dk",
    },
  },

  SPOTIFY = {
    symbol = "ORG_PHISHING_SPOTIFY",
    score = 8.0,
    reject_on_spoof = true,
    keywords = {
      "spotify",
      "spotify premium",
    },
    domains = {
      "spotify.com",
    },
    -- Podcast-/afspilningslinks til open.spotify.com er normale i nyhedsbreve
    url_requires_context = true,
  },

  STEAM = {
    symbol = "ORG_PHISHING_STEAM",
    score = 8.0,
    keywords = {
      "steam",
      "steam guard",
      "steampowered",
    },
    context_keywords = {
      "verify your steam account",
      "steam account locked",
      "steam account suspended",
      "steam account disabled",
      "reset your steam password",
      "steam guard disabled",
      "unauthorized steam purchase",
      "steam wallet payment failed",
      "confirm your steam trade",
      "steam trade offer cancelled",
    },
    domains = {
      "steampowered.com",
      "steamcommunity.com",
    },
    url_requires_context = true,
  },

  BOOKING = {
    symbol = "ORG_PHISHING_BOOKING",
    score = 8.0,
    keywords = {
      "booking.com",
      "booking",
    },
    context_keywords = {
      "verify your booking.com account",
      "confirm your booking.com account",
      "booking.com account locked",
      "booking.com payment failed",
      "payment required by booking.com",
      "booking.com reservation cancelled",
      "booking.com password reset",
      "update payment method on booking.com",
      "bekræft din booking.com konto",
    },
    domains = {
      "booking.com",
    },
    url_requires_context = true,
  },

  VIAPLAY = {
    symbol = "ORG_PHISHING_VIAPLAY",
    score = 8.0,
    keywords = {
      "viaplay",
      "viaplay abonnement",
    },
    domains = {
      "viaplay.dk",
      "viaplay.com",
    },
  },

  UPS = {
    symbol = "ORG_PHISHING_UPS",
    score = 8.0,
    keywords = {
      "ups",
      "ups levering",
      "ups tracking",
    },
    context_keywords = {
      "delivery fee",
      "customs fee",
      "package held",
      "parcel held",
      "payment required for delivery",
      "pay the delivery fee",
      "pay customs fee",
      "verify your delivery address",
      "confirm your delivery address",
      "package will be returned",
      "parcel will be returned",
      "delivery payment failed",
      "leveringsgebyr",
      "pakken tilbageholdes",
      "bekræft din leveringsadresse",
      "pakken returneres",
    },
    domains = {
      "ups.com",
    },
    carrier_notification = true,
    url_requires_context = true,
  },

  ARBEJDERNESLANDSBANK = {
    symbol = "ORG_PHISHING_ARBEJDERNESLANDSBANK",
    score = 9.0,
    keywords = {
      "arbejdernes landsbank",
      "arbejderneslandsbank",
      "al-bank",
    },
    domains = {
      "al-bank.dk",
      "al-bank.com",
    },
  },

  NYKREDIT = {
    symbol = "ORG_PHISHING_NYKREDIT",
    score = 9.0,
    keywords = {
      "nykredit",
      "nykredit bank",
    },
    domains = {
      "nykredit.dk",
      "nykredit.com",
    },
    trusted_mention_senders = {
      "e-boks.dk",
    },
  },

  BRING = {
    symbol = "ORG_PHISHING_BRING",
    score = 9.0,
    keywords = {
      "bring",
      "bring pakke",
      "bring levering",
      "bring tracking",
      "bring shipment",
    },
    context_keywords = {
      "delivery fee",
      "customs fee",
      "package held",
      "parcel held",
      "payment required for delivery",
      "pay the delivery fee",
      "pay customs fee",
      "verify your delivery address",
      "confirm your delivery address",
      "package will be returned",
      "parcel will be returned",
      "delivery payment failed",
      "track your package",
      "track package",
      "tracking number",
      "shipment status",
      "spor din pakke",
      "sporingsnummer",
      "sporing",
      "din pakke er på vej",
      "din ordre er på vej",
      "transportør",
      "leveringsgebyr",
      "pakken tilbageholdes",
      "bekræft din leveringsadresse",
      "pakken returneres",
    },
    domains = {
      "bring.dk",
      "bring.no",
      "bring.se",
      "bring.fi",
    },
    carrier_notification = true,
    url_requires_context = true,
  },

  WOLT = {
    symbol = "ORG_PHISHING_WOLT",
    score = 8.0,
    keywords = {
      "wolt",
      "wolt market",
      "wolt+",
    },
    domains = {
      "wolt.com",
    },
  },
}
