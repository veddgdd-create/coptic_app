import '../models/models.dart';

const List<BibleBook> kBibleBooks = [
  BibleBook(
      name: "Genesis",
      testament: "Old",
      chaptersCount: 50,
      progress: 65,
      icon: "auto_stories"),
  BibleBook(
      name: "Exodus",
      testament: "Old",
      chaptersCount: 40,
      progress: 22,
      icon: "menu_book"),
  BibleBook(
      name: "Leviticus",
      testament: "Old",
      chaptersCount: 27,
      progress: 0,
      icon: "history_edu"),
  BibleBook(
      name: "Psalms",
      testament: "Old",
      chaptersCount: 150,
      progress: 48,
      icon: "music_note"),
  BibleBook(
      name: "Gospel of St. Matthew",
      testament: "New",
      chaptersCount: 28,
      progress: 90,
      icon: "chrome_reader_mode"),
  BibleBook(
      name: "Gospel of St. Mark",
      testament: "New",
      chaptersCount: 16,
      progress: 100,
      icon: "import_contacts"),
  BibleBook(
      name: "Gospel of St. Luke",
      testament: "New",
      chaptersCount: 24,
      progress: 15,
      icon: "library_books"),
  BibleBook(
      name: "Gospel of St. John",
      testament: "New",
      chaptersCount: 21,
      progress: 60,
      icon: "book"),
  BibleBook(
      name: "Wisdom of Solomon",
      testament: "Deuterocanonical",
      chaptersCount: 19,
      progress: 0,
      icon: "star"),
  BibleBook(
      name: "Tobit",
      testament: "Deuterocanonical",
      chaptersCount: 14,
      progress: 0,
      icon: "star_half")
];

const Map<String, List<String>> kScriptureTexts = {
  "Genesis": [
    "In the beginning God created the heaven and the earth.",
    "And the earth was without form, and void; and darkness was upon the face of the deep. And the Spirit of God moved upon the face of the waters.",
    "And God said, Let there be light: and there was light.",
    "And God saw the light, that it was good: and God divided the light from the darkness.",
    "And God called the light Day, and the darkness he called Night. And the evening and the morning were the first day.",
    "And God said, Let there be a firmament in the midst of the waters, and let it divide the waters from the waters.",
    "And God made the firmament, and divided the waters which were under the firmament from the waters which were above the firmament: and it was so.",
    "And God called the firmament Heaven. And the evening and the morning were the second day."
  ],
  "Exodus": [
    "Now these are the names of the children of Israel, which came into Egypt; every man and his household came with Jacob.",
    "Reuben, Simeon, Levi, and Judah,",
    "Issachar, Zebulun, and Benjamin,",
    "Dan, and Naphtali, Gad, and Asher.",
    "And all the souls that came out of the loins of Jacob were seventy souls: for Joseph was in Egypt already.",
    "And Joseph died, and all his brethren, and all that generation."
  ],
  "Psalms": [
    "Have mercy upon me, O God, according to Your great mercy; and according to the multitude of Your compassions blot out my iniquity.",
    "Wash me thoroughly from my iniquity, and cleanse me from my sin.",
    "For I am conscious of my iniquity; and my sin is at all times before me.",
    "Against You only have I sinned, and done evil in Your sight, that You might be justified in Your words, and overcome when You are judged."
  ]
};

const List<Map<String, String>> kLiturgyParallel = [
  {
    "english":
        "Truly we believe in one God, God the Father the Pantocrator, Creator of heaven and earth, and of all things, visible and invisible.",
    "coptic":
        "Ⲁⲗⲏⲑⲱⲥ ⲧⲉⲛⲛⲁϩϯ ⲉⲟⲩⲛⲟⲩϯ ⲛⲟⲩⲱⲧ, Ⲫⲛⲟⲩϯ Ⲫⲓⲱⲧ ⲡⲓⲡⲁⲛⲧⲟⲕⲣⲁⲧⲱⲣ, Ⲫⲣⲉϥⲑⲁⲙⲓⲟ ⲛⲧⲫⲉ ⲛⲉⲙ ⲡⲕⲁϩⲓ."
  },
  {
    "english":
        "We believe in one Lord, Jesus Christ, the Only-Begotten Son of God, begotten of the Father before all ages.",
    "coptic": "Beⲙ ϧⲉⲛ ⲟⲩⲁⲓ ⲡⲁⲥⲓⲟⲩ Ⲓⲏⲥⲟⲩⲥ Ⲡⲓⲣⲉϥⲥⲱⲧⲉ Ⲡϣⲏⲣⲓ ⲙⲪⲛⲟⲩϯ ⲡⲓⲙⲟⲛⲟⲅⲉⲛⲏⲥ."
  },
  {
    "english":
        "Light of Light, true God of true God; begotten, not created; of one essence with the Father; by whom all things were made.",
    "coptic": "Ⲟⲩⲱⲓⲛⲓ ⲉⲃⲟⲗ ϧⲉⲛ ⲟⲩⲱⲓⲛⲓ, ⲟⲩⲛⲟⲩϯ ⲛⲧⲁϥⲙⲏⲧ ⲉⲃⲟⲗ ϧⲉⲛ ⲟⲩⲛⲟⲩϯ ⲛⲧⲁϥⲙⲏⲧ."
  }
];

const List<AgpeyaHour> kAgpeyaHours = [
  AgpeyaHour(
      id: "first",
      title: "First Hour",
      copticTitle: "Ⲡⲓϣⲱⲣⲡ",
      subtitle: "Prime Prayer",
      time: "6:00 AM",
      icon: "wb_sunny",
      description:
          "Prime: Commemorating the Resurrection of Christ and the dawn of a new spiritual day.",
      gospel:
          "St. John 1:1-17 - 'In the beginning was the Word, and the Word was with God...'",
      psalms: [
        Psalm(
            number: 1,
            text:
                "Blessed is the man who walks not in the counsel of the ungodly..."),
        Psalm(
            number: 2,
            text: "Why do the nations rage, and the people plot a vain thing?"),
        Psalm(
            number: 50,
            text: "Have mercy upon me, O God, according to Your great mercy...")
      ]),
  AgpeyaHour(
      id: "third",
      title: "Third Hour",
      copticTitle: "Ⲡⲓⲁϫⲡ ϣⲟⲙⲧ",
      subtitle: "Terce Prayer",
      time: "9:00 AM",
      icon: "vertical_align_top",
      description:
          "Terce: Commemorating the descent of the Holy Spirit on the Apostles and Christ's trial by Pilate.",
      gospel:
          "St. John 14:26-31 - 'But the Helper, the Holy Spirit, whom the Father will send...'",
      psalms: [
        Psalm(number: 22, text: "The Lord is my shepherd; I shall not want..."),
        Psalm(
            number: 23,
            text: "The earth is the Lord's, and all its fullness...")
      ]),
  AgpeyaHour(
      id: "sixth",
      title: "Sixth Hour",
      copticTitle: "Ⲡⲓⲁϫⲡ ⲥⲟⲟⲩ",
      subtitle: "Sext Prayer",
      time: "12:00 PM",
      icon: "sunny",
      description:
          "Sext: Commemorating the crucifixion of our Lord Jesus Christ at the sixth hour.",
      gospel:
          "St. Matthew 5:1-12 - 'Blessed are the poor in spirit, for theirs is the kingdom of heaven...'",
      psalms: [
        Psalm(
            number: 53,
            text:
                "Save me, O God, by Your name, and vindicate me by Your strength...")
      ])
];

const List<PopeSuccession> kPopesSuccession = [
  PopeSuccession(
      number: 1,
      name: "Saint Mark the Evangelist",
      years: "AD 43 - 68",
      achievement:
          "The visionary Apostle who brought Christianity to Egypt, wrote the Gospel of Mark, and established the Apostolic See of Alexandria.",
      context:
          "He was martyred in Alexandria in 68 AD by pagan worshippers during the Easter services.",
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuA26K1dpfbW2I7S2Fp1nEJj40fviQK-0G_0RiOCI_7RMcjIPahuzBAa_u93HGb6KVqbgzJOH_AFBq-IcEDWFefxkw92ZzhwzYF2s2YShUuzsDi5YeEe2eD1FoBfqHj3DKi08zgfm95T6lzRiQc-efZKM-U7Ar7m0ipFjP_vY5uNEAFRIgeR9Bw7UIkgWt65kZrRi0ZFny8x4Vqt7hC-Oga-xXfw6KvBLeSxYDBxm084n69iYdRNX6YiGG8I_zln4r9gLKMAgXDyDgw"),
  PopeSuccession(
      number: 2,
      name: "Pope Anianus",
      years: "AD 68 - 82",
      achievement:
          "A humble shoemaker converted by St. Mark after a miracle. He was ordained as the second bishop, helping establish the early Christian network.",
      context:
          "He governed the church through massive growth and Roman surveillance.",
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuAR4u0QuCh9N20uBYLTnL3S8YGSex7oK3JX1frUENWpCeV9VLgLRM5RcO4cgGsHlhJTXjmVHv4ozgW7Q6GJrICyjKbOxzc3ZErY8CGCY3sII8t5CB3pPJH3UlMficPLVQsrUiEFSM4C0tkkCkAuprsl03o2QlOOURxgPx7N2X6gIqTM3BfPw4Dt7zWloQJVVcY-VeafAoSRIOoxa61lhSbu7Uh1wKhE09KRdZQbo2ikoczZkqJIjr9uWNMG_18yt95Lq97MX0hJPgI"),
  PopeSuccession(
      number: 117,
      name: "Pope Shenouda III",
      years: "1971 - 2012",
      achievement:
          "The 'Teacher of Generations.' He published over 100 books, expanded Coptic Orthodox parishes globally to America, Europe, and Australia, and strengthened ecumenical relations.",
      context:
          "Guided the Church through pivotal 20th-century political shifts with immense grace, theology, and administrative vision.",
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuBZdMNK1S4V1fslEdF5TIXtL0CZsNPmShklhEZr6-ehgNEY6Tpq4LYij9vSw7yA4zeh_QD8qnIrSdajrIOee0n5IURfU6GjVzLLtD1K3dHSTgCQMcTiFlcxAb8s2zRVXRy4fOfu8kX4qkT8DDuqJ7c-yF-sZS65EV6KYnmCzlv9jEXE_vbT1Duak7hoKqah9b7XKatglAhL3jRhUvaWy5xnxvDYV61oyZ7IEtu4NQ7TH7cFJ2AwDhOpAv0-i8BfpOm7tKa5Exp0DIk"),
  PopeSuccession(
      number: 118,
      name: "Pope Tawadros II",
      years: "2012 - Present",
      achievement:
          "The current Pope of Alexandria and Patriarch of the See of St. Mark. He modernized theological education, promoted youth activities, and emphasized peace and inter-faith dialogue.",
      context:
          "Inaugurated the Cathedral of Nativity, the largest cathedral in the Middle East, symbolizing the resilience and continuity of our apostolic legacy.",
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuCUyPS821rot9uB35em5TN7LDyd74LbTOOAlN7E63kNCNrMww6O7bc-K5i-QGclVCeaPrPPr7ZeM8x93-FtM_OcTnDQBKYxZ_FveeOqgcKFzDjDrp4L8v9ALq_li1dV_y9YT17pDTCybIth9HfJiqcaW8q7tTcAtK5qtRyNU3QzuvSXU6h6rAv2tiCyOVmn6gbLnOlRHSSSwH7Lf5S6JekS_KmqyrufoDZSfJVxlxyWyphItf8RgezqxDO9ZTI-M98qFF52CNPWMis")
];

const List<ParishLocation> kParishLocations = [
  ParishLocation(
      name: "St. Mark's Coptic Orthodox Cathedral",
      address: "22 Abbassia St, Cairo, Egypt",
      phone: "+20 2 2684 0000",
      distance: "0.8 mi",
      lat: 30.0716,
      lng: 31.2741),
  ParishLocation(
      name: "St. Mary & St. John Church",
      address: "15 Heliopolis Square, Cairo, Egypt",
      phone: "+20 2 2415 1200",
      distance: "2.4 mi",
      lat: 30.0984,
      lng: 31.3321),
  ParishLocation(
      name: "St. George Coptic Orthodox Church",
      address: "Old Coptic Cairo, Cairo, Egypt",
      phone: "+20 2 2362 1000",
      distance: "4.5 mi",
      lat: 30.0058,
      lng: 31.2301)
];

const List<HymnTrack> kHymnsLibrary = [
  HymnTrack(
      id: "track1",
      title: "Agios O Theos (Lenten Tune)",
      category: "Great Lent",
      duration: "06:42",
      lyrics: HymnLyrics(
          english:
              "Holy God, Holy Mighty, Holy Immortal, Who was born of the Virgin, have mercy on us.",
          coptic: "Ⲁⲅⲓⲟⲥ ⲟ Ⲑⲉⲟⲥ, Ⲁⲅⲓⲟⲥ Ⲓⲥⲣⲩⲣⲟⲥ, Ⲁⲅⲓⲟⲥ Ⲁⲑⲁⲛⲁⲧⲟⲥ...",
          arabic:
              "قدوس الله، قدوس القوي، قدوس الذي لا يموت، الذي ولد من العذراء ارحمنا.")),
  HymnTrack(
      id: "track2",
      title: "Tentheenon (Vespers Interlude)",
      category: "Liturgical",
      duration: "04:15",
      lyrics: HymnLyrics(
          english:
              "Let us arise, O children of the Light, to praise the Lord of Hosts, that He may grant us salvation.",
          coptic: "Ⲧⲉⲛⲑⲏⲛⲟⲩ ⲛⲓϣⲏⲣⲓ ⲛⲧⲉ ⲡⲓⲟⲩⲱⲓⲛⲓ...",
          arabic:
              "قوموا يا بني النور لنرتل لرب القوات، لكي ينعم لنا بخلاص أنفسنا."))
];

const List<Commemoration> kTodayCommemorations = [
  Commemoration(
      id: "comm1",
      title: "Martyrdom of St. Anianus",
      description:
          "The second Bishop of Alexandria and direct successor to St. Mark the Apostle.",
      icon: "temple_buddhist"),
  Commemoration(
      id: "comm2",
      title: "Apparition of the Holy Virgin",
      description:
          "Celebrating the miraculous, recorded apparition of the Theotokos in El-Zitoun, Cairo.",
      icon: "auto_awesome")
];

const List<EducationCourse> kEducationCourses = [
  EducationCourse(
      id: "c1",
      title: "History of the Popes",
      subtitle: "From St. Mark to modern times",
      duration: "12 Hours",
      difficulty: "Advanced",
      progress: 70.0,
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuBFDBBF7MXEfodrtPDJBGdzs6-pmYZj3ZDa4amllBtrfBC1Evr3K0vknCnpNOCrC4EOGqPGAgzVH-1axaQ4GkotXGTtM-QuR2I0dnEcUfqMgXfvKYvVgXPQk6fjPfG_EFy48fvSNaB7QnI1S0Lgrc8IDSEuBAIBpdSpk6wNa3PBq5k3l-hdrcnc__xhCn1cTTONhhSc1bgdu5b8uMd84eA2e6uAdcrgC5CiEefzHwkw87VoNuQdVttczkFT0DePtespSiwXIZdr5PM"),
  EducationCourse(
      id: "c2",
      title: "Church Traditions",
      subtitle: "Understanding rites and rituals",
      duration: "8 Hours",
      difficulty: "Beginner",
      progress: 30.0,
      image:
          "https://lh3.googleusercontent.com/aida-public/AB6AXuCf3e_shjn673uTpozYc1rKdis2Yt62emSRS4lD-jB-8tIZig7xg707JUenNPD4KDOaIS0Qj9Ynbger7lEKTV1OguR-xu_Q8dh-0aQl8jJMg4hkDYcNm717M_vp9GZXvk2-CckaoVaQW71C3P4oC10YgnLLGAAdqyoVXUH2qeTCyhQvSDoS3qI_pYzibcI5tTs22WBZniGsE0_cjpZMgeJBi1V3n65J99Iv_wZy3m9LejKDQxyzOJ5pf2-CU9B7MFn5fpaTuecW2JA")
];
