{-# OPTIONS_GHC -fno-warn-missing-signatures #-}
{-# LANGUAGE OverloadedStrings #-}

module ACME.PreCure.Textbook.StarDetective.Profiles where

import           ACME.PreCure.Index.Types

girls :: [Girl]
girls =
  [ mkGirl "Anna Akechi" "明智 あんな"
  , mkGirl "Mikuru Kobayashi" "小林 みくる"
  , mkGirl "Kurea Howa" "帆羽 くれあ"
  , mkGirl "Luluka Moria" "森亜るるか"
  ]

transformees :: [Transformee]
transformees =
  [ mkTransformee
      "Cure Answer"
      ""
      "キュアアンサー"
      ""
      introducesHerselfAs_Answer
  , mkTransformee
      "Cure Mystique"
      ""
      "キュアミスティック"
      ""
      introducesHerselfAs_Mystique
  , mkTransformee
      "Cure Eclair"
      ""
      "キュアエクレール"
      ""
      introducesHerselfAs_Eclair
  , mkTransformee
      "Cure Arcana"
      ""
      "キュアアルカナ"
      ""
      introducesHerselfAs_Arcana

  , mkTransformee
      "Cure Arcana Shadow"
      ""
      "キュアアルカナ・シャドウ"
      ""
      introducesHerselfAs_ArcanaShadow

  , mkTransformee
      "Cure Answer"
      "Star KiraRing Form"
      "キュアアンサー"
      variation_StarKiraRingForm
      introducesHerselfAs_Answer

  , mkTransformee
      "Cure Mystique"
      "Star KiraRing Form"
      "キュアミスティック"
      variation_StarKiraRingForm
      introducesHerselfAs_Mystique

  , mkTransformee
      "Cure Eclair"
      "Star KiraRing Form"
      "キュアエクレール"
      variation_StarKiraRingForm
      introducesHerselfAs_Eclair

  , mkTransformee
      "Cure Arcana"
      "Star KiraRing Form"
      "キュアアルカナ"
      variation_StarKiraRingForm
      introducesHerselfAs_Arcana
  ]

transformedGroups :: [TransformedGroup]
transformedGroups =
  [ mkTransformedGroup
    [ "CureAnswer"
    , "CureMystique"
    , "CureEclair"
    , "CureArcana"
    ]
    "Star Detective PreCure"
    ""
    starDetectivePrecure
    ""
  , mkTransformedGroup
    [ "CureAnswer_StarKiraRingForm"
    , "CureMystique_StarKiraRingForm"
    , "CureEclair_StarKiraRingForm"
    , "CureArcana_StarKiraRingForm"
    ]
    "Star Detective PreCure"
    "Star KiraRing Form"
    starDetectivePrecure
    starKiraRingForm
  ]

specialItems :: [SpecialItem]
specialItems =
  [ mkSpecialItem "Jewel Cure Watch" "ジュエルキュアウォッチ"

  , mkSpecialItem "Makoto Jewel Cure Answer Transformation" "マコトジュエル（キュアアンサー・変身）"
  , mkSpecialItem "Makoto Jewel Cure Mystique Transformation" "マコトジュエル（キュアミスティック・変身）"
  , mkSpecialItem "Makoto Jewel Cure Eclair Transformation" "マコトジュエル（キュアエクレール・変身）"
  , mkSpecialItem "Makoto Jewel Cure Arcana Transformation" "マコトジュエル（キュアアルカナ・変身）"
  , mkSpecialItem "Makoto Jewel Cure Arcana Shadow Transformation" "マコトジュエル（キュアアルカナ・シャドウ・変身）"

  , mkSpecialItem "Makoto Jewel Cure Answer Purification" "マコトジュエル（キュアアンサー・浄化）"
  , mkSpecialItem "Makoto Jewel Cure Mystique Purification" "マコトジュエル（キュアミスティック・浄化）"
  , mkSpecialItem "Makoto Jewel Cure Eclair Purification" "マコトジュエル（キュアエクレール・浄化）"
  , mkSpecialItem "Makoto Jewel Cure Arcana Purification" "マコトジュエル（キュアアルカナ・浄化）"

  , mkSpecialItem "Makoto Jewel Purification" "マコトジュエル（浄化）"

  , mkSpecialItem "Top Of Lily Fragrance" "トップオブリリーフレグランス"
  , mkSpecialItem "Shine Arcana Rod" "シャインアルカナロッド"

  , mkSpecialItem "Tear Arcana Rod" "ティアアルカナロッド"

  , mkSpecialItem "PreKit Mirror Loupe" "プリキットミラールーペ"

  , mkSpecialItem "Star KiraRing Brooch" "スターキラリングブローチ"
  , mkSpecialItem "Star KiraRing" "スターキラリング"
  ]

transformations :: [Transformation]
transformations =
  [ mkTransformation
    ["Anna", "Mikuru"]
    [ mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"]
    , mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]
    ]
    ["CureAnswer", "CureMystique"]
    [ open
    , jewelCureWatch
    , preCureWakeUpTime
    , sanMitsukeru
    , rokuMukiau
    , kyuKisekiNoFutari
    , kuruttoMawashiteKyuToNiKimeruyo
    , introducesHerselfAs_Answer
    , introducesHerselfAs_Mystique
    , starDetectivePrecure
    , watashiNoKotaeMiseteAgeru
    ]

  , mkTransformation
    ["Mikuru", "Anna"]
    [ mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]
    , mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"]
    ]
    ["CureMystique", "CureAnswer"]
    [ open
    , jewelCureWatch
    , preCureWakeUpTime
    , sanMitsukeru
    , rokuMukiau
    , kyuKisekiNoFutari
    , kuruttoMawashiteKyuToNiKimeruyo
    , introducesHerselfAs_Answer
    , introducesHerselfAs_Mystique
    , starDetectivePrecure
    , watashiNoKotaeMiseteAgemasu
    ]

  , mkTransformation
    ["Kurea"]
    [mkIA "TopOfLilyFragrance" ["MakotoJewelCureEclairTransformation"]]
    ["CureEclair"]
    [ open
    , topOfLilyFragrance
    , preCureWakeUpTime
    , floralSpin
    , bloom
    , introducesHerselfAs_Eclair
    , watashiNoKotaeShimeshimashou
    ]

  , mkTransformation
    ["Luluka"]
    [mkIA "ShineArcanaRod" ["MakotoJewelCureArcanaTransformation"]]
    ["CureArcana"]
    [ open
    , shineArcanaRod
    , preCureWakeUpTime
    , kagayakinasaiJunpakuNi
    , flowerTap
    , introducesHerselfAs_Arcana
    , watashiNoKotaeShimeshimasu
    ]

  , mkTransformation
    ["Luluka"]
    [mkIA "TearArcanaRod" ["MakotoJewelCureArcanaShadowTransformation"]]
    ["CureArcanaShadow"]
    [ open
    , tearArcanaRod
    , shuffle
    , reverse_
    , introducesHerselfAs_ArcanaShadow
    , saaMeikyuHeIzanaimashou
    ]

  , mkTransformation
    ["Anna", "Mikuru", "Kurea", "Luluka"]
    [ mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"]
    , mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]
    , mkIA "TopOfLilyFragrance" ["MakotoJewelCureEclairTransformation"]
    , mkIA "ShineArcanaRod" ["MakotoJewelCureArcanaTransformation"]
    ]
    ["CureAnswer", "CureMystique", "CureEclair", "CureArcana"]
    [ open
    , jewelCureWatch
    , topOfLilyFragrance
    , shineArcanaRod
    , preCureWakeUpTime
    , sanMitsukeru
    , floralSpin
    , flowerTap
    , introducesHerselfAs_Answer
    , introducesHerselfAs_Mystique
    , introducesHerselfAs_Eclair
    , introducesHerselfAs_Arcana
    , starDetectivePrecure
    , watashiNoKotaeMiseteAgeru
    ]

  , mkTransformation
    ["Luluka", "Anna", "Mikuru", "Kurea"]
    [ mkIA "ShineArcanaRod" ["MakotoJewelCureArcanaTransformation"]
    , mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"]
    , mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]
    , mkIA "TopOfLilyFragrance" ["MakotoJewelCureEclairTransformation"]
    ]
    ["CureArcana", "CureAnswer", "CureMystique", "CureEclair"]
    [ open
    , jewelCureWatch
    , topOfLilyFragrance
    , shineArcanaRod
    , preCureWakeUpTime
    , sanMitsukeru
    , floralSpin
    , flowerTap
    , introducesHerselfAs_Answer
    , introducesHerselfAs_Mystique
    , introducesHerselfAs_Eclair
    , introducesHerselfAs_Arcana
    , starDetectivePrecure
    , watashiNoKotaeShimeshimasu
    ]

  , mkTransformation
    ["CureArcana", "CureAnswer", "CureMystique", "CureEclair"]
    [mkIA "ShineArcanaRod" ["MakotoJewelPurification"], mkIA "StarKiraRingBrooch" ["StarKiraRing"]]
    ["CureArcana_StarKiraRingForm", "CureAnswer_StarKiraRingForm", "CureMystique_StarKiraRingForm", "CureEclair_StarKiraRingForm"]
    ( starDetectiveFirstHalf
      ++
        [ kotae
        , shinpi
        , kirameki
        , himitsu
        , variation_StarKiraRingForm ++ "！"
        ])
  ]
 where
  jewelCureWatch = "ジュエルキュアウォッチ！"
  topOfLilyFragrance = "トップオブリリーフレグランス！"
  shineArcanaRod = "シャインアルカナロッド！"
  tearArcanaRod = "ティアアルカナロッド！"
  preCureWakeUpTime = "プリキュア、ウェイクアップタイム！"
  sanMitsukeru = "サン！見つける！"
  rokuMukiau = "ロク！向き合う！"
  kyuKisekiNoFutari = "キュー！奇跡のふたり！"
  kuruttoMawashiteKyuToNiKimeruyo = "クルッと回して、キュートに決めるよ！"
  floralSpin = "フローラルスピン！"
  bloom = "ブルーム！"
  kagayakinasaiJunpakuNi = "輝きなさい、純白に！"
  flowerTap = "フラワータップ！"
  shuffle = "シャッフル！"
  reverse_ = "リバース！"
  saaMeikyuHeIzanaimashou = "さあ、迷宮へ誘いましょう。"
  watashiNoKotaeMiseteAgeru = "私の答え、見せてあげる！"
  watashiNoKotaeMiseteAgemasu = "私の答え、見せてあげます！"
  watashiNoKotaeShimeshimasu = "私の答え、示します"
  watashiNoKotaeShimeshimashou = "私の答え、示しましょう。"
  kotae = "答え！"
  shinpi = "神秘！"
  kirameki = "きらめき！"
  himitsu = "秘密！"


nonItemPurifications :: [NonItemPurification]
nonItemPurifications =
  [mkNonItemPurification ["CureEclair"] ["きらめきタイム！"]]


purifications :: [Purification]
purifications =
  [ mkPurification
    ["CureAnswer"]
    [mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"]]
    ["アンサーアターック！"]
  , mkPurification
    ["CureMystique"]
    [mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]]
    ["ミスティックリフレクション！"]
  , mkPurification
    ["CureEclair"]
    ["PreKitMirrorLoupe"]
    ["エクレールイリュージョン！"]
  , mkPurification
    ["CureArcana"]
    ["ShineArcanaRod"]
    ["アルカナスターシャイン！"]
  , mkPurification
    ["CureArcanaShadow"]
    ["TearArcanaRod"]
    ["アルカナスターレイン"]
  , mkPurification
    ["CureArcana"]
    ["ShineArcanaRod", "TearArcanaRod"]
    ["アルカナスターダストレイ！"]

  , mkPurification
    ["CureAnswer", "CureMystique"]
    [mkIA "JewelCureWatch" ["MakotoJewelCureAnswerTransformation"], mkIA "JewelCureWatch" ["MakotoJewelCureMystiqueTransformation"]]
    [ "これが私たちの！"
    , "アンサーだ！"
    , kyuattoKaiketsu
    , han_nin_da
    ]

  , mkPurification
    ["CureAnswer"]
    [mkIA "PreKitMirrorLoupe" ["MakotoJewelCureAnswerPurification"]]
    [ open
    , preKitMirrorLoupe
    , pochitan
    , pocchi
    , makotoJewel
    , "キュアアンサー" ++ gaKaiketsu
    , "プリキュア！アンサーはなまるソード！"
    , ha_
    , kyuattoKaiketsu
    , han_nin_da
    ]
  , mkPurification
    ["CureMystique"]
    [mkIA "PreKitMirrorLoupe" ["MakotoJewelCureMystiquePurification"]]
    [ open
    , preKitMirrorLoupe
    , pochitan
    , pocchi
    , makotoJewel
    , "キュアミスティック" ++ gaKaiketsu
    , "プリキュア！ミスティックストライク！"
    , ha_
    , kyuattoKaiketsu
    , han_nin_da
    ]
  , mkPurification
    ["CureEclair"]
    [mkIA "PreKitMirrorLoupe" ["MakotoJewelCureEclairPurification"]]
    [ open
    , preKitMirrorLoupe
    , shushutan
    , shusshu
    , makotoJewel
    , "キュアエクレール" ++ gaKaiketsu
    , yuugani
    , habataki
    , nazoWoToku_
    , koreGaWatashiNoAnswerYo
    , "プリキュア！フライング・インフィニティ！"
    , kyuattoKaiketsu
    , han_nin_da
    ]
  , mkPurification
    ["CureArcana"]
    [mkIA "PreKitMirrorLoupe" ["MakotoJewelCureMystiquePurification"]]
    [ mashutan
    , mashu_
    , makotoJewel
    , "キュアアルカナ" ++ gaKaiketsu
    , koreGaWatashiNoAnswer
    , "プリキュア！アルカナホワイトリリー！"
    , kyuattoKaiketsu
    , han_nin_da
    ]

  , mkPurification
    ["CureAnswer", "CureMystique"]
    [ mkIA "PreKitMirrorLoupe" ["MakotoJewelCureAnswerPurification"]
    , mkIA "PreKitMirrorLoupe" ["MakotoJewelCureMystiquePurification"]]
    [ open
    , preKitMirrorLoupe
    , pochitan
    , pocchi
    , makotoJewel
    , mite
    , kanjite
    , nazoWoToku
    , "これが！私たちの！アンサーだ！"
    , "プリキュア！フライング・スペクトル！"
    , kyuattoKaiketsu
    , han_nin_da
    ]

  , mkPurification
    ["CureArcana", "CureAnswer", "CureMystique", "CureEclair"]
    [mkIA "ShineArcanaRod" ["MakotoJewelPurification"]]
    (starDetectiveFirstHalf ++ starDetectiveSecondHalf)

  , mkPurification
    ["CureArcana_StarKiraRingForm", "CureAnswer_StarKiraRingForm", "CureMystique_StarKiraRingForm", "CureEclair_StarKiraRingForm"]
    [mkIA "ShineArcanaRod" ["MakotoJewelPurification"]]
    starDetectiveSecondHalf
  ]
 where
  preKitMirrorLoupe = "プリキットミラールーペ！"
  pochitan = "ポチタン！"
  pocchi = "（ポッチ～！）"
  shushutan = "シュシュタン！"
  shusshu = "（シュッシュ～！）"
  mashutan = "マシュタン！"
  mashu_ = "（マシュ～！）"
  makotoJewel = "マコトジュエル！"
  gaKaiketsu = "が解決！"
  ha_ = "はーっ！"
  mite = "見て！"
  kanjite = "感じて！"
  yuugani = "優雅に、"
  habataki = "羽ばたき、"
  nazoWoToku = "謎を解く！"
  nazoWoToku_ = "謎を解く。"
  koreGaWatashiNoAnswerYo = "これが私のアンサーよ。"
  koreGaWatashiNoAnswer = "これが私のアンサー！"
  kyuattoKaiketsu = "キュアット解決！"
  han_nin_da = "（ハン... ニン... ダ...）"

  starDetectiveSecondHalf :: [String]
  starDetectiveSecondHalf =
    [ "プリキュア！スターディテクティブ！"
    , kyuattoKaiketsu
    , han_nin_da
    ]


open :: String
open = "オープン！"

-- https://www.youtube.com/watch?v=ANZ2qYtKdMA
introducesHerselfAs_Answer :: String
introducesHerselfAs_Answer = "どんな謎でもはなまる解決！ 名探偵キュアアンサー！"

-- https://www.youtube.com/watch?v=ANZ2qYtKdMA
introducesHerselfAs_Mystique :: String
introducesHerselfAs_Mystique = "重ねた推理で笑顔でジャンプ！ 名探偵キュアミスティック！"

introducesHerselfAs_Eclair :: String
introducesHerselfAs_Eclair = "解き放て！内なる真実の香り！ 名探偵キュアエクレール！"

introducesHerselfAs_Arcana :: String
introducesHerselfAs_Arcana = "真実を照らす白き光！ 名探偵キュアアルカナ！"

introducesHerselfAs_ArcanaShadow :: String
introducesHerselfAs_ArcanaShadow = "神秘と秘密で包み込む キュアアルカナ・シャドウ"

starDetectivePrecure :: String
starDetectivePrecure = "名探偵プリキュア！"

variation_StarKiraRingForm :: String
variation_StarKiraRingForm = "スターキラリングフォーム"


starDetectiveFirstHalf :: [String]
starDetectiveFirstHalf =
  [ minna
  , makotoJewel
  , answer
  , mystique
  , eclair
  , open
  , koreGaWatashiTachiNoAnswer
  ]
 where
  minna = "みんな！"
  makotoJewel = "（マコトジュエル！）"
  answer = "アンサー、"
  mystique = "ミスティック、"
  eclair = "エクレール！"
  koreGaWatashiTachiNoAnswer = "これが、私たちのアンサー！"

starKiraRingForm :: String
starKiraRingForm = "スターキラリングフォーム"
