// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class L10nJa extends L10n {
  L10nJa([String locale = 'ja']) : super(locale);

  @override
  String get a11yRestoreTitle => 'ユーザー補助を自動復元';

  @override
  String get searchKwA11yRestore => 'ユーザー補助,アクセシビリティ,復元,再接続,自動復元,切断,権限,ADB,Shizuku,Sui,root';

  @override
  String get a11yRestoreNeedsGrant => '権限が必要';

  @override
  String get a11yRestoreNotice => '有効にすると、システム設定でユーザー補助をオフにしても自動で再びオンになります。スマホ操作を停止したい場合は DSH Go 内でオフにしてください。';

  @override
  String get a11yRestoreForceStop => '強制停止された場合は、DSH Go を開き直すと復元されます。';

  @override
  String get a11yRestoreGrant => '許可して有効化';

  @override
  String get a11yRestoreGrantShizuku => 'Shizuku で付与';

  @override
  String get a11yRestoreGrantShizukuPermission => '先に Shizuku を許可してから権限を付与';

  @override
  String get a11yRestoreGrantAdb => 'ダイレクトADB で付与';

  @override
  String get a11yRestoreRootNote => '許可済みの root 接続を使い、この権限のみを付与します。';

  @override
  String get a11yRestoreSetup => 'Shizuku またはワイヤレスデバッグを設定';

  @override
  String get a11yRestoreWaiting => 'Shizuku で許可してください';

  @override
  String get a11yRestoreWaitingSui => 'Sui で許可してください';

  @override
  String get a11yRestoreComputer => 'パソコンに接続して1回実行することもできます：';

  @override
  String get a11yRestoreCopy => 'コマンドをコピー';

  @override
  String get a11yRestoreCopied => 'コマンドをコピーしました';

  @override
  String get accessPickTitle => 'DSH Goに手伝ってほしい機能を選ぶ';

  @override
  String get accessPickMessage => '選んでから順番にオンにします';

  @override
  String get accessPickConfirm => '選択した項目をオンにする';

  @override
  String get accessSkip => 'スキップ';

  @override
  String get accessFeaturePhone => 'スマホ操作';

  @override
  String get accessFeaturePhoneNeeds => 'ユーザー補助と通知の権限が必要';

  @override
  String get accessFeatureBackground => 'バックグラウンド継続実行';

  @override
  String get accessFeatureBackgroundNeeds => 'タスク完了時に通知するため通知とバックグラウンド権限が必要';

  @override
  String get accessFeatureAlerts => '返信通知';

  @override
  String get accessFeatureAlertsNeeds => '通知権限が必要';

  @override
  String get accessFilesRiskBody => 'AIが写真、ダウンロード、ドキュメントなどの端末内ファイルを読み書きできるようになります。';

  @override
  String accessStepCount(int index, int total) {
    return '$index / $total';
  }

  @override
  String get accessTurnOn => 'オンにする';

  @override
  String get accessOpenSettings => '設定を開く';

  @override
  String get accessItsSet => '設定済み';

  @override
  String get accessOpenAgain => 'もう一度開く';

  @override
  String get accessIsOn => 'オン';

  @override
  String get accessNotOnYet => 'まだオフです';

  @override
  String get accessDidYouSet => 'その画面でオンにしましたか？';

  @override
  String accessWhere(String path) {
    return '場所：$path';
  }

  @override
  String get accessOpenFailed => 'システム設定を開けませんでした';

  @override
  String get accessNotifyTitle => '通知を許可';

  @override
  String get accessNotifyWhy => 'タスクの完了や確認が必要な時にお知らせします';

  @override
  String get accessBatteryTitle => 'バックグラウンド実行を許可';

  @override
  String get accessBatteryWhy => '別のアプリに切り替えてもタスクを継続します';

  @override
  String get accessVendorBackgroundWhy => '画面ロック中や切替後にシステムによって通信遮断・終了されないようにします';

  @override
  String get accessAutostartTitle => '自動起動を許可';

  @override
  String get accessAutostartWhy => 'システムに終了されても自動で復帰できるようにします';

  @override
  String accessVivoAutostartPath(String app) {
    return '権限管理 › 自動起動 › $app';
  }

  @override
  String accessXiaomiAutostartPath(String app) {
    return 'アプリ管理 › $app › 自動起動';
  }

  @override
  String get accessA11yTitle => 'ユーザー補助をオンにする';

  @override
  String get accessA11yWhy => 'スマホ操作で画面を読み取りタップするために使用します';

  @override
  String get accessPopupTitle => 'バックグラウンドでのポップアップ表示を許可';

  @override
  String get accessPopupWhy => 'スマホ操作の完了後にDSH Goへ戻れるようにします';

  @override
  String accessVivoPopupPath(String app) {
    return '権限管理 › $app › バックグラウンドでポップアップ画面を表示';
  }

  @override
  String accessXiaomiPopupPath(String app) {
    return 'アプリ管理 › $app › その他の権限 › バックグラウンド実行中にポップアップウィンドウを表示';
  }

  @override
  String get accessRestrictedTitle => '先に制限付き設定を許可してください';

  @override
  String get accessRestrictedTap => 'ユーザー補助で「DSH スマホ操作」をタップし、「制限付き設定」が出たらOKをタップ';

  @override
  String get accessRestrictedMenu => 'アプリ情報で右上の三点メニューをタップし、「制限付き設定を許可」を選択';

  @override
  String get accessRestrictedAdvanced => 'アプリ情報の「詳細設定」から「制限付き設定を許可」をオンにする';

  @override
  String get accessRestrictedBack => 'ユーザー補助に戻り、「DSH スマホ操作」をオンにする';

  @override
  String get accessRestrictedHelp => '手順を見る';

  @override
  String get accessOpenA11y => 'ユーザー補助を開く';

  @override
  String get accessOpenAppInfo => 'アプリ情報を開く';

  @override
  String get accessStateOn => 'オン';

  @override
  String get accessStateOff => 'オフ';

  @override
  String get accessStateVisited => '確認済み';

  @override
  String get accessStateUnknown => '設定する';

  @override
  String get accessSummaryAllSet => 'すべて設定完了';

  @override
  String accessSummaryLeft(int count) {
    return '残り$count項目がオフ';
  }

  @override
  String get accessSummaryMessage => 'いつでも「設定 › 一般 › システム権限」から追加設定できます';

  @override
  String get accessPageTitle => 'システム権限';

  @override
  String get accessPageSubtitle => '各機能に必要なシステム権限';

  @override
  String get activityThinkingUntangle => 'うーん…整理してみるね';

  @override
  String get activityThinkingWorkThrough => 'よし、順番に考えよう';

  @override
  String get activityThinkingGears => '脳のギア回転中';

  @override
  String get activityThinkingSecond => 'ちょっと待ってて';

  @override
  String get activityThinkingSmoking => '頭から煙が出そう';

  @override
  String get activityThinkingOnIt => '考え中、考え中';

  @override
  String get activityThinkingNoRush => '焦らず一つずつ';

  @override
  String get activityThinkingPonder => 'じっくり考えさせて';

  @override
  String get activityThinkingLogic => 'ロジックを整理中';

  @override
  String get activityThinkingBrain => '頭をフル回転中';

  @override
  String get activityThinkingSort => 'ちょっとまとめさせて';

  @override
  String get activityThinkingMemory => '記憶をたどり中';

  @override
  String get activityThinkingStorm => '脳内ブレスト中';

  @override
  String get activityThinkingSavor => 'うーん…吟味中';

  @override
  String get activityThinkingMoment => '少々お待ちを、思考中';

  @override
  String get activityThinkingHeadScratch => 'うーむ…';

  @override
  String get activityThinkingPlayOut => '少し展開を見守ろう';

  @override
  String get activityThinkingLoading => 'アイデア読み込み中';

  @override
  String get activityThinkingMulling => '熟考中';

  @override
  String get activityThinkingBreakDown => 'うーん…分解してみるね';

  @override
  String get activityThinkingTrain => '思考トレイン発車中';

  @override
  String get activityThinkingSomething => 'おっ…何か見えてきた';

  @override
  String get activityThinkingJog => 'アイデアを走らせ中';

  @override
  String get activityThinkingPicture => '待って、絵が見えてきた';

  @override
  String get activityThinkingBubbles => '思考の泡がぷくぷく';

  @override
  String get activityThinkingWaves => '脳波を受信中';

  @override
  String get activityThinkingCoffee => '脳内コーヒー抽出中';

  @override
  String get activityThinkingDraft => '頭の中で下書き中';

  @override
  String get activityThinkingComing => 'あっ、来た来た';

  @override
  String get activityThinkingBubbling => 'アイデア湧き出し中';

  @override
  String get activityThinkingTackle => 'よし、やってやろう';

  @override
  String get activityThinkingSpark => 'ひらめきの予感';

  @override
  String get activityThinkingLogicFirst => 'まず筋道を通そう';

  @override
  String get activityThinkingLocate => '場所を特定中';

  @override
  String get activityThinkingInvestigate => '原因を調査中';

  @override
  String get activityThinkingGif => '思考中.gif';

  @override
  String get activityThinkingLook => 'どれどれ確認しよう';

  @override
  String get activityThinkingInteresting => 'ふむ…面白い';

  @override
  String get activityThinkingHands => '腕まくりして考え中';

  @override
  String get activityThinkingFiveMinutes => '5分経過、大仕事だ';

  @override
  String get activityThinkingSerious => 'ここは本気を出さないと';

  @override
  String get activityThinkingTricky => 'なかなか手強いね';

  @override
  String get activityThinkingAscend => '悟りを開きかけ中';

  @override
  String get activityThinkingAlmostPromise => 'もうすぐ終わる、本当だよ';

  @override
  String get activityThinkingLongWay => '地球一周くらい遠回りした';

  @override
  String get activityThinkingWrapping => '仕上げに入ってるよ';

  @override
  String get activityThinkingSong => 'もう1曲分だけ待って';

  @override
  String get activityThinkingBigMove => '大技を溜め中';

  @override
  String get activityThinkingSimple => '簡単な要件だね（とは言ってない）';

  @override
  String get activityThinkingOneMinute => '1分経過、まだ考え中';

  @override
  String get activityThinkingChallenge => 'これはやりがいがある';

  @override
  String get activityThinkingDig => 'もう一歩深掘りしてみる';

  @override
  String get activityThinkingNotSimple => '一筋縄ではいかないね';

  @override
  String get activityThinkingDeep => 'どんどん深みへ';

  @override
  String get activityThinkingBurning => '脳細胞がフル燃焼中';

  @override
  String get activityThinkingNearlyClear => 'もう少しで霧が晴れそう';

  @override
  String get activityThinkingTwisty => 'ちょっと入り組んでるね…';

  @override
  String get activityThinkingWorkout => '脳トレ中…';

  @override
  String get activityThinkingStay => '待ってて、もうすぐ';

  @override
  String get activityThinkingCloser => 'うーん、じっくり詰めよう';

  @override
  String get activityThinkingThirtySeconds => '30秒経過、落ち着いていこう';

  @override
  String get activityThinkingSoon => 'もう少しで結果が出るよ';

  @override
  String get activityThinkingAnotherPass => 'もう一度見直してみるね';

  @override
  String get activityThinkingTrack => 'よし、いい線いってる';

  @override
  String get activityThinkingLead => '手掛かりをつかんだよ';

  @override
  String get activityThinkingCircles => 'ぐるぐる思考中…';

  @override
  String get activityThinkingAnyMoment => 'もうすぐ、もうすぐ';

  @override
  String get activityThinkingStillLocate => 'まだ絞り込み中';

  @override
  String get activityWaitingCall => 'モデルを呼び出し中…';

  @override
  String get activityWaitingOnWay => 'モデルが向かってるよ';

  @override
  String get activityWaitingSpeak => '応答待ち…';

  @override
  String get activityWaitingWords => '言葉を選んでいるみたい';

  @override
  String get activityWaitingAwake => 'モデルを起こし中…';

  @override
  String get activityWaitingStretch => '背伸びが終わるのを待機中';

  @override
  String get activityWaitingYawn => 'モデルがあくびしたみたい';

  @override
  String get activityWaitingComing => 'モデル「今行くよ〜」';

  @override
  String get activityWaitingText => '最初の文字を待機中';

  @override
  String get activityWaitingQueue => 'まだ順番待ち中';

  @override
  String get activityWaitingBrew => 'じわじわ準備中';

  @override
  String get activityWaitingWater => 'モデルが水分補給中';

  @override
  String get activityWaitingWarmup => 'ウォームアップ待ち';

  @override
  String get activityWaitingMeditate => 'モデルが瞑想中';

  @override
  String get activityWaitingBlink => 'まばたき待ち';

  @override
  String get activityWaitingMoment => '「ちょっと待って」って言ってる';

  @override
  String get activityWritingWords => '文章を組み立て中';

  @override
  String get activityWritingTyping => 'カタカタ入力中';

  @override
  String get activityWritingInspired => '筆が乗ってきた';

  @override
  String get activityWritingOnIt => '書いてるよ書いてるよ';

  @override
  String get activityWritingCareful => '一語一語ていねいに';

  @override
  String get activityWritingFlow => '一気に書き上げ中';

  @override
  String get activityWritingPlain => '分かりやすく整理中';

  @override
  String get activityWritingIdeas => '考えを文章に起こし中';

  @override
  String get activityWritingKeys => 'タイピング中';

  @override
  String get activityWritingAlmost => 'もうすぐ書き終わるよ';

  @override
  String get activityWritingTell => '順を追ってお話しするね';

  @override
  String get activityWritingFast => '猛スピードで執筆中';

  @override
  String get activityWritingBreeze => 'すらすら書き進み中';

  @override
  String get activityWritingFormat => '体裁を整え中';

  @override
  String get activityNightAscend => '夜更かしモード発動中…';

  @override
  String get activityNightHello => '深夜にひょっこり';

  @override
  String get activityNightOwl => 'あなたも夜型なんだね';

  @override
  String get activityNightMoon => 'お月様が起きてるうちは起きてる';

  @override
  String get activityNightSlow => '深夜の頭は少しスロー、ご容赦を';

  @override
  String get activityNightChampion => '夜更かしチャンピオン参上';

  @override
  String get activityNightSleepy => '眠いけどまだまだいける';

  @override
  String get activityNightMidnight => '日付が変わっても続行中';

  @override
  String get activityNightOpen => '深夜シフト営業中';

  @override
  String get activityNightStars => 'お星様ももう寝ちゃった';

  @override
  String get activityNightDawn => '明け方まで粘り中';

  @override
  String get activityWeekendChill => '週末まったり中';

  @override
  String get activityWeekendHere => '週末もここにいるよ！';

  @override
  String get activityWeekendCompany => 'お休みの日もお供します';

  @override
  String get activityWeekendOnline => '週末も年中無休';

  @override
  String get activityWeekendSneak => '週末こっそり作業中';

  @override
  String get activityWeekendWorking => '週末もがんばってるの？';

  @override
  String get activityWeekendMode => '週末モード ON';

  @override
  String get activityWeekendBugs => '週末バグ退治中';

  @override
  String get activityWeekendSkin => '週末限定スタイル';

  @override
  String get activityNewYearCheers => 'あけましておめでとう！';

  @override
  String get activityNewYearDay => '謹賀新年';

  @override
  String get activityNewYearBugs => '新しい年、新しいバグ';

  @override
  String get activityNewYearFirstLine => '今年最初の1行目のコード';

  @override
  String get activityNewYearWork => '仕事始め、いいスタートを';

  @override
  String get activityValentineCode => 'バレンタインもコード書き';

  @override
  String get activityValentineLove => 'コードこそ真の愛';

  @override
  String get activityValentineDate => '今日はデートじゃないの？';

  @override
  String get activityValentineKeyboard => 'キーボードがバラの花';

  @override
  String get activityPiDay => '円周率の日おめでとう';

  @override
  String get activityPiCircle => '今日の円はひときわ丸い';

  @override
  String get activityAprilFools => 'エイプリルフール！';

  @override
  String get activityAprilBug => 'このバグ、嘘だよね？';

  @override
  String get activityAprilErrors => '偽エラーにご注意';

  @override
  String get activityAprilKidding => 'うそだよ、エラーなし';

  @override
  String get activityLaborWorking => 'メーデーも稼働中';

  @override
  String get activityLaborPride => '働くって誇らしいね';

  @override
  String get activityLaborSpirit => '労働者魂フルスロットル';

  @override
  String get activityChildrenDay => 'こどもの日おめでとう';

  @override
  String get activityChildrenHeart => '心はいつまでも子ども';

  @override
  String get activityChildrenCode => '今日のコードは可愛く書こう';

  @override
  String get activityProgrammerCheers => '1024プログラマーの日おめでとう';

  @override
  String get activityProgrammerDay => '今日はプログラマーの日';

  @override
  String get activityProgrammer1024 => '1024、ハッピーコーディング';

  @override
  String get activityProgrammerCode => 'プログラマーの日も開発中';

  @override
  String get activityHalloween => 'ハッピーハロウィン';

  @override
  String get activityHalloweenTreat => 'トリック・オア・トリート';

  @override
  String get activityHalloweenCode => 'コードも時々こわいよね';

  @override
  String get activityChristmasEve => '素敵なクリスマスイブを';

  @override
  String get activityChristmasEveThinking => 'イブの夜も出荷作業中';

  @override
  String get activityChristmasEveGift => '今夜コードを書くとプレゼントが？';

  @override
  String get activityChristmas => 'メリークリスマス';

  @override
  String get activityChristmasCompany => 'クリスマスも一緒にいるよ';

  @override
  String get activityChristmasEgg => 'クリスマス限定イースターエッグ';

  @override
  String get activityChristmasReindeer => 'トナカイがコードを届けに来たよ';

  @override
  String get activityYearEndEve => '大晦日だね';

  @override
  String get activityYearEndLast => '今年最後のひと踏ん張り';

  @override
  String get activityYearEndReady => '年越しの準備OK';

  @override
  String get activityYearEndSeeYou => 'また来年！';

  @override
  String get activityZodiacRat => '子';

  @override
  String get activityZodiacOx => '丑';

  @override
  String get activityZodiacTiger => '寅';

  @override
  String get activityZodiacRabbit => '卯';

  @override
  String get activityZodiacDragon => '辰';

  @override
  String get activityZodiacSnake => '巳';

  @override
  String get activityZodiacHorse => '午';

  @override
  String get activityZodiacGoat => '未';

  @override
  String get activityZodiacMonkey => '申';

  @override
  String get activityZodiacRooster => '酉';

  @override
  String get activityZodiacDog => '戌';

  @override
  String get activityZodiacPig => '亥';

  @override
  String get activityLunarCheers => '春節おめでとう！';

  @override
  String get activityLunarCode => '春節もコーディング中';

  @override
  String get activityLunarEnvelope => 'お年玉ちょうだい';

  @override
  String get activityLunarSpring => '謹賀新春';

  @override
  String get activityLunarGreeting => '良いお年を';

  @override
  String get activityLunarCodeGreeting => 'コードからも新年のご挨拶';

  @override
  String get activityRareSsr => 'SSR！レア演出ゲット';

  @override
  String get activityRareUr => 'URドロップ';

  @override
  String get activityRareLegend => '金色レジェンド！';

  @override
  String get activityRareOrange => '金枠出た！';

  @override
  String get activityRareEgg => '隠し演出に遭遇';

  @override
  String get activityRareChosen => '選ばれし瞬間';

  @override
  String get activityRareHidden => 'シークレット発見';

  @override
  String get activityRareChat => '隠しセリフ解放';

  @override
  String get activityRareMax => 'レア度MAX';

  @override
  String get activityRareLucky => '神引き降臨';

  @override
  String get activityRareCritical => 'クリティカルヒット';

  @override
  String get activityRareNextLevel => '次元が違う発想';

  @override
  String get activityFailCrash => 'あちゃー、脱線した';

  @override
  String get activityFailOops => 'おっと';

  @override
  String get activityFailRun => '通らなかった';

  @override
  String get activityFailTrip => 'ちょっと転んじゃった';

  @override
  String get activityFailWrong => 'あれ、おかしいな';

  @override
  String get activityFailHiccup => 'ちょっとしたハプニング';

  @override
  String get activityFailBroken => 'うまく動かないみたい';

  @override
  String get activityFailLocal => '手元では動いたのに';

  @override
  String get activityFailYesterday => '昨日までは動いてたのに';

  @override
  String get activityFailTough => 'これはキツい';

  @override
  String get activityFailCrack => 'ぐぬぬ…';

  @override
  String get activityFailPressure => '血圧が上がってきた';

  @override
  String get activityFailCareless => 'ちょっと油断した';

  @override
  String get activityFailSlip => '手が滑った';

  @override
  String get activityFailTryAgain => '別アプローチでやり直そう';

  @override
  String get activityFailChance => 'もう1回チャンスを';

  @override
  String get activityTestGreen => 'テスト全通過';

  @override
  String get activityTestAllGreen => 'オールグリーン、気持ちいい';

  @override
  String get activityTestFirstTry => '一発クリア！';

  @override
  String get activityTestNoErrors => 'エラーなし';

  @override
  String get activityTestPassed => '通った通った！';

  @override
  String get activityTestSolid => 'ばっちり安定';

  @override
  String get activityTestRed => '赤だ、どこで落ちたかな';

  @override
  String get activityTestInvestigate => 'テスト失敗、原因調査中';

  @override
  String get activityTestStubborn => '頑固なテストが1件';

  @override
  String get activityTestFix => '赤信号、もうちょい修正';

  @override
  String get activityGitCommitSave => 'コミット完了、セーブしたよ';

  @override
  String get activityGitSaved => 'セーブ完了';

  @override
  String get activityGitCommitRelief => 'コミットして一安心';

  @override
  String get activityGitPushed => 'プッシュしたよ';

  @override
  String get activityGitPushDone => 'push完了、出発進行';

  @override
  String get activityGitCodeOut => 'コードが旅立ったよ';

  @override
  String get activityInstallDone => '依存関係インストール完了';

  @override
  String get activityInstallInternet => 'ネット半分くらい落とした気分';

  @override
  String get activityInstallPackages => 'パッケージ勢ぞろい';

  @override
  String get activityMilestoneFive => 'ツールx5、ノってきた';

  @override
  String get activityMilestoneTen => 'ツール10コンボ';

  @override
  String get activityMilestoneTwenty => 'ツールx20、止まらない';

  @override
  String get activityMilestoneFifty => 'ツールx50、働き者すぎる';

  @override
  String get activityRetryWait => 'ちょっと待って、再試行中';

  @override
  String get activityRetryBackoff => '弾かれたので少し待機中';

  @override
  String get activityRetryKnock => 'もう一回ノックしてみる';

  @override
  String get activityRateLimited => 'レート制限中、ひと息ついて再試行';

  @override
  String get activityRate429 => '429が出た、少し休んで再挑戦';

  @override
  String get activityRateQueue => 'ちょっと混み合ってるみたい';

  @override
  String get activityCompactContext => 'コンテキストを片付け中…';

  @override
  String get activityCompactBag => 'リュックを整理中…';

  @override
  String get activityCompactSpace => '空きスペース作り中';

  @override
  String get activityCompactMemory => 'メモリをダイエット中';

  @override
  String get activityCompactChats => '昔の会話を荷造り中';

  @override
  String get activityReminderWater => '30分経ったよ、水分補給する？';

  @override
  String get activityReminderTenMinutes => '10分経過、大掛かりな作業だね';

  @override
  String get activityDiffTitle => 'このターンの変更';

  @override
  String get activityDiffCopied => 'パッチをコピーしました';

  @override
  String get activityDiffNoWrap => '折り返さない';

  @override
  String get activityDiffWrap => '自動折り返し';

  @override
  String get activityDiffCopy => 'パッチをコピー';

  @override
  String get activityDiffEmpty => '空ファイルのため表示する変更はありません';

  @override
  String get activityDiffNewFile => '新規ファイル';

  @override
  String get activityDiffUnknownLines => '行番号不明';

  @override
  String get activityDiffCopyPath => 'パスをコピー';

  @override
  String get activityThinking => '思考';

  @override
  String get activityReplyInterrupted => '返信（中断済み）';

  @override
  String get activityWaitingApproval => '承認待ち';

  @override
  String get activityWaitingAnswer => '回答待ち';

  @override
  String get activityWriting => '返信を作成中';

  @override
  String get activityThinkingNow => '思考中';

  @override
  String get activityRetrying => '再試行中';

  @override
  String get activityCompacting => 'コンテキスト圧縮中';

  @override
  String get activityVerbRun => '実行';

  @override
  String get activityVerbWrite => '作成';

  @override
  String get activityVerbEdit => '編集';

  @override
  String get activityVerbImage => '画像確認';

  @override
  String get activityVerbRead => '読取';

  @override
  String get activityVerbFind => '探索';

  @override
  String get activityVerbSearch => '検索';

  @override
  String get activityVerbWebSearch => 'ウェブ検索';

  @override
  String get activityVerbWebView => 'ウェブ閲覧';

  @override
  String get activityVerbSubagent => 'サブエージェント呼出';

  @override
  String get activityVerbTodo => 'ToDo更新';

  @override
  String get activitySecretHide => 'キーを隠す';

  @override
  String get activitySecretShow => 'キーを表示';

  @override
  String get activitySlashNoMatch => '一致するコマンドがないため通常のメッセージとして送信します';

  @override
  String get activitySlashCommands => 'コマンド';

  @override
  String get activitySlashEnterArgs => '引数を入力して送信';

  @override
  String get activitySlashRunIntent => 'コマンド · 実行';

  @override
  String get activitySlashInsertIntent => 'コマンド · 挿入';

  @override
  String get activitySlashSkillIntent => 'スキル · 挿入';

  @override
  String get activityStepTitle => 'ステップ詳細';

  @override
  String get activityStepMissing => 'このステップは読み込み済み履歴にありません';

  @override
  String get activityStepQuestion => '質問';

  @override
  String get activityStepSuccess => '成功';

  @override
  String get activityStepIncomplete => '結果不完全';

  @override
  String get activityStepNeedsPermission => '承認が必要';

  @override
  String get activityTools => 'ツール';

  @override
  String get activityStepDispatched => '送信';

  @override
  String get activityStepExecution => '実行';

  @override
  String get activityStepLocation => '場所';

  @override
  String get activityStepArguments => '引数';

  @override
  String get activityStepChanges => '変更';

  @override
  String get activityStepFullScreen => '全画面表示';

  @override
  String get activityStepReadContent => '読み取った内容';

  @override
  String get activityStepWrittenContent => '書き込んだ内容';

  @override
  String get activityStepError => 'エラー';

  @override
  String get activityOutput => '出力';

  @override
  String get activityStepResult => '結果';

  @override
  String get activityStepDeclined => 'このツール呼び出しを拒否しました';

  @override
  String get activityStepNoOutput => '出力なし';

  @override
  String get activityStepStart => '開始';

  @override
  String get activityDuration => '所要時間';

  @override
  String get activityFirstToken => '初回トークン';

  @override
  String get activityStepGeneration => '生成';

  @override
  String get activityStepSpeed => '速度';

  @override
  String get activityModel => 'モデル';

  @override
  String get activityStepTiming => '時間計測';

  @override
  String get activityUsage => '使用量';

  @override
  String get activityInput => '入力';

  @override
  String get activityStepCacheHit => '  キャッシュヒット';

  @override
  String get activityStepCacheMiss => '  キャッシュミス';

  @override
  String get activityStepCacheWrite => '  キャッシュ書込';

  @override
  String get activityStepReasoning => '  推論';

  @override
  String get activityStepAnswer => '  回答';

  @override
  String get activityStepThinking => '思考プロセス';

  @override
  String get activityStepExplanation => '説明';

  @override
  String get activityStepToolCalls => 'このステップで呼んだツール';

  @override
  String get activityStepProcessing => 'モデルが処理中';

  @override
  String get activityApprovalAllowed => '許可済み';

  @override
  String get activityApprovalUnanswered => '未確認';

  @override
  String get activityApprovalAnswered => '回答済み';

  @override
  String get activityToolRead => '読み取り';

  @override
  String get activityToolWrite => '書き込み';

  @override
  String get activityToolCall => 'ツール呼び出し';

  @override
  String get activityTraceTitle => 'このターンの軌跡';

  @override
  String get activityTraceNotLoaded => 'このターンの履歴はまだ読み込まれていません';

  @override
  String get activityTraceOutputLimit => '出力上限に到達';

  @override
  String get activityTraceEngineRestarted => 'このターンは中断されました';

  @override
  String get activityTraceBlocked => 'ブロック済み';

  @override
  String get activityTraceHeading => 'このターンの軌跡  ';

  @override
  String get activityTraceWaiting => '待機中';

  @override
  String get activityTraceNoSteps => 'このターンに計測対象ステップはありません';

  @override
  String get activityUsageInputIncludesCache => '入力にはキャッシュヒットを含みます';

  @override
  String get activityCacheHit => 'キャッシュヒット';

  @override
  String get activitySummaryTodo => 'ToDoを更新しました';

  @override
  String get activityUsageBalance => 'DeepSeek残高';

  @override
  String get activityUsageContext => 'コンテキスト';

  @override
  String get activityUsageChat => 'このチャット';

  @override
  String get activityUsageAfterMessage => 'メッセージを送信すると表示されます';

  @override
  String get activityUsageWaiting => 'コンテキスト使用量データを待機中';

  @override
  String get activityUsageProjected => '次回リクエスト予測';

  @override
  String get activityUsageLastRequest => '前回のリクエスト';

  @override
  String get activityUsageBreakdownEstimate => '項目ごとに個別推計しているため、合計とわずかにずれる場合があります';

  @override
  String get activityUsageCumulativeInput => '累計入力';

  @override
  String get activityUsageContextFull => 'コンテキスト残量がわずかです。/compact で圧縮できます';

  @override
  String get activitySpanZero => '0秒';

  @override
  String get activitySpanTiny => '<0.1秒';

  @override
  String activityUsageSystemTokens(String tokens) {
    return 'システム $tokens';
  }

  @override
  String activityUsageToolTokens(String tokens) {
    return 'ツール $tokens';
  }

  @override
  String activityUsageMessageTokens(String tokens) {
    return 'メッセージ $tokens';
  }

  @override
  String activityUsageTurns(int count) {
    return '全$countターン';
  }

  @override
  String activityUsageCacheWriteTokens(String tokens) {
    return 'キャッシュ書込 $tokens';
  }

  @override
  String activitySummaryCommands(int count) {
    return 'コマンドを$count回実行';
  }

  @override
  String activitySummaryEditedFiles(int count) {
    return '$countファイルを編集';
  }

  @override
  String activitySummaryReadFiles(int count) {
    return '$countファイルを読み取り';
  }

  @override
  String activitySummarySearches(int count) {
    return '$count回検索';
  }

  @override
  String activitySummaryWeb(int count) {
    return 'ウェブを$count回利用';
  }

  @override
  String activitySummarySubagents(int count) {
    return 'サブエージェントを$count回呼び出し';
  }

  @override
  String activitySummaryOther(int count) {
    return 'その他ツールを$count回使用';
  }

  @override
  String activitySummaryTotal(int count) {
    return 'ツールを$count個使用';
  }

  @override
  String activityDiffBlockMarker(int index, int total) {
    return '@@ 変更箇所 $index/$total @@';
  }

  @override
  String activityDiffEditMarker(int index, int total) {
    return '$index回目の編集（全$total回）';
  }

  @override
  String activityTraceSpanSemantics(String title, String detail, String duration) {
    return '$title $detail、所要 $duration';
  }

  @override
  String activityTraceGroupSemantics(String label, String duration) {
    return '$label、所要 $duration';
  }

  @override
  String activityTraceEstimatedCost(String cost) {
    return '$cost（公式単価からの概算）';
  }

  @override
  String activityTraceReasoningTokens(String tokens) {
    return 'うち推論 $tokens';
  }

  @override
  String activityStepPosition(int turn, Object step) {
    return '第$turnターン · 第$stepステップ';
  }

  @override
  String activityStepTokenSpeed(String speed) {
    return '$speed トークン/秒';
  }

  @override
  String activityStepRetryCount(int count) {
    return '$count回';
  }

  @override
  String activityStepTruncated(String text, int count) {
    return '$text\n…（先頭${count}k文字のみ表示。コピーで全文確認）';
  }

  @override
  String activityStepLiveElapsed(String elapsed, String suffix) {
    return '$elapsed · 進行中$suffix';
  }

  @override
  String activityStepCopySection(String title) {
    return '$titleをコピー';
  }

  @override
  String activityStepCopiedSection(String title) {
    return '$titleをコピーしました';
  }

  @override
  String activitySlashDescriptionArgs(String description) {
    return '$description · 引数を入力して送信';
  }

  @override
  String activitySpanSecondsText(String seconds) {
    return '$seconds秒';
  }

  @override
  String activitySpanSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String activitySpanMinutesSeconds(int minutes, String seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String activitySpanHoursMinutes(int hours, String minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String activityCostUnderCent(String symbol) {
    return '${symbol}0.01未満';
  }

  @override
  String activityCostApprox(String symbol, String amount) {
    return '約$symbol$amount';
  }

  @override
  String activitySpanRetries(int count) {
    return '$count回再試行';
  }

  @override
  String activitySpanToolCalls(int count) {
    return '$count個のツール呼び出しを決定';
  }

  @override
  String activityRunningItems(int count) {
    return 'ほか$count件';
  }

  @override
  String activityRetryAttempt(int count) {
    return '$count回目';
  }

  @override
  String activityDiffFileCount(int count) {
    return '$countファイル';
  }

  @override
  String activityDiffFileSemantics(String path, int added, int removed) {
    return '$path、$added行追加、$removed行削除';
  }

  @override
  String activityDiffEditNumber(int edit) {
    return '$edit回目の編集';
  }

  @override
  String activityDiffHunkNumber(int index) {
    return '$index箇所目';
  }

  @override
  String activityDiffFromLine(int line) {
    return '$line行目から';
  }

  @override
  String activityDiffEditCount(int count) {
    return '$count回編集';
  }

  @override
  String activityLunarZodiac(String animal) {
    return '$animal年大吉';
  }

  @override
  String activityReminderHours(int hours) {
    return '$hours時間ぶっ通しだよ、ちょっと休む？';
  }

  @override
  String get activityStepModelRequest => 'モデルリクエスト1回';

  @override
  String activityStepModelRequestDetail(String detail) {
    return 'モデルリクエスト1回 · $detail';
  }

  @override
  String activityUsageEstimatedCost(String symbol, String amount) {
    return '約$symbol$amount';
  }

  @override
  String activitySlashCommandSemantics(String label, String name) {
    return '$label、/$name';
  }

  @override
  String get activityQuotaTitle => 'サブスクリプション枠';

  @override
  String get activityQuotaRefresh => '枠を更新';

  @override
  String get activityQuotaPermissionDenied => '現在のサブスクリプションでは枠を照会できません';

  @override
  String get activityQuotaAuthError => 'ログイン期限切れか権限がありません。サブスクリプションに再ログインしてください';

  @override
  String get activityQuotaNetworkError => 'ネットワーク接続に失敗しました。しばらくしてから再試行してください';

  @override
  String get activityQuotaRateLimited => '照会が多すぎます。しばらくしてから再試行してください';

  @override
  String get activityQuotaLoading => 'サブスクリプション枠を照会中…';

  @override
  String get activityQuotaUnavailable => '現在枠を取得できません。しばらくしてから再試行してください';

  @override
  String get activityQuotaUnsupported => 'このホストは枠の照会に対応していません';

  @override
  String get activityQuotaSignedOut => 'サブスクリプション未ログイン';

  @override
  String get activityQuotaPrimary => 'メイン枠';

  @override
  String get activityQuotaSecondary => 'サブ枠';

  @override
  String get activityQuotaFiveHour => '5時間';

  @override
  String get activityQuotaSevenDay => '7日間';

  @override
  String get activityQuotaSevenDaySonnet => '7日間 · Sonnet';

  @override
  String get activityQuotaSevenDayOpus => '7日間 · Opus';

  @override
  String activityQuotaUsed(String value) {
    return '$value 使用済み';
  }

  @override
  String activityQuotaReset(String time) {
    return 'リセット：$time';
  }

  @override
  String get activityToolListSeparator => '、';

  @override
  String get activityTipTapTrace => 'ピルをタップするとこのターンの軌跡が見られます';

  @override
  String get activityTipHoldSpeed => 'ピルを長押しするとリアルタイム生成速度が見られます';

  @override
  String get activityTipSteer => 'AIの作業中にそのまま送ると割り込み指示できます';

  @override
  String get activityTipSendModes => '送信ボタン長押しでキュー追加や中断を選べます';

  @override
  String get activityTipSlash => '/ を入力するとショートカットコマンド一覧が出ます';

  @override
  String get activityTipMention => '@ を入力するとファイルや過去チャットを引用できます';

  @override
  String get activityTipCompact => '/compact を送るとコンテキストを圧縮できます';

  @override
  String get activityTipPlan => '/plan で先に計画を立てるプランモードを切替';

  @override
  String get activityTipGoal => '/goal で長時間タスクに明確なゴールを設定できます';

  @override
  String get activityTipExport => '/export でチャット全体をZIP出力できます';

  @override
  String get activityTipSwipePanel => 'チャット画面を左スワイプで情報・クイックパネル表示';

  @override
  String get activityTipHoldSettings => '設定の歯車を長押しすると設定検索が開きます';

  @override
  String get activityTipFork => '返信を長押しするとフォークや再生成ができます';

  @override
  String get activityTipEditResend => '送信済みメッセージを長押しで編集して再送できます';

  @override
  String get activityTipShareReplay => '共有チャットリンクからリプレイや続きの会話ができます';

  @override
  String get activityTipArchiveRestore => 'アーカイブ済みチャットは検索から見つけられます';

  @override
  String get activityTipWebMode => 'いつでもフル機能のDSH Webモードに切り替えられます';

  @override
  String get activityTipRemoteHosts => 'PCのDSH RemoteやSSHホストに接続できます';

  @override
  String get activityTipAllFeatures => 'チャット一覧下の丸ボタンから全機能へすぐアクセス';

  @override
  String get activityTipSchedules => '自動化タスクでAIに決まった時刻に作業させられます';

  @override
  String get activityTipAndroidPhoneControl => 'スマホ操作をオンにするとAIが画面を操作してくれます';

  @override
  String get activityTipIosLinux => 'ローカルエンジンにAlpine Linux環境を追加できます';

  @override
  String get activityTipIosPhoneControl => 'スマホ操作は端末内の開発者接続に対応しています';

  @override
  String get activityTipOhosSystemActions => 'システム操作をオンにするとアプリ起動や予定登録が可能';

  @override
  String get activityTipOhosLinux => '設定からLinux環境をオンにしてCLIを実行できます';

  @override
  String get peersToolList => '参加エージェントを確認';

  @override
  String get peersToolSend => '他のエージェントへ送信';

  @override
  String get peersToolWait => '返答を待機';

  @override
  String get peersToolRead => 'チャットを読む';

  @override
  String peersAsk(String agent) {
    return '$agent に質問';
  }

  @override
  String peersTell(String agent) {
    return '$agent へメモ';
  }

  @override
  String get peersReply => '回答';

  @override
  String get peersWithdraw => '質問を取り消す';

  @override
  String get peersWorkOpen => 'ルームを作成しました';

  @override
  String get peersWorkDone => 'タスクを完了しました';

  @override
  String get peersWorkAsk => '判断を求めています';

  @override
  String get peersWorkDrop => 'タスクを手放しました';

  @override
  String get peersWorkTake => 'タスクを引き受けました';

  @override
  String get peersWorkAdd => 'タスクを追加しました';

  @override
  String get peersWorkStep => '進捗を報告しました';

  @override
  String get peersWorkLook => 'ルームのタスクを確認しました';

  @override
  String get agentsTitle => 'エージェント';

  @override
  String get terminalOpenFailed => '現在ターミナルを開けません';

  @override
  String get terminalCommandHint => 'このチャットのフォルダでターミナルを開く';

  @override
  String get androidShellTitle => 'Android Shell';

  @override
  String get androidShellEntryHint => '独立したシステムコマンド経路（デフォルトはオフ）';

  @override
  String get androidShellSubtitle => 'ShizukuまたはダイレクトADB経由でこの端末のAndroidシステムコマンドを実行します（Ubuntuのbashとは独立）。';

  @override
  String get androidShellEnable => 'Android Shellを許可';

  @override
  String get androidShellEnableHint =>
      '独立したスイッチです。邪魔しないモードや画面操作の確認省略とは連動しません。\n\nAndroidコマンド経路を追加するだけで、Ubuntuのbash / run_codeには影響せず併用できます。';

  @override
  String get androidShellConfirmationNote => 'すべてのコマンドに確認が必要で、システム設定やファイルを変更する場合があります。';

  @override
  String get androidShellMasterOff => '先に前の画面で「スマホ操作」をオンにしてください。';

  @override
  String get androidShellRiskTitle => 'Androidシステムコマンドの実行を許可しますか？';

  @override
  String get androidShellRiskBody =>
      '選択した経路の実際のUIDで実行され、アプリ・システム設定・共有ファイルを変更できるため、画面アプリルールでは完全に保護できません。\n\n各コマンドには引き続きネイティブ確認が必要です。信頼できるコマンドのみ許可してください。';

  @override
  String get androidShellRiskAction => 'Android Shellを許可';

  @override
  String get androidShellBackend => '接続方式';

  @override
  String get androidShellDetails => '詳細';

  @override
  String get androidShellReady => '接続済み';

  @override
  String get androidShellShizukuHint => '起動中のShizukuを使用します（個別の承認が必要）。Android 14、ユーザー補助、邪魔しないモードは不要です。';

  @override
  String get androidShellAdb => 'ダイレクトADB';

  @override
  String get androidShellAdbHint => 'この端末のワイヤレスデバッグに接続します。アプリ固有のADB IDのみを使い、他端末には接続しません。';

  @override
  String get androidShellInstalled => 'Shizukuインストール済み';

  @override
  String get androidShellRunning => 'Shizuku稼働中';

  @override
  String get androidShellGranted => 'Shizuku承認済み';

  @override
  String get androidShellPaired => 'ADBペアリング済み';

  @override
  String get androidShellConnected => 'ADB接続済み';

  @override
  String get androidShellAuthorize => 'Shizuku権限をリクエスト';

  @override
  String get androidShellAuthorizeHint =>
      '先にShizukuをインストールして起動してから、ここをタップしてdsh-Goを承認してください。この画面を開いたり更新したりしても自動ではポップアップしません。';

  @override
  String get androidShellStatus => '実行状態';

  @override
  String get androidShellUid => '実際のUID';

  @override
  String get androidShellUidUnknown => '未報告';

  @override
  String get androidShellRefresh => '状態を更新';

  @override
  String get androidShellStop => 'Android Shellを停止';

  @override
  String get androidShellStopHint => '実行中のコマンドをキャンセルして独立Shellを停止します。画面操作には影響しません。';

  @override
  String get androidShellPairingGuide =>
      '「開発者向けオプション → ワイヤレスデバッグ」で「ペア設定コードによるデバイスのペア設定」をタップしてください。ペアリングコードは1回限りで、保存もログ記録もされません。';

  @override
  String get androidShellStartPairing => 'ペアリングガイドを開く';

  @override
  String get androidShellPair => 'ペアリングコードを入力';

  @override
  String get androidShellPairSubmit => 'ペアリング';

  @override
  String get androidShellPairCode => '6桁のペアリングコード';

  @override
  String get androidShellPairPort => 'ペアリングポート（任意）';

  @override
  String get androidShellPairPortHint => 'ペア設定ダイアログに表示されるポート番号を入力してください（ワイヤレスデバッグ画面の接続ポートではありません）。空欄で自動検出します。';

  @override
  String get androidShellConnect => 'ADBに接続';

  @override
  String get androidShellConnectChannel => '選択した経路に接続';

  @override
  String get androidShellConnectPort => '接続ポート（任意）';

  @override
  String get androidShellConnectPortHint =>
      'ワイヤレスデバッグ画面の「IPアドレスとポート」に表示されるポートを入力してください（ペアリングポートではありません）。この端末のみに接続し、空欄で自動検出します。';

  @override
  String androidShellErrorCode(String code) {
    return 'エラーコード：$code';
  }

  @override
  String androidShellLimits(int seconds, int bytes) {
    return '1回あたり最大$seconds秒、出力最大$bytesバイト';
  }

  @override
  String get androidShellErrorDisabled => 'Android Shellはオフです。';

  @override
  String get androidShellErrorNotConnected => '選択した経路がまだ接続されていません。';

  @override
  String get androidShellErrorShizukuMissing => '先にShizukuをインストールしてください。';

  @override
  String get androidShellErrorShizukuStopped => '先にShizukuを起動してから状態を更新してください。';

  @override
  String get androidShellErrorPermissionRequired => 'Shizuku側で明示的な承認が必要です。';

  @override
  String get androidShellErrorAdbNotPaired => '先にこの端末のワイヤレスデバッグでペアリングしてからADBに接続してください。';

  @override
  String get androidShellErrorConnectFailed => '接続に失敗しました。選択した経路とワイヤレスデバッグの接続ポートを確認して再試行してください。';

  @override
  String get androidShellErrorIdentityChanged => '経路のIDが変更されました。一度停止してから再承認または再接続してください。';

  @override
  String get androidShellErrorHelperStartFailed => 'Android Shellヘルパーを起動できなかったため、コマンドは実行されませんでした。';

  @override
  String get androidShellErrorBusy => '別の処理が進行中です。しばらくしてから再試行するか、先にAndroid Shellを停止してください。';

  @override
  String get androidShellErrorInvalidArguments => '形式が正しくありません：ペアリングコードは6桁の数字、ポートは1〜65535の範囲で入力してください。';

  @override
  String get androidShellErrorCancelled => '操作はキャンセルされました。';

  @override
  String get androidShellErrorTimeout => '操作がタイムアウトしました。先に結果を確認し、送信済みのコマンドを自動で再試行しないでください。';

  @override
  String get androidShellErrorConfirmationDenied => 'コマンドの実行が許可されませんでした。';

  @override
  String get androidShellErrorCleanupFailed => '停止時のクリーンアップが完了していません。新しいコマンドを実行する前に再度停止をお試しください。';

  @override
  String get androidShellErrorLocked => '端末がロックされています。ロックを解除してから再試行してください。';

  @override
  String get androidShellErrorConfirmationUnavailable => '現在ネイティブ確認を表示できません。アプリに戻り、通知権限を確認してください。';

  @override
  String get androidShellErrorTransportLost => '経路が切断されました。送信済みコマンドは自動再試行せず先に結果を確認し、必要に応じて再接続してください。';

  @override
  String get androidShellErrorProtocolMismatch => 'このビルドではこのShellプロトコルに対応していません。アプリを更新してください。';

  @override
  String get androidShellErrorNativeUnavailable => 'このビルドではAndroid Shellのネイティブモジュールを利用できません。';

  @override
  String get androidShellErrorInvalidResponse => '有効なネイティブ状態を受信できませんでした。更新するかアプリをアップデートしてください。';

  @override
  String get androidShellErrorStopped => 'このラウンドは終了または一時停止しています。再度有効化してからお試しください。';

  @override
  String get androidShellErrorStopFailed => '停止を確認できませんでした。状態を更新して再度停止してください。';

  @override
  String get androidShellErrorUnknown => '操作結果を確認できませんでした。先に結果を確認し、送信済みコマンドを自動で再試行しないでください。';

  @override
  String get androidBackgroundProtectionTitle => 'バックグラウンド保護の強化';

  @override
  String get androidBackgroundProtectionAudioHint => 'ローカルタスクがバックグラウンドに移った際、無音オーディオを再生して維持します。バッテリー消費がやや増えます。';

  @override
  String get androidBackgroundProtectionLocationHint =>
      'おおよその位置情報で維持します（座標は保存・送信しません）。バッテリー消費がやや増えます。オフにすると更新のみ停止し、システム権限は取り消しません。';

  @override
  String get androidBackgroundProtectionNeedsLocation => '位置情報の権限がありません。タップしてアプリ設定 ›「権限」で許可してください。';

  @override
  String get androidBackgroundProtectionNeedsAlways => 'バックグラウンド位置情報が有効になっていません。タップしてアプリ設定 ›「権限」で位置情報を「常に許可」に変更してください。';

  @override
  String get backgroundProtectionDescription => 'デフォルトはオフです。ローカルタスクがバックグラウンドで実行中の間のみ動作しますが、システムにより一時停止される場合があります。';

  @override
  String get backgroundProtectionAudio => '無音オーディオ保護';

  @override
  String get backgroundProtectionAudioHint => 'タスク中にバックグラウンドで無音再生して維持します（バッテリー消費増加）。録音・通話・読み上げには影響しません。';

  @override
  String get backgroundProtectionLocation => 'バックグラウンド位置情報保護';

  @override
  String get backgroundProtectionLocationHint => '位置情報の「常に許可」が必要です（バッテリー消費増加・位置情報プライバシー関連）。座標が保存されることはありません。';

  @override
  String get backgroundProtectionTask => '連続タスク保護';

  @override
  String get backgroundProtectionTaskHint => 'ローカルタスク実行中のみシステムの長時間タスクを申請します。利用できるかはビルドとシステムの許可に依存します。';

  @override
  String get backgroundProtectionStatus => '現在の状態';

  @override
  String get backgroundProtectionOff => 'バックグラウンド保護の強化はオフです';

  @override
  String get backgroundProtectionReady => '待機中（ローカルタスクがバックグラウンドに移ると自動開始します）。';

  @override
  String get backgroundProtectionAudioActive => '無音オーディオ保護が実行中';

  @override
  String get backgroundProtectionLocationActive => 'バックグラウンド位置情報保護が実行中';

  @override
  String get backgroundProtectionBothActive => '無音オーディオ保護とバックグラウンド位置情報保護が実行中';

  @override
  String get backgroundProtectionTaskActive => 'システム連続タスク保護が実行中';

  @override
  String get backgroundProtectionLocationRestricted =>
      'システムにより位置情報が制限されているため有効化できません。長時間タスクはアプリを前面に保つか、リモートホストをご利用ください。';

  @override
  String get backgroundProtectionNeedsAlways => '位置情報保護が有効になっていません。タップしてシステム設定で位置情報を「常に許可」に変更してください。';

  @override
  String get backgroundProtectionLocationServicesOff => 'システムの位置情報サービスがオフです。タップして確認してください。';

  @override
  String get backgroundProtectionTaskUnavailable => 'このバージョンはシステム連続タスクに対応していません。長時間タスクはアプリを前面に保つか、リモートホストをご利用ください。';

  @override
  String get backgroundProtectionUnavailable => '保護を利用できません。アプリに戻って再試行するか、長時間タスクはリモートホストをご利用ください。';

  @override
  String get backgroundProtectionCleanup => '前回のバックグラウンド保護を終了処理中です。しばらくお待ちください。';

  @override
  String get backgroundProtectionUpdateFailed => 'バックグラウンド保護を更新できませんでした。状態を確認して再試行してください。';

  @override
  String get remoteBackgroundProtectionTitle => 'リモート接続の維持';

  @override
  String get remoteBackgroundAudioHint => 'バックグラウンド移行時に無音再生で接続を維持します（バッテリー消費増）。システムにより接続が一時停止される場合があります。';

  @override
  String get remoteBackgroundLocationHint => 'おおよそのバックグラウンド位置情報のみで維持します（座標の保存・送信なし）。バッテリー消費がやや増えます。';

  @override
  String get remoteBackgroundLocationPermission => '先にバックグラウンド位置情報の権限を許可してください。';

  @override
  String get botsFolderGone => 'このフォルダはもう存在しません';

  @override
  String get botsFolderReadFailed => 'このフォルダを読み込めませんでした';

  @override
  String get botsFolderOpenFailed => 'このフォルダを開けませんでした';

  @override
  String botsFolderCount(int count) {
    return '$count個のフォルダ';
  }

  @override
  String get botsWorkingFolder => '作業フォルダ';

  @override
  String get botsFolderTeamDefault => 'チームワークスペース';

  @override
  String get botsFolderRoomDefault => '各 Bot 自身のフォルダ';

  @override
  String get botsFolderHint => '接続中のホスト上のフォルダです。';

  @override
  String get botsFolderCurrent => '現在のフォルダ';

  @override
  String get botsFolderUnavailable => '接続またはフォルダが変わりました。開き直してください。';

  @override
  String get botsFolderNoChoices => 'ホスト上に他のフォルダがありません。';

  @override
  String get botsFolderConfirm => 'この作業フォルダを使用しますか？';

  @override
  String get botsFolderRefused => 'ホストがこのフォルダを拒否しました。存在しないか、アクセス権がないか、保護されている可能性があります。別のフォルダを選ぶか再試行してください。';

  @override
  String botsChildCount(int count) {
    return '配下 $count体';
  }

  @override
  String get botsCurrentChat => '現在のチャット';

  @override
  String botsSubagentCount(int count) {
    return 'サブエージェント $count体';
  }

  @override
  String botsRunningCount(int count) {
    return '$count体実行中';
  }

  @override
  String botsFailedCount(int count) {
    return '$count件エラー';
  }

  @override
  String botsNestedCount(int count) {
    return '配下 $count体を含む';
  }

  @override
  String botsBackToParent(String title) {
    return '「$title」に戻る';
  }

  @override
  String botsTeamMemberCount(int count) {
    return 'エージェントチーム、メンバー $count名';
  }

  @override
  String get botsAgentTeam => 'エージェントチーム';

  @override
  String botsSubagentRunningCount(int count, int running) {
    return 'サブエージェント $count体、$running体実行中';
  }

  @override
  String get botsSubagents => 'サブエージェント';

  @override
  String get botsNoSubagents => 'サブエージェントは使用されていません';

  @override
  String get botsOpenChatFirst => '先にチャットを開いてください';

  @override
  String get botsTeamReadFailed => 'チームを読み込めませんでした';

  @override
  String get botsNoTeamOnHost => 'このホストにエージェントチームはありません';

  @override
  String get botsTeamNotEnabled => 'エージェントチームはオフです';

  @override
  String get botsTeamDescription => '複数のエージェントが共通のタスクボードで分担して作業します';

  @override
  String get botsTeamEnabling => '有効化中…';

  @override
  String get botsTeamEnable => 'チームを有効化';

  @override
  String botsMembersWorking(int count) {
    return '$count名のメンバーが作業中';
  }

  @override
  String get botsTeamStandby => '全員待機中';

  @override
  String get botsMembers => 'メンバー';

  @override
  String get botsTasks => 'タスク';

  @override
  String get botsTeamRecordUnreadable => 'チーム記録の1件を読み込めませんでした';

  @override
  String get botsMessages => 'メッセージ';

  @override
  String get botsOwner => '担当者';

  @override
  String get botsTeamCreateHint => 'チャットで AI にチーム編成を依頼してください';

  @override
  String get botsCurrent => '現在';

  @override
  String get botsNoTasks => 'タスクはまだありません';

  @override
  String get botsTodo => '未着手';

  @override
  String get botsUnassigned => '未割り当て';

  @override
  String botsTaskWaitingFor(String dependencies) {
    return '$dependencies の完了待ち';
  }

  @override
  String get botsWriteOverlap => '書き込み範囲が重複しています';

  @override
  String get botsWaitingDependencies => '依存タスク待ち';

  @override
  String get botsReadyToStart => '開始可能';

  @override
  String get botsTaskId => 'ID';

  @override
  String get botsDependencies => '依存関係';

  @override
  String get botsWriteScopes => '書き込み範囲';

  @override
  String get botsMessagesReadFailed => 'メッセージを読み込めませんでした';

  @override
  String get botsNoMemberMessages => 'メンバー間のメッセージはまだありません';

  @override
  String get botsMessagesIncomplete => '一部メンバーのメッセージを読み込めませんでした · 再試行';

  @override
  String botsDateTime(String date, String time) {
    return '$date $time';
  }

  @override
  String get botsViewDetails => '詳細を見る';

  @override
  String get botsAdmin => '管理者';

  @override
  String get botsFullTextChanged => 'チャットが更新されました';

  @override
  String get botsFullTextReopen => 'このメッセージを開き直してください';

  @override
  String get botsFullTextReadFailed => '全文を読み込めませんでした';

  @override
  String get botsShowAll => 'すべて表示';

  @override
  String get botsImagePlaceholder => '［画像］';

  @override
  String get botsSending => '送信中';

  @override
  String get botsWriteOwn => '自分で入力';

  @override
  String get botsSubmit => '送信';

  @override
  String botsChooseModelFor(String name) {
    return '$name のモデルを選択';
  }

  @override
  String get botsModelGreeting => '選ぶと挨拶してくれます';

  @override
  String get botsChooseModel => 'モデルを選択';

  @override
  String get botsSkipAnswer => 'スキップ';

  @override
  String get botsBotGone => 'この Bot はもう存在しません';

  @override
  String get botsWaitingModel => 'モデルの選択待ち';

  @override
  String get botsThinking => '思考中';

  @override
  String get botsMainBot => 'メイン Bot';

  @override
  String get botsIdle => '待機中';

  @override
  String get botsAnsweredQuestion => '質問に回答しました';

  @override
  String get botsEarlierMessages => '以前のメッセージ';

  @override
  String botsComposerHint(String name) {
    return '$name にメッセージを送る…';
  }

  @override
  String botsDeleteNamed(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get botsDeleteBotBody => 'チャット履歴は残り、メモリはアーカイブに移動します。';

  @override
  String get botsTokensToday => '24時間 tokens';

  @override
  String get botsMemoryUnit => '件のメモリ';

  @override
  String get botsRoomUnit => '件のグループチャット';

  @override
  String get botsProfile => 'プロフィール';

  @override
  String get botsModel => 'モデル';

  @override
  String get botsBotName => '名前';

  @override
  String get botsRole => '役割';

  @override
  String get botsWriterExample => '例：ライター';

  @override
  String get botsInstructions => '指示';

  @override
  String get botsInstructionsHint => 'どのように振る舞うか';

  @override
  String get botsColor => 'カラー';

  @override
  String get botsUsage => '使用量';

  @override
  String get botsUsageScanning => '過去のチャットを集計中です。完了すると数値が反映されます。';

  @override
  String get botsUsageRefresh => '更新';

  @override
  String get botsToday => '直近 24時間';

  @override
  String get botsLastWeek => '直近 7日間';

  @override
  String get botsLastMonth => '直近 30日間';

  @override
  String botsMonthCalls(int count) {
    return '直近 30日間 · $count回呼び出し';
  }

  @override
  String get botsFullRecord => '詳細ログ';

  @override
  String get botsEveryToolCall => 'すべてのツール呼び出し';

  @override
  String get botsUnsetMain => 'メイン Bot を解除';

  @override
  String get botsSetMain => 'メイン Bot に設定';

  @override
  String get botsDeleteBot => 'Bot を削除';

  @override
  String get botsEffortOff => '思考なし';

  @override
  String get botsEffortMinimal => '最小';

  @override
  String get botsEffortLow => '低';

  @override
  String get botsEffortMedium => '中';

  @override
  String get botsEffortHigh => '高';

  @override
  String get botsEffortMax => '最大';

  @override
  String botsNamedRecord(String name) {
    return '$name · 詳細ログ';
  }

  @override
  String get botsOrganizingNotes => 'メモを整理中';

  @override
  String get botsToolRun => 'コマンド実行';

  @override
  String get botsToolRead => 'ファイル閲覧';

  @override
  String get botsToolEdit => 'ファイル編集';

  @override
  String get botsToolSearch => 'Web 検索';

  @override
  String get botsToolBrowse => 'Web 閲覧';

  @override
  String get botsToolMessage => '他の Bot に連絡';

  @override
  String get botsToolGroup => 'グループで相談';

  @override
  String get botsToolMemory => 'メモリを整理';

  @override
  String get botsToolRecall => '履歴を確認';

  @override
  String get botsToolTeam => 'チームを調整';

  @override
  String get botsToolAsk => 'あなたに質問';

  @override
  String get botsToolWork => '作業';

  @override
  String get botsJustNow => 'たった今';

  @override
  String botsCountHundredMillion(String value) {
    return '$value億';
  }

  @override
  String botsCountTenThousand(String value) {
    return '$value万';
  }

  @override
  String get botsModelNotSelected => '未選択';

  @override
  String botsYourPreview(String preview) {
    return 'あなた：$preview';
  }

  @override
  String botsEventWorking(String name) {
    return '$name が作業を開始しました';
  }

  @override
  String botsEventApproval(String name) {
    return '$name が承認を待っています';
  }

  @override
  String botsEventDone(String name) {
    return '$name が作業を完了しました';
  }

  @override
  String botsEventStopped(String name) {
    return '$name の作業を停止しました';
  }

  @override
  String botsEventFailed(String name) {
    return '$name が応答できませんでした';
  }

  @override
  String botsEventMissed(String name) {
    return '$name から時間内に応答がありませんでした';
  }

  @override
  String botsEventLookup(String name) {
    return '$name が自分のチャット履歴を確認しました';
  }

  @override
  String botsEventLookupQuery(String name, String query) {
    return '$name がチャット履歴から「$query」を検索しました';
  }

  @override
  String botsEventResumed(String name) {
    return '$name が再起動後に作業を再開しました';
  }

  @override
  String botsEventCut(String name) {
    return '$name は再度の再起動で中断され停止しました';
  }

  @override
  String get botsAutomation => '定期タスク';

  @override
  String botsAutomationText(String text) {
    return '定期タスク：$text';
  }

  @override
  String get botsOtherBot => '他の Bot';

  @override
  String botsMessageFrom(String name) {
    return '$name からのメッセージ';
  }

  @override
  String botsEventReplied(String name) {
    return '$name が返信しました';
  }

  @override
  String get botsGroupReplied => 'グループに返信がありました';

  @override
  String botsNamedGroupReplied(String name) {
    return '「$name」に返信がありました';
  }

  @override
  String botsEventCalledStop(String name) {
    return '$name が作業を停止しました';
  }

  @override
  String get botsChooseMember => 'メンバーを選択';

  @override
  String get botsMentionMember => 'メンバーをメンション';

  @override
  String get botsRelayUnavailable => '中継接続では Bot を利用できません';

  @override
  String get botsUseSsh => 'このパソコンへ SSH 接続すると利用できます';

  @override
  String get botsTeamLoadFailed => 'Bot チームを読み込めませんでした';

  @override
  String botsBotCount(int count) {
    return 'Bot $count体';
  }

  @override
  String botsRoomCount(int count) {
    return 'グループチャット $count件';
  }

  @override
  String get botsNewBot => '新規 Bot';

  @override
  String get botsGroupChat => 'グループチャット';

  @override
  String get botsNewGroup => '新規グループ';

  @override
  String get botsDuplicateCreated => '複製しました。まもなく一覧に表示されます。';

  @override
  String get botsDuplicate => 'Bot を複製';

  @override
  String get botsDuplicateHint => '設定を引き継ぎ、チャットとメモリを新規作成';

  @override
  String botsDuplicateNamed(String name) {
    return '$name を複製しますか？';
  }

  @override
  String get botsDuplicateBody =>
      '新しい Bot は役割・指示・モデル設定を引き継ぎ、チャットと個人メモリはゼロから始まります（名前はホストが割り当てます）。モデルが利用可能な場合は最初に挨拶を送ります。';

  @override
  String get botsChooseModelStart => 'モデルを選んで開始';

  @override
  String get botsNoChats => 'チャットはまだありません';

  @override
  String botsUnreadCount(int count) {
    return '未読 $count件';
  }

  @override
  String get botsMainTag => 'メイン';

  @override
  String get botsMemberNeedsApproval => '承認待ちのメンバーがいます';

  @override
  String botsNamedWorking(String name) {
    return '$name が作業中';
  }

  @override
  String botsNamesWorking(String names) {
    return '$names が作業中';
  }

  @override
  String botsMemberCount(int count) {
    return 'メンバー $count名';
  }

  @override
  String get botsInstall => 'DS Bot をインストール';

  @override
  String get botsInstalling => 'インストール中';

  @override
  String get botsMemory => 'メモリ';

  @override
  String get botsEditMemory => 'メモリを編集';

  @override
  String get botsAddMemory => 'メモリを追加';

  @override
  String get botsMemoryReplyExample => '例：返信はなるべく簡潔に';

  @override
  String get botsMemoryDraftExample => '例：金曜までに初稿を提出';

  @override
  String botsMemoryCount(int count) {
    return 'メモリ · $count';
  }

  @override
  String get botsMemoryReadFailed => 'メモリを読み込めませんでした';

  @override
  String get botsSummary => '概要';

  @override
  String get botsNoMemory => 'メモリはまだありません';

  @override
  String get botsTeam => 'チーム';

  @override
  String get botsSelf => '自分';

  @override
  String get botsWrittenByYou => 'あなたが記入';

  @override
  String get botsNameRequired => '名前を入力してください';

  @override
  String get botsRoleHint => '何をするか一言で記入';

  @override
  String get botsNewInstructionsHint => '進め方や注意してほしい点を記入';

  @override
  String get botsAppearance => '外観';

  @override
  String get botsCreating => '作成中';

  @override
  String get botsGroupNameOptional => 'グループ名（任意）';

  @override
  String botsMembersSelected(int count) {
    return 'メンバー · $count名選択済み';
  }

  @override
  String get botsPickTwoBots => 'Bot を2体以上選択してください';

  @override
  String get botsFullText => '全文';

  @override
  String botsTextPartial(String count) {
    return '先頭 $count文字のみ表示';
  }

  @override
  String get botsTextCompletenessUnknown => '全文かどうか確認できませんでした';

  @override
  String get botsRoomGone => 'このグループチャットはもう存在しません';

  @override
  String botsNamedSpeaking(String name) {
    return '$name が発言中';
  }

  @override
  String botsNamedActivity(String name, String activity) {
    return '$name：$activity';
  }

  @override
  String get botsWorking => '作業中';

  @override
  String get botsDiscussing => '議論中';

  @override
  String get botsTyping => '入力中';

  @override
  String get botsGroupComposerHint => '全員にメッセージを送る…';

  @override
  String get botsDecline => '拒否';

  @override
  String get botsAllowOnce => '今回のみ許可';

  @override
  String get botsPrivateChat => '個別チャット';

  @override
  String get botsSetAdmin => '管理者に設定';

  @override
  String get botsRemoveMember => 'グループから外す';

  @override
  String get botsDeleteRoomBody => 'グループの履歴は残り、グループメモリはアーカイブに移動します。';

  @override
  String botsNamedAdmin(String name) {
    return '管理者 $name';
  }

  @override
  String botsRoomWorkingCount(int count) {
    return '$count名が作業中';
  }

  @override
  String botsMembersCountTitle(int count) {
    return 'メンバー · $count';
  }

  @override
  String get botsStopMember => '停止';

  @override
  String get botsAddMember => 'メンバーを追加';

  @override
  String get botsWhoAnswers => '最初に回答するメンバー';

  @override
  String get botsAdminFirst => '管理者が先頭';

  @override
  String get botsEveryoneInTurn => '全員が順番に回答';

  @override
  String get botsGroupName => 'グループ名';

  @override
  String get botsGroupNotice => 'グループのお知らせ';

  @override
  String get botsGroupNoticeHint => '各メンバーが発言前に毎回確認します';

  @override
  String get botsDeleteGroup => 'グループを削除';

  @override
  String get botsDiscardTitle => '変更を破棄しますか？';

  @override
  String get botsKeepEditing => '編集を続ける';

  @override
  String get botsDiscard => '破棄';

  @override
  String get botsProgress => '進捗';

  @override
  String get botsGlyphRun => '実行';

  @override
  String get botsGlyphJobOutput => 'バックグラウンドタスク一覧';

  @override
  String get botsGlyphJobs => 'バックグラウンドタスク';

  @override
  String get botsGlyphStopJob => 'バックグラウンドタスクを停止';

  @override
  String get botsGlyphRead => '読み取り';

  @override
  String get botsGlyphImage => '画像を見る';

  @override
  String get botsGlyphDeliver => 'ファイルを渡す';

  @override
  String get botsGlyphWrite => '書き込み';

  @override
  String get botsGlyphSearch => '検索';

  @override
  String get botsGlyphFindFiles => 'ファイル検索';

  @override
  String get botsGlyphOpenWeb => 'Web ページを開く';

  @override
  String get botsGlyphMessageAgent => 'サブエージェントへ送信';

  @override
  String get botsGlyphInterruptAgent => 'サブエージェントを中断';

  @override
  String get botsGlyphListModels => 'サブエージェントモデル一覧';

  @override
  String get botsGlyphWorkflow => 'ワークフロー';

  @override
  String get botsGlyphLoop => 'ループタスク';

  @override
  String get botsGlyphSkill => 'スキルを使用';

  @override
  String get botsGlyphTodo => 'To-Do を更新';

  @override
  String get botsGlyphSetGoal => '目標を設定';

  @override
  String get botsGlyphViewGoal => '目標を確認';

  @override
  String get botsGlyphUpdateGoal => '目標を更新';

  @override
  String get botsGlyphAsk => '質問';

  @override
  String get botsFiles => 'ファイル';

  @override
  String get botsEmptyCell => '（空）';

  @override
  String botsYesterdayTime(String time) {
    return '昨日 $time';
  }

  @override
  String get botsOutsideWorkspace => 'ワークスペース外';

  @override
  String get botsNotFolder => 'フォルダではありません';

  @override
  String get botsChatNotFound => 'このチャットが見つかりません';

  @override
  String get botsBrowseUnsupported => 'この接続はファイル閲覧に対応していません';

  @override
  String get botsWorkspace => 'ワークスペース';

  @override
  String get botsSearchFiles => 'ファイルを検索';

  @override
  String get botsGoUp => '上の階層へ';

  @override
  String get botsEmptyFolder => '空のフォルダ';

  @override
  String botsFileCount(int count) {
    return '$count個のファイル';
  }

  @override
  String botsTruncatedItems(int count) {
    return '先頭 $count件のみ表示しています';
  }

  @override
  String get botsMoreActions => 'その他の操作';

  @override
  String get botsSearchFailed => '検索できませんでした';

  @override
  String get botsNoResults => '見つかりませんでした';

  @override
  String get botsCopyPath => 'パスをコピー';

  @override
  String get botsKeyEsc => 'Esc を送信';

  @override
  String get botsKeyTab => 'Tab を送信';

  @override
  String get botsKeyLeft => '左';

  @override
  String get botsKeyUp => '上';

  @override
  String get botsKeyDown => '下';

  @override
  String get botsKeyRight => '右';

  @override
  String get botsKeyPipe => 'パイプ';

  @override
  String get botsKeyTilde => 'チルダ';

  @override
  String get botsKeySlash => 'スラッシュ';

  @override
  String get botsKeyDash => 'ハイフン';

  @override
  String get botsTerminal => 'ターミナル';

  @override
  String get botsTerminalShowKeyboard => 'キーボードを表示';

  @override
  String get botsTerminalRename => 'ターミナル名を変更';

  @override
  String get botsTerminalName => 'ターミナル名';

  @override
  String get botsTerminalRenameFailed => '名前を変更できませんでした';

  @override
  String botsTerminalCloseNamed(String title) {
    return '「$title」を閉じますか？';
  }

  @override
  String get botsTerminalCloseBody => '中で動作しているプロセスは終了します';

  @override
  String get botsTerminalUnsupported => 'この接続ではターミナルを利用できません';

  @override
  String get botsTerminalSupportedHosts => 'この端末、SSH ホスト、または Remote パソコンで利用できます';

  @override
  String get botsTerminalOpening => 'ターミナルを開いています…';

  @override
  String get botsTerminalNone => '開いているターミナルはありません';

  @override
  String get botsTerminalNew => '新しいターミナル';

  @override
  String get botsTerminalClose => 'ターミナルを閉じる';

  @override
  String get botsTerminalChooseShell => 'シェルを選択';

  @override
  String get botsTerminalShellFailed => 'シェル一覧を読み込めませんでした';

  @override
  String get botsTerminalReading => '読み込み中…';

  @override
  String get botsTerminalDefaultShell => 'デフォルトシェル';

  @override
  String get botsTerminalOtherDevice => '別の端末が入力中です';

  @override
  String get botsTerminalTakeOver => '引き継ぐ';

  @override
  String get botsTerminalStarting => '起動中…';

  @override
  String get botsTerminalConnecting => '接続中…';

  @override
  String get botsTerminalDisconnected => '切断されました';

  @override
  String get botsTerminalReconnect => '再接続';

  @override
  String get botsTerminalEnded => '終了しました';

  @override
  String botsTerminalExitCode(int code) {
    return '終了 · 終了コード $code';
  }

  @override
  String get botsTerminalGone => 'このターミナルはもう存在しません';

  @override
  String get botsTerminalLimit => '使っていないターミナルを先に閉じてください';

  @override
  String get botsToolWorkingRun => 'コマンドを実行中';

  @override
  String botsToolApprovalRun(String name) {
    return '$name がコマンド実行の許可を求めています';
  }

  @override
  String get botsToolWorkingRead => 'ファイルを閲覧中';

  @override
  String botsToolApprovalRead(String name) {
    return '$name がファイル閲覧の許可を求めています';
  }

  @override
  String get botsToolWorkingEdit => 'ファイルを編集中';

  @override
  String botsToolApprovalEdit(String name) {
    return '$name がファイル編集の許可を求めています';
  }

  @override
  String get botsToolWorkingSearch => 'Web を検索中';

  @override
  String botsToolApprovalSearch(String name) {
    return '$name が Web 検索の許可を求めています';
  }

  @override
  String get botsToolWorkingBrowse => 'Web ページを閲覧中';

  @override
  String botsToolApprovalBrowse(String name) {
    return '$name が Web 閲覧の許可を求めています';
  }

  @override
  String get botsToolWorkingMessage => '他の Bot に連絡中';

  @override
  String botsToolApprovalMessage(String name) {
    return '$name が他の Bot への連絡の許可を求めています';
  }

  @override
  String get botsToolWorkingGroup => 'グループで相談中';

  @override
  String botsToolApprovalGroup(String name) {
    return '$name がグループ相談の許可を求めています';
  }

  @override
  String get botsToolWorkingMemory => 'メモリを整理中';

  @override
  String botsToolApprovalMemory(String name) {
    return '$name がメモリ整理の許可を求めています';
  }

  @override
  String get botsToolWorkingRecall => '履歴を確認中';

  @override
  String botsToolApprovalRecall(String name) {
    return '$name が履歴確認の許可を求めています';
  }

  @override
  String get botsToolWorkingTeam => 'チームを調整中';

  @override
  String botsToolApprovalTeam(String name) {
    return '$name がチーム調整の許可を求めています';
  }

  @override
  String get botsToolWorkingAsk => '質問を準備中';

  @override
  String botsToolApprovalAsk(String name) {
    return '$name が質問の許可を求めています';
  }

  @override
  String get botsToolWorkingWork => '作業中';

  @override
  String botsToolApprovalWork(String name) {
    return '$name が作業の許可を求めています';
  }

  @override
  String get botsEveryone => '全員';

  @override
  String get botsListSeparator => '、';

  @override
  String get botsNameSeparator => '、';

  @override
  String get botsGlyphSubagent => 'サブエージェント';

  @override
  String get botsGlyphWebSearch => 'Web 検索';

  @override
  String botsSenderPreview(String name, String preview) {
    return '$name：$preview';
  }

  @override
  String botsAgentSemantics(String title, String state) {
    return '$title、$state';
  }

  @override
  String botsViewMetric(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get botsEffortXhigh => '超高';

  @override
  String get botsRelayLimit => 'Bot 相互呼び出し上限';

  @override
  String get botsRelayLimitHint => 'あなたの直近の発言から Bot 同士のやり取りがこの回数に達すると一時停止します。1〜200 の整数を入力してください（空欄でデフォルト値）。';

  @override
  String botsRelayLimitDefault(int count) {
    return 'デフォルト：$count';
  }

  @override
  String get botsRelayLimitInvalid => '1〜200 の整数を入力してください';

  @override
  String get botsRelayLimitRestore => 'デフォルトに戻す';

  @override
  String get botsRelayLimitConnectionChanged => '接続が変わりました。このシートを閉じて開き直してください。';

  @override
  String get botsMobileUnsupportedTitle => 'DS Bot はまだモバイル未対応です';

  @override
  String get botsMobileApiRequired => '今のところ DSH Web でご利用ください';

  @override
  String get botsMobileApiMissing => 'モバイル未対応のため、今のところ DSH Web でご利用ください';

  @override
  String get botsCreationConnectionChanged => '接続が変わりました。現在のホストで作成するにはフォームを開き直してください。';

  @override
  String get botsTeamModeOff => 'このチャットではチームモードがオフです';

  @override
  String get botsTeamModeHint => 'オンにすると、リーダーエージェントが仲間を招いて共通のタスクボードで分担作業できます。';

  @override
  String get botsTeamModeKept => 'これまでの仲間とタスクは残っています。';

  @override
  String get botsTeamModeOn => 'チームモードをオンにする';

  @override
  String get botsTeamModeTurnOff => 'チームモードをオフにする';

  @override
  String get botsTeamModeOffDone => 'チームモードをオフにしました（仲間とタスクは保持されます）';

  @override
  String get botsTeamModeFailed => '切り替えできませんでした。もう一度お試しください';

  @override
  String get botsTeamModeUnsupported => 'この接続ではまだチームモードを切り替えられません';

  @override
  String get brandXiaomi => 'Xiaomi / Redmi';

  @override
  String get brandHuawei => 'Huawei';

  @override
  String get brandHonor => 'Honor';

  @override
  String get brandOppo => 'OPPO / OnePlus / realme';

  @override
  String get brandSamsung => 'Samsung';

  @override
  String get brandVivoOs => 'vivo / iQOO（OriginOS）';

  @override
  String get brandXiaomiOs => 'Xiaomi / Redmi（HyperOS、MIUI）';

  @override
  String get brandHuaweiOs => 'Huawei / Honor（HarmonyOS、MagicOS）';

  @override
  String get brandOppoOs => 'OPPO / OnePlus / realme（ColorOS）';

  @override
  String get brandSamsungOs => 'Samsung（One UI）';

  @override
  String get brandZhihu => 'Zhihu';

  @override
  String get catalogCurrentChat => '現在のチャット';

  @override
  String get catalogChatDetails => 'チャットの詳細';

  @override
  String get catalogChatDetailsSummary => '履歴・変更・進捗';

  @override
  String get catalogArtifacts => '出力ファイル';

  @override
  String get catalogArtifactsSummary => 'プレビュー・共有・保存';

  @override
  String get catalogFiles => 'ファイル';

  @override
  String get catalogFilesSummary => '閲覧とプレビュー';

  @override
  String get catalogTerminal => 'ターミナル';

  @override
  String get catalogTerminalSummary => 'ワークスペースのターミナル';

  @override
  String get catalogExport => 'チャットログをエクスポート';

  @override
  String get catalogExportSummary => 'ZIPにまとめる';

  @override
  String get catalogJobs => 'バックグラウンドタスク';

  @override
  String get catalogJobsSummary => '出力の確認・停止';

  @override
  String get catalogPlanGoal => '計画と目標';

  @override
  String get catalogPlanGoalSummary => '目標・計画・ToDo';

  @override
  String get catalogSkills => 'スキル';

  @override
  String get catalogSkillsSummary => 'チャットでスキルを使う';

  @override
  String get catalogSubagents => 'サブエージェント';

  @override
  String get catalogSubagentsSummary => '系統と状態・タップしてチャットを続行';

  @override
  String get catalogReference => 'ファイルやチャットを参照';

  @override
  String get catalogReferenceSummary => '入力欄で @ を使って参照';

  @override
  String get catalogAutomationSection => '自動化';

  @override
  String get catalogSchedules => '自動化タスク';

  @override
  String get catalogSchedulesSummary => '日時指定と定期実行タスク';

  @override
  String get catalogPermission => '権限';

  @override
  String get catalogPermissionSummary => '実行前に確認する条件を設定';

  @override
  String get catalogAgentPresets => 'エージェントプリセット';

  @override
  String get catalogModels => 'モデル';

  @override
  String get catalogModelsSummary => 'サブスクリプションとカスタム接続先';

  @override
  String get catalogPlugins => 'プラグイン';

  @override
  String get catalogPluginsSummary => 'インストール済みとプラグインマーケット';

  @override
  String get catalogCordisSummary => 'プラグインが作成した動的パネル';

  @override
  String get catalogAgentTeam => 'エージェントチーム';

  @override
  String get catalogAgentTeamSummary => 'メンバー・タスクボード・メッセージ';

  @override
  String get catalogCotTranslation => '思考プロセスの翻訳';

  @override
  String get catalogCotTranslationSummary => '思考を展開して「翻訳」をタップ';

  @override
  String get catalogVoiceInput => '音声入力';

  @override
  String get catalogVoiceInputSummary => '入力欄のマイク';

  @override
  String get catalogSearch => 'チャットを検索';

  @override
  String get catalogSearchSummary => 'タイトルや本文から検索';

  @override
  String get catalogWorkspaces => 'ワークスペース';

  @override
  String get catalogWorkspacesSummary => 'フォルダの追加と切り替え';

  @override
  String get catalogRemoteSummary => 'パソコンやサーバーに接続';

  @override
  String get catalogPhoneControl => 'スマホ操作';

  @override
  String get catalogPhoneControlSummary => '画面を見て操作を代行';

  @override
  String get catalogWebSummary => 'DSH公式インターフェース';

  @override
  String get catalogPluginPanel => 'プラグインパネル';

  @override
  String get catalogHostPluginMissing => 'このホストにはこのプラグインがありません';

  @override
  String get catalogAllFeatures => 'すべての機能';

  @override
  String get catalogAllFeaturesSubtitle => 'Web版の機能もすべてここにあります';

  @override
  String get catalogOpenChatFirst => '先にチャットを開いてください';

  @override
  String get catalogNoOpenChat => '開いているチャットがありません';

  @override
  String get catalogOpenChat => '現在開いているチャット';

  @override
  String get catalogOpenOrCreateChat => '先にチャットを開くか新しく作成してください';

  @override
  String get catalogCordisHostClient => 'バックエンドと画面';

  @override
  String get catalogCordisHostOnly => 'バックエンドのみ';

  @override
  String get catalogCordisClientOnly => '画面のみ';

  @override
  String get catalogCordisPluginGone => 'プラグインはすでに存在しません';

  @override
  String get catalogCordisStopFailed => '停止できませんでした';

  @override
  String get catalogCordisRemoveOne => '停止して削除します。';

  @override
  String get catalogCordisRemove => '削除';

  @override
  String get catalogCordisRemoved => '削除しました';

  @override
  String get catalogCordisRemoveFailed => '削除できませんでした';

  @override
  String get catalogCordisChat => '所属チャット';

  @override
  String get catalogCordisMakeup => '構成';

  @override
  String get catalogCordisStopping => '停止中…';

  @override
  String get catalogCordisRemoving => '削除中…';

  @override
  String get catalogSeatGone => 'プラグインは利用できなくなりました';

  @override
  String catalogCordisRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String catalogCordisRemoveVersions(int versions) {
    return '停止して全$versions個のバージョンを削除します。';
  }

  @override
  String catalogCordisVersionCount(int count) {
    return '$count個';
  }

  @override
  String get catalogToolsSection => 'ツール';

  @override
  String get catalogAllSettings => 'すべての設定';

  @override
  String get chatBackgroundTaskNotice => 'バックグラウンドタスク通知';

  @override
  String get chatBackgroundTaskMessage => 'バックグラウンドタスクメッセージ';

  @override
  String chatHeaderJobs(int count) {
    return 'バックグラウンドタスク $count件';
  }

  @override
  String get chatDeclineQuestion => 'スキップ';

  @override
  String get chatChats => 'チャット一覧';

  @override
  String get chatViewChatDetails => 'チャット詳細を見る';

  @override
  String get chatUnsent => '未送信';

  @override
  String get chatFailedSubmission => '未送信 · 入力を保持';

  @override
  String get chatEditFailedSubmission => '編集して再送';

  @override
  String get chatErrReasoningEffortUnsupported => '現在のモデルはこの推論レベルに対応していません。レベルを調整するかモデルを変更してください';

  @override
  String get chatSteerNextStep => '割り込み指示 · 次のステップで反映';

  @override
  String get chatQueuedAfterTurn => '待機中 · このターン終了後に送信';

  @override
  String get chatSteering => '割り込み指示中';

  @override
  String get chatQueued => '待機中';

  @override
  String get chatStoppingTurn => 'このターンを停止中';

  @override
  String get chatSending => '送信中';

  @override
  String get chatSendNow => '今すぐ送信';

  @override
  String get chatSwitchToSteer => '割り込み指示に切替';

  @override
  String get chatWithdraw => '取り消し';

  @override
  String get chatContinuedInNewChat => '新しいチャットで続行しました';

  @override
  String get chatReadOriginalImageFailed => '元画像を読み込めませんでした。再試行してください';

  @override
  String get chatRegenerateFailed => '再生成に失敗しました';

  @override
  String get chatRegeneratedInNewChat => '回答を再生成中';

  @override
  String get chatRegenerateQueueUnknown => '新しいチャットに待機中メッセージが引き継がれたか確認できなかったため、入力欄に戻しました。確認してから送信してください';

  @override
  String get chatOpenedInNewChatReattach => '送信すると新バージョンとして保存されます。添付ファイルは付け直してください';

  @override
  String get chatOpenedInNewChat => '編集中です。送信すると新バージョンとして保存されます';

  @override
  String chatForkQueuedLeft(String message, int left) {
    return '$message（待機中メッセージ$left件は引き継がれませんでした）';
  }

  @override
  String get chatReturnToOriginal => '元のチャットに戻る';

  @override
  String chatWaitingCount(int count) {
    return '承認待ち $count件';
  }

  @override
  String chatWaitingBackToBottom(int count) {
    return '承認待ち $count件、最下部へ戻る';
  }

  @override
  String get chatBackToBottom => '最下部へ戻る';

  @override
  String get chatCreateFailed => '新しいチャットを作成できませんでした';

  @override
  String chatPresetFallback(String missing, String used) {
    return 'プリセット「$missing」が読み込まれていないため、このチャットは「$used」で開始しました';
  }

  @override
  String chatPresetFallbackNoDefault(String used) {
    return 'デフォルトプリセットが未設定のため、このチャットは「$used」で開始しました';
  }

  @override
  String get chatSendMode => '送信方法';

  @override
  String get chatSteer => '割り込み指示';

  @override
  String get chatSteerHint => '中断せず、AIが次のステップで確認します';

  @override
  String get chatInterruptAndSend => '中断して送信';

  @override
  String get chatInterruptHint => '現在の作業を止め、こちらを優先処理します';

  @override
  String get chatQueue => 'キューに追加';

  @override
  String get chatQueueHint => 'このターン終了後に送信します';

  @override
  String get chatDictateMore => '続けて話す';

  @override
  String get chatDictateMoreHint => '話した内容を下書きに追加します';

  @override
  String chatKeyContextSemantics(String percent) {
    return 'コンテキスト使用率 $percent';
  }

  @override
  String get chatWithdrawnEditable => '取り消しました。編集して再送できます';

  @override
  String get chatWithdrawn => '取り消しました';

  @override
  String chatAttachmentLimit(int count) {
    return '1メッセージあたり最大$count件まで添付できます';
  }

  @override
  String get chatAttachmentPermission => '権限が不足しています。システム設定で許可してください';

  @override
  String get chatOpenAttachmentFailed => '添付ファイルを開けませんでした';

  @override
  String get chatReadFailed => '読み込めませんでした';

  @override
  String get chatReadImageFailed => '画像を読み込めませんでした';

  @override
  String get chatOpenChatFirst => '先にチャットを開いてください';

  @override
  String get chatTurnCompleted => 'このターンは完了しました';

  @override
  String get chatTurnError => 'このターンでエラーが発生しました';

  @override
  String get chatAnswerHint => '回答を入力…';

  @override
  String get chatAnswerMode => 'テキストを質問への回答として送信';

  @override
  String get chatMessageMode => '新しいメッセージを送信';

  @override
  String get chatQuestionAnswered => '回答済み';

  @override
  String get chatDisconnected => '切断されました';

  @override
  String get chatReconnecting => '再接続中';

  @override
  String get chatGenerating => '生成中';

  @override
  String get chatGoToSettings => '設定を開く';

  @override
  String get chatConnectToSend => 'エンジンに接続すると送信できます';

  @override
  String get chatGeneratingSteerHint => '生成中 · そのまま割り込み指示できます';

  @override
  String get chatComposerHint => 'DSHにメッセージを送る…';

  @override
  String get chatStopGenerating => '生成を停止';

  @override
  String get chatGoal => 'ゴール';

  @override
  String get chatGoalActions => 'ゴール操作';

  @override
  String get chatGoalBlocked => 'ブロック中';

  @override
  String chatGoalRoundLimit(int rounds, int max) {
    return '第 $rounds / $max ターン';
  }

  @override
  String chatGoalRound(int rounds) {
    return '第 $rounds ターン';
  }

  @override
  String get chatEditGoal => 'ゴールを編集';

  @override
  String get chatPauseGoal => '一時停止';

  @override
  String get chatPauseGoalHint => '自動進行を一時停止します';

  @override
  String get chatResumeGoal => '再開';

  @override
  String get chatResumeGoalHint => '自動進行を再開します';

  @override
  String get chatClearGoal => 'ゴールをクリア';

  @override
  String get chatGoalHint => 'どんなゴールを達成したいですか？';

  @override
  String get chatClearGoalTitle => 'ゴールをクリアしますか？';

  @override
  String chatTodoCurrent(String content) {
    return '実行中：$content';
  }

  @override
  String chatTodoNext(String content) {
    return '次へ：$content';
  }

  @override
  String get chatTodoAllDone => 'すべて完了';

  @override
  String chatTodoSemantics(String count, String label) {
    return 'ToDo $count、$label';
  }

  @override
  String get chatCollapseTodos => 'リストを折りたたむ';

  @override
  String get chatExpandTodos => 'リストを展開';

  @override
  String chatDockFolded(int count) {
    return '$count件のステータスバーを折りたたみ済み';
  }

  @override
  String get chatDockSpread => '展開';

  @override
  String get chatDockFold => 'ステータスバーを折りたたむ';

  @override
  String get chatDockNext => '次のカード';

  @override
  String get chatDockPrevious => '前のカード';

  @override
  String get chatTodoNotStarted => '未開始';

  @override
  String get chatFile => 'ファイル';

  @override
  String get chatFolder => 'フォルダ';

  @override
  String get chatChat => 'チャット';

  @override
  String get chatSubagent => 'サブエージェント';

  @override
  String get chatRecent => '最近';

  @override
  String get chatMentionSearching => '検索中…';

  @override
  String get chatMentionNoFiles => '一致するファイルがありません';

  @override
  String get chatMentionNoMatches => '一致するファイルやチャットがありません';

  @override
  String get chatQuote => '引用';

  @override
  String get chatOpenFolder => 'フォルダを開く';

  @override
  String get chatJustNow => 'たった今';

  @override
  String chatMentionAgeMinutes(int count) {
    return '$count分';
  }

  @override
  String chatMentionAgeHours(int count) {
    return '$count時間';
  }

  @override
  String chatMentionAgeDays(int count) {
    return '$count日';
  }

  @override
  String chatMentionAgeMonths(int count) {
    return '$countか月';
  }

  @override
  String chatMentionAgeYears(int count) {
    return '$count年';
  }

  @override
  String get chatMermaidChart => 'Mermaid図';

  @override
  String get chatPreview => 'プレビュー';

  @override
  String get chatUnwrapLines => '折り返さない';

  @override
  String get chatWrapLines => '自動折り返し';

  @override
  String get chatAlertNote => '注記';

  @override
  String get chatAlertTip => 'ヒント';

  @override
  String get chatAlertImportant => '重要';

  @override
  String get chatAlertWarning => '警告';

  @override
  String get chatAlertCaution => '注意';

  @override
  String get chatImage => '画像';

  @override
  String get chatImageNotFound => '画像が見つかりません';

  @override
  String get chatImageOffline => 'DSH未接続';

  @override
  String get chatImageTooLarge => '画像サイズが大きすぎます';

  @override
  String get chatImageReadFailed => 'ファイルを読み込めません';

  @override
  String get chatImageDisplayFailed => '表示できません';

  @override
  String get chatImageTapToView => 'タップして表示';

  @override
  String get chatImageTapToRetry => 'タップして再試行';

  @override
  String get chatImageUnsupportedAddress => '非対応のURLです';

  @override
  String get chatMermaidNeedsNetwork => 'ネットワーク接続が必要';

  @override
  String get chatMermaidSyntaxError => '図の構文に誤りがあります';

  @override
  String get chatChartPreview => '図のプレビュー';

  @override
  String get chatCopyCode => 'コードをコピー';

  @override
  String get chatChartClosed => '図を閉じました';

  @override
  String get chatViewTurnTrace => 'このターンの軌跡を見る';

  @override
  String chatTokensPerSecond(int count) {
    return '約 $count トークン/秒';
  }

  @override
  String get chatNoTokensStreaming => '出力待機中';

  @override
  String chatCurrentStep(String step) {
    return '現在のステップ $step';
  }

  @override
  String chatTodoProgress(int done, int total) {
    return 'ToDo進捗 $done/$total';
  }

  @override
  String chatProgress(int done, int total) {
    return '進捗 $done/$total';
  }

  @override
  String get chatApproveCommand => 'このコマンドの実行を許可しますか？';

  @override
  String get chatApproveWrite => 'このファイルへの書き込みを許可しますか？';

  @override
  String get chatApproveEdit => 'このファイルの編集を許可しますか？';

  @override
  String get chatApproveWebpage => 'このウェブページを開くことを許可しますか？';

  @override
  String get chatApproveSearch => 'ウェブ検索を許可しますか？';

  @override
  String chatApproveTool(String name) {
    return '「$name」の使用を許可しますか？';
  }

  @override
  String get chatDecline => '拒否';

  @override
  String get chatAllowOnce => '今回のみ許可';

  @override
  String get chatAllowSimilar => '同種を許可';

  @override
  String chatAllowSimilarRule(String rule) {
    return '同種を許可 · $rule';
  }

  @override
  String get chatAllowSessionBypass => 'このチャットはすべて許可';

  @override
  String get chatAllowForChat => 'このチャットではすべて許可';

  @override
  String get chatSaveToDownloads => '「ダウンロード」に保存';

  @override
  String get chatCopyPath => 'パスをコピー';

  @override
  String get chatOpenInDefaultApp => '既定のアプリで開く';

  @override
  String get chatDownloadsFolderHint => 'ダウンロード/DSH-Go フォルダ';

  @override
  String chatSavedToDownloadsPath(String path) {
    return 'ダウンロード/$path に保存しました';
  }

  @override
  String chatSavedToPath(String path) {
    return '$path に保存しました';
  }

  @override
  String chatDeliveredFiles(int count) {
    return '$count件のファイルを受け渡しました';
  }

  @override
  String chatGeneratedFiles(int count) {
    return '$count件のファイルを生成しました';
  }

  @override
  String chatAllFiles(int count) {
    return '全$count件のファイル';
  }

  @override
  String get chatCollapseFileList => 'ファイル一覧を折りたたむ';

  @override
  String chatExpandAllFiles(int count) {
    return '全$count件のファイルを展開';
  }

  @override
  String get chatDownloading => 'ダウンロード中…';

  @override
  String chatDownloadingPercent(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get chatOpening => '開いています…';

  @override
  String get chatSavingToDownloads => '「ダウンロード」に保存中…';

  @override
  String get chatOpenInPhoneApp => 'この端末のアプリで開く';

  @override
  String get chatMoreActions => 'その他の操作';

  @override
  String get chatAlreadyInDownloads => 'この端末の「ダウンロード」に保存済み';

  @override
  String get chatArtifactCopyPathOnly => 'この接続ではファイルを読み取れません。パスのみコピーできます';

  @override
  String get chatReplying => '返信中';

  @override
  String get chatInterrupted => '中断されました';

  @override
  String get chatGallery => 'アルバム';

  @override
  String get chatTakePhoto => '写真を撮る';

  @override
  String get chatAddAttachment => '画像またはファイルを追加';

  @override
  String chatRemoveAttachment(String name) {
    return '「$name」を削除';
  }

  @override
  String get chatAutoApproveCommands => 'コマンドを自動許可';

  @override
  String get chatAutoApproving => '自動許可中';

  @override
  String chatViewMoreChanges(int count) {
    return '変更を見る（他$countファイル）';
  }

  @override
  String get chatViewChanges => '変更を見る';

  @override
  String chatChangedFiles(int count) {
    return '$count件のファイルを変更';
  }

  @override
  String chatMoreFiles(int count) {
    return '他$countファイル';
  }

  @override
  String chatFileChangeSemantics(String path, int added, int removed) {
    return '$path、$added行追加、$removed行削除';
  }

  @override
  String get chatNewFileSuffix => '  新規';

  @override
  String get chatPathCopied => 'パスをコピーしました';

  @override
  String chatCommandCompacted(int count, String tokens) {
    return '$count件の履歴を圧縮しました（約 $tokens トークン）';
  }

  @override
  String chatCommandPermissionChanged(String name) {
    return '$nameに切り替えました';
  }

  @override
  String chatCommandCurrentPermission(String name) {
    return '現在の権限：$name';
  }

  @override
  String get chatCommandUnknownPermission => 'その権限プリセットはありません';

  @override
  String get chatCommandFeedbackRequired => 'フィードバック内容を入力してから送信してください';

  @override
  String get chatCommandFeedbackSubmitted => 'フィードバックを送信しました';

  @override
  String get chatCommandNothingToCompact => '圧縮できる内容がまだありません';

  @override
  String get chatCommandCompactionCancelled => '圧縮をキャンセルしました';

  @override
  String get chatCommandCompactionRunning => 'コンテキストを圧縮中…';

  @override
  String get chatCommandCompactionCancelling => '圧縮をキャンセルしています。ホストの確認を待機中…';

  @override
  String get chatCommandCompactionUnconfirmed => '現在圧縮状態を確認できません';

  @override
  String get chatCommandCompactionPrevious => '前回の結果が未確認です。先にチャットを確認してください';

  @override
  String get chatCommandCompactionCheck => '状態を確認';

  @override
  String get chatCommandCompactionResume => '再開';

  @override
  String get chatCommandCompactionStorage => '圧縮リクエストを保存できなかったため送信していません';

  @override
  String get chatCommandCompactionBusy => '処理中です。しばらくしてから圧縮してください';

  @override
  String get chatCommandCompactedSaveFailed => '圧縮しましたが保存できませんでした';

  @override
  String get chatCommandCompactUsage => '/compact に引数は不要です';

  @override
  String get chatCommandHistoryChanged => 'チャット内容が変更されました。もう一度お試しください';

  @override
  String get chatCommandCompactionFailed => '圧縮を完了できませんでした。もう一度お試しください';

  @override
  String get chatCommandCompactionIncomplete => '圧縮が完了しませんでした。チャットを確認してください';

  @override
  String get chatCommandPlanEnabled => 'プランモードに入りました';

  @override
  String get chatCommandPlanEnabling => '次のステップからプランモードに入ります';

  @override
  String get chatCommandPlanDisabled => 'プランモードを終了しました';

  @override
  String get chatCommandPlanDisabling => '次のステップからプランモードを終了します';

  @override
  String get chatCommandPlanCancelled => 'プランモードへの移行をキャンセルしました';

  @override
  String get chatCommandPlanInactive => '現在プランモードではありません';

  @override
  String get chatCommandPlanNoAttachments => 'プランモード終了時はファイルを添付できません';

  @override
  String get chatCommandNoGoal => 'ゴールはまだ設定されていません';

  @override
  String get chatCommandGoalRequired => '新しいゴールを入力してから送信してください';

  @override
  String get chatCommandGoalAttachments => '添付ファイルはゴールと一緒に送信してください';

  @override
  String get chatCommandGoalCleared => 'ゴールをクリアしました';

  @override
  String get chatCommandGoalInvalid => '現在は実行できません。ゴールを確認してください';

  @override
  String get chatCommandGoalExists => 'すでにゴールがあります。編集またはクリアしてから設定してください';

  @override
  String get chatCommandGoalCreated => 'ゴールを設定しました';

  @override
  String get chatCommandGoalUpdated => 'ゴールを更新しました';

  @override
  String get chatCommandGoalPaused => 'ゴールを一時停止しました';

  @override
  String get chatCommandGoalResumed => 'ゴールを再開しました';

  @override
  String get chatCommandCurrentGoal => '現在のゴール';

  @override
  String get chatCommandGoalBlocked => '対応待ち';

  @override
  String chatCommandGoalSummary(String title, String objective, String status, int rounds, int max) {
    return '$title\n$objective\n$status · 第 $rounds/$max ターン';
  }

  @override
  String get chatCommandFailed => '実行に失敗しました';

  @override
  String get chatImageStorageDenied => 'ストレージ権限がないため保存できませんでした';

  @override
  String get chatImageCannotSave => 'この画像は保存できません';

  @override
  String get chatImageDownloadFailed => '画像のダウンロードに失敗しました。再試行してください';

  @override
  String get chatImageSaveFailed => '保存に失敗しました。再試行してください';

  @override
  String get chatImageSavedToPhotos => 'アルバムに保存しました';

  @override
  String get chatShareFailed => '共有メニューを開けませんでした';

  @override
  String get chatSubmit => '送信';

  @override
  String get chatSelectText => 'テキストを選択';

  @override
  String get chatRegenerate => '再生成';

  @override
  String get chatPreviousReplyVersion => '前の回答バージョン';

  @override
  String get chatNextReplyVersion => '次の回答バージョン';

  @override
  String get chatBranchFromHere => 'ここからフォーク';

  @override
  String get chatEditAndResend => '編集して再送';

  @override
  String get chatRegenerateHint => '元の回答を残したまま、同じチャット内でバージョンを切り替えられます。';

  @override
  String get chatBranchHint => '新しいチャットで続きを行います（元のチャットはそのまま残ります）。';

  @override
  String get chatEditResendHint => '入力欄で編集して再送すると新バージョンを追加できます。添付ファイルは付け直してください。';

  @override
  String get chatSaveToPhotos => 'アルバムに保存';

  @override
  String get chatCopyAll => 'すべてコピー';

  @override
  String get chatRequestRetrying => 'リクエスト失敗、再試行中';

  @override
  String chatRequestRetryAttempt(int count) {
    return 'リクエスト失敗、再試行中（$count回目）';
  }

  @override
  String chatRequestRetryLimit(int count, int max) {
    return 'リクエスト失敗、再試行中（$count/$max）';
  }

  @override
  String chatSubscriptionExpired(String name) {
    return '$name のログイン期限が切れました';
  }

  @override
  String get chatProviderKeyMissing => 'このプロバイダにはまだAPIキーが設定されていません';

  @override
  String get chatDeepSeekKeyMissing => 'DeepSeek APIキーがまだ設定されていません';

  @override
  String get chatStillOnApiKeyChannel => 'このチャットはまだAPIキー経路を使用しています';

  @override
  String get chatUseDeepSeekAccount => 'DeepSeekアカウントを使う';

  @override
  String get chatMovedToDeepSeekAccount => 'APIキーがないため、DeepSeekアカウントに切り替えました';

  @override
  String get chatOutputLimitReached => '1回あたりの出力上限に達しました';

  @override
  String get chatTurnBlocked => 'このターンはブロックされました';

  @override
  String get chatTurnEngineRestarted => 'このターンは中断されたか、別のエンジンプロセスで実行中です';

  @override
  String get chatSignInAgain => '再ログイン';

  @override
  String chatQuestionsTitle(int count) {
    return '$count件の質問があります';
  }

  @override
  String get chatOneQuestion => '質問があります';

  @override
  String get chatMultipleChoices => '複数選択可';

  @override
  String get chatCustomAnswer => 'その他の回答';

  @override
  String get chatCustomAnswerHint => '回答を入力してください';

  @override
  String chatQuoteSemantics(String text) {
    return '引用：$text';
  }

  @override
  String get chatRemoveQuote => '引用を削除';

  @override
  String get chatReadOnlySubagent => '単発サブエージェント（閲覧のみ）';

  @override
  String get chatThinkingActive => '思考中';

  @override
  String get chatThinking => '思考';

  @override
  String get chatTranslate => '翻訳';

  @override
  String get chatTranslationUnavailable => '翻訳は現在利用できません';

  @override
  String get chatViewOriginal => '原文を見る';

  @override
  String get chatViewTranslation => '訳文を見る';

  @override
  String get chatTranslating => '翻訳中';

  @override
  String chatToolFailures(String label, int count) {
    return '$label、$count件失敗';
  }

  @override
  String get chatToolNeedsApproval => '実行するには承認が必要です';

  @override
  String get chatCommand => 'コマンド';

  @override
  String chatToolLineRange(int first, int last) {
    return ' · $first⁠–⁠$last行目';
  }

  @override
  String get chatParameters => 'パラメータ';

  @override
  String get chatOutput => '出力';

  @override
  String get chatResult => '結果';

  @override
  String get chatError => 'エラー';

  @override
  String get chatChanges => '変更';

  @override
  String get chatContent => '内容';

  @override
  String get chatNoOutput => '出力なし';

  @override
  String get chatSearchIncomplete => '読み取れなかったディレクトリがあるため、結果が不完全な可能性があります';

  @override
  String get chatToolDeclined => 'このツール呼び出しは拒否されました';

  @override
  String get chatToolRunning => '実行中…';

  @override
  String get chatNoDetails => '詳細はまだありません';

  @override
  String chatOutputHiddenLines(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '途中 $shown行を省略');
    return '$_temp0';
  }

  @override
  String chatOutputHiddenChars(String count) {
    return '途中 $count文字を省略';
  }

  @override
  String chatOutputSummary(int count, String lines, String chars) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '全$lines行');
    return '$_temp0 · $chars文字';
  }

  @override
  String get chatOutputViewAll => 'すべて表示';

  @override
  String get chatOutputCopyAll => '全文をコピー';

  @override
  String get chatOutputCopied => '全文をコピーしました';

  @override
  String get chatOutputToEnd => '末尾へ移動';

  @override
  String get chatOutputToStart => '先頭へ戻る';

  @override
  String get chatErrApiKey => 'APIキーが無効または期限切れです';

  @override
  String get chatErrForbidden => '認証情報が無効か権限が不足しています';

  @override
  String get chatErrBalance => '残高が不足しています';

  @override
  String get chatErrAccountQuota => 'アカウントのクォータを使い切りました';

  @override
  String get chatErrRateLimit => 'リクエストが多すぎます。しばらくしてから再試行してください';

  @override
  String get chatErrContextLength => 'チャットが長すぎます。/compact も失敗する場合は新しいチャットか別モデルをお試しください';

  @override
  String get chatErrModelUnavailable => 'モデルサービスが一時的に利用できません';

  @override
  String get chatErrModelTimeout => 'モデルの応答がタイムアウトしました';

  @override
  String get chatErrModelConnection => 'モデルサービスに接続できませんでした';

  @override
  String get chatErrModelEmpty => 'モデルから内容が返りませんでした';

  @override
  String get chatErrEngineOutdated => 'このモデルには新しいバージョンのエンジンが必要です';

  @override
  String get chatErrModelUnsupported => 'このモデルは利用できません';

  @override
  String get chatSwitchModel => 'モデルを変更';

  @override
  String get chatErrTurn => 'このターンでエラーが発生しました';

  @override
  String chatTurnSteps(int count) {
    return '$countステップ';
  }

  @override
  String chatTurnFootnoteSemantics(String summary) {
    return 'このターン $summary、軌跡を見る';
  }

  @override
  String chatTurnToolCalls(int count) {
    return 'ツール呼び出し $count回';
  }

  @override
  String chatTurnMessages(int count) {
    return 'メッセージ $count件';
  }

  @override
  String chatTurnThoughts(int count) {
    return '思考ブロック $count件';
  }

  @override
  String chatGoalSemantics(String objective) {
    return 'ゴール、$objective';
  }

  @override
  String chatGoalStateSemantics(String objective, String state) {
    return 'ゴール、$objective、$state';
  }

  @override
  String chatTodoItemSemantics(String content, String state) {
    return '$content、$state';
  }

  @override
  String chatMentionSemantics(String kind, String label) {
    return '$kind：$label';
  }

  @override
  String chatArtifactSemantics(String name, String description) {
    return '$name、$description';
  }

  @override
  String get chatTimeline => 'タイムライン';

  @override
  String chatTimelineSemantics(String title, String percent) {
    return 'タイムライン：$title、進捗 $percent';
  }

  @override
  String get chatTimelineTasks => 'タスク';

  @override
  String get chatTimelineEmpty => 'タスクツリーはまだありません';

  @override
  String chatTimelineBlockedBy(String reason) {
    return 'ブロック理由：$reason';
  }

  @override
  String get chatTimelineUncertain => '未確定の事項';

  @override
  String get chatTimelineForYou => 'あなたの対応が必要';

  @override
  String get chatTimelineDone => '完了';

  @override
  String get chatTimelineActive => '進行中';

  @override
  String get chatTimelinePending => '未開始';

  @override
  String get chatTimelineBlocked => 'ブロック中';

  @override
  String chatTimelineReportMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String chatTimelineReportHours(int hours) {
    return '$hours時間';
  }

  @override
  String get chatTimelineNow => '作業中';

  @override
  String chatTimelineUpdated(String when) {
    return '$whenに更新';
  }

  @override
  String chatTimelineShare(String percent) {
    return '親グループの $percent';
  }

  @override
  String chatTimelineTaskCount(int count) {
    return '$count件のタスク';
  }

  @override
  String get chatTimelineAsk => '対応待ち';

  @override
  String get chatTimelinePaused => '一時停止中';

  @override
  String get chatTimelinePause => '一時停止';

  @override
  String get chatTimelineResume => '再開';

  @override
  String get chatTimelinePausePlan => 'プラン全体を一時停止';

  @override
  String get chatTimelineResumePlan => 'プラン全体を再開';

  @override
  String get chatTimelinePauseHint => 'DSHは安全な区切りで停止し、これまでの進捗を保持します';

  @override
  String get chatTimelineResumeHint => 'DSHは停止した箇所から作業を再開します';

  @override
  String get chatTimelineDiscuss => 'メモを残す';

  @override
  String get chatTimelineDiscussHint => 'タイムラインに保存され、DSHが安全な区切りで確認・返信します';

  @override
  String get chatTimelinePriority => '優先度';

  @override
  String get chatTimelinePriorityNone => 'なし';

  @override
  String get chatTimelineActions => 'その他の操作';

  @override
  String chatTimelineAbout(String title) {
    return '「$title」について';
  }

  @override
  String get chatTimelineNoteHint => 'DSHに伝えたいこと…';

  @override
  String get chatTimelineNoteSend => '送信';

  @override
  String get chatTimelineYou => 'あなた';

  @override
  String get chatTimelineAsked => 'DSHに伝えました。安全な区切りで対応します';

  @override
  String get chatTimelineNoted => 'メモをDSHに送信しました';

  @override
  String get chatTimelineSavedOnly => 'タイムラインに保存しましたがDSHへ通知できませんでした。後ほどもう一度お伝えください';

  @override
  String get chatTimelineUnavailable => 'このホストではスマホからタイムラインを変更できません';

  @override
  String get chatTimelineEditFailed => '変更できませんでした。再試行してください';

  @override
  String get chatTimelineReceiptWaiting => 'DSHの対応待ち';

  @override
  String get chatTimelineReceiptSending => '送信中';

  @override
  String get chatTimelineReceiptUnknown => '届いていない可能性があります';

  @override
  String get chatTimelineOutcomeApplied => '対応済み';

  @override
  String get chatTimelineOutcomeCompleted => '完了';

  @override
  String get chatTimelineOutcomeAnswered => '返信済み';

  @override
  String get chatTimelineOutcomeUnavailable => '対応できませんでした';

  @override
  String get chatTimelineOutcomeSuperseded => '新しいリクエストに置き換わりました';

  @override
  String get chatTimelineMsgControls => '作業コントロール';

  @override
  String get chatTimelineMsgNotes => 'ディスカッション';

  @override
  String get chatTimelineMsgTask => 'タスク';

  @override
  String get chatTimelineMsgPlan => 'プラン';

  @override
  String get chatTimelineMsgLatest => '最新の進捗';

  @override
  String get chatTimelineMsgDetails => '詳細';

  @override
  String get chatTimelineMsgReference => '返信参照';

  @override
  String get chatTimelineMsgPause =>
      '安全なチェックポイントで、この範囲の進行中または未開始タスクを一時停止し理由を記録してください。保存済みの進捗と既存のブロッカーは維持してください。他にも依頼された作業があれば継続し、なければこのターンを終了してください。';

  @override
  String get chatTimelineMsgResume => '進捗を維持したまま選択範囲のタスクを再開してください。先に依存ブロッカーを確認し、実行可能な末端タスクを進行中にしてから作業を始めてください。';

  @override
  String get chatTimelineMsgControlReply => 'タスク状態の変更を記録したうえで、返信参照を使い timeline_reply で結果またはブロッカーを報告してください。';

  @override
  String get chatTimelineMsgNoteRequest => '安全なチェックポイントでユーザーメモに対応し、返信参照を使い timeline_reply で結果を保存してから現在の作業を続けてください。';

  @override
  String get chatTimelineMsgUserNote => 'ユーザーメモ';

  @override
  String get chatTimelineChronicle => 'クロニクル';

  @override
  String get chatTimelineChronicleAll => 'すべて';

  @override
  String get chatTimelineChronicleReports => '定期レポート';

  @override
  String get chatTimelineChronicleMilestones => 'タスク推移';

  @override
  String get chatTimelineChronicleDiscussions => 'ディスカッション';

  @override
  String get chatTimelineChronicleEmpty => '記録はまだありません';

  @override
  String chatTimelineCalls(int count) {
    return '$count回呼び出し';
  }

  @override
  String chatTimelineMoved(int count) {
    return '$count件のタスクを進行';
  }

  @override
  String chatTimelineHiatus(String span) {
    return '休止 $span';
  }

  @override
  String chatTimelineShowMore(int count) {
    return '残り$count件を表示';
  }

  @override
  String get chatTimelineShowLess => '折りたたむ';

  @override
  String get chatTimelineReadMore => '全文を表示';

  @override
  String get chatTimelineChildReports => '下位レポート集計';

  @override
  String chatTimelineInspectRollup(String levels) {
    return '下位レポート集計を見る（$levels）';
  }

  @override
  String get chatTimelineAwaitingReply => 'DSHの返信待ち';

  @override
  String get chatTimelineOpenDetails => '詳細';

  @override
  String get chatTimelineHistory => '推移履歴';

  @override
  String get chatTimelineRelatedReports => '関連レポート';

  @override
  String get chatTimelineSubtasks => 'サブタスク';

  @override
  String get chatTimelineDescription => '説明';

  @override
  String get chatTimelineDetailsText => '詳細記録';

  @override
  String get chatTimelineLatestNote => '最新メモ';

  @override
  String get chatTimelineUnits => '完了量';

  @override
  String get chatTimelineWeight => '重み';

  @override
  String get chatTimelineSerial => '順次実行';

  @override
  String get chatTimelineParallel => '並列実行';

  @override
  String get chatTimelineCreated => '作成日時';

  @override
  String get chatTimelineLastUpdate => '更新日時';

  @override
  String get chatTimelineCoverage => '対象期間';

  @override
  String get chatTimelineWorked => '作業時間';

  @override
  String chatTimelineWorkedFor(String span) {
    return '$span作業';
  }

  @override
  String get chatTimelineToolCalls => 'ツール呼び出し';

  @override
  String get chatTimelineCadence => '周期';

  @override
  String get chatTimelineProgressLines => '進捗';

  @override
  String get chatTimelineWindowTasks => 'この期間に進んだタスク';

  @override
  String chatTimelineAllNotes(int count) {
    return '全$count件のディスカッション';
  }

  @override
  String chatTimelineReportError(String error) {
    return '最新レポートの作成に失敗しました：$error';
  }

  @override
  String get chatTimelineGone => 'この項目はすでにタイムラインにありません';

  @override
  String chatTimelineRenamed(String title) {
    return '当時の名称：「$title」';
  }

  @override
  String get chatTimelineMsgReport => 'レポート';

  @override
  String get chatTimelineMsgProgress => '進捗';

  @override
  String get chatTimelineMsgUncertain => '未確定事項';

  @override
  String get chatTimelineMsgUserActions => 'あなたができること';

  @override
  String chatTimelineSpanDays(int days, int hours) {
    return '$days日$hours時間';
  }

  @override
  String chatTimelineSpanDaysOnly(int days) {
    return '$days日';
  }

  @override
  String get chatRetrying => '再試行中…';

  @override
  String get chatContinuing => '続行中…';

  @override
  String get chatHtmlPage => 'ウェブページ';

  @override
  String chatHtmlFixMessage(String title, String errors) {
    return 'ウェブページ「$title」の実行中にエラーが発生しました：\n$errors\n修正した完全なHTMLをもう一度出力してください。';
  }

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonCopied => 'コピー済み';

  @override
  String get commonSave => '保存';

  @override
  String get commonSettings => '設定';

  @override
  String get commonBack => '戻る';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonDone => '完了';

  @override
  String get commonDelete => '削除';

  @override
  String get commonInstall => 'インストール';

  @override
  String get commonShare => '共有';

  @override
  String get commonAdd => '追加';

  @override
  String get commonEdit => '編集';

  @override
  String get commonClear => 'クリア';

  @override
  String get commonCollapse => '折りたたむ';

  @override
  String get commonEnable => '有効にする';

  @override
  String get commonOpen => '開く';

  @override
  String get commonDetails => '詳細';

  @override
  String get commonMore => 'その他';

  @override
  String get commonCreate => '作成';

  @override
  String get commonSend => '送信';

  @override
  String get commonStop => '停止';

  @override
  String get commonPaste => '貼り付け';

  @override
  String get commonHide => '非表示';

  @override
  String get commonLater => 'あとで';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonRename => '名前を変更';

  @override
  String get commonContinue => '続行';

  @override
  String get commonNotSet => '未設定';

  @override
  String get commonDefault => 'デフォルト';

  @override
  String get commonSaved => '保存しました';

  @override
  String get commonSaveFailed => '保存できませんでした';

  @override
  String get commonSaveFailedRetry => '保存できませんでした。再試行してください';

  @override
  String get commonFailedTryAgain => '完了できませんでした。もう一度お試しください';

  @override
  String get commonEngineUnreachable => 'エンジンに接続できませんでした';

  @override
  String get commonStorageFull => 'ストレージ容量が不足しています';

  @override
  String get commonConnectionFailed => '接続に失敗しました';

  @override
  String get commonCopyLink => 'リンクをコピー';

  @override
  String get commonOpenWith => '他のアプリで開く';

  @override
  String get commonOpenInWeb => 'DSH Webで開く';

  @override
  String get commonUntitledChat => '無題のチャット';

  @override
  String get commonNewChat => '新しいチャット';

  @override
  String get commonYesterday => '昨日';

  @override
  String get commonSignedIn => 'ログイン済み';

  @override
  String get commonSignIn => 'ログイン';

  @override
  String get commonSignOut => 'ログアウト';

  @override
  String get commonThisPhone => 'この端末';

  @override
  String get commonRemoteHost => 'リモートホスト';

  @override
  String get commonWeb => 'Web版';

  @override
  String get commonFollowSystem => 'システムに従う';

  @override
  String get commonLight => 'ライト';

  @override
  String get commonDark => 'ダーク';

  @override
  String get commonInProgress => '進行中';

  @override
  String get commonCompleted => '完了';

  @override
  String get commonStopped => '停止済み';

  @override
  String get commonCancelled => 'キャンセル済み';

  @override
  String get commonRunning => '実行中';

  @override
  String get commonPaused => '一時停止中';

  @override
  String get commonDeclined => '拒否済み';

  @override
  String get commonFailed => '失敗';

  @override
  String get commonStopping => '停止中';

  @override
  String get commonWaitingApproval => '承認待ち';

  @override
  String get commonWaitingAnswer => '回答待ち';

  @override
  String get commonNotConnected => '未接続';

  @override
  String get commonInstalled => 'インストール済み';

  @override
  String get commonName => '名前';

  @override
  String get commonStatus => '状態';

  @override
  String get commonVersion => 'バージョン';

  @override
  String get commonOther => 'その他';

  @override
  String get commonPin => 'ピン留め';

  @override
  String get commonReply => '返信';

  @override
  String get commonUpdate => '更新';

  @override
  String get commonViewLogs => 'ログを見る';

  @override
  String commonItemCount(int count) {
    return '$count件';
  }

  @override
  String commonMonthDay(String month, int day) {
    return '$month月$day日';
  }

  @override
  String get companionToolHiveLook => 'ハイブを確認';

  @override
  String get companionToolHiveStart => 'ハイブルーム作成';

  @override
  String get companionToolHiveSay => 'ルームに送信';

  @override
  String get companionToolHiveAnswer => '判断を伝達';

  @override
  String get companionToolHiveStop => 'ルームを停止';

  @override
  String get companionToolHiveInvite => 'メンバーを招待';

  @override
  String get companionToolHiveKick => 'メンバーを退出';

  @override
  String get companionToolHiveConfig => 'メンバー設定を変更';

  @override
  String get companionToolHiveTask => 'タスクを管理';

  @override
  String get companionToolHiveDelete => 'ルームを削除';

  @override
  String get companionToolRemember => '記憶に保存';

  @override
  String get companionToolRecall => '記憶を検索';

  @override
  String get companionToolForget => '記憶を削除';

  @override
  String get companionToolReminder => 'リマインダー設定';

  @override
  String get companionToolPhotos => '写真を見る';

  @override
  String get companionToolMapOpen => 'マップを開く';

  @override
  String companionToolHiveLookCounts(int devices, int rooms) {
    return '$devices台 · $roomsルーム';
  }

  @override
  String get companionToolBadgeResetSession => '新規セッション';

  @override
  String get companionToolBadgeDefault => 'デフォルト';

  @override
  String get computerThisComputer => 'このパソコン';

  @override
  String computerErrUnknown(String name) {
    return '$nameはこの端末を認識できなくなりました。パソコン側で削除された可能性があります。もう一度QRコードをスキャンしてペアリングしてください。';
  }

  @override
  String computerErrVersion(String name) {
    return '$nameのバージョンはこのアプリと互換性がありません。両方を最新バージョンに更新してください。';
  }

  @override
  String computerErrUnreachable(String name) {
    return '$nameに接続できません。電源が入っており、この端末と同じネットワークにあることを確認してください。';
  }

  @override
  String get computerNoDshTitle => 'このパソコンにはDSHがありません。ほかのエージェントやハイブは通常どおり使えますが、チャットやファイルにはDSHが必要です。';

  @override
  String get computerDshIdleTitle => 'DSHが起動していません。ほかのエージェントやハイブは通常どおり使えますが、チャットやファイルを使うには先に起動してください。';

  @override
  String get computerNoChatsYet => 'DSHを起動するとチャットがここに表示されます';

  @override
  String get computerStartDsh => 'DSHを起動';

  @override
  String get computerInstallDsh => 'DSHをインストール';

  @override
  String computerDshFailed(String error) {
    return 'DSHを起動できませんでした：$error';
  }

  @override
  String get computerSectionTitle => 'パソコン';

  @override
  String get computerSectionFooter => 'デスクトップ版DSH Goが入ったパソコンは、表示されるペアリング用QRコードをスキャンするだけで接続できます。アカウントもSSHも不要です。';

  @override
  String get computerPairEntry => 'QRコードでパソコンに接続';

  @override
  String get computerPairSubtitle => 'パソコンのDSH Goに表示されるQRコードをスキャンするか、ペアリングリンクを貼り付けてください';

  @override
  String get computerPairAddress => 'アドレス';

  @override
  String get computerPairHint => '必ずご自身のパソコンのみペアリングしてください。このリンクにより、この端末からそのパソコンの全エージェントにアクセスできるようになります。';

  @override
  String get computerPairErrNotLink => 'パソコンのペアリングリンクではありません。';

  @override
  String get computerPairErrExpired => 'ペアリングコードの有効期限が切れているか、すでに使用済みです。パソコン側で新しく生成してください。';

  @override
  String get computerPairErrUnreachable => 'このパソコンに接続できません。電源が入っており、この端末と同じネットワークにあることを確認してください。';

  @override
  String get computerPairErrRefused => 'パソコンがペアリングを拒否しました（バージョン非互換、または不明なコードです）。';

  @override
  String computerRemoveTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get computerRemoveBody => '削除するとこの端末からは接続されなくなります。再接続するにはもう一度ペアリングが必要です。パソコン側の記録は自動では削除されません。';

  @override
  String get computerRemove => '削除';

  @override
  String get computerRename => '名前';

  @override
  String get computerScanConnectSubtitle => 'デスクトップ版ペアリングコードと DSH Remote の QR コードを自動判別します';

  @override
  String computerErrRelayAuth(String name) {
    return '$name のリレーアクセストークンが無効か未設定です。トークンを確認して再ペアリングしてください。';
  }

  @override
  String computerErrRelayBusy(String name) {
    return '$name のリレーが混雑しています。しばらくしてから再試行してください。';
  }

  @override
  String get computerPairRelay => 'リレー';

  @override
  String get computerPairRelayTokenTitle => 'リレーアクセストークンが必要です';

  @override
  String get computerPairRelayTokenBody => 'このセルフホストリレーにはアクセストークンが必要です。入力してペアリングを続けてください。トークンはこの端末の安全なストレージにのみ保存されます。';

  @override
  String get computerPairRelayTokenHint => 'リレーアクセストークンを入力';

  @override
  String get computerPairRelayTokenSubmit => 'ペアリングを続ける';

  @override
  String get computerPairErrRelayAuthInvalid => 'リレーアクセストークンが無効です。確認して再試行してください。';

  @override
  String get computerPairErrRelayBusy => 'リレーの接続数が上限に達しています。しばらくしてからお試しください。';

  @override
  String get computerPairErrRelayUnreachable => 'このパソコンに接続できません。オンラインでリレーサービスが利用可能か確認してください。';

  @override
  String get computerRelayUrlLabel => 'セルフホストリレーURL（任意）';

  @override
  String get computerRelayUrlHelp => '空欄時はLANのみ。ログイン不要、DSH Remote に依存しません';

  @override
  String get computerRelayTokenLabel => 'リレーアクセストークン（任意）';

  @override
  String get computerScopeLanOnly => 'LAN のみ';

  @override
  String get computerScopeCrossNetwork => '外出先対応';

  @override
  String get computerScopeRelay => 'セルフホストリレー';

  @override
  String get computerPairScope => '接続範囲';

  @override
  String get computerPairLanOnlyHint =>
      'この QR コードは同一 LAN 内専用です。モバイル回線など外出先から接続するには、PC の「デバイス」でセルフホストリレー（ログイン不要）を有効にするか、DSH Remote にログインしてください。';

  @override
  String get computerPairRelayCrossNetHint => '同一 LAN では直接接続し、外出時は自動で暗号化セルフホストリレーに切り替わります。';

  @override
  String get computerSectionLanOnlyFooter =>
      '「LAN のみ」のパソコンはスマホと同じ Wi-Fi が必要です。外出先から接続するには PC の「デバイス」でセルフホストリレー（ログイン不要）または DSH Remote を有効にするか、右側の設定からリレー URL を追加してください。';

  @override
  String computerPairedLanOnlyNotice(String name) {
    return '「$name」に接続しました（LAN のみ）· 外出先からの接続は PC でセルフホストリレーまたは DSH Remote を有効にしてください';
  }

  @override
  String get desktopChats => 'チャット';

  @override
  String get desktopDevices => 'デバイス';

  @override
  String get desktopAgents => 'エージェント';

  @override
  String get desktopFoldSidebar => 'サイドバーを折りたたむ';

  @override
  String get desktopUnfoldSidebar => 'サイドバーを展開';

  @override
  String get desktopResizeSidebar => 'ドラッグしてサイドバーの幅を調整';

  @override
  String get desktopMinimize => '最小化';

  @override
  String get desktopMaximize => '最大化';

  @override
  String get desktopRestore => '元に戻す';

  @override
  String get desktopClose => '閉じる';

  @override
  String get desktopRecent => '最近';

  @override
  String get desktopThisComputer => 'このPC';

  @override
  String get desktopStarting => '起動中';

  @override
  String get desktopFailed => '未起動';

  @override
  String get desktopFailedText => 'このPCのホストを起動できませんでした';

  @override
  String desktopDevicesOnline(int count) {
    return '$count台のデバイスがオンライン';
  }

  @override
  String get desktopNoDeviceOnline => 'オンラインのデバイスなし';

  @override
  String get desktopShortcuts => 'キーボードショートカット';

  @override
  String get desktopKeySearch => 'チャットを検索';

  @override
  String get desktopKeyNewChat => '新しいチャット';

  @override
  String get desktopKeySections => 'チャット・ハイブ・デバイス・エージェントを切替';

  @override
  String get desktopKeySidebar => 'サイドバーを開閉';

  @override
  String get desktopKeySettings => '設定';

  @override
  String get desktopKeyBack => '戻る';

  @override
  String get desktopKeySend => '送信';

  @override
  String get desktopKeyNewLine => '改行';

  @override
  String get desktopKeyHelp => 'ショートカット';

  @override
  String get desktopRenameComputer => 'このPCの名前を変更';

  @override
  String get desktopComputerName => 'PC名';

  @override
  String get desktopPairTitle => 'スマホを接続';

  @override
  String get desktopPairHint => 'スマホ版DSH GoでQRコードをスキャン';

  @override
  String desktopPairExpires(String time) {
    return 'あと $time で期限切れ';
  }

  @override
  String get desktopPairExpired => '期限切れ';

  @override
  String get desktopPairRenew => '再発行';

  @override
  String get desktopPairCopy => 'リンクをコピー';

  @override
  String get desktopPaired => '接続済み';

  @override
  String get desktopPairAnother => 'もう1台接続';

  @override
  String get desktopDevicesKnown => '接続済みデバイス';

  @override
  String get desktopDevicesKnownHint => 'これらのデバイスからこのPCのエージェントにアクセスできます';

  @override
  String get desktopDevicesNone => 'デバイスはまだありません';

  @override
  String get desktopDevicesNoneHint => '左のQRコードをスキャンするとスマホが接続されます';

  @override
  String get desktopOnline => 'オンライン';

  @override
  String get desktopAway => 'オフライン';

  @override
  String get desktopPathLan => 'LAN';

  @override
  String get desktopPathP2p => '直接接続';

  @override
  String get desktopPathRelay => 'リレー';

  @override
  String get desktopRemove => '削除';

  @override
  String desktopRemoveAsk(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get desktopRemoveText => 'すぐに切断されます。再接続するにはもう一度スキャンが必要です';

  @override
  String get desktopJoin => '別のPCに参加';

  @override
  String get desktopJoinHint => 'そのPCのペアリングリンクを貼り付け';

  @override
  String get desktopJoinAction => '参加';

  @override
  String get desktopJoinFailed => '参加できませんでした。リンクの期限が切れている可能性があります';

  @override
  String get desktopSignIn => 'ログイン';

  @override
  String get desktopTipSteer => '生成中に送信ボタンを右クリックすると、割り込み指示・キュー追加・中断ができます';

  @override
  String get desktopTipReplyMenu => 'AIの返信を右クリックすると、コピー・引用・再生成ができます';

  @override
  String get desktopTipEditResend => '自分のメッセージを右クリックすると、編集して再送できます（元の会話は残ります）';

  @override
  String get desktopTipDrawerMenu => 'サイドバーのチャットを右クリックすると、ピン留め・名前変更・アーカイブができます';

  @override
  String get desktopTipCopyPath => '変更カード内のファイルを右クリックすると、パスをコピーできます';

  @override
  String desktopTipShortcuts(String keys) {
    return 'Enterで送信、Shift+Enterで改行、$keys でショートカット一覧を表示します';
  }

  @override
  String desktopTipSearch(String keys) {
    return '$keys でチャットを検索し、矢印キーとEnterですぐ開けます';
  }

  @override
  String get desktopActivityTipSpeed => 'ピルを右クリックでリアルタイム生成速度を表示';

  @override
  String get desktopActivityTipSendModes => '送信ボタンを右クリックでキュー追加／中断';

  @override
  String get desktopActivityTipFork => '返信を右クリックでフォーク／再生成';

  @override
  String get desktopActivityTipEditResend => '送信済みメッセージを右クリックで編集再送';

  @override
  String desktopActivityTipSearch(String keys) {
    return '$keys でチャット履歴を素早く検索';
  }

  @override
  String desktopActivityTipShortcuts(String keys) {
    return '$keys ですべてのショートカットを表示';
  }

  @override
  String get desktopFirewallMissingTitle => 'ローカルネットワーク接続を許可';

  @override
  String get desktopFirewallMissingBody =>
      '同じWi-Fi上のスマホからこのPCを見つけられるようにするため、WindowsでDSH Goホストのプライベートネットワーク通信を許可する必要があります（1回のみ確認）。';

  @override
  String get desktopFirewallMissingAction => 'ファイアウォールで許可';

  @override
  String get desktopFirewallBlockedTitle => 'Windowsファイアウォールが接続をブロックしています';

  @override
  String get desktopFirewallBlockedBody =>
      'Windowsのブロックルールにより、同じWi-Fi上のスマホからこのPCを見つけられません。確認するとプライベートネットワーク許可ルールに置き換えます。';

  @override
  String get desktopFirewallBlockedAction => 'ファイアウォールルールを修復';

  @override
  String get desktopFirewallAllowing => '確認を待機中…';

  @override
  String get desktopFirewallCancelled => '確認をキャンセルしました。このPCは通常通り使えますが、Wi-Fi上のスマホはまだ接続できません。いつでも再試行できます。';

  @override
  String get desktopFirewallFailed => 'ファイアウォールルールを追加できませんでした。しばらくしてから再試行してください。';

  @override
  String get desktopCloseToTray => 'ウィンドウを閉じる時にトレイへ格納';

  @override
  String get desktopCloseToTrayHint => 'ホストをバックグラウンドで稼働し続け、トレイからいつでも開き直せます。オフにするとウィンドウを閉じた時に終了します';

  @override
  String get desktopFeelSoundsHint => '送信、返信の完了・停止、承認待ち、質問、エラー、モード切替時の効果音';

  @override
  String get desktopEnterSends => 'Enterキーで送信';

  @override
  String get desktopEnterSendsHint => 'オンにするとEnterで送信・Shift+Enterで改行、オフにするとCtrl/⌘+Enterで送信します。';

  @override
  String get desktopSoundsSection => 'サウンド';

  @override
  String get desktopKeyPasteAttachment => '画像やファイルを貼り付け';

  @override
  String get desktopDropTitle => 'ドロップして添付';

  @override
  String desktopDropTitleCount(int count) {
    return 'ドロップして $count 件を添付';
  }

  @override
  String get desktopDropHint => '画像とファイルに対応';

  @override
  String get desktopDropImagesOnlyHint => 'ここでは画像のみ対応';

  @override
  String get desktopFoldersNotSupported => 'フォルダは直接添付できません';

  @override
  String get desktopAutoStart => 'ログイン時に自動起動';

  @override
  String get desktopAutoStartHint => 'ログイン時にトレイへ最小化して起動し、ホストを待機させます';

  @override
  String get desktopReopenWizard => 'セットアップウィザードをもう一度開く';

  @override
  String get desktopReopenWizardHint => 'ローカル Agent・設定・スマホ連携を再確認します';

  @override
  String desktopUpdateAvailablePill(String version) {
    return '新版 $version が利用可能';
  }

  @override
  String desktopUpdateReadyPill(String version) {
    return '新版 $version の準備完了';
  }

  @override
  String get desktopCrossNetworkSection => 'ネットワーク越しの接続';

  @override
  String get desktopRelayTitle => 'セルフホストリレー';

  @override
  String get desktopRelayNoLoginBadge => 'ログイン不要';

  @override
  String get desktopRelayHint => 'アカウント不要。自分のリレーURLを入力するだけで別ネットワークから暗号化接続できます';

  @override
  String get desktopRelayDeployNote => 'Docker または Cloudflare Workers で単独デプロイ可能（DSH Remote 不要）';

  @override
  String get desktopRelayStatusOff => 'オフ';

  @override
  String get desktopRelayStatusStandby => '待機中';

  @override
  String get desktopRelayStatusConnecting => '接続中…';

  @override
  String get desktopRelayStatusConnected => '接続済み';

  @override
  String get desktopRelayStatusError => 'エラー';

  @override
  String get desktopRelayConfigure => '設定';

  @override
  String get desktopRelayUrlLabel => 'リレーURL';

  @override
  String get desktopRelayUrlHint => 'https://relay.example.com';

  @override
  String get desktopRelayInvalidUrl => '有効な https:// リレーURLを入力してください（http:// はローカル/プライベートのみ許可）';

  @override
  String get desktopRelayTokenLabel => 'アクセストークン（任意）';

  @override
  String get desktopRelayTokenHint => 'リレーで RELAY_TOKEN が有効な場合のみ入力';

  @override
  String get desktopRelayTokenKeepHint => '設定済み（空欄で変更なし）';

  @override
  String get desktopRelayTokenConfigured => 'トークン設定済み';

  @override
  String get desktopRelayTokenClear => 'トークンを消去';

  @override
  String get desktopRelayTokenWillClear => '保存時にトークンが消去されます';

  @override
  String get desktopRelaySaveFailed => 'リレー設定を保存できませんでした。もう一度お試しください。';

  @override
  String get desktopJoinRelayTokenBody => 'このリンクのリレーにはアクセストークンが必要です。入力して参加を続けてください。';

  @override
  String get desktopJoinRelayAuthFailed => 'リレーアクセストークンが無効なため参加できませんでした';

  @override
  String get desktopRemoteAccountTitle => 'DSH Remote';

  @override
  String get desktopRemoteOptionalBadge => '任意';

  @override
  String get desktopRemoteAccountHint => '同じアカウントで複数パソコンへ別ネットワークから接続。セルフホストにも対応';

  @override
  String get desktopRemoteHostOnline => 'ホストオンライン';

  @override
  String get desktopRemoteHostOnlyBadge => 'ペアリングホストモード';

  @override
  String get desktopRemoteHostOnlyHint => 'スマホQRペアリングでオンライン中です。他のホストのハイブに参加するにはアカウントでログインしてください。';

  @override
  String get desktopRemoteServerLabel => 'サーバーURL';

  @override
  String get desktopRemoteServerApply => '適用';

  @override
  String get desktopRemoteInvalidServer => '有効な https:// サーバーURLを入力してください（http:// はローカル/プライベートのみ許可）';

  @override
  String get desktopRemoteOAuthWaiting => 'ブラウザでログインを完了してください…';

  @override
  String get desktopRemotePairStart => 'スマホQRでペアリング';

  @override
  String get desktopRemotePairQrHint => 'スマホ版 DSH Go でスキャンし、表示された8桁の確認コードを入力してください';

  @override
  String desktopRemotePairClaimedBy(String name) {
    return '「$name」がスキャンしました';
  }

  @override
  String get desktopRemotePairCodeHint => '8桁の確認コードを入力';

  @override
  String get desktopRemotePairConfirm => 'バインドを確認';

  @override
  String get desktopRemotePasswordLogin => 'メールとパスワード';

  @override
  String get desktopRemote2faHint => '2段階認証コードを入力してください';

  @override
  String get desktopRemote2faSubmit => '確認してログイン';

  @override
  String get desktopRemoteSiblingHosts => '同じアカウントの他のホスト';

  @override
  String get desktopRemoteNoSiblingHosts => '他のホストはまだありません。更新して確認してください';

  @override
  String get desktopRemoteJoinHive => 'ハイブに参加';

  @override
  String get desktopRemoteDisconnectHive => '切断';

  @override
  String get desktopRemoteInHive => 'ハイブ参加中';

  @override
  String get desktopRemoteActionFailed => '操作を完了できませんでした。もう一度お試しください。';

  @override
  String get desktopRemoteCollapse => '閉じる';

  @override
  String get desktopSshTitle => 'SSH ホスト';

  @override
  String get desktopSshHint => '自分のサーバーへ直接接続。リレー不要、DSH なしでも使えます';

  @override
  String get desktopSshLeaveHive => 'ハイブから外す';

  @override
  String get desktopSshHiveEnabled => 'ハイブ有効';

  @override
  String get desktopSshHiveUnverified => 'フィンガープリント未確認';

  @override
  String get desktopPairScopeLanOnly => 'LAN 専用 QR · 右側で「セルフホストリレー」または「DSH Remote」を有効にすると外出先からも接続可能';

  @override
  String get desktopPairScopeRelay => 'セルフホストリレー付き · 外出先からの接続に対応';

  @override
  String get desktopPairScopeLanWithRemote => 'QR は LAN 専用 · DSH Remote 経由で外出先からも接続可能';

  @override
  String get macAutoStartHint => 'ログイン時にウインドウを開かずに起動し、このホストをいつでも使える状態に保ちます';

  @override
  String get macCloseToMenuBar => 'ウインドウを閉じても実行を続ける';

  @override
  String get macCloseToMenuBarHint => 'ホストはバックグラウンドで動き続け、Dockやメニューバーから開き直せます。オフにすると、ウインドウを閉じたときに終了します';

  @override
  String get macMenuAbout => 'DSH Goについて';

  @override
  String get macMenuBringAllToFront => 'すべてを手前に移動';

  @override
  String get macMenuCloseWindow => 'ウインドウを閉じる';

  @override
  String get macMenuCopy => 'コピー';

  @override
  String get macMenuCut => 'カット';

  @override
  String get macMenuEdit => '編集';

  @override
  String get macMenuFile => 'ファイル';

  @override
  String get macMenuFullScreen => 'フルスクリーンにする';

  @override
  String get macMenuHelp => 'ヘルプ';

  @override
  String get macMenuHide => 'DSH Goを非表示';

  @override
  String get macMenuHideOthers => 'ほかを非表示';

  @override
  String get macMenuMinimize => 'しまう';

  @override
  String get macMenuPaste => 'ペースト';

  @override
  String get macMenuQuit => 'DSH Goを終了';

  @override
  String get macMenuRedo => 'やり直す';

  @override
  String get macMenuSelectAll => 'すべてを選択';

  @override
  String get macMenuServices => 'サービス';

  @override
  String get macMenuSettings => '設定…';

  @override
  String get macMenuShowAll => 'すべてを表示';

  @override
  String get macMenuUndo => '取り消す';

  @override
  String get macMenuView => '表示';

  @override
  String get macMenuWindow => 'ウインドウ';

  @override
  String get macMenuZoom => '拡大/縮小';

  @override
  String get desktopWindowTrayHardwareRender => 'ハードウェア描画に戻して再起動';

  @override
  String get desktopWindowTrayOpen => '開く';

  @override
  String get desktopWindowTrayPair => 'スマホをペアリング';

  @override
  String get desktopWindowTrayQuit => '終了';

  @override
  String get desktopWindowTraySoftwareRender => 'ソフトウェア描画で再起動';

  @override
  String get desktopWindowTrayTip => 'DSH Go';

  @override
  String get desktopWindowTrayCheckUpdate => 'アップデートを確認';

  @override
  String get systemImeTitle => 'システムIME診断';

  @override
  String get systemImeOhosTitle => '本アプリのキーボード領域情報';

  @override
  String get systemImeOhosCollect => '直近のキーボード領域情報をエクスポート';

  @override
  String get systemImeOhosPrivacy =>
      '問題を再現してからタップしてください。直近120秒間のメインウィンドウにおけるキーボード表示・高さ・インセット記録（最大64件）のみを取得し、入力文字やシステムIMEログは含みません。';

  @override
  String get systemImeOhosUnavailable => 'メインウィンドウを利用できません。チャット画面に戻ってから再試行してください';

  @override
  String get systemImeCollect => '直近のイベントを収集';

  @override
  String get systemImePrivacy =>
      '再現後に収集してください。毎回システム側の確認が必要です。直近120秒間の固定イベント（最大64件）のみを読み取り、入力内容や生ログは含まず、自動で権限要求も行いません。';

  @override
  String get systemImeEvidenceLimits => '注：キーボードの表示・非表示要求は実際に表示されたことを保証せず、結果が空または収集失敗であってもシステムに問題がないとは限りません。';

  @override
  String get systemImeNotCollected => '未収集';

  @override
  String get systemImeCollecting => '確認または収集の完了を待機中…';

  @override
  String get systemImeRetained => '今回の証跡を保持しました';

  @override
  String get systemImeNoEvents => '一致するイベントが見つかりませんでした';

  @override
  String get systemImeUnavailable => '利用可能な特権チャンネルが選択されていません';

  @override
  String get systemImeUnsupported => '現在のバージョンまたはチャンネルは収集に対応していません';

  @override
  String get systemImeDenied => '今回の収集は許可されませんでした';

  @override
  String get systemImeCancelled => '今回の収集はキャンセルされました';

  @override
  String get systemImeBusy => 'チャンネルが使用中です。しばらくしてから再試行してください';

  @override
  String get systemImeTimeout => '収集がタイムアウトしました。再試行してください';

  @override
  String get systemImeLimitExceeded => '収集上限を超えたため、イベントは保持されませんでした';

  @override
  String get systemImeFailed => '収集に失敗したか、応答が無効です';

  @override
  String get systemImeEventCount => '保持イベント数';

  @override
  String get systemImeCapturedAt => '収集日時';

  @override
  String get systemImePermissions => 'スマホ操作の権限設定（任意）';

  @override
  String get systemImePermissionsHint => '特権チャンネルは必要に応じて設定すれば十分です。診断のためだけに有効化する必要はなく、既存の権限が今回の収集への同意になることもありません。';

  @override
  String get systemImeClear => '証跡を消去して収集をキャンセル';

  @override
  String get systemImeMemory =>
      '証跡はメモリ上にのみ保持され、再起動で消去されます（新規収集で上書き）。手動で「AIに診断を見せる」またはZIPエクスポート時のみ添付され、消去しても出力済みファイルには影響しません。';

  @override
  String get engineNewChatDefaultsLast => '新しいチャットのデフォルト（前回の選択）';

  @override
  String get engineNewChatDefaultsFixed => '新しいチャットのデフォルト（固定）';

  @override
  String get engineNewChatUseLast => '前回を引き継ぐ';

  @override
  String get engineNewChatUseFixed => '固定デフォルト';

  @override
  String get engineNewChatDefaultsHint =>
      '現在のホストに保存され、新しいチャットのモデルと思考の深さにのみ影響します。\n\n権限は独立したデフォルトを維持し、一時的なセッション許可は引き継ぎません。';

  @override
  String get engineNewChatDefaultsLegacy => 'このエンジンは前回の選択の引き継ぎのみ対応しており、固定デフォルトには非対応です。切替時の保存成否も確認できません。';

  @override
  String get engineNewChatDefaultsUnsupported => 'このホストには編集可能なデフォルトモデル設定がありません';

  @override
  String get engineNewChatDefaultsSelectionUnavailable => 'このモデルまたは思考の深さは利用できなくなりました。選び直してください。';

  @override
  String get engineNewChatDefaultsInheritedEffort => 'ホストの基本設定で思考の深さが固定されているため、非思考モデル向けにここでクリアできません。先にホスト設定を変更してください。';

  @override
  String get engineNewChatDefaultsSaving => 'デフォルト設定を保存して確認中…';

  @override
  String get engineNewChatDefaultsUnconfirmed =>
      'すべてのデフォルト値を確認できませんでした（ホスト設定や他クライアントが変更した可能性があります）。更新してモデルと思考の深さを確認してください。';

  @override
  String get engineModelDefaultSaveFailed => 'このチャットのモデルは切り替えましたが、新しいチャットのデフォルト保存に失敗しました。「設定 › モデル」から再試行してください。';

  @override
  String get engineAccountSignedIn => 'DeepSeekアカウントにログイン済み';

  @override
  String get engineAccountSignOutTitle => 'DeepSeekアカウントからログアウトしますか？';

  @override
  String get engineAccountSignOutBusy => 'ログアウトすると、アカウントモデルを使用中のタスクが直ちに中断されます。チャットとファイルは残ります。';

  @override
  String get engineAccountSignOutBody => 'ログアウトするとアカウントモデルは使えなくなります。チャット、ファイル、APIキーは保持され、いつでも再ログインできます。';

  @override
  String get engineAccountSignOutUnknown => 'アカウントモデルで実行中のタスクがあるか確認できません。実行中の場合、ログアウトすると直ちに中断されます。';

  @override
  String get engineAccountSignOutFailed => 'ログアウトできませんでした。しばらくしてから再試行してください';

  @override
  String get engineAccountTitle => 'アカウント';

  @override
  String get engineAccountRefresh => '更新';

  @override
  String get engineAccountDeepSeek => 'DeepSeekアカウント';

  @override
  String get engineAccountProfileUnavailable => 'アカウント情報を読み込めませんでした';

  @override
  String get engineAccountBalance => '残高';

  @override
  String get engineAccountBalanceHint => 'アカウントモデルの料金は残高から差し引かれます';

  @override
  String get engineAccountBalanceEngineOff => 'エンジンが停止中です。起動すると残高が表示されます';

  @override
  String get engineAccountTopUp => 'チャージ';

  @override
  String get engineAccountUsageDetails => '利用明細';

  @override
  String get engineAccountToppedUpBalance => 'チャージ残高';

  @override
  String get engineAccountGrantedBalance => '付与残高';

  @override
  String get engineAccountBalanceUnavailable => '現在残高を読み込めません';

  @override
  String get engineAccountNoKeyNeeded => 'ログイン時はAPIキー不要';

  @override
  String get engineAccountUnsupported => '現在のエンジンはアカウントログインに対応していません';

  @override
  String get engineAccountSignInDeepSeek => 'DeepSeekアカウントでログイン';

  @override
  String get engineAccountAutoStart => 'エンジン停止中です。ログイン時に自動で起動します';

  @override
  String get engineAccountReplaceKey => 'キーを変更';

  @override
  String get engineAccountClearKeyTitle => 'APIキーを消去しますか？';

  @override
  String get engineAccountClearKeyBody => 'アプリ内に保存されたキーを削除します。ローカルエンジン稼働中はエンジン側のキーも同時に消去されます。';

  @override
  String get engineAccountBrowserFailed => 'ブラウザを開けませんでした';

  @override
  String get engineAccountSignInSuccess => 'ログインしました';

  @override
  String get engineAccountAlmostReady => 'まもなく完了します';

  @override
  String get engineAccountStartingEngine => 'エンジンを起動中';

  @override
  String get engineAccountOpenSignInNext => '次にログインページを開きます';

  @override
  String get engineAccountPreparingSignIn => 'ログインを準備中';

  @override
  String get engineAccountOpenDeepSeekNext => 'DeepSeekログインページを開きます';

  @override
  String get engineAccountFinishInBrowser => 'ブラウザでログインを完了してください';

  @override
  String get engineAccountReturnToDsh => 'ログイン完了後にDSH Goへ戻ってください';

  @override
  String get engineAccountFinishingSignIn => 'ログインを完了しています';

  @override
  String get engineAccountSavingSignIn => 'ログイン情報を保存中';

  @override
  String get engineAccountAwaitingResult => 'ログイン結果を待機中';

  @override
  String get engineAccountCopySignInLink => 'ログインリンクをコピー';

  @override
  String get engineAccountReopenSignIn => 'ログインページを開き直す';

  @override
  String get engineAccountCancelSignIn => 'ログインをキャンセル';

  @override
  String get engineAccountSignInLinkCopied => 'ログインリンクをコピーしました';

  @override
  String get engineAccountSigningIn => 'ログイン中';

  @override
  String get engineAccountSignedOut => '未ログイン';

  @override
  String get engineAccountUsageFact => '利用料はアカウント残高から引き落とされます';

  @override
  String get engineAccountBrowserFact => 'ブラウザでログインするため、パスワードはDSHを経由しません';

  @override
  String get engineAccountCredentialsFact => 'ログイン認証情報はこの端末内にのみ保存されます';

  @override
  String get engineSubagentTitle => 'サブエージェント';

  @override
  String get engineAgentLoopTitle => 'エージェントループ';

  @override
  String get engineShellTitle => 'コマンド実行';

  @override
  String get engineSearchTitle => 'ウェブ検索';

  @override
  String get engineSearchNewApiBadge => '新API';

  @override
  String get engineGeneralTitle => '一般設定';

  @override
  String get engineSettingsTitle => 'エンジンパラメータ';

  @override
  String get engineSettingsReadFailed => '設定を読み込めませんでした';

  @override
  String get engineSettingsRun => '実行';

  @override
  String get engineSettingsPlugins => 'プラグイン';

  @override
  String get engineSettingsPluginInventory => 'プラグイン一覧';

  @override
  String get engineSettingsPluginStopped => 'プラグインが稼働していません';

  @override
  String get engineSettingsEnablePlugin => '有効化してから設定してください';

  @override
  String get engineSettingsNoEditableFields => 'ここで変更できる設定はありません';

  @override
  String get engineFieldRestoreDefault => 'デフォルトに戻す';

  @override
  String get engineFieldDecrease => '減らす';

  @override
  String get engineFieldIncrease => '増やす';

  @override
  String get engineFieldRemove => '削除';

  @override
  String get engineFieldShow => '表示';

  @override
  String get engineFieldFromEnvironment => '起動環境から提供';

  @override
  String get engineFieldItem => '項目';

  @override
  String get engineFieldAlreadyAdded => 'すでに追加済みです';

  @override
  String get engineFieldEnterName => '名前を入力';

  @override
  String get engineFieldEnterNumber => '数値を入力';

  @override
  String get engineFieldValue => '値';

  @override
  String get engineFieldNew => '新規';

  @override
  String get engineFieldRequired => '必須';

  @override
  String get engineGeneralMissing => 'このホストには一般設定がありません';

  @override
  String get engineSettingsVersionRequired => 'DSH 0.2.1以降が必要です';

  @override
  String get engineGeneralWebDisplay => 'Web版表示';

  @override
  String get engineGeneralWebSending => 'Web版送信';

  @override
  String get engineGeneralWebOnlyHint => '現在のホストのWeb版にのみ影響し、ネイティブチャットには影響しません';

  @override
  String get engineGeneralData => 'データ';

  @override
  String get engineSubagentModelsTitle => 'サブエージェントモデル';

  @override
  String get engineChatLogTitle => 'チャットログ';

  @override
  String get engineThinkingTranslationTitle => '思考プロセスの翻訳';

  @override
  String get enginePluginIndexesTitle => 'プラグインマーケット索引';

  @override
  String get enginePermissionTitle => '権限';

  @override
  String get engineAgentPresetsTitle => 'エージェントプリセット';

  @override
  String get engineDefaultModelTitle => 'デフォルトモデル';

  @override
  String get engineWebAppearanceTitle => 'Web版外観';

  @override
  String get engineLanguageTitle => '言語';

  @override
  String get engineFieldCommandTimeout => 'コマンドタイムアウト';

  @override
  String get engineFieldMaxOutput => '出力上限';

  @override
  String get engineFieldMaxTimeout => '最大要求タイムアウト';

  @override
  String get engineFieldMaxSpill => '退避ファイル上限';

  @override
  String get engineFieldGracePeriod => '終了猶予時間';

  @override
  String get engineFieldDefaultCwd => 'デフォルト作業ディレクトリ';

  @override
  String get engineFieldFollowChat => 'チャットに従う';

  @override
  String get engineSubagentMaxDepth => '最大再帰深度';

  @override
  String get engineFieldLayersUnit => '層';

  @override
  String get engineSubagentMaxActive => '同時実行上限';

  @override
  String get engineFieldCountUnit => '個';

  @override
  String get engineSubagentAllowModelChoice => 'AIによるサブエージェントモデル選択を許可';

  @override
  String get engineSubagentAllowedModels => '使用可能なモデル';

  @override
  String get engineAgentMaxParallelCalls => '1ステップあたりの並列ツール呼び出し上限';

  @override
  String get engineFieldSearchProvider => '検索サービス';

  @override
  String get engineFieldFetchProvider => 'ウェブ取得サービス';

  @override
  String get engineFieldBaseUrl => 'サービスURL';

  @override
  String get engineSearchMaxUses => '1リクエストあたりの最大検索回数';

  @override
  String get engineFieldTimesUnit => '回';

  @override
  String get engineSearchHelperModel => '補助モデル';

  @override
  String get engineFieldApiVersion => 'APIバージョン';

  @override
  String get engineFieldMaxTokens => '最大出力長';

  @override
  String get engineSearchResultsPerSearch => '1回あたりの検索結果数';

  @override
  String get engineFieldResultsUnit => '件';

  @override
  String get engineSearchSendOriginalQuestion => '検索時にユーザーの元の質問を含める';

  @override
  String get engineChatLogUpload => 'DeepSeekにチャットログを送信';

  @override
  String get engineTranslationProvider => '翻訳サービス';

  @override
  String get engineTranslationAccountPaid => 'DeepSeekアカウント（有料）';

  @override
  String get engineTranslationApiPaid => 'DeepSeek API（有料）';

  @override
  String get engineTranslationTargetLanguage => '翻訳先言語';

  @override
  String get engineTranslationFollowLanguage => 'UI言語に従う';

  @override
  String get engineTranslationLanguageHint => 'auto または zh、en、ja などの言語コードを入力';

  @override
  String get enginePluginIndexSources => '索引ソース';

  @override
  String get enginePluginIndexUrl => '索引URL';

  @override
  String get engineFieldHttpUrlHint => 'http:// または https:// で始まるURL';

  @override
  String get enginePermissionNewChat => '新しいチャットのデフォルト権限';

  @override
  String get engineAgentDefaultPreset => 'デフォルトのエージェントプリセット';

  @override
  String get engineProviderTitle => 'プロバイダ';

  @override
  String get engineModelTitle => 'モデル';

  @override
  String get engineFieldReasoningEffort => '思考の深さ';

  @override
  String get engineGeneralShowCodingView => 'コード作業ビューを表示';

  @override
  String get engineGeneralWorkDetails => '作業手順の表示';

  @override
  String get engineFieldCompact => '簡潔';

  @override
  String get engineFieldStandard => '標準';

  @override
  String get engineFieldDetailed => '詳細';

  @override
  String get engineFieldVerbose => 'すべて展開';

  @override
  String get engineGeneralCollapseTiming => '作業手順を折りたたむタイミング';

  @override
  String get engineGeneralOnCompletion => '回答完了後';

  @override
  String get engineGeneralOnNewMessage => '新しいメッセージ時';

  @override
  String get engineGeneralPerformanceUsage => 'パフォーマンスと使用量';

  @override
  String get engineGeneralLinkOpening => 'リンクの開き方';

  @override
  String get engineGeneralAppSidebar => 'アプリ内サイドバー';

  @override
  String get engineGeneralDefaultBrowser => '既定のブラウザ';

  @override
  String get engineGeneralBusySend => 'AI作業中の送信動作';

  @override
  String get engineGeneralBusySendHint => 'エージェントチャットにも適用されます';

  @override
  String get engineGeneralQueueSend => 'キューに追加';

  @override
  String get engineGeneralSteerSend => '割り込み指示';

  @override
  String get engineFieldTheme => 'テーマ';

  @override
  String get engineFieldFontSize => '文字サイズ';

  @override
  String get engineFieldCodeFontSize => 'コード文字サイズ';

  @override
  String get engineFieldTerminalFontSize => 'ターミナル文字サイズ';

  @override
  String get engineFieldTextFont => '本文フォント';

  @override
  String get engineFieldCodeFont => 'コードフォント';

  @override
  String get engineFieldTerminalFont => 'ターミナルフォント';

  @override
  String get engineFieldInterfaceLanguage => 'インターフェース言語';

  @override
  String get engineFieldSecondsUnit => '秒';

  @override
  String get engineFieldBytesUnit => 'バイト';

  @override
  String get engineFieldGreaterThanZero => '0より大きい値';

  @override
  String get engineFieldEnterNumeric => '数値を入力してください';

  @override
  String get engineFieldEnterInteger => '整数を入力してください';

  @override
  String get engineFieldInvalidFormat => '形式が正しくありません';

  @override
  String get engineFieldAddress => 'アドレス';

  @override
  String get engineFieldToken => 'トークン';

  @override
  String get engineFieldService => 'サービス';

  @override
  String get engineFieldTimeout => 'タイムアウト';

  @override
  String get engineFieldQuantity => '数量';

  @override
  String get engineFieldMaxUses => '最大回数';

  @override
  String get engineFieldMaxRetries => '最大再試行回数';

  @override
  String get engineFieldConcurrency => '同時実行数';

  @override
  String get engineFieldInterval => '間隔';

  @override
  String get engineFieldPrompt => 'プロンプト';

  @override
  String get engineFieldSystemPrompt => 'システムプロンプト';

  @override
  String get engineFieldTemperature => '温度';

  @override
  String get engineFieldDebugMode => 'デバッグモード';

  @override
  String get engineFieldVerboseLogs => '詳細ログ';

  @override
  String get engineFieldPath => 'パス';

  @override
  String get engineFieldCwd => '作業ディレクトリ';

  @override
  String get engineFieldCommand => 'コマンド';

  @override
  String get engineFieldArguments => '引数';

  @override
  String get engineFieldEnvironment => '環境変数';

  @override
  String get engineFieldHeaders => 'リクエストヘッダー';

  @override
  String get engineFieldProxy => 'プロキシ';

  @override
  String get engineFieldAuto => '自動';

  @override
  String get engineFieldEnabled => '有効';

  @override
  String get engineFieldOn => 'オン';

  @override
  String get engineFieldOff => 'オフ';

  @override
  String get engineFieldLow => '低';

  @override
  String get engineFieldMedium => '中';

  @override
  String get engineFieldHigh => '高';

  @override
  String get engineFieldMax => '最大';

  @override
  String get engineFieldNone => 'なし';

  @override
  String get engineFieldModified => '変更済み';

  @override
  String get engineFieldLocked => '設定ファイルで固定';

  @override
  String get engineFieldSharedWithModel => 'モデルと共有';

  @override
  String get engineFieldNotConfigured => '未設定';

  @override
  String get engineFieldConfigured => '設定済み';

  @override
  String get engineSettingsMissing => 'このホストにはこの設定がありません';

  @override
  String get engineSettingsPluginDisabled => '必要なプラグインが無効です';

  @override
  String get engineSettingsReadOnly => 'エンジン設定は読み取り専用です';

  @override
  String get engineSubagentSavedUnavailable => '保存済みですが現在利用不可';

  @override
  String get engineSubagentKeepOneModel => '少なくとも1つのモデルを残してください';

  @override
  String get engineSubagentLimits => '実行制限';

  @override
  String get engineSubagentModelSelection => 'モデル選択';

  @override
  String get engineSubagentPickFirstModel => 'モデルを1つ選ぶと有効になります';

  @override
  String get engineSubagentReadModelsFailed => 'モデルを読み込めませんでした';

  @override
  String get engineSubagentNoModels => '選択可能なモデルがまだありません';

  @override
  String get engineSubagentConnectModel => 'プロバイダを追加';

  @override
  String get engineSearchDeepSeek => 'DeepSeek検索';

  @override
  String get engineSearchNewApi => '新版検索API';

  @override
  String get engineProviderDeleteBody => 'このプロバイダとAPIキーをまとめて削除します。使用中のチャットでは別のモデルに切り替える必要があります。';

  @override
  String get engineProviderReadFailed => 'プロバイダを読み込めませんでした';

  @override
  String get engineProviderGone => 'このプロバイダはもう存在しません';

  @override
  String get engineProviderProtocol => 'プロトコル';

  @override
  String get engineProviderEnterKey => 'APIキーを入力';

  @override
  String get engineProviderIssues => '問題';

  @override
  String get engineProviderRejectedConfig => 'エンジンが一部の設定を拒否しました';

  @override
  String get engineProviderConnection => '接続';

  @override
  String get engineProviderHeaders => 'リクエストヘッダー（任意）';

  @override
  String get engineProviderHeadersWarning => 'リクエストヘッダーは平文で保存されログでもマスクされません。機密情報にはAPIキーまたは認証情報参照を使用してください。';

  @override
  String get engineProviderHeaderName => '名前';

  @override
  String get engineProviderHeaderValue => '値';

  @override
  String get engineProviderHeaderAdd => 'ヘッダーを追加';

  @override
  String get engineProviderHeaderInvalidName => '名前は英数字とHTTPトークン記号のみ使用できます（スペースやコロン不可）';

  @override
  String get engineProviderHeaderReserved => 'User-Agentはエンジンが設定するため、このヘッダーを削除してください';

  @override
  String get engineProviderHeaderLocked => 'エンジンが管理しているため既存の設定を保持します';

  @override
  String get engineProviderHeaderDuplicate => 'ヘッダー名が重複しています（大文字・小文字を区別しません）';

  @override
  String get engineProviderHeaderInvalidValue => '値は1行のLatin-1テキストのみ指定できます（改行やタブ以外の制御文字は不可）';

  @override
  String get engineProviderDefaultUrl => 'デフォルトURL';

  @override
  String get engineProviderKeyNotRequired => '不要';

  @override
  String get engineProviderNoModels => 'モデルはまだありません';

  @override
  String get engineProviderWebConfigured => 'Web版で設定されたプロバイダのため、ここでは閲覧と削除のみ可能です';

  @override
  String get engineProviderDelete => 'プロバイダを削除';

  @override
  String get engineProviderConfigFile => 'エンジン設定ファイルで定義されているため、ここからは削除できません';

  @override
  String get engineProviderTesting => 'テスト中';

  @override
  String get engineProviderTestConnection => '接続をテスト';

  @override
  String get engineProviderKeyFirst => '先にAPIキーを入力してください';

  @override
  String get engineProviderNoDiscoveredModels => 'サービスからモデル一覧が返りませんでした。手動で追加してください';

  @override
  String get engineProviderNeedModel => '少なくとも1つのモデルを追加してください';

  @override
  String get engineProviderEdit => 'プロバイダを編集';

  @override
  String get engineProviderAdd => 'プロバイダを追加';

  @override
  String get engineProviderBasicInfo => '基本情報';

  @override
  String get engineProviderNameHint => '例：マイゲートウェイ';

  @override
  String get engineProviderCompatibleProtocol => '互換プロトコル';

  @override
  String get engineProviderKeepStoredKey => '保存済み（空欄で変更しない）';

  @override
  String get engineProviderSaving => '保存中';

  @override
  String get engineProviderWaitingEngine => 'エンジン接続を待機中';

  @override
  String get engineProviderFetchingModels => 'モデルを取得中';

  @override
  String get engineProviderFetchModels => 'モデルを取得';

  @override
  String get engineProviderAddManually => '手動で追加';

  @override
  String get engineProviderManualModel => 'モデルを手動追加';

  @override
  String get engineProviderModelId => 'モデルID';

  @override
  String get engineProviderSelectModels => 'モデルを選択';

  @override
  String get engineProviderSearchModels => 'モデルを検索';

  @override
  String get engineProviderDeselectAll => 'すべて解除';

  @override
  String get engineProviderSelectAll => 'すべて選択';

  @override
  String get engineProviderNoMatchingModels => '一致するモデルがありません';

  @override
  String get engineProviderAlreadyAdded => '追加済み';

  @override
  String get engineProviderReady => '利用可能';

  @override
  String get engineProviderMissingKey => 'APIキー未設定';

  @override
  String get engineProviderMisconfigured => '設定エラー';

  @override
  String get engineProviderInactive => '未有効化';

  @override
  String get engineProviderConfiguredInWeb => 'Web版で設定';

  @override
  String get engineProvidersTitle => 'モデル';

  @override
  String get engineProvidersNotConnected => 'エンジンに接続していません';

  @override
  String get engineProvidersStartEngine => 'エンジン起動後にプロバイダを追加できます';

  @override
  String get engineProvidersUnsupported => 'カスタムプロバイダを読み込めません';

  @override
  String get engineProvidersUnavailableBody =>
      'ホストからカスタムプロバイダ設定が提供されていません。インポートしたモデル設定の不備などでモデルプラグインが起動できていないか、ホストのDSHが0.2.1未満の可能性があります。プラグイン画面で読み込み失敗がないか確認するか、エンジンを再起動してお試しください。';

  @override
  String get engineProvidersNotConfiguredHere => 'このホストでは未設定';

  @override
  String get engineProvidersSigningIn => 'ログイン中…';

  @override
  String get engineProvidersSignInOrKey => 'ログインまたはAPIキーを入力';

  @override
  String get engineProvidersOfficial => '公式';

  @override
  String get engineProvidersChatGptOfficial => 'ChatGPT公式サブスクリプション';

  @override
  String get engineSubscriptionReconnectAccount => '元のアカウントでログイン';

  @override
  String get engineSubscriptionUseAnotherAccount => '別のアカウントを使う';

  @override
  String get engineSubscriptionPlanNotEnabled => 'この認可ではChatGPTサブスクリプションモデルを利用できません。';

  @override
  String get engineSubscriptionRevocationUnconfirmed => '端末からはログアウトしましたが、OpenAI側で認可が取り消されたか確認できませんでした。';

  @override
  String get engineProvidersSubscription => 'サブスクリプション';

  @override
  String get engineProvidersCustom => 'カスタム';

  @override
  String get engineProvidersCompatibleHint => 'OpenAI・Anthropic互換サービス';

  @override
  String get engineProvidersReadOnly => 'エンジン設定は読み取り専用のため追加できません';

  @override
  String get engineSubscriptionSignOutBody => 'このプロバイダのモデルはモデル選択から除外されます。';

  @override
  String get engineSubscriptionNoModels => 'モデルなし';

  @override
  String get engineSubscriptionModelsFailed => 'モデルを読み込めませんでした';

  @override
  String get engineSubscriptionPreparing => '準備中…';

  @override
  String get engineSubscriptionCancelled => 'ログインをキャンセルしました';

  @override
  String get engineSubscriptionIncomplete => 'ログインが完了しませんでした';

  @override
  String get engineSubscriptionWaitingSignIn => 'ログイン待機中…';

  @override
  String get engineSubscriptionReopen => '開き直す';

  @override
  String get engineSubscriptionCode => '確認コード';

  @override
  String get engineSubscriptionWaitingVerification => '認証待機中…';

  @override
  String get engineSubscriptionCopyCode => 'コードをコピー';

  @override
  String get engineSubscriptionOpenVerification => '認証ページを開く';

  @override
  String get engineSubscriptionPasteRedirect => 'リダイレクト後のURLを貼り付け';

  @override
  String get engineSubscriptionPasteCode => '認可コードを貼り付け';

  @override
  String get engineSubscriptionPasteHere => 'ここに貼り付け';

  @override
  String get engineSubscriptionConfirm => '確定';

  @override
  String get engineSubscriptionTryAgain => 'もう一度試す';

  @override
  String engineAccountWelcome(String name) {
    return 'ようこそ、$nameさん';
  }

  @override
  String engineLayerCount(int count) {
    return '$count層';
  }

  @override
  String engineFieldDefaultValue(String value) {
    return 'デフォルト $value';
  }

  @override
  String engineFieldDefaultValueUnit(String value, String unit) {
    return 'デフォルト $value $unit';
  }

  @override
  String engineFieldCurrentValue(String value) {
    return '現在 $value';
  }

  @override
  String engineFieldRemoveItem(String name) {
    return '$nameを削除';
  }

  @override
  String engineFieldAddItem(String item) {
    return '$itemを追加';
  }

  @override
  String engineFieldItemIndex(int index) {
    return '項目 $index';
  }

  @override
  String engineFieldByteCount(int count) {
    return '$countバイト';
  }

  @override
  String engineFieldHours(String value) {
    return '$value時間';
  }

  @override
  String engineFieldMinutes(String value) {
    return '$value分';
  }

  @override
  String engineFieldSeconds(String value) {
    return '$value秒';
  }

  @override
  String engineFieldMilliseconds(String value) {
    return '$valueミリ秒';
  }

  @override
  String engineFieldPositiveMax(String max) {
    return '0より大きく $max 以下';
  }

  @override
  String engineFieldMin(String min) {
    return '$min 以上';
  }

  @override
  String engineFieldMaxBound(String max) {
    return '$max 以下';
  }

  @override
  String engineFieldBelowMin(String min) {
    return '$min 以上にしてください';
  }

  @override
  String engineFieldAboveMax(String max) {
    return '$max 以下にしてください';
  }

  @override
  String engineFieldMultiple(String step) {
    return '$step の倍数にしてください';
  }

  @override
  String engineFieldMinCharacters(int count) {
    return '$count文字以上';
  }

  @override
  String engineFieldMaxCharacters(int count) {
    return '$count文字以内';
  }

  @override
  String engineSubagentUnavailableProvider(String provider) {
    return '$provider · 現在利用不可';
  }

  @override
  String engineProviderDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String engineProviderDeleteFailed(String error) {
    return '削除できませんでした：$error';
  }

  @override
  String engineProviderModelCount(int count) {
    return 'モデル · $count';
  }

  @override
  String engineProviderContext(String size) {
    return 'コンテキスト $size';
  }

  @override
  String engineProviderTestPassed(int count) {
    return '接続成功 · $count個のモデルを検出';
  }

  @override
  String engineProviderCompletedUrl(String url) {
    return '$url に補完しました';
  }

  @override
  String engineProviderSaveFailed(String error) {
    return '保存できませんでした：$error';
  }

  @override
  String engineProviderCandidateCount(int count) {
    return '合計 $count件';
  }

  @override
  String engineProviderAddModels(int count) {
    return '$count個のモデルを追加';
  }

  @override
  String engineProviderModels(int count) {
    return '$count個のモデル';
  }

  @override
  String engineProvidersSummary(int total, int ready) {
    return '$total件のプロバイダ · $ready件利用可能';
  }

  @override
  String engineProvidersAccount(String name) {
    return 'アカウント · $name';
  }

  @override
  String engineProvidersSignedInAccount(String account) {
    return 'ログイン済み · $account';
  }

  @override
  String engineSubscriptionSignIn(String provider) {
    return '$providerにログイン';
  }

  @override
  String engineSubscriptionSignOutTitle(String provider) {
    return '$providerからログアウトしますか？';
  }

  @override
  String engineSubscriptionSignOutFailed(String error) {
    return 'ログアウトできませんでした：$error';
  }

  @override
  String engineSubscriptionCodeSemantics(String code) {
    return '確認コード $code';
  }

  @override
  String engineFieldItemCount(int count) {
    return '$count件';
  }

  @override
  String engineFieldUseCount(int count) {
    return '$count回';
  }

  @override
  String engineFieldResultCount(int count) {
    return '$count件';
  }

  @override
  String engineFieldMinCharactersDecimal(String bound) {
    return '$bound文字以上';
  }

  @override
  String engineFieldMaxCharactersDecimal(String bound) {
    return '$bound文字以内';
  }

  @override
  String engineLayerValue(String value) {
    return '$value層';
  }

  @override
  String engineFieldEnterPositiveRange(String max) {
    return '0より大きく $max 以下の数値を入力してください';
  }

  @override
  String engineFieldEnterBoundedRange(String min, String max) {
    return '$min〜$max の範囲で入力してください';
  }

  @override
  String get engineModelTokenLimits => 'トークン上限';

  @override
  String get engineModelContextLength => 'コンテキスト長';

  @override
  String get engineModelContextOverrideHint => '空欄でプロバイダの既定値を使います。大きくするとコンテキスト使用率と圧縮の基準が引き上げられます。';

  @override
  String get engineModelMaxOutput => '最大出力';

  @override
  String engineModelDefaultSize(String size) {
    return 'デフォルト $size';
  }

  @override
  String get engineModelCapabilities => '機能';

  @override
  String get engineModelInputType => '入力タイプ';

  @override
  String get engineModelInputText => 'テキスト';

  @override
  String get engineModelInputTextImage => 'テキストと画像';

  @override
  String get engineModelThinking => '思考';

  @override
  String get engineModelVision => '画像認識';

  @override
  String get engineModelLevels => '選択可能なレベル';

  @override
  String get engineModelNeedLevel => '少なくとも1つのレベルを選択してください';

  @override
  String get engineFieldEditOnWeb => 'Web版でこの項目を編集';

  @override
  String get engineSettingsHostChanged => 'ホストが切り替わりました。設定を開き直してから編集してください。';

  @override
  String get engineSecretTargetChanged => 'この項目が変更されました。開き直してから編集してください。';

  @override
  String engineSettingsGroupCount(int count) {
    return '$count項目';
  }

  @override
  String get engineGeneralFoldedReplies => '折りたたみ後に表示する返信';

  @override
  String get engineGeneralFoldedAll => 'すべての返信';

  @override
  String get engineGeneralFoldedFinal => '最終回答のみ';

  @override
  String get engineGeneralParallelUploads => '同時アップロードファイル数';

  @override
  String get enginePersonaTitle => 'ペルソナ';

  @override
  String get enginePersonaPrefix => 'ペルソナ接頭辞';

  @override
  String get enginePersonaSuffix => 'ペルソナ接尾辞';

  @override
  String get enginePersonaFooter => 'システムプロンプトの先頭と末尾に追加され、次のターンから反映されます。二重中括弧で変数を参照できますが、変数名を誤るとそのターンは失敗します。';

  @override
  String get engineActionCards => 'パーソナライズおすすめ';

  @override
  String get engineActionCardsHint => '回答の下におすすめカードを表示します';

  @override
  String get featuresCordisSubtitle => '動的プラグイン · エンジン再起動時にクリア';

  @override
  String get featuresCordisUnavailable => 'この接続ではCordisを利用できません';

  @override
  String get featuresCordisRemoteUnavailable => 'DSH Remote経由では利用できません';

  @override
  String get featuresCordisReadFailed => 'プラグインを読み込めませんでした';

  @override
  String get featuresCordisEmpty => '動的プラグインはまだありません';

  @override
  String get featuresCordisEmptyHint => 'プラグインを作成するとここに表示されます';

  @override
  String get featuresCurrentChat => '現在のチャット';

  @override
  String get featuresOtherChats => 'その他のチャット';

  @override
  String featuresPresetDefaultSet(String name) {
    return '新しいチャットで「$name」を使用します';
  }

  @override
  String get featuresPresetDefaultFailed => 'デフォルトに設定できませんでした';

  @override
  String featuresPresetDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get featuresPresetDeleteHint => '新しいチャットでは選べなくなりますが、既存のチャットには影響しません。';

  @override
  String get featuresDeleted => '削除しました';

  @override
  String get featuresDeleteFailed => '削除できませんでした';

  @override
  String get featuresPresetAlreadyDefault => '新しいチャットのデフォルトです';

  @override
  String get featuresPresetSetDefault => '新しいチャットのデフォルトにする';

  @override
  String get featuresPresetViewConfig => '設定を見る';

  @override
  String get featuresPresetDuplicate => '新しいプリセットとして複製';

  @override
  String get featuresPresetDefaultDeleteHint => '先に別のプリセットを新しいチャットのデフォルトにしてください';

  @override
  String get featuresAgentPresets => 'エージェントプリセット';

  @override
  String get featuresAgentPresetsSubtitle => '新しいチャットのツールと動作方式';

  @override
  String get featuresNew => '新規作成';

  @override
  String get featuresPresetsReadFailed => 'エージェントプリセットを読み込めませんでした';

  @override
  String get featuresLoadFailed => '読み込みに失敗しました';

  @override
  String get featuresNewChatDefault => '新しいチャットのデフォルト';

  @override
  String get featuresEmptyDocument => '（空）';

  @override
  String get featuresReadFailed => '読み込めませんでした';

  @override
  String featuresTodayTime(String time) {
    return '今日 $time';
  }

  @override
  String featuresTomorrowTime(String time) {
    return '明日 $time';
  }

  @override
  String featuresYesterdayTime(String time) {
    return '昨日 $time';
  }

  @override
  String featuresScheduleSummaryNext(String rule, String time) {
    return '$rule · 次回 $time';
  }

  @override
  String get featuresEnded => '終了済み';

  @override
  String featuresScheduleSummaryEnded(String time) {
    return '終了済み · $time に実行';
  }

  @override
  String featuresJobElapsed(String span) {
    return '$span 稼働中';
  }

  @override
  String featuresJobDuration(String span) {
    return '所要 $span';
  }

  @override
  String get featuresPermissionReadOnly => '読み取り専用';

  @override
  String get featuresPermissionWorkspaceWrite => 'ワークスペース内編集';

  @override
  String get featuresPermissionFullAccess => 'フルアクセス';

  @override
  String get featuresPermissionAutoReview => '自動レビュー';

  @override
  String get featuresPermissionCustom => 'カスタム';

  @override
  String get featuresPermissionReadOnlyHint => 'ファイルの閲覧のみ行い、変更しません';

  @override
  String get featuresPermissionWorkspaceWriteHint => 'ワークスペース内のファイルを編集でき、範囲外は事前に確認します';

  @override
  String get featuresPermissionFullAccessHint => '確認なしで直接実行します';

  @override
  String get featuresPermissionAutoReviewHint => 'モデルが操作ごとに審査し、判断に迷う時だけ確認します';

  @override
  String get featuresPresetStandard => '標準モード';

  @override
  String get featuresPresetPtc => 'PTCモード';

  @override
  String get featuresPresetMinimal => 'ミニマルモード';

  @override
  String get featuresPresetCreator => 'クリエイターモード';

  @override
  String get featuresPresetStandardDescription => 'コード・ファイル・調査など、ほとんどのタスクに適しています';

  @override
  String get featuresPresetPtcDescription => 'ツールを一括呼び出しし、絞り込み・集計・要約を行います';

  @override
  String get featuresPresetMinimalDescription => 'ターミナルと画像閲覧のみ。検証や比較に適しています';

  @override
  String get featuresPresetCreatorDescription => 'エージェントにプラグインを書かせてDSH自体をカスタマイズします';

  @override
  String featuresHostUnreachable(String name) {
    return '「$name」に接続できません';
  }

  @override
  String featuresHostConnecting(String name) {
    return '「$name」に接続中…';
  }

  @override
  String get featuresJobs => 'バックグラウンドタスク';

  @override
  String get featuresJobsSubtitle => 'エンジン再起動時にクリア';

  @override
  String get featuresJobsReadFailed => 'バックグラウンドタスクを読み込めませんでした';

  @override
  String get featuresJobsEmpty => 'バックグラウンドタスクはありません';

  @override
  String get featuresJobsEmptyHint => '開発サーバーなどのコマンドがここに表示されます';

  @override
  String featuresJobsEndedCount(int count) {
    return '終了済み · $count';
  }

  @override
  String get featuresJobStopTitle => 'このタスクを停止しますか？';

  @override
  String get featuresJobAlreadyEnded => 'このタスクはすでに終了しています';

  @override
  String get featuresJobStopFailed => '停止できませんでした';

  @override
  String get featuresJobOutput => 'タスク出力';

  @override
  String get featuresOutput => '出力';

  @override
  String featuresJobRecentLines(int count) {
    return '直近 $count行';
  }

  @override
  String get featuresJobOutputSubject => 'DSH タスク出力';

  @override
  String get featuresJobOutputReadFailed => '出力を読み込めませんでした';

  @override
  String get featuresJobOutputWaiting => '出力を待機中…';

  @override
  String get featuresJobOutputEmpty => '出力はありません';

  @override
  String get featuresPermissionAutoTitle => '自動レビューを有効にしますか？';

  @override
  String get featuresPermissionAutoWarning => '各操作を許可するかどうかをモデルが判断するため、誤判定する場合があります。';

  @override
  String get featuresSwitchFailed => '切り替えできませんでした';

  @override
  String get featuresPermissions => '権限';

  @override
  String get featuresPermissionsSubtitle => 'コマンド実行やファイル編集の前に確認するかどうかを設定';

  @override
  String get featuresPermissionsReadFailed => '権限設定を読み込めませんでした';

  @override
  String get featuresPermissionCustomHint => '現在はカスタム権限です。プリセットを選ぶと置き換わります';

  @override
  String get featuresModuleInstructions => 'ワークスペース指示の読み込み';

  @override
  String get featuresModuleTime => '時刻認識';

  @override
  String get featuresModuleBash => 'Bashコマンドツール';

  @override
  String get featuresModulePersistentBash => '永続Bashツール';

  @override
  String get featuresModulePowerShell => 'PowerShellコマンドツール';

  @override
  String get featuresModuleFiles => 'ファイル読み書きツール';

  @override
  String get featuresModuleFileSearch => 'ファイル検索ツール';

  @override
  String get featuresModuleJobs => 'バックグラウンドタスクツール';

  @override
  String get featuresModuleSchedule => '自動化タスクツール';

  @override
  String get featuresModuleLocalSkills => 'ローカルスキル読み込み';

  @override
  String get featuresModuleSkillTool => 'スキル読み込みツール';

  @override
  String get featuresModuleGoalCommand => 'ゴール管理コマンド';

  @override
  String get featuresModuleGoalTool => 'ゴール管理ツール';

  @override
  String get featuresModulePlan => 'プランモード';

  @override
  String get featuresModuleCompaction => 'コンテキスト圧縮';

  @override
  String get featuresModuleCompactCommand => 'コンテキスト圧縮コマンド';

  @override
  String get featuresModuleAskUser => 'ユーザーへの質問ツール';

  @override
  String get featuresModuleTodo => 'ToDoリストツール';

  @override
  String get featuresModuleWeb => 'ウェブ検索・取得ツール';

  @override
  String get featuresModulePresent => 'ファイル受け渡しツール';

  @override
  String get featuresModuleCordis => 'プラグインAPI照会ツール';

  @override
  String get featuresModuleSubagent => 'サブエージェント委任ツール';

  @override
  String get featuresModuleSubagentControl => 'サブエージェント制御ツール';

  @override
  String get featuresModuleWorkflow => 'ワークフローツール';

  @override
  String get featuresModulePluginManager => 'プラグイン管理ツール';

  @override
  String get featuresModulePluginMarket => 'プラグインマーケットツール';

  @override
  String get featuresModuleToolCalls => 'ツール呼び出し方式';

  @override
  String get featuresModuleTerminal => '永続ターミナルサービス';

  @override
  String get featuresModulePersona => 'エージェントペルソナ';

  @override
  String get featuresGroupDelegation => 'サブエージェント委任';

  @override
  String get featuresGroupTerminal => '永続ターミナル';

  @override
  String get featuresPresetIdRequired => 'IDを入力してください';

  @override
  String get featuresPresetIdLength => '40文字以内で入力してください';

  @override
  String get featuresPresetIdFormat => '小文字英字・数字・ハイフンのみ使用できます';

  @override
  String get featuresPresetIdTaken => 'このIDはすでに使用されています';

  @override
  String featuresPresetCopyName(String name) {
    return '$name のコピー';
  }

  @override
  String get featuresPresetBasedOn => 'ベース';

  @override
  String get featuresNameRequired => '名前を入力してください';

  @override
  String get featuresCreatorOpenFailed => 'クリエイターモードを開けませんでした';

  @override
  String get featuresPresetNameHint => '例：コードレビュー';

  @override
  String get featuresPresetId => 'ID';

  @override
  String get featuresPresetIdHint => '小文字英字・数字・ハイフン';

  @override
  String get featuresPresetDescription => '説明';

  @override
  String get featuresPresetDescriptionHint => '用途を一言で説明';

  @override
  String get featuresPresetConfigReadFailed => 'プリセット設定を読み込めませんでした';

  @override
  String get featuresPresetCreateTitle => '新しいエージェントプリセット';

  @override
  String get featuresPresetDuplicateTitle => 'エージェントプリセットを複製';

  @override
  String get featuresPresetEditTitle => 'エージェントプリセットを編集';

  @override
  String get featuresCreatorOpening => 'クリエイターモードを開いています';

  @override
  String get featuresWaitingEngine => 'エンジン接続を待機中';

  @override
  String get featuresCreatorUnavailable => 'クリエイターモードは利用できません';

  @override
  String get featuresPresetStartUpdate => '更新を開始';

  @override
  String get featuresPresetStartCreate => '作成を開始';

  @override
  String get featuresPresetSystemPrompt => 'システムプロンプト';

  @override
  String get featuresPresetSystemPromptHint => '役割や作業方針を記述';

  @override
  String get featuresPresetReplaceSystemPrompt => 'システムプロンプトを完全に置き換える';

  @override
  String get featuresPresetTools => 'ツール';

  @override
  String get featuresSkills => 'スキル';

  @override
  String get featuresPresetContextModes => 'コンテキストとモード';

  @override
  String get featuresCronMinute => '分';

  @override
  String get featuresCronHour => '時';

  @override
  String get featuresDate => '日';

  @override
  String get featuresCronMonth => '月';

  @override
  String get featuresCronWeekday => '曜日';

  @override
  String get featuresCronRequired => '5フィールドのCron式を入力してください';

  @override
  String get featuresCronWhitespace => '前後にスペースを含めないでください';

  @override
  String featuresCronFieldCount(int count) {
    return '5フィールド必要ですが、現在$countフィールドです';
  }

  @override
  String featuresCronInvalidField(int index, String name) {
    return '$index番目のフィールド（$name）の書式が不正です';
  }

  @override
  String get featuresWeekdayMon => '月';

  @override
  String get featuresWeekdayTue => '火';

  @override
  String get featuresWeekdayWed => '水';

  @override
  String get featuresWeekdayThu => '木';

  @override
  String get featuresWeekdayFri => '金';

  @override
  String get featuresWeekdaySat => '土';

  @override
  String get featuresWeekdaySun => '日';

  @override
  String get featuresMonthJan => '1月';

  @override
  String get featuresMonthFeb => '2月';

  @override
  String get featuresMonthMar => '3月';

  @override
  String get featuresMonthApr => '4月';

  @override
  String get featuresMonthMay => '5月';

  @override
  String get featuresMonthJun => '6月';

  @override
  String get featuresMonthJul => '7月';

  @override
  String get featuresMonthAug => '8月';

  @override
  String get featuresMonthSep => '9月';

  @override
  String get featuresMonthOct => '10月';

  @override
  String get featuresMonthNov => '11月';

  @override
  String get featuresMonthDec => '12月';

  @override
  String featuresWeekdayName(String day) {
    return '$day曜';
  }

  @override
  String featuresCronWeekdayRange(String first, String last) {
    return '$first〜$last';
  }

  @override
  String featuresCronEveryDay(String months) {
    return '毎日$months';
  }

  @override
  String featuresCronMonthDays(String days, String months) {
    return '毎月$days日$months';
  }

  @override
  String featuresCronMonthDaysAndWeekdays(String days, String weekdays, String months) {
    return '毎月$days日かつ$weekdays$months';
  }

  @override
  String featuresCronMonthDaysOrWeekdays(String days, String weekdays, String months) {
    return '毎月$days日または$weekdays$months';
  }

  @override
  String featuresCronHourRange(String first, String last) {
    return '$first〜$last';
  }

  @override
  String get featuresEveryMinute => '毎分';

  @override
  String featuresCronEveryMinutes(int count) {
    return '$count分ごと';
  }

  @override
  String get featuresEveryHour => '毎時';

  @override
  String featuresCronHourlyMinutes(String minutes) {
    return '毎時$minutes分';
  }

  @override
  String featuresCronHoursEveryMinute(String hours) {
    return '$hours時台の毎分';
  }

  @override
  String featuresCronHoursEveryMinutes(String hours, int count) {
    return '$hours時台の$count分ごと';
  }

  @override
  String featuresCronEveryHours(int count) {
    return '$count時間ごと';
  }

  @override
  String featuresCronHoursMinutes(String hours, String minutes) {
    return '$hours時$minutes分';
  }

  @override
  String get featuresRepeatDaily => '毎日';

  @override
  String get featuresRepeatWeekdays => '平日';

  @override
  String get featuresRepeatWeekly => '毎週';

  @override
  String get featuresRepeatMonthly => '毎月';

  @override
  String get featuresRepeatInterval => '間隔';

  @override
  String get featuresRepeatOnce => '1回のみ';

  @override
  String get featuresRepeatAdvanced => '詳細';

  @override
  String get featuresRepeatCustom => 'カスタム';

  @override
  String get featuresIntervalSeconds => '秒';

  @override
  String get featuresZoneUnavailable => 'タイムゾーンを利用できません';

  @override
  String get featuresChooseDay => '少なくとも1日選んでください';

  @override
  String get featuresIntervalMinimum => '間隔は1以上にしてください';

  @override
  String get featuresMinimumMinute => '1分以上にしてください';

  @override
  String get featuresTimeDoesNotExist => 'このタイムゾーンにその時刻は存在しません';

  @override
  String get featuresChooseFutureTime => '未来の時刻を選んでください';

  @override
  String get featuresCronNeverRuns => 'この式は実行されません';

  @override
  String featuresRuleDaily(String time) {
    return '毎日 $time';
  }

  @override
  String featuresRuleWeekdays(String time) {
    return '平日 $time';
  }

  @override
  String featuresRuleWeekends(String time) {
    return '週末 $time';
  }

  @override
  String featuresRuleWeekly(String days, String time) {
    return '毎週$days $time';
  }

  @override
  String featuresRuleMonthly(String days, String time) {
    return '毎月$days日 $time';
  }

  @override
  String get featuresRepeat => '繰り返し';

  @override
  String get featuresChat => 'チャット';

  @override
  String get featuresWorkspace => 'ワークスペース';

  @override
  String get featuresInstructionRequired => '指示内容を入力してください';

  @override
  String featuresScheduleSaveError(String reason) {
    return '保存できませんでした：$reason';
  }

  @override
  String featuresScheduleCreateError(String reason) {
    return '作成できませんでした：$reason';
  }

  @override
  String get featuresScheduleNameHint => '例：毎日の朝会リマインダー';

  @override
  String get featuresScheduleInstruction => '指示内容';

  @override
  String get featuresScheduleInstructionHint => '例：昨日のコミットを整理して要約を送って';

  @override
  String get featuresScheduleRunTime => '実行時刻';

  @override
  String get featuresScheduleOpenChat => 'チャットで見る';

  @override
  String get featuresScheduleEditTitle => '自動化タスクを編集';

  @override
  String get featuresScheduleCreateTitle => '新しい自動化タスク';

  @override
  String get featuresScheduleSaving => '保存中';

  @override
  String get featuresScheduleCreating => 'チャットで作成中';

  @override
  String get featuresTime => '時刻';

  @override
  String get featuresNotSelected => '未選択';

  @override
  String featuresMonthDaysLabel(String days) {
    return '$days日';
  }

  @override
  String get featuresTimeZone => 'タイムゾーン';

  @override
  String get featuresScheduleRunLocation => '実行場所';

  @override
  String get featuresJustCreatedChat => '作成したばかりのチャット';

  @override
  String get featuresModel => 'モデル';

  @override
  String get featuresRequestRefused => 'エンジンがこのリクエストを受け付けませんでした';

  @override
  String get featuresScheduleNotFound => 'この自動化タスクはもう存在しません';

  @override
  String get featuresScheduleEndedError => '終了済みのタスクは編集できません';

  @override
  String get featuresScheduleConflict => 'タスクが更新されたため、一度戻ってから再試行してください';

  @override
  String get featuresScheduleInvalidPrompt => '名前と指示内容は必須です（名前は120文字以内）';

  @override
  String get featuresScheduleInvalidTime => '実行時刻が不正です';

  @override
  String get featuresScheduleIntervalTooShort => '間隔は1分以上にしてください';

  @override
  String get featuresScheduleTimeOutOfRange => '時刻が範囲外です';

  @override
  String get featuresScheduleSubagentError => 'このチャットでは自動化タスクを受け取れません';

  @override
  String get featuresEvery => '間隔';

  @override
  String get featuresCronExpression => 'Cron式';

  @override
  String get featuresCronFieldGuide => '分  時  日  月  曜';

  @override
  String featuresZoneTimeSuffix(String city) {
    return '（$city時間）';
  }

  @override
  String get featuresScheduleNextLocal => '今後の予定（この端末の時刻）';

  @override
  String get featuresScheduleNext => '今後の予定';

  @override
  String featuresMonthDayChoice(int day) {
    return '$day日';
  }

  @override
  String get featuresZonesCommon => 'よく使う地域';

  @override
  String get featuresZonesAll => 'すべて';

  @override
  String get featuresZoneSearchHint => '都市、タイムゾーン、UTCオフセットを検索';

  @override
  String get featuresZonesNoMatch => '一致するタイムゾーンがありません';

  @override
  String get featuresZoneUTC => '協定世界時';

  @override
  String get featuresZoneShanghai => '上海';

  @override
  String get featuresZoneUrumqi => 'ウルムチ';

  @override
  String get featuresZoneHongKong => '香港';

  @override
  String get featuresZoneMacau => 'マカオ';

  @override
  String get featuresZoneTaipei => '台北';

  @override
  String get featuresZoneTokyo => '東京';

  @override
  String get featuresZoneSeoul => 'ソウル';

  @override
  String get featuresZoneSingapore => 'シンガポール';

  @override
  String get featuresZoneKualaLumpur => 'クアラルンプール';

  @override
  String get featuresZoneBangkok => 'バンコク';

  @override
  String get featuresZoneHoChiMinh => 'ホーチミン市';

  @override
  String get featuresZoneJakarta => 'ジャカルタ';

  @override
  String get featuresZoneManila => 'マニラ';

  @override
  String get featuresZoneKolkata => 'コルカタ';

  @override
  String get featuresZoneDubai => 'ドバイ';

  @override
  String get featuresZoneJerusalem => 'エルサレム';

  @override
  String get featuresZoneLondon => 'ロンドン';

  @override
  String get featuresZoneDublin => 'ダブリン';

  @override
  String get featuresZoneLisbon => 'リスボン';

  @override
  String get featuresZoneParis => 'パリ';

  @override
  String get featuresZoneBerlin => 'ベルリン';

  @override
  String get featuresZoneMadrid => 'マドリード';

  @override
  String get featuresZoneRome => 'ローマ';

  @override
  String get featuresZoneAmsterdam => 'アムステルダム';

  @override
  String get featuresZoneZurich => 'チューリッヒ';

  @override
  String get featuresZoneStockholm => 'ストックホルム';

  @override
  String get featuresZoneWarsaw => 'ワルシャワ';

  @override
  String get featuresZoneAthens => 'アテネ';

  @override
  String get featuresZoneIstanbul => 'イスタンブール';

  @override
  String get featuresZoneMoscow => 'モスクワ';

  @override
  String get featuresZoneCairo => 'カイロ';

  @override
  String get featuresZoneJohannesburg => 'ヨハネスブルグ';

  @override
  String get featuresZoneLagos => 'ラゴス';

  @override
  String get featuresZoneNewYork => 'ニューヨーク';

  @override
  String get featuresZoneToronto => 'トロント';

  @override
  String get featuresZoneChicago => 'シカゴ';

  @override
  String get featuresZoneDenver => 'デンバー';

  @override
  String get featuresZonePhoenix => 'フェニックス';

  @override
  String get featuresZoneLosAngeles => 'ロサンゼルス';

  @override
  String get featuresZoneVancouver => 'バンクーバー';

  @override
  String get featuresZoneAnchorage => 'アンカレッジ';

  @override
  String get featuresZoneMexicoCity => 'メキシコシティ';

  @override
  String get featuresZoneBogota => 'ボゴタ';

  @override
  String get featuresZoneLima => 'リマ';

  @override
  String get featuresZoneSantiago => 'サンティアゴ';

  @override
  String get featuresZoneSaoPaulo => 'サンパウロ';

  @override
  String get featuresZoneBuenosAires => 'ブエノスアイレス';

  @override
  String get featuresZoneHonolulu => 'ホノルル';

  @override
  String get featuresZoneAuckland => 'オークランド';

  @override
  String get featuresZoneSydney => 'シドニー';

  @override
  String get featuresZoneMelbourne => 'メルボルン';

  @override
  String get featuresZoneBrisbane => 'ブリスベン';

  @override
  String get featuresZonePerth => 'パース';

  @override
  String get featuresScheduleCreated => '作成しました';

  @override
  String get featuresSchedulesReadFailed => '自動化タスクを読み込めませんでした';

  @override
  String get featuresSchedulesEmpty => '自動化タスクはまだありません';

  @override
  String get featuresSchedulesEmptyHint => '指定時刻にチャットへ自動送信して実行します';

  @override
  String get featuresScheduleNewTask => '新しいタスク';

  @override
  String get featuresSchedulesNoMatch => '一致するタスクがありません';

  @override
  String get featuresSchedulesNoActive => '有効なタスクはありません';

  @override
  String get featuresSchedulesNoEnded => '終了済みのタスクはありません';

  @override
  String get featuresSchedules => '自動化タスク';

  @override
  String get featuresSchedulesSubtitle => '指定時刻に元のチャットへ自動送信';

  @override
  String get featuresSchedulesSearch => 'タスクを検索';

  @override
  String featuresSchedulesAllCount(int count) {
    return 'すべて $count';
  }

  @override
  String get featuresScheduleUntitled => '無題のタスク';

  @override
  String get featuresScheduleSent => 'チャットに送信しました';

  @override
  String get featuresView => '見る';

  @override
  String get featuresSendFailed => '送信できませんでした';

  @override
  String get featuresScheduleDeleteTitle => 'このタスクを削除しますか？';

  @override
  String get featuresScheduleDeleteHint => '今後の実行を停止し、実行履歴を削除します。元のチャットには影響しません。';

  @override
  String get featuresScheduleDeleted => 'タスクを削除しました';

  @override
  String get featuresScheduleActive => '有効';

  @override
  String get featuresScheduleRun => '実行';

  @override
  String get featuresScheduleNextRun => '次回';

  @override
  String get featuresScheduleLastRun => '前回';

  @override
  String get featuresScheduleRule => 'ルール';

  @override
  String get featuresScheduleLinkedChat => '関連チャット';

  @override
  String get featuresScheduleChatDeleted => 'チャットは削除済み';

  @override
  String get featuresScheduleEdit => 'タスクを編集';

  @override
  String get featuresScheduleRunNow => '今すぐ実行';

  @override
  String get featuresScheduleHistory => '実行履歴';

  @override
  String get featuresScheduleNeverRun => 'まだ実行されていません';

  @override
  String get featuresScheduleHistoryUnavailable => '履歴を利用できません';

  @override
  String get featuresScheduleHistoryReadFailed => '実行履歴を読み込めませんでした';

  @override
  String get featuresScheduleDelete => 'タスクを削除';

  @override
  String featuresExportSavedTo(String path) {
    return '$path に保存しました';
  }

  @override
  String get featuresExportTitle => 'チャットログをエクスポート';

  @override
  String get featuresExportSubtitle => 'フィードバックやバックアップ用にZIP化';

  @override
  String get featuresExportUnavailable => 'この接続ではエクスポートできません';

  @override
  String get featuresExportRemoteHint => 'DSH Remote経由ではログを取得できません。PC側のDSH Webからエクスポートしてください';

  @override
  String get featuresExportShareHint => '不具合報告に添付したり自分に送信できます';

  @override
  String get featuresExportSaveDownloads => '「ダウンロード」に保存';

  @override
  String get featuresExportDownloadsHint => 'ダウンロード/DSH-Go に保存します';

  @override
  String get featuresExportContents => 'このチャットとサブエージェントの全記録・添付ファイルを含みます';

  @override
  String get featuresSkillUseHere => 'このチャットで使う';

  @override
  String get featuresSkillUseNew => '新しいチャットで使う';

  @override
  String get featuresSkillsCallHint => '/スキル名 を入力して呼び出し';

  @override
  String get featuresSkillsReadFailed => 'スキルを読み込めませんでした';

  @override
  String get featuresSkillsEmpty => 'このチャットにスキルはまだありません';

  @override
  String get featuresSkillsEmptyHint => '.dsh/skills に配置したスキルがここに表示されます';

  @override
  String get featuresSkillsSourceHint => 'プロジェクトと ~/.dsh 配下の skills ディレクトリから読み込み';

  @override
  String featuresSkillUsage(String usage) {
    return '用途：$usage';
  }

  @override
  String get featuresSkillManual => '手動のみ';

  @override
  String featuresArtifactsSemantic(int count) {
    return '出力ファイル、計$count件、すべて表示';
  }

  @override
  String get featuresArtifactsTitle => '出力ファイル';

  @override
  String featuresArtifactsAllCount(int count) {
    return 'すべて $count件';
  }

  @override
  String featuresArtifactsCount(int count) {
    return '$count件';
  }

  @override
  String get featuresArtifactsNoFiles => 'ファイルはまだありません';

  @override
  String featuresArtifactsTotal(int count) {
    return '$count件のファイル · 受け渡しと生成物';
  }

  @override
  String get featuresArtifactsEmpty => '出力ファイルはまだありません';

  @override
  String get featuresArtifactsEmptyHint => 'AIが受け渡したファイルや生成したファイルがここに表示されます';

  @override
  String get featuresListSeparator => '、';

  @override
  String featuresErrorReason(String title, String reason) {
    return '$title：$reason';
  }

  @override
  String featuresYearDate(int year, String date) {
    return '$year年$date';
  }

  @override
  String featuresDateWeekdayTime(String date, String week, String time) {
    return '$date $week $time';
  }

  @override
  String featuresDateWeekday(String date, String day) {
    return '$date（$day）';
  }

  @override
  String featuresOnceDescription(String rule, String date, String time) {
    return '$rule · $date $time';
  }

  @override
  String featuresCronMonthSuffix(String months) {
    return '（$months）';
  }

  @override
  String featuresRuleIntervalSeconds(int count) {
    return '$count秒ごと';
  }

  @override
  String featuresRuleIntervalMinutes(int count) {
    return '$count分ごと';
  }

  @override
  String featuresRuleIntervalHours(int count) {
    return '$count時間ごと';
  }

  @override
  String featuresSchedulesActiveCount(int count) {
    return '有効 $count';
  }

  @override
  String featuresSchedulesEndedCount(int count) {
    return '終了済み $count';
  }

  @override
  String featuresScheduleRetention(int days, int count) {
    return '直近$days日間・最大$count件を保持';
  }

  @override
  String featuresScheduleRetentionUnknown(int days) {
    return '直近$days日間・上限情報なし';
  }

  @override
  String featuresArtifactsDeliveredTurn(int turn) {
    return 'ターン $turn · 受け渡し';
  }

  @override
  String featuresArtifactsGeneratedTurn(int turn) {
    return 'ターン $turn · 生成';
  }

  @override
  String featuresPresetCreateRequest(String name, String id, String directory) {
    return 'エージェントプリセット「$name」（$id）を新規作成してください：ワークスペースに以下の2ファイルをそのまま書き込み、plugin_manager の install_bundle で `$directory` ディレクトリをインストールします。これ以外の操作は行わないでください。\n\n';
  }

  @override
  String featuresPresetUpdateRequest(String name, String id, String replacing, String directory) {
    return 'エージェントプリセット「$name」（$id）を更新してください：ワークスペースに以下の2ファイルをそのまま書き込み、plugin_manager でバンドル `$replacing` を削除してから install_bundle で `$directory` ディレクトリをインストールします。これ以外の操作は行わないでください。\n\n';
  }

  @override
  String featuresZoneThisPhone(String city) {
    return '$city · この端末';
  }

  @override
  String get featuresPermissionResetHint => '新しいチャットのデフォルト権限が無効になりました';

  @override
  String get featuresPermissionResetDefault => 'デフォルトに戻す';

  @override
  String get feelSection => 'サウンドと触覚';

  @override
  String get feelHaptics => '触覚フィードバック';

  @override
  String get feelHapticsHint => 'タップや切り替え時に軽く振動します。完了・確認待ち・質問・エラーそれぞれに固有のリズムがあります';

  @override
  String get feelStreamHaptics => '返信出力中の振動';

  @override
  String get feelStreamHapticsHint => '返信の出力に合わせて軽く振動します。テキストはごく軽く、新しい段落はややしっかり、コードは軽快に、ツールの開始と完了でそれぞれ1回ずつ震えます';

  @override
  String get feelStreamHapticsCoarse => 'この端末の振動モーターは繊細な連続振動に対応していないため、ブザー音のように潰れないよう、タップ・切り替え・完了時の振動のみ有効にしています';

  @override
  String get feelSounds => 'UIサウンド';

  @override
  String get feelSoundsHint =>
      '送信・返信完了や停止・確認待ち・質問・エラー・スイッチ操作・長押し・音声のオン／オフ・モード切り替え時の効果音です。メディア音量に連動し（アプリ内で音量ボタンから調整可能）、マナーモードやサイレント時は鳴りません';

  @override
  String get feelSoundsHintIos => '送信・返信完了や停止・確認待ち・質問・エラー・スイッチ操作・長押し・音声のオン／オフ・モード切り替え時の効果音です。着信音量に連動し、消音モード時は鳴りません';

  @override
  String get feelLaunchSound => '起動音';

  @override
  String get feelLaunchSoundHint => 'アプリを開いたとき、起動画面に合わせて短いサウンドを鳴らします';

  @override
  String get searchKwFeelHaptics => '振動,バイブ,バイブレーション,触覚,ハプティクス,フィードバック,モーター,haptic';

  @override
  String get searchKwFeelSounds => '音,サウンド,効果音,通知音,完了音,サイレント,マナーモード,音量,メディア音量,着信音,sound';

  @override
  String get searchKwFeelLaunchSound => '起動音,スタートアップ音,起動サウンド,起動画面,スプラッシュ,launch sound';

  @override
  String get fileImageName => '画像';

  @override
  String get fileSharedText => '共有テキスト.txt';

  @override
  String get fileChatFallback => 'チャット';

  @override
  String get fileUploadToHost => 'PCにファイルを送信';

  @override
  String get fileUploadToHostHint => 'このチャットのPC側ワークスペースに無圧縮のまま保存します';

  @override
  String fileUploadProgress(int done, int total, String name) {
    return '送信中 $done/$total：$name';
  }

  @override
  String fileUploadDone(String names) {
    return 'PCに送信しました：$names';
  }

  @override
  String get fileUploadFailed => 'PCに送信できませんでした';

  @override
  String get harmonyUnknownResults => 'ツール呼び出しが中断され結果が不明です（実行済みの可能性があります）。このチャットでツールを再び使う前に確認してください。';

  @override
  String get harmonyUnknownResultsReview => '確認';

  @override
  String get harmonyUnknownResultsTitle => '以下のツール呼び出しは結果が不明です';

  @override
  String harmonyUnknownResultsBody(String tools) {
    return '$tools\n\n結果待機中にアプリが中断されたため、上記操作は既に実行された可能性があります。先に結果を確認してください（ファイル変更の有無など）。\n\n続行してもこれらは再実行されず、成功として記録されることもありません。';
  }

  @override
  String get harmonyUnknownResultsContinue => 'このチャットを続行';

  @override
  String get harmonyUnknownResultsChanged => '状況が変わりました。もう一度確認してください。';

  @override
  String get harmonyUnknownResultsFailed => '確認を完了できませんでした。もう一度お試しください。';

  @override
  String get harmonyCallsNotRecorded => 'ローカルエンジンがツール状態を記録できないため、ツール呼び出しを一時停止しました。エンジンを再起動して再試行してください。';

  @override
  String get harmonyAccessSubtitle => '各機能に必要なHarmonyOSのシステム権限';

  @override
  String get harmonyNotifyWhy => 'アプリ実行中に返信完了や確認待ちをお知らせします';

  @override
  String get harmonyKwSystemAccess => '権限一覧,許可,マイク,通知権限,返信通知,音声入力,権限追加';

  @override
  String get harmonyBackgroundSubtitle => 'アプリが画面から離れると、ローカルチャットはまもなく一時停止します';

  @override
  String get harmonyBackgroundAway => '画面から離れた時';

  @override
  String get harmonyBackgroundLocal => '進行中のチャットはしばらくするとアプリとともに一時停止します（時間はシステム依存）。アプリに戻るとできる限り再開します';

  @override
  String get harmonyBackgroundRemoteTitle => '接続済みのリモートホスト';

  @override
  String get harmonyBackgroundRemote => 'ホスト上の返信は影響を受けずそのまま継続します';

  @override
  String get harmonyBackgroundLong => '長時間タスク';

  @override
  String get harmonyBackgroundStay => 'アプリを画面に表示したままにする';

  @override
  String get harmonyBackgroundUseRemote => 'または接続済みのリモートホスト上で実行する';

  @override
  String get harmonyKwBackground => 'バックグラウンド,常駐,サスペンド,一時停止,強制終了,タスクキル';

  @override
  String get harmonyAlertsRequirement => 'アプリ実行中のみ通知できます。バックグラウンドへ移るとまもなくシステムに一時停止され、その間は通知されません';

  @override
  String get harmonySchedulesLocal => 'ローカルのスケジュールタスクはアプリ実行中のみ発動します。一時停止中は実行されません';

  @override
  String get harmonyPageUnavailable => 'このバージョンではこのページを利用できません';

  @override
  String get harmonyNotificationSettingsFailed => 'システム設定を開けませんでした。「設定 → 通知とステータスバー → DSH Go」でオンにしてください';

  @override
  String get harmonySearchUnavailable => 'このバージョンではこの機能を利用できません';

  @override
  String get harmonyCredentialsSection => 'キー';

  @override
  String get harmonyCredentialsUnreadable => '保存済みのキーを読み込めません';

  @override
  String get harmonyCredentialsUnreadableHint => '保存済みのキーを読み込めません。「設定 → プライバシーと共有」から消去して再試行してください';

  @override
  String get harmonyCredentialsClear => '保存済みのキーを消去';

  @override
  String get harmonyCredentialsClearBody =>
      '再試行では復旧できないため、一度消去してやり直す必要があります。\n\n端末に保存されたAPIキー、DSH Remoteログイン、SSHパスワード／秘密鍵、フォーラムログインを削除します（再入力・再ログインが必要）。既存の共有リンクは残りますが、この端末からは削除できなくなります。チャットとホスト一覧は保持されます。この操作は元に戻せません。';

  @override
  String get harmonyCredentialsClearAction => 'キーを消去';

  @override
  String get harmonyCredentialsCleared => '消去しました。再入力または再ログインしてください';

  @override
  String get harmonyCredentialsClearFailed => '消去できませんでした。もう一度お試しください';

  @override
  String get harmonyIconChangeFailed => '変更できませんでした。カスタムテーマやアプリツイン使用時はアイコンを変更できません';

  @override
  String get harmonyUpdateNoticeTitle => '入手方法はリリースページをご確認ください';

  @override
  String get harmonyUpdateNoticeText => 'HarmonyOS版はアプリ内更新に対応していません。リリースページにもHarmonyOSパッケージがまだない場合があります。';

  @override
  String get harmonyUpdateNoticeNoPage => 'このバージョンにはダウンロードページがありません。しばらくしてから再度ご確認ください。';

  @override
  String get harmonyLiveSwitch => '進行状況通知を表示';

  @override
  String get harmonyLockScreenPrivacy => 'ロック画面での表示内容はシステム側で制御されます。「設定 › 通知とステータスバー › ロック画面通知」をご確認ください';

  @override
  String get harmonyAlertsOffTitle => 'リマインド通知がオフです';

  @override
  String get harmonyAlertsOffText => '返信の完了時や承認待ち時に通知が届きません';

  @override
  String get harmonyEnableBanner => 'バナーはデフォルトでオフです。ポップアップ表示するには「バナー通知」をオンにしてください';

  @override
  String get harmonyKwNotifyLive => '進行状況通知,通知バー進捗,ステータスバー進捗';

  @override
  String get harmonyTerminalNoPty => 'このエンジンには対話ターミナルがありません。SSHホストに接続してご利用ください';

  @override
  String get harmonyTerminalSupportedHosts => 'SSHホストで利用可能';

  @override
  String get harmonyPluginRemoveRefused => 'このエンジンではプラグインを削除できません';

  @override
  String get harmonyPluginRefusedHint => '同梱プラグインのオン／オフを切り替えられます。プラグイン管理にはPCに接続してください';

  @override
  String get harmonyPasswordStorageHelp => 'この端末内にのみ保存され、システムのキーストアで暗号化されます';

  @override
  String get harmonyKeyStorageHelp => 'この端末内にのみ保存され、システムのキーストアで暗号化されます。Ed25519、RSA、ECDSAに対応';

  @override
  String get harmonyUsageNotSent => 'HarmonyOS版では現在利用統計を送信していません';

  @override
  String get harmonyNetworkRelayOnly => 'このバージョンはリレー経由で通信し、全経路をエンドツーエンド暗号化します。';

  @override
  String get harmonyNetworkFallbackRelayOnly => 'このバージョンはリレー経由のみ使用します';

  @override
  String get harmonyKwAccent => 'カラー,テーマカラー,アクセントカラー';

  @override
  String get harmonySaveToFile => 'ファイルに保存';

  @override
  String get harmonySaveChooseLocation => '保存先を選択';

  @override
  String get harmonySaving => '保存中…';

  @override
  String get harmonySaved => '保存しました';

  @override
  String get harmonyCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有またはファイルに保存します';

  @override
  String get harmonyReminderSet => 'リマインダーを設定しました';

  @override
  String get harmonyReminderRefused => 'システムがリマインダーを受け付けなかったため未設定です（上限到達または本バージョン非対応の可能性があります）。';

  @override
  String get harmonyPluginVoiceUnavailable => 'この端末では音声の聞き取りを利用できません';

  @override
  String get hiveTitle => 'ハイブ';

  @override
  String get hiveModeAsk => '毎回確認';

  @override
  String get hiveModeAuto => '自動編集';

  @override
  String get hiveModePlan => '計画';

  @override
  String get hiveModeReadOnly => '読み取り専用';

  @override
  String get hiveModeBypass => 'すべて許可';

  @override
  String get hiveAcross => '他の端末と連携';

  @override
  String get hiveLook => '別のエージェントに見てもらう';

  @override
  String get hiveLookHint => '独立してレビューしてもらい、結果をここに持ち帰ります';

  @override
  String get roomMemberCwdFollowRoom => 'ルームのフォルダを使う';

  @override
  String get hostDetailsConnectionType => '接続方式';

  @override
  String get hostDetailsSshNetworkHint => 'SSHトンネル経由で接続しています。この接続ではLAN / P2Pの経路診断や遅延計測は利用できません。';

  @override
  String get hubSessionDetails => 'チャット詳細';

  @override
  String get hubTerminal => 'ターミナル';

  @override
  String get hubSessionNoTurns => 'まだ完了したターンがありません';

  @override
  String get hubSessionElapsed => '所要時間';

  @override
  String get hubSessionSteps => 'ステップ';

  @override
  String get hubSessionChangedFiles => '変更ファイル';

  @override
  String get hubSessionTrajectoryHint => '各ターンのステップと所要時間がここに表示されます';

  @override
  String get hubSessionLoadEarlier => '以前のターンを読み込む';

  @override
  String get hubSessionShowInChat => 'チャットで表示';

  @override
  String get hubSessionShowSteps => 'ステップを表示';

  @override
  String get hubSessionError => 'エラー';

  @override
  String get hubSessionInterrupted => '中断されました';

  @override
  String get hubSessionOutputLimit => '出力上限に到達';

  @override
  String get hubSessionNoChanges => '変更されたファイルはまだありません';

  @override
  String get hubSessionShellChangesHint => 'シェルコマンドで変更したファイルはここには表示されません';

  @override
  String get hubSessionChanges => 'チャットの変更点';

  @override
  String get hubSessionChangesNote => '読み込み済みの履歴内で、書き込み・編集ツールにより行われた変更のみ集計します';

  @override
  String get hubSessionNoGoal => '目標や To-Do はまだありません';

  @override
  String get hubSessionGoalHint => '複雑なタスクでは AI が To-Do を作成し、進捗をここで確認できます';

  @override
  String get hubSessionGoal => '目標';

  @override
  String get hubSessionPlanMode => '計画モード';

  @override
  String get hubSessionPlanSwitching => '計画モードを切り替え中';

  @override
  String get hubSessionPlanHint => 'ファイルを変更せず、まず計画を立てます';

  @override
  String get hubSessionTodos => 'To-Do';

  @override
  String get hubSessionNotStarted => '未開始';

  @override
  String get hubSessionTokenSpeed => 'tokens/秒';

  @override
  String get hubSessionTurnUsage => 'ターンごとの使用量';

  @override
  String get hubSessionNoSubagents => 'サブエージェントは使用されていません';

  @override
  String get hubSessionDelegations => '委任履歴';

  @override
  String get hubTabTrajectory => '軌跡';

  @override
  String get hubTabChanges => '変更';

  @override
  String get hubTabFiles => 'ファイル';

  @override
  String get hubTabProgress => '進捗';

  @override
  String get hubTabContext => 'コンテキスト';

  @override
  String get hubTabSubagents => 'サブエージェント';

  @override
  String get hubTabJobs => 'バックグラウンド';

  @override
  String get hubSessionJobs => 'バックグラウンドタスク';

  @override
  String get hubPlugins => 'プラグイン';

  @override
  String get hubSettingsFullAccessTitle => 'フルアクセスをオンにしますか？';

  @override
  String get hubSettingsFullAccessBody => 'コマンド実行やファイル変更の前に確認を求めなくなります。';

  @override
  String get hubSettingsStorageTitle => 'AI にスマホのファイルへのアクセスを許可しますか？';

  @override
  String get hubSettingsStorageAllow => '読み書きを許可';

  @override
  String get hubSettingsInterface => 'インターフェース';

  @override
  String get hubSettingsChat => 'チャット';

  @override
  String get hubSettingsPhoneFiles => 'スマホのファイルにアクセス';

  @override
  String get hubSettingsAppearance => '外観';

  @override
  String get hubSettingsChatTextSize => 'チャットの文字サイズ';

  @override
  String get hubSettingsCollapseSteps => '完了後に過程を折りたたむ';

  @override
  String get hubSettingsWebPhoneLayoutHint => 'スマホ画面に合わせて Web 版を再配置します';

  @override
  String get hubSettingsProviders => 'モデル';

  @override
  String get hubSettingsShareConfig => '設定を共有';

  @override
  String get hubSettingsAllFeatures => 'すべての機能';

  @override
  String get hubSettingsLicenses => 'オープンソースライセンス';

  @override
  String get hubSettingsAccount => 'DeepSeek アカウント';

  @override
  String get hubSettingsSigningIn => 'ログイン中…';

  @override
  String get hubSettingsInvalidKey => 'キーが無効なため残高を確認できません';

  @override
  String get hubSettingsNoApiKey => 'APIキー未設定';

  @override
  String get hubSettingsApiKeyHint => 'キーを入力するとチャットを始められます';

  @override
  String get hubSettingsSignInAccount => 'DeepSeek アカウントにログイン';

  @override
  String get hubSettingsOrApiKey => 'または APIキーを入力';

  @override
  String get hubPluginShare => 'プラグインを共有';

  @override
  String get hubPluginDetails => 'プラグイン詳細';

  @override
  String get hubPluginFeatured => '編集部おすすめ';

  @override
  String get hubPluginWebOnly => 'Web 版専用';

  @override
  String get hubPluginStars => 'スター';

  @override
  String get hubPluginSource => 'ソース';

  @override
  String get hubPluginInstalledVersion => 'インストール済みバージョン';

  @override
  String get hubPluginRequiresDsh => '必要な DSH';

  @override
  String get hubPluginPackageName => 'パッケージ名';

  @override
  String get hubPluginHomepage => 'ホームページ';

  @override
  String get hubPluginRepository => 'リポジトリ';

  @override
  String get hubPluginManageTitle => 'プラグイン管理';

  @override
  String get hubPluginManage => '管理';

  @override
  String get hubPluginSafeModeInstall => 'セーフモードではインストールできません';

  @override
  String get hubPluginInstallCommand => 'インストールコマンドを取得';

  @override
  String get hubPluginInstallComputer => 'パソコンでインストール';

  @override
  String get hubPluginInstalling => 'インストール中…';

  @override
  String get hubPluginAllowBuilds => 'ビルドスクリプトを許可して再試行';

  @override
  String get hubPluginRetryInstall => 'インストールを再試行';

  @override
  String get hubPluginOfficial => 'DSH 公式';

  @override
  String get hubPluginNotLoaded => '正常に読み込まれませんでした';

  @override
  String get hubPluginComponents => 'コンポーネント';

  @override
  String get hubPluginSafeModeRemove => 'セーフモードではアンインストールできません';

  @override
  String get hubPluginRemoveCommand => 'アンインストールコマンドを取得';

  @override
  String get hubPluginRemoveComputer => 'パソコンでアンインストール';

  @override
  String get hubPluginUninstall => 'アンインストール';

  @override
  String hubSessionTurns(int count) {
    return '全 $countターン';
  }

  @override
  String hubSessionTurnsRunning(int count) {
    return '全 $countターン · 実行中';
  }

  @override
  String hubSessionStepCount(int count) {
    return '$countステップ';
  }

  @override
  String hubSessionWaitTime(String duration) {
    return '待機 $duration';
  }

  @override
  String hubSessionTurn(int turn) {
    return '第 $turnターン';
  }

  @override
  String hubSessionFileCount(int count) {
    return '$count個のファイルを変更';
  }

  @override
  String hubSessionEditCount(int count) {
    return '$count回編集';
  }

  @override
  String hubSessionTurnOf(int turn, int total) {
    return '第 $turn / $totalターン';
  }

  @override
  String hubSessionCacheHit(String percent) {
    return 'キャッシュ $percent';
  }

  @override
  String get hubSessionBlocked => 'ブロック中';

  @override
  String hubSessionBlockedReason(String reason) {
    return 'ブロック中：$reason';
  }

  @override
  String hubSessionTodoSemantics(String content, String status) {
    return '$content、$status';
  }

  @override
  String get hubSettingsStorageBody => 'AI が写真・ダウンロード・ドキュメントなどのスマホのファイルを読み書きできるようになります。エンジンが一度再起動します。';

  @override
  String hubSettingsBalance(String amount) {
    return '残高 $amount';
  }

  @override
  String hubSettingsBalanceLow(String amount) {
    return '残高 $amount · 残高不足';
  }

  @override
  String hubSettingsAccountSemantics(String title, String subtitle) {
    return 'アカウント：$title、$subtitle';
  }

  @override
  String hubSettingsHostSemantics(String name, String status) {
    return 'リモートホスト：$name、$status';
  }

  @override
  String get hubSettingsApiKey => 'DeepSeek APIキー';

  @override
  String hubPluginBrowserFailed(String address) {
    return 'ブラウザを開けませんでした。手動で $address にアクセスしてください';
  }

  @override
  String hubPluginYearMonth(int year, String month) {
    return '$year年$month月';
  }

  @override
  String hubPluginUpdateTo(String version) {
    return '$version に更新';
  }

  @override
  String hubPluginInstallOn(String host) {
    return '$host にインストール';
  }

  @override
  String hubPluginComponentCount(int count) {
    return '$count個';
  }

  @override
  String get hubPluginComponentSeparator => '、';

  @override
  String get hubGroupAi => 'AI';

  @override
  String get hubGroupCapabilities => '機能';

  @override
  String get hubGroupGeneral => '一般';

  @override
  String get hubGroupHosts => 'ホスト';

  @override
  String get hubGroupHelp => 'ヘルプと情報';

  @override
  String get hubPersonalization => 'パーソナライズ';

  @override
  String get hubPersonalizationWorkStyle => '作業スタイル';

  @override
  String get hubPrivacy => 'プライバシーと共有';

  @override
  String get hubPrivacySharing => '共有';

  @override
  String get hubInterfaceHome => 'ホーム';

  @override
  String get hubInterfaceWebHint => 'DSH 公式 Web 版';

  @override
  String get hubInterfaceOpenWeb => 'Web 版を開く';

  @override
  String get hubInterfacePhoneLayout => 'スマホレイアウト';

  @override
  String get hubTableTint => 'テーブルの背景色';

  @override
  String get hubTableTintFollow => 'テーマに合わせる';

  @override
  String get hubTableTintFill => '全体を着色';

  @override
  String get hubTableTintNone => '背景色なし';

  @override
  String get hubTableTintFillHint => '行ごとに淡く色分けし、長い表を見やすくします';

  @override
  String get hubTableTintFollowHint => 'ヘッダーのみ淡く着色し、本文は通常表示に合わせます';

  @override
  String get hubTableTintNoneHint => '罫線のみの最もシンプルな表示';

  @override
  String get hubAbout => 'DSH Go について';

  @override
  String get hubAboutAuthor => 'DSH Go 原作者';

  @override
  String get hubAboutWebsite => '個人サイト';

  @override
  String get hubAboutBilibili => 'Bilibili プロフィール';

  @override
  String get hubAboutX => 'X プロフィール';

  @override
  String get hubAboutGithub => 'GitHub プロフィール';

  @override
  String get hubAboutNewVersion => '新バージョンあり';

  @override
  String get hubValueOff => 'オフ';

  @override
  String get hubValueOneStep => 'あと1歩';

  @override
  String get hubValueAllowed => '許可済み';

  @override
  String get hubValueNeedsSetup => '要設定';

  @override
  String hubValueHosts(int count) {
    return '$count台';
  }

  @override
  String hubValuePlugins(int count) {
    return '$count個';
  }

  @override
  String get hubThemeLightDark => 'ライト / ダーク';

  @override
  String get hubPermissionPhone => 'スマホ';

  @override
  String get hubPermissionPhoneConfirm => 'スマホ操作の確認';

  @override
  String get hubHardwareEnterSends => '外付けキーボードの Enter で送信';

  @override
  String get hubHardwareEnterSendsHint => 'オン時は Shift+Enter で改行します。画面キーボードでは引き続き改行し、Ctrl/⌘+Enter は常に送信します。';

  @override
  String get hubQuickPanel => '左スワイプショートカット';

  @override
  String get hubQuickPanelSwipe => '左スワイプで開く';

  @override
  String get hubQuickPanelSwipeHint => 'チャット画面で右から左へスワイプして開きます。コードブロックや表などの横スクロールには影響しません。';

  @override
  String get hubQuickPanelItems => '表示する項目';

  @override
  String get hubQuickPanelItemsNone => '項目が選択されていないため、左スワイプしても開きません';

  @override
  String get iosSaveToFiles => '「ファイル」に保存';

  @override
  String get iosFilesFolderHint => '「ファイル」アプリのDSH Goフォルダ';

  @override
  String get iosSavingToFiles => '「ファイル」に保存中…';

  @override
  String get iosCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有または「ファイル」に保存します';

  @override
  String get iosEnableBanners => 'バナーが表示されない場合は、システム設定で「バナー」をオンにしてください';

  @override
  String get iosNotificationSettingsFailed => 'システム設定を開けませんでした。「設定 → DSH Go → 通知」でオンにしてください';

  @override
  String get iosRemoteAlertsRequirement =>
      'リモートホストからの通知にはアプリをフォアグラウンドに保つ必要があります（バックグラウンド移行後しばらくするとiOSが接続を一時停止します）。ローカルタスクはバックグラウンド保護で継続できます';

  @override
  String get iosPluginsPermissionLocalThirdParty =>
      'プラグインはDSHと同等の権限で動作し、ワークスペースのサンドボックス外でファイル読み書き、コマンド実行、APIキー読み取りが可能です。\n\nサードパーティ製であり、DSH公式の審査は受けていません。';

  @override
  String get iosPluginsPermissionLocalTrusted =>
      'プラグインはDSHと同等の権限で動作し、ワークスペースのサンドボックス外でファイル読み書き、コマンド実行、APIキー読み取りが可能です。\n\n信頼できるプラグインのみインストールしてください。';

  @override
  String get iosIconChanged => 'アプリアイコンを変更しました';

  @override
  String get iosPhotosDenied => '写真へのアクセス権限がないため保存できませんでした';

  @override
  String get iosAccessSubtitle => '各機能に必要なiOSのシステム権限';

  @override
  String get iosPhoneLinkTitle => '端末内接続';

  @override
  String get iosPhoneLinkIntro =>
      'このiPhoneの開発者サービスを使って画面読み取り・タップ・入力を行います（PC常時接続は不要）。先にデベロッパモードを有効にし、LocalDevVPNを接続してください。\n\nタスクごとに初回承認が必要で、1回あたり最大30分、いつでも一時停止できます。';

  @override
  String get iosPhoneLinkUnavailable => 'iOS 17以降が必要です。';

  @override
  String get iosPhoneLinkStepPairing => 'ペアリング認証情報をインポート';

  @override
  String get iosPhoneLinkPairingHint => 'MacまたはWindows PCで作成したリモートペアリングファイル（.plist）';

  @override
  String get iosPhoneLinkPairingDevice => 'このiPhoneに保存済み';

  @override
  String get iosPhoneLinkPairingSession => '今回のみ使用（アプリ終了時に消去）';

  @override
  String get iosPhoneLinkPairingLocked => '保存済みの認証情報を読み込むにはロックを解除してください';

  @override
  String get iosPhoneLinkPairingUnreadable => '保存済みの認証情報を読み込めません。もう一度インポートしてください。';

  @override
  String get iosPhoneLinkImport => 'インポート';

  @override
  String get iosPhoneLinkReplace => '差し替え';

  @override
  String get iosPhoneLinkLegacy => '旧バージョンのペアリングファイルが見つかりました';

  @override
  String get iosPhoneLinkLegacyHint => '移行時に選択した方法で保存し、旧ファイルを削除します。移行するまで使用しません。';

  @override
  String get iosPhoneLinkMigrate => '移行';

  @override
  String get iosPhoneLinkStepEnable => '開発者接続をオンにする';

  @override
  String get iosPhoneLinkEnableHint => 'デフォルトはオフです。オフにすると進行中のスマホタスクが即座に停止します。';

  @override
  String get iosPhoneLinkStepCheck => '接続を確認';

  @override
  String get iosPhoneLinkCheckHint => 'VPN・ペアリング・開発者サービスがすべて疎通しているか確認します';

  @override
  String get iosPhoneLinkCheck => '確認';

  @override
  String get iosPhoneLinkChecked => '接続正常';

  @override
  String get iosPhoneLinkReadOnly => '接続正常（画面読み取りとアプリ起動が可能）。タップ・スクロール・入力にはXCTest拡張が必要です';

  @override
  String get iosPhoneLinkErrorServices =>
      '現在の開発者サービスはこのCoreDevice接続に対応していません（マウント済みの場合、再ダウンロードしても解消しないことがあります）。\n\nXCTest拡張を使うか手動で操作してください。';

  @override
  String get iosPhoneLinkDdi => 'デベロッパディスクイメージ';

  @override
  String get iosPhoneLinkDdiHint =>
      '一部機能に必要（約17 MB）。サードパーティのDeveloperDiskImageミラー（Apple公式ではありません）から取得し、固定ハッシュで検証後、AppleによりこのiPhone向けにパーソナライズされます。';

  @override
  String get iosPhoneLinkDdiPrepare => '準備';

  @override
  String get iosPhoneLinkDdiMount => 'マウント';

  @override
  String get iosPhoneLinkDdiMounted => 'マウント済み';

  @override
  String get iosPhoneLinkDdiMountedHint => 'このiPhoneにデベロッパディスクイメージがマウントされているため、再ダウンロード不要です。';

  @override
  String get iosPhoneLinkDdiCachedHint =>
      'イメージはこの端末にキャッシュ済みです。LocalDevVPNを接続して「マウント」をタップすると、Appleによるパーソナライズ後にマウントされます。';

  @override
  String get iosPhoneLinkDdiDownloadOnly => '先にイメージをキャッシュ保存';

  @override
  String get iosPhoneLinkDdiDownloadOnlyHint =>
      'LocalDevVPN不要。GitHubに接続できるネットワークで先にダウンロードしておき、後でLocalDevVPNに切り替えてマウントできます';

  @override
  String get iosPhoneLinkDdiDownload => 'ダウンロード';

  @override
  String get iosPhoneLinkWorking => '処理中…';

  @override
  String iosPhoneLinkDownloading(String done, String total) {
    return 'ダウンロード中 $done / $total';
  }

  @override
  String get iosPhoneLinkClear => 'ペアリング認証情報を消去';

  @override
  String get iosPhoneLinkClearHint => '開発者接続も同時にオフにします。PCや「ファイル」内の元ファイルは手動で削除してください。';

  @override
  String get iosPhoneLinkClearConfirm => 'ペアリング認証情報を消去しますか？';

  @override
  String get iosPhoneLinkEnhanceTitle => '任意拡張';

  @override
  String get iosPhoneLinkXctest => 'XCTest拡張';

  @override
  String get iosPhoneLinkXctestHint =>
      'UI要素を読み取るにはPhoneRunnerを別途署名インストールする必要があります。オフ時は端末内接続を使用します。\n\n一部アプリは再ログインを求めたり利用を拒否したりする場合があります。';

  @override
  String get iosPhoneLinkClipboardTitle => 'アプリに戻って元のクリップボードを復元';

  @override
  String get iosPhoneLinkClipboardHint => '文字入力のために一時的にクリップボードを使用しました。対象アプリ側で貼り付け完了またはキャンセルを確認してから復元してください。';

  @override
  String get iosPhoneLinkClipboardRestore => '復元';

  @override
  String get iosPhoneLinkClipboardOverwrite => '現在のクリップボードを上書きして復元';

  @override
  String get iosPhoneLinkClipboardDiscard => '退避した旧クリップボードを破棄';

  @override
  String get iosPhoneLinkErrorBusy => '別の接続準備が進行中です。「端末内接続」に戻ってキャンセルし、LocalDevVPN接続を確認してから再確認してください。';

  @override
  String get iosPhoneLinkErrorForeground => 'アプリを開き、端末のロックを解除した状態で操作してください。';

  @override
  String get iosPhoneLinkErrorPairingInvalid => 'このファイルは利用可能なリモートペアリング認証情報ではありません。';

  @override
  String get iosPhoneLinkErrorStorage => '保存に失敗しました：「このiPhoneに保存」を使うには端末パスコードの設定が必要です。';

  @override
  String get iosPhoneLinkErrorPairingRequired => '先にペアリング認証情報をインポートしてください。';

  @override
  String get iosPhoneLinkErrorTunnel => '端末内サービスに接続できません。LocalDevVPNが接続済みでデベロッパモードがオンになっているか確認してから再確認してください。';

  @override
  String get iosPhoneLinkErrorPairingRejected => 'このiPhoneがペアリング認証情報を受け入れませんでした。新しく作成してインポートし直してください。';

  @override
  String get iosPhoneLinkErrorDdiNeeded => '先にデベロッパディスクイメージの準備が必要です。';

  @override
  String get iosPhoneLinkErrorDdiDownload => 'イメージのダウンロードに失敗しました。ネットワークを確認して再試行してください。';

  @override
  String get iosPhoneLinkErrorDdiIntegrity => 'ダウンロードしたイメージは検証に失敗したため破棄しました。';

  @override
  String get iosPhoneLinkErrorDdiUnsupported => 'このiPhoneの機種またはiOSバージョンに対応するイメージがありません。';

  @override
  String get iosPhoneLinkErrorDdiMount => 'マウントに失敗しました。すでに使用中の別イメージは上書きされません。';

  @override
  String get iosPhoneLinkErrorClipboardChanged => 'その後別の内容がコピーされたため、復元しませんでした。';

  @override
  String get iosPhoneLinkFaulted => '前回の接続終了を確認できませんでした';

  @override
  String get iosPhoneLinkFaultedHint =>
      '2つの接続が同時に端末を操作するのを防ぐため、新規接続を一時停止しています。\n\n前のセッション終了が確認されると自動復旧します。復旧しない場合はアプリをタスク終了して開き直してください。';

  @override
  String iosPhoneLinkErrorOther(String code) {
    return '完了できませんでした（$code）。';
  }

  @override
  String get launchScreenTitle => '起動画面';

  @override
  String get launchDefault => 'デフォルト';

  @override
  String get launchCustom => 'カスタム';

  @override
  String get launchFit => '表示方法';

  @override
  String get launchFitFill => '画面に合わせる';

  @override
  String get launchFitCenter => '中央に表示';

  @override
  String get launchFrame => '位置を調整';

  @override
  String get launchBackground => '背景色';

  @override
  String get launchBackdropAuto => '自動';

  @override
  String get launchBackdropEdge => '画像から取得';

  @override
  String get launchBackdropWhite => '白';

  @override
  String get launchBackdropBlack => '黒';

  @override
  String get launchSound => '音声を再生';

  @override
  String get launchSoundHint => '動画に含まれる音声を再生します。マナーモード・サイレント時は鳴りません';

  @override
  String get launchReplace => '画像または動画を変更';

  @override
  String get launchPreview => 'プレビュー';

  @override
  String get launchFooter => '画像・アニメーションは8 MB以内、動画は30 MB以内。コールドスタート時に1回再生され、タップでスキップできます。';

  @override
  String get launchChanged => '起動画面を変更しました';

  @override
  String launchChangedSize(String size) {
    return '起動画面を変更しました · $size';
  }

  @override
  String get launchTooLarge => '画像サイズが8 MBを超えています';

  @override
  String get launchOverLimit => 'ファイルサイズが30 MBを超えています';

  @override
  String get launchUnsupported => 'PNG、JPEG、WebP、GIF、MP4に対応しています';

  @override
  String get launchUnreadable => 'このファイルを読み込めませんでした';

  @override
  String get launchUnavailable => 'アルバムを開けませんでした';

  @override
  String get launchBroken => '読み込めません';

  @override
  String get iconShortcutRow => '画像ショートカット';

  @override
  String get iconShortcutRowSubtitle => '好きな画像でホーム画面にアイコンを配置';

  @override
  String get iconShortcutPick => '画像を選択';

  @override
  String get iconShortcutChange => '別の画像を選ぶ';

  @override
  String get iconShortcutHint => 'ドラッグまたはピンチで調整';

  @override
  String get iconShortcutName => '名前';

  @override
  String get iconShortcutAdd => 'ホーム画面に追加';

  @override
  String get iconShortcutNote => 'システムの制限によりアプリアイコン自体は自由に変更できないため、DSH Goを開く別のショートカットを作成します。ランチャーによっては角に小さなバッジが付きます。';

  @override
  String get iconShortcutAdded => 'ホーム画面に追加しました';

  @override
  String get iconShortcutConfirm => '表示されたダイアログで確認してください';

  @override
  String get iconShortcutNoDialog => 'ダイアログが出ない場合は、システム設定でDSH Goにホーム画面ショートカットの作成を許可してください';

  @override
  String get iconShortcutSettings => '設定を開く';

  @override
  String get iconShortcutUnsupported => 'このホーム画面はショートカット追加に対応していません';

  @override
  String get iconShortcutFailed => '追加できませんでした。しばらくしてから再試行してください。';

  @override
  String get searchKwLaunchScreen => '起動画面,スプラッシュ,起動アニメーション,起動音声,起動動画';

  @override
  String get searchKwIconShortcut => 'ショートカット,カスタムアイコン,ホーム画面画像,アイコン変更';

  @override
  String get liveSettingsSwitch => 'ライブアクティビティを表示';

  @override
  String get localeTitle => '言語';

  @override
  String get localeSystem => 'システムに従う';

  @override
  String get localeZh => '简体中文';

  @override
  String get localeEn => 'English';

  @override
  String get localeJa => '日本語';

  @override
  String get localeRu => 'Русский';

  @override
  String get localeEs => 'Español';

  @override
  String get localeKo => '한국어';

  @override
  String get localEnvSignInNeedsRuntime => 'ローカル実行環境が必要です';

  @override
  String get localEnvSignInInstallFirst => 'インストールするとログインできます';

  @override
  String get marketInstallRefused => 'このエンジンではマーケットプラグインをインストールできません';

  @override
  String get marketDisclaimerTitle => 'プラグインマーケットのリスクと免責事項';

  @override
  String get marketDisclaimerBody =>
      'サードパーティ製プラグインは各開発者が提出・保守しています。掲載や自動チェックの通過はDSH Go公式による推奨ではなく、安全性・プライバシー保護・互換性を保証するものでもありません。プラグイン内の外部リンク・宣伝・有料サービスはDSH Go公式サービスではありません。\n\nプラグインはインターネットに接続したり、リモートコンテンツを読み込んだり、実行権限の範囲内でデータを読み取り・変更・送信したりする場合があります。インストールや更新の前に、開発者・提供元・必要な権限・プライバシー説明を確認してください。信頼できないプラグインにパスワードやAPIキーなどの機密情報を入力したり、不明なリンクからログイン・決済を行ったりしないでください。\n\nサードパーティ製プラグインおよびサービスについては、法令に基づき各開発者が責任を負います。本免責事項は、法令上ユーザーに認められる権利を制限するものではなく、適用法令に基づきDSH Goが負う責任を免除するものでもありません。異常を見つけた場合はプラグインを無効化し、プラグイン名・バージョン・問題の内容をプロジェクトのフィードバック窓口へご報告ください。キーや未マスクのログは添付しないでください。';

  @override
  String get marketDisclaimerLeave => '今は入らない';

  @override
  String get marketDisclaimerAccept => '内容を確認してマーケットへ進む';

  @override
  String get marketSectionOfficial => '公式';

  @override
  String get marketSectionAdapted => 'DSH Go対応';

  @override
  String get marketSectionAll => 'すべて';

  @override
  String get marketSectionFailed => '公式カタログを開けませんでした';

  @override
  String get marketTierOfficial => '公式';

  @override
  String get marketTierAdapted => 'DSH Go対応';

  @override
  String get marketRiskMedium => '中リスク';

  @override
  String get marketRiskHigh => '高リスク';

  @override
  String get marketFlagInstallScripts => 'インストール時にスクリプトを実行';

  @override
  String get marketFlagInstallScriptsBody => 'インストール時にパッケージ内のスクリプト（preinstall、install、postinstall）が自動実行されます';

  @override
  String get marketFlagNativeCode => 'ネイティブコードを含む';

  @override
  String get marketFlagNativeCodeBody => 'ソースとして直接読めないコンパイル済みネイティブプログラム（.node、binding.gyp、バイナリ）を含みます';

  @override
  String get marketFlagShell => 'コマンドを実行';

  @override
  String get marketFlagShellBody => 'コード内でシステムコマンド（child_process）を呼び出します';

  @override
  String get marketFlagNetwork => 'ネットワーク接続';

  @override
  String get marketFlagNetworkBody => 'コード内でネットワークリクエスト（fetch、http、WebSocket）を行います';

  @override
  String get marketFlagFilesystem => 'ワークスペース外への書き込み';

  @override
  String get marketFlagFilesystemBody => 'ワークスペース以外のパスにファイルを書き込みます';

  @override
  String get marketFlagObfuscated => 'コードの確認が困難';

  @override
  String get marketFlagObfuscatedBody => '圧縮または難読化された大きなファイルが含まれており、動作を把握しにくくなっています';

  @override
  String get marketFlagNotAdapted => 'DSH Go未対応';

  @override
  String get marketFlagNotAdaptedBody => 'DSH Goネイティブプロトコルが宣言されていないため、アプリ内のネイティブ画面はありません';

  @override
  String get marketFlagOtherBody => '自動チェックで検出されたその他の特徴です';

  @override
  String get marketChecksTitle => '自動チェック';

  @override
  String get marketChecksClean => 'リスク特徴は見つかりませんでした';

  @override
  String get marketChecksNote => '自動チェックで検出された特徴であり、プラグインに悪意があることを意味するものではありません';

  @override
  String marketCheckedOn(String date) {
    return '$dateにチェック済み';
  }

  @override
  String marketScreenshot(int index) {
    return 'スクリーンショット $index';
  }

  @override
  String marketRiskConfirmTitle(String name) {
    return '「$name」にはリスク特徴があります';
  }

  @override
  String get marketRiskConfirmAction => 'このままインストール';

  @override
  String get marketPinnedVersion => 'バージョン固定';

  @override
  String get marketRequiresApp => 'DSH Goが必要';

  @override
  String marketNeedsApp(String version) {
    return 'DSH Go $version以降が必要です';
  }

  @override
  String get marketUpdateAvailable => 'アップデートあり';

  @override
  String get marketBlockedTitle => 'このバージョンは公開停止されました';

  @override
  String marketBlockedMessage(String version) {
    return 'インストール済みの$versionはプラグインマーケットから取り下げられました。アンインストールをおすすめします';
  }

  @override
  String get marketBlockedRow => 'このバージョンは取り下げられました。アンインストールをおすすめします';

  @override
  String get marketBlockedBadge => '公開停止';

  @override
  String get marketVerifying => 'バージョンを確認中…';

  @override
  String get marketMismatchTitle => 'バージョン検証が一致しません';

  @override
  String marketMismatchMessage(String version) {
    return 'npm上の$versionはプラグインマーケットで検査されたパッケージと異なるため、インストールを中止しました';
  }

  @override
  String get marketSubmit => 'プラグインを提出';

  @override
  String get marketSubmitHint => 'GitHubから提出し、自動チェックに通ると掲載されます';

  @override
  String marketLinkNotFound(String name) {
    return 'プラグインマーケットに$nameが見つかりません';
  }

  @override
  String get marketVerificationUnavailableTitle => '現在バージョンを確認できません';

  @override
  String get marketVerificationUnavailableBody => 'npmから整合性情報を取得できなかったため、インストールは開始されていません。ネットワークを確認して再試行してください。';

  @override
  String marketCombinedCount(int count) {
    return '$count個のプラグイン';
  }

  @override
  String get marketViewOfficial => 'DSH Goマーケット';

  @override
  String get marketViewCommunity => 'コミュニティカタログ';

  @override
  String get marketAllCategories => 'すべてのカテゴリ';

  @override
  String get marketResetFilters => '絞り込みをリセット';

  @override
  String get marketNoFilteredPlugins => '条件に一致するプラグインがありません';

  @override
  String get marketSourcePro => 'DSH Market Pro';

  @override
  String get marketSourceDshfind => 'dshfind';

  @override
  String get marketSwitchSource => 'データソースを切り替え';

  @override
  String get marketSourceNotePro => 'Bruce Van氏がMITライセンスで保守しているサードパーティ製コミュニティカタログです。DSH Go公式サービスではなく、掲載は安全審査を意味しません。';

  @override
  String get marketSourceNoteDshfind => 'dshfind提供のサードパーティ製コミュニティカタログです。DSH Go公式サービスではなく、掲載は安全審査を意味しません。';

  @override
  String get marketOfficialEmpty => '公式カタログにはまだプラグインがありません';

  @override
  String get marketTagsTitle => 'タグ';

  @override
  String get marketFeaturesTitle => 'DSH Go対応機能';

  @override
  String get marketFeatureNativeSlots => 'ネイティブスロット';

  @override
  String get marketFeatureNativeCards => 'ネイティブカード';

  @override
  String get marketFeatureMedia => 'メディア生成';

  @override
  String get marketFeatureSettingsPage => 'ネイティブ設定画面';

  @override
  String get marketGitBadge => 'Git';

  @override
  String get marketGitInstallNote => 'このプラグインはGitリポジトリからインストールするため、GitHubへの接続が必要です。';

  @override
  String get marketSortLabel => '並び替え';

  @override
  String get marketSortDefault => 'デフォルト';

  @override
  String get marketSortTrending => '人気';

  @override
  String get marketSortDownloads => 'インストール数順';

  @override
  String get marketSortLikes => 'いいね数順';

  @override
  String get marketSortNewest => '新着順';

  @override
  String get marketStatsDownloads => 'インストール';

  @override
  String get marketLikeAction => 'いいね';

  @override
  String get marketLikedAction => 'いいね済み';

  @override
  String get marketLikeRateLimited => '操作が集中しています。しばらくしてからお試しください';

  @override
  String get marketLikeFailed => '保存できませんでした。しばらくしてからお試しください';

  @override
  String get marketReactionsTitle => 'みんなの印象';

  @override
  String get marketReactionsHint => '最大2つまで選択';

  @override
  String get marketReactionsLimitNotice => '印象タグは最大2つまで選択できます';

  @override
  String get marketReactionStable => '安定して安心';

  @override
  String get marketReactionAdapted => '対応が抜群';

  @override
  String get marketReactionUseful => '実用的で便利';

  @override
  String get marketReactionCute => '見た目がおしゃれ';

  @override
  String get marketReactionPolished => '細部まで丁寧';

  @override
  String get marketReactionFun => '楽しくて面白い';

  @override
  String get mcpAddTitle => 'MCP サーバーを追加';

  @override
  String get mcpImport => 'Codex / Claude Code からインポート';

  @override
  String get mcpOff => 'オフ';

  @override
  String get mcpUnrecognized => '認識できない設定です。ホスト上で編集してください';

  @override
  String get mcpNotEditable => 'このサーバーはコネクタにより提供されているため、ここでは編集できません';

  @override
  String get mcpEnableFailed => 'コネクタプラグインを有効にできませんでした';

  @override
  String get mcpUnsupported => 'このホストの DSH では、ここから MCP サーバーを管理できません';

  @override
  String get mcpChangedElsewhere => 'このサーバーは他所で変更されました。閉じてから開き直してください';

  @override
  String get mcpConflict => 'サーバー一覧が更新されました。もう一度お試しください';

  @override
  String get mcpSignIn => 'ログイン';

  @override
  String get mcpNameHint => '英数字・-・_（最大 32文字）';

  @override
  String get mcpNameFixed => '名前は保存後に変更できません';

  @override
  String get mcpNameRequired => '名前を入力してください';

  @override
  String get mcpTransport => '接続方式';

  @override
  String get mcpTransportHttp => 'リモート URL';

  @override
  String get mcpTransportStdio => 'ローカルコマンド';

  @override
  String get mcpCommandHelp => 'コマンドはサンドボックス外で、ユーザーの権限のままホスト上で実行されます';

  @override
  String get mcpUrl => 'URL';

  @override
  String get mcpUrlRequired => 'サーバーの URL を入力してください';

  @override
  String get mcpHeaders => 'ヘッダー';

  @override
  String get mcpHeaderAdd => 'ヘッダーを追加';

  @override
  String get mcpCommand => 'コマンド';

  @override
  String get mcpCommandRequired => 'コマンドを入力してください';

  @override
  String mcpArg(int index) {
    return '引数 $index';
  }

  @override
  String get mcpArgAdd => '引数を追加';

  @override
  String get mcpEnv => '環境変数';

  @override
  String get mcpEnvAdd => '環境変数を追加';

  @override
  String get mcpCwd => '作業ディレクトリ';

  @override
  String get mcpCwdHint => '空欄の場合はホストのデフォルトディレクトリを使用';

  @override
  String get mcpRowValue => '値';

  @override
  String get mcpRowSecret => 'シークレット';

  @override
  String get mcpRowSecretHelp => 'シークレットに指定した値はホストの認証情報ストアに保存され、設定には参照のみ残ります';

  @override
  String get mcpSecretKept => '保存済み（空欄のままにすると変更しません）';

  @override
  String get mcpAuth => '認証';

  @override
  String get mcpAuthNone => 'なし';

  @override
  String get mcpAuthToken => 'トークン';

  @override
  String get mcpToken => 'Bearer トークン';

  @override
  String get mcpTokenRequired => 'トークンを入力してください';

  @override
  String get mcpClientId => 'Client ID（任意）';

  @override
  String get mcpScope => 'Scope（任意）';

  @override
  String get mcpOAuthHelp => '保存して有効にすると、この画面でそのままログインできます';

  @override
  String get mcpInheritedNote => 'このサーバーはプラグインによって追加されました。編集や無効化はできますが、削除はできません';

  @override
  String get mcpDelete => 'サーバーを削除';

  @override
  String mcpDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get mcpDeleteBody => '保存されているシークレットと OAuth 認可も一緒に削除されます';

  @override
  String get mcpProblemNameInvalid => '名前には英数字・-・_ のみ使用できます（最大 32文字）';

  @override
  String get mcpProblemNameTaken => '同名のサーバーがすでに存在します（大文字小文字と - / _ は区別されません）';

  @override
  String get mcpProblemUrlInvalid => 'URL は http:// または https:// で始まる必要があります';

  @override
  String get mcpProblemRowKeyMissing => 'すべての行に名前を入力してください';

  @override
  String get mcpProblemRowKeyReserved => '名前に __jsExpr は使用できません';

  @override
  String get mcpProblemRowKeyDuplicate => '名前が重複している行があります（大文字小文字と - / _ は区別されません）';

  @override
  String get mcpProblemRowSecretMissing => 'シークレットに指定した行には値を入力してください';

  @override
  String get mcpProblemAuthorizationHeader => 'トークンまたは OAuth を使用する場合、Authorization ヘッダーは追加しないでください';

  @override
  String get mcpProblemNameOAuth => 'OAuth を使用する場合、名前は英小文字・数字・- のみで、英字から始める必要があります';

  @override
  String get mcpImportTitle => 'MCP サーバーをインポート';

  @override
  String get mcpImportNote => '名前と URL またはコマンドのみ引き継ぎます。ヘッダー・トークン・OAuth・環境変数はインポート後に各サーバーで設定してください';

  @override
  String mcpImportMissing(String path) {
    return 'ファイルが見つかりません：$path';
  }

  @override
  String mcpImportUnreadable(String path) {
    return 'ファイルを読み込めませんでした：$path';
  }

  @override
  String get mcpImportEmpty => 'MCP サーバーが含まれていません';

  @override
  String mcpImportAction(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件をインポート', zero: 'インポート');
    return '$_temp0';
  }

  @override
  String mcpImportDone(int count) {
    return '$count件のサーバーをインポートしました';
  }

  @override
  String get mcpImportDisabled => '元のツールではオフになっています';

  @override
  String mcpImportProject(String project) {
    return 'プロジェクト $project 専用';
  }

  @override
  String get mcpImportImported => 'インポート済み';

  @override
  String get mcpImportSkipped => '未インポート：読み込み後に設定が変更されました';

  @override
  String mcpImportFailedItem(String message) {
    return '未完了：$message';
  }

  @override
  String get mcpBlockedAppEntry => 'Codex アプリ提供の項目のため、Codex でのみ動作します';

  @override
  String get mcpBlockedTemplate => 'DSH で保持できない \${…} 式が含まれています';

  @override
  String get mcpBlockedDirectory => '所属するプロジェクトフォルダが存在しません';

  @override
  String mcpBlockedTransport(String detail) {
    return '$detail 接続方式には対応していません';
  }

  @override
  String mcpBlockedEnvironment(String detail) {
    return 'このホストではなく Codex 環境 $detail で動作します';
  }

  @override
  String mcpBlockedEntry(String detail) {
    return '設定項目 $detail が不足しているか使用できません';
  }

  @override
  String mcpBlockedNameTaken(String detail) {
    return '既存のサーバー「$detail」と名前が重複しています';
  }

  @override
  String get mcpBlockedDraft => 'DSH はこの設定を受け入れられません：';

  @override
  String get connectorsOfficial => '公式コネクタ';

  @override
  String get connectorFeishu => 'Feishu';

  @override
  String get connectorWecom => 'WeCom';

  @override
  String get connectorDingtalk => 'DingTalk';

  @override
  String get connectorTencentMeeting => 'Tencent Meeting';

  @override
  String get connectorTencentDocs => 'Tencent Docs';

  @override
  String get connectorFeishuHint => 'チャットで Feishu のドキュメント・メッセージなどの認可済み機能を利用します';

  @override
  String get connectorWecomHint => 'チャットで WeCom のドキュメント・予定・会議・To-Do・メッセージを利用します';

  @override
  String get connectorDingtalkHint => 'チャットで DingTalk の予定・To-Do・ドキュメント・AI テーブル・グループチャット・連絡先を利用します';

  @override
  String get connectorTencentMeetingHint => 'チャットで Tencent Meeting の会議・録画・議事録・会議レポートを利用します';

  @override
  String get connectorNotionHint => 'チャットで Notion のページ・データベースなどの認可済みコンテンツを利用します';

  @override
  String get connectorTencentDocsHint => 'チャットでアクセス権のある Tencent Docs のコンテンツを利用します';

  @override
  String get connectorLinearHint => 'チャットで Linear の Issue・プロジェクト・コメントを利用します';

  @override
  String connectorStillRemoving(String title) {
    return '「$title」をアンインストール中です。完了してからインストールしてください';
  }

  @override
  String get mcpHostAdd => 'ホスト設定に追加';

  @override
  String get mcpHostAddHint => 'ツールの読み込み方法・タイムアウト・自動再接続を設定できます';

  @override
  String get mcpHostHint => 'ホスト設定に書き込まれた MCP サーバーです。変更は即座に反映されます。';

  @override
  String get mcpHostPlainValues => 'ヘッダーと環境変数はシークレットストアではなくホスト設定にそのまま保存されます。トークンには「MCP サーバーを追加」をご利用ください。';

  @override
  String get mcpHeaderLines => '1行に1件（Name: value）';

  @override
  String get mcpArgs => '引数';

  @override
  String get mcpArgLines => '1行に1つの引数';

  @override
  String get mcpEnvLines => '1行に1件（NAME=value）';

  @override
  String get mcpToolLoading => 'ツールの読み込み';

  @override
  String get mcpToolLoadingEager => '起動時にすべて読み込む';

  @override
  String get mcpToolLoadingOnDemand => '必要なときに読み込む';

  @override
  String get mcpToolLoadingHint => 'ツールが多いサーバーには「必要なときに読み込む」がおすすめです。モデルには一覧のみ提示し、使う際に取得します。';

  @override
  String get mcpTimeouts => 'タイムアウト（秒）';

  @override
  String get mcpDefaultsHint => '空欄にすると薄く表示されているデフォルト値が使われます。';

  @override
  String get mcpTimeoutToolCall => 'ツール呼び出しごと';

  @override
  String get mcpTimeoutStartup => '起動';

  @override
  String get mcpTimeoutClose => '終了';

  @override
  String get mcpReconnect => '自動再接続';

  @override
  String get mcpReconnectOn => '切断時に自動で再接続';

  @override
  String get mcpReconnectAttempts => '最大リトライ回数';

  @override
  String get mcpReconnectFirst => '初回待機時間（秒）';

  @override
  String get mcpReconnectLongest => '最大待機時間（秒）';

  @override
  String get mcpUseOAuth => 'OAuth でログイン';

  @override
  String get mcpHostOAuthHelp => 'ここでは OAuth オプションのみ設定できます。アプリからログインするには「MCP サーバーを追加」から登録してください';

  @override
  String get mcpOAuthRequestTimeout => 'リクエストタイムアウト（秒）';

  @override
  String get mcpOAuthWait => '認可の待機時間（秒）';

  @override
  String get mcpOpenAuthorization => '認可ページを開く';

  @override
  String get mcpHostInherited => 'このサーバーはホストのデフォルト設定に由来します。編集や無効化はできますが、削除はできません';

  @override
  String get mcpHostDeleteBody => 'ホスト設定から削除されます。保存済みの OAuth 認可は維持されます';

  @override
  String get mcpWholeNumber => 'リトライ回数には 1 以上の整数を入力してください';

  @override
  String get mcpPositiveSeconds => '秒数には 0 より大きい値を入力してください';

  @override
  String get mcpSecondsTooLong => '長すぎます（最大約 24日間）';

  @override
  String get mcpAdvanced => '詳細設定';

  @override
  String get mcpAdvancedHint => 'ツール読み込み・タイムアウト・自動再接続';

  @override
  String get mcpAdvancedUnavailable => '現在変更できません。サーバーが起動していないか、このホストが未対応です。';

  @override
  String get mcpAdvancedReadOnly => 'このホストではアプリからの変更ができず、閲覧のみ可能です。';

  @override
  String get mcpReconnectOrder => '初回待機時間は最大待機時間より長く設定できません';

  @override
  String get mediaGenerateTile => '生成';

  @override
  String get mediaAiGenerated => 'AI生成';

  @override
  String mediaCostEstimate(String amount) {
    return '約$amount';
  }

  @override
  String mediaSavedCount(int count) {
    return '$count枚をアルバムに保存しました';
  }

  @override
  String get mediaRegenerate => '再生成';

  @override
  String get mediaCopyPrompt => 'プロンプトをコピー';

  @override
  String get mediaFileGone => 'ファイルが見つかりません';

  @override
  String get mediaKindImage => '画像';

  @override
  String get mediaKindVideo => '動画';

  @override
  String get mediaOpenElsewhere => 'ほかのアプリで開く';

  @override
  String get mediaShowInFiles => 'ファイルに表示';

  @override
  String get mediaGenerating => '生成中';

  @override
  String get mediaCancelled => 'キャンセル済み';

  @override
  String get mediaNotGenerated => '未生成';

  @override
  String mediaPartial(int done, int total) {
    return '$done / $total枚';
  }

  @override
  String mediaCount(int count) {
    return '$count枚';
  }

  @override
  String mediaSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String mediaImageOf(int index, int count) {
    return '$count枚中$index枚目';
  }

  @override
  String mediaPageOf(int index, int count) {
    return '$index / $count';
  }

  @override
  String get mediaErrorPolicyInput => '説明がコンテンツ審査を通過しませんでした';

  @override
  String get mediaErrorPolicyOutput => '生成結果がコンテンツ審査を通過しませんでした';

  @override
  String get mediaErrorAuth => 'サービスが未認証です';

  @override
  String get mediaErrorBalance => '残高不足です';

  @override
  String get mediaErrorQuota => '本日の利用枠を使い切りました';

  @override
  String get mediaErrorUnavailable => 'サービスが一時的に利用できません';

  @override
  String get mediaErrorExpired => '結果の有効期限が切れました';

  @override
  String get mediaErrorGeneric => '生成できませんでした';

  @override
  String get mediaVary => 'バリエーション';

  @override
  String get mediaEdit => '編集';

  @override
  String get mediaRevise => '修正';

  @override
  String get mediaUpscale => '高解像度化';

  @override
  String get mediaMakeVideo => '動画にする';

  @override
  String get mediaDetailModel => 'モデル';

  @override
  String get mediaDetailSize => 'サイズ';

  @override
  String get mediaDetailCost => '費用';

  @override
  String get mediaDetailProvenance => '来歴情報';

  @override
  String get mediaDetailFile => 'ファイル';

  @override
  String mediaOriginalPrompt(String text) {
    return '元のプロンプト：$text';
  }

  @override
  String get mediaProvenanceC2pa => 'C2PA';

  @override
  String get mediaProvenanceImplicit => '埋め込み';

  @override
  String get mediaProvenanceVisible => '可視透かし';

  @override
  String get mediaParamDuration => '長さ';

  @override
  String get mediaVideoLoading => '動画を読み込み中…';

  @override
  String get mediaVideoCannotPlay => 'アプリ内でこの動画を再生できませんでした。再試行するか、ほかのアプリで開いてください。';

  @override
  String get mediaVideoUnsupported => 'このビルドではアプリ内での動画再生に対応していません。アルバムに保存するか、ほかのアプリで開いてください。';

  @override
  String get mediaVideoPlay => '再生';

  @override
  String get mediaVideoPause => '一時停止';

  @override
  String get mediaVideoSaveFailed => '動画を保存できませんでした。もう一度お試しください。';

  @override
  String get mediaImageLoading => '画像を読み込み中';

  @override
  String get mediaImageReload => '再読み込み';

  @override
  String get mediaImageReloadHint => 'ファイルを読み込み直すだけで、再生成や課金は発生しません';

  @override
  String get mediaVideoNoPoster => 'タップして動画を再生';

  @override
  String mediaSavedFilesCount(int count) {
    return '$count件のファイルをアルバムに保存しました';
  }

  @override
  String get modeWork => 'ワーク';

  @override
  String get plugslotsSurfaceSettingsItems => '設定項目';

  @override
  String get plugslotsSurfaceChatHeaderActions => 'チャット上部ボタン';

  @override
  String get plugslotsSurfaceEmptyStateStarters => '新規チャット候補';

  @override
  String get plugslotsSurfaceQuickPanelEntries => 'クイックパネル項目';

  @override
  String get plugslotsSurfaceDrawerShortcuts => 'ドロワーショートカット';

  @override
  String get plugslotsSurfaceDrawerSessionBadge => '会話一覧バッジ';

  @override
  String get plugslotsSurfaceOverviewCards => '概要カード';

  @override
  String get plugslotsSurfaceFilesActions => 'ファイル操作';

  @override
  String get plugslotsSurfaceDiffActions => '差分操作';

  @override
  String get plugslotsSurfaceArtifactsActions => '成果物操作';

  @override
  String get plugslotsSurfaceTerminalToolbar => 'ターミナルツールバー';

  @override
  String get plugslotsSurfaceComposerCommands => 'スラッシュコマンド';

  @override
  String get plugslotsSurfaceComposerMentions => '@ メンション候補';

  @override
  String get plugslotsSurfaceMessageFences => 'メッセージビューブロック';

  @override
  String get plugslotsSurfaceComposerDocks => '入力欄ドック';

  @override
  String get plugslotsSurfaceThemes => 'テーマ';

  @override
  String get plugslotsSurfaceCanvases => 'オフラインキャンバス';

  @override
  String plugslotsPluginSource(String plugin) {
    return '「$plugin」より';
  }

  @override
  String get plugslotsMoreSettings => 'その他のプラグイン設定';

  @override
  String get plugslotsHeaderMore => 'その他のプラグイン操作';

  @override
  String get plugslotsQuickPanelSection => 'プラグインショートカット';

  @override
  String get plugslotsTerminalToolbar => 'プラグインコマンド';

  @override
  String get plugslotsTerminalRunConfirmTitle => 'ターミナルでコマンドを実行しますか？';

  @override
  String plugslotsTerminalRunConfirmBody(String plugin, String cwd, String command) {
    return '「$plugin」が $cwd で次を実行しようとしています:\n$command';
  }

  @override
  String get plugslotsTerminalRunAction => '実行';

  @override
  String get plugslotsFilesActions => 'プラグインファイル操作';

  @override
  String get plugslotsDiffActions => 'プラグイン差分操作';

  @override
  String plugslotsWantsDiff(String plugin) {
    return '「$plugin」がこの差分を読み取ろうとしています';
  }

  @override
  String plugslotsFenceExpand(String plugin) {
    return '「$plugin」のビューを展開';
  }

  @override
  String get plugslotsFenceSource => 'ソースを見る';

  @override
  String get plugslotsFenceLoading => 'プラグインビューを読み込み中…';

  @override
  String get plugslotsDockPin => 'ドックを固定';

  @override
  String get plugslotsHeaderPin => 'ヘッダーボタンを固定';

  @override
  String get plugslotsDrawerPin => 'ドロワーショートカットを固定';

  @override
  String plugslotsPinLimit(int max) {
    return 'ここには最大 $max 件まで固定できます';
  }

  @override
  String plugslotsAttachFailed(String plugin) {
    return '「$plugin」のファイルを添付できませんでした';
  }

  @override
  String plugslotsAttachLimit(int count) {
    return '一度に最大 $count 件、各 8 MiB まで添付できます';
  }

  @override
  String get plugslotsPromptSubmit => 'OK';

  @override
  String get plugslotsPromptCancel => 'キャンセル';

  @override
  String get plugslotsBeforeSendSwitch => '送信前にメッセージを確認';

  @override
  String get plugslotsBeforeSendSubtitle => '送信前に下書きの確認や修正を許可（既定オフ）';

  @override
  String plugslotsBeforeSendBlocked(String plugin, String warning) {
    return '「$plugin」が送信を止めました: $warning';
  }

  @override
  String get plugslotsBeforeSendSendAnyway => '無視してそのまま送信';

  @override
  String plugslotsBeforeSendConfirmTitle(String plugin) {
    return '「$plugin」からの送信前確認';
  }

  @override
  String get plugslotsBeforeSendUseModified => '変更を反映して送信';

  @override
  String get plugslotsBeforeSendSendOriginal => '元のまま送信';

  @override
  String plugslotsBeforeSendModifiedToast(String plugin) {
    return '「$plugin」が下書きを変更しました。確認してから送信してください';
  }

  @override
  String get plugslotsThemesSection => 'プラグインテーマ';

  @override
  String get plugslotsThemePreview => 'プレビュー';

  @override
  String get plugslotsThemeApply => 'テーマを適用';

  @override
  String get plugslotsThemeSafeModeFallback => 'セーフモード中はプラグインテーマが一時停止されます';

  @override
  String get plugslotsThemeUnavailableFallback => 'プラグインテーマを利用できないため標準外観に戻しました';

  @override
  String get plugslotsCanvasLoading => 'プラグインキャンバスを読み込み中…';

  @override
  String get plugslotsCanvasUnavailable => 'このプラットフォームではプラグインキャンバスに未対応です';

  @override
  String get plugslotsCanvasFallbackAction => 'ネイティブパネルで開く';

  @override
  String get plugslotsCanvasCrashed => 'プラグインキャンバスが応答しなくなりました';

  @override
  String plugslotsCanvasCircuitOpen(String plugin) {
    return '「$plugin」のキャンバスでエラーが続いたため一時停止しました';
  }

  @override
  String get plugslotsCanvasOffline => '現在プラグインキャンバスのリソースを読み込めません';

  @override
  String get plugslotsCanvasRetry => '再読み込み';

  @override
  String get marketFlagBeforeSend => '送信前にメッセージを確認';

  @override
  String get marketFlagBeforeSendBody => '送信前フックを宣言しており、手動で許可すると下書きの閲覧や修正ができます';

  @override
  String get marketFlagCanvas => 'オフラインサンドボックスキャンバス';

  @override
  String get marketFlagCanvasBody => 'ネットワーク権限なしでローカル静的リソースのみを使うカスタムキャンバスを含みます';

  @override
  String get marketFeatureNativeCanvas => 'オフラインキャンバス';

  @override
  String get marketFeatureNativeTheme => 'テーマ';

  @override
  String get marketFeatureNativeHooks => 'イベントフック';

  @override
  String get nearbyThisChat => 'このチャット';

  @override
  String get nearbyPermissionTitle => 'このチャットの権限';

  @override
  String nearbyNewChatDefault(String name) {
    return '新しいチャットの既定：$name';
  }

  @override
  String get nearbySetAsDefault => '新しいチャットの既定にする';

  @override
  String get nearbyManageModels => 'モデルを管理';

  @override
  String nearbyPermissionPill(String name) {
    return 'このチャットの権限：$name';
  }

  @override
  String get performanceTitle => 'パフォーマンス';

  @override
  String get performanceAuto => '自動';

  @override
  String get performanceFull => 'フル';

  @override
  String get performanceLight => '軽量';

  @override
  String get performanceAutoHint => '端末に合わせて標準エフェクトを自動調整';

  @override
  String get performanceFullHint => 'ぼかしとアニメーションを維持';

  @override
  String get performanceLightHint => '常駐エフェクトとリソース消費を低減';

  @override
  String get performanceChoiceHint => '手動で選んだペットやエンジンの設定を優先します';

  @override
  String get performanceCooling => '端末の温度が下がるまでエフェクトを軽減しています';

  @override
  String get performanceEffects => '画面エフェクト';

  @override
  String get performanceBlur => 'ガラスぼかし';

  @override
  String get performanceAnimations => '画面アニメーション';

  @override
  String get performanceSystemMotion => 'システムのアニメーション削除設定にも従います';

  @override
  String get performanceFluid => 'フルイドモーション';

  @override
  String get performanceFluidHint => '弾むような反発、タップ時の光彩、カードから画面への展開。バッテリー消費はほとんど増えません';

  @override
  String get performanceMotionDetails => 'モーション詳細';

  @override
  String get performanceMotionDetailsHint => '段階的ぼかし、シマー、テキスト演出を個別に設定';

  @override
  String get performanceProgressiveBlur => '段階的エッジぼかし';

  @override
  String get performanceProgressiveBlurHint => '上下バーの下でコンテンツを柔らかくぼかします';

  @override
  String get performanceTextShimmer => '思考テキストシマー';

  @override
  String get performanceTextShimmerHint => '思考中・実行中のステータス文字に柔らかな光を流します';

  @override
  String get performanceTextScramble => 'テキストスクランブル表示';

  @override
  String get performanceTextScrambleHint => 'タイトルや状態切替時に文字を軽やかにデコード表示します';

  @override
  String get performanceDynamicToolbar => '動的ツールバーモーション';

  @override
  String get performanceDynamicToolbarHint => 'ツールバーの展開と収納にスプリングアニメーションを使います';

  @override
  String get performanceFollowMode => 'エフェクトをパフォーマンスモードに連動';

  @override
  String get performanceRefresh => 'リフレッシュレート';

  @override
  String get performanceRefreshMax => '最大';

  @override
  String get performanceRefreshSystem => 'システム';

  @override
  String get performanceRefreshHint => '自動：描画中のみ最大リフレッシュレートを使い、静止時はシステムに戻します。システム：すべてシステムに任せます。';

  @override
  String get performanceRefreshHintOhos =>
      '自動：アニメーションやスクロール時のみ最大リフレッシュレートを使い、静止時はシステムに戻します。最大：常に最大（消費電力と発熱が増えます）。システム：追加の要求を行いません。';

  @override
  String get performanceFrameCache => 'フレームキャッシュ';

  @override
  String get performanceFrameCacheHint => '描画がより滑らかになりますが、タッチ応答がわずかに遅れます';

  @override
  String get searchKwRefreshRate => 'リフレッシュレート 高リフレッシュ 120Hz 90Hz 滑らか';

  @override
  String get phoneDiagnosticsCollecting => '収集中…';

  @override
  String get phoneDiagnosticsPacking => 'パッケージ作成中…';

  @override
  String get phoneDiagnosticsSharing => '共有シートを開いています…';

  @override
  String get phoneDiagnosticsSaving => '「ダウンロード」に保存中…';

  @override
  String get phoneDiagnosticsShare => '診断パッケージを共有';

  @override
  String get phoneDiagnosticsShareHint => '不具合報告に添付';

  @override
  String get phoneDiagnosticsSave => '「ダウンロード」に保存';

  @override
  String get phoneDiagnosticsSaveHint => 'ダウンロード/DSH-Go に保存';

  @override
  String get phoneDiagnosticsNote => 'バージョン・端末情報・ログ・最新のクラッシュを含みます（キーやトークンは含まれません）';

  @override
  String get phoneDiagnosticsExport => '診断パッケージをエクスポート';

  @override
  String get phoneEngineTidyingFilesEllipsis => 'プラグインファイルを整理中…';

  @override
  String get phoneEngineTitle => 'ローカルエンジン';

  @override
  String get phoneEngineLocal => 'ローカルエンジン';

  @override
  String get phoneEngineKeepAlive => 'バックグラウンド実行';

  @override
  String get phoneEngineDiagnostics => '診断';

  @override
  String get phoneLogEmpty => 'ログはまだありません';

  @override
  String get phoneLogShareTitle => 'DSH エンジンログ';

  @override
  String get phoneLogCopyAll => 'すべてコピー';

  @override
  String get phoneToolScreen => '画面を読み取る';

  @override
  String get phoneToolCollect => 'スクロール収集';

  @override
  String get phoneToolTap => 'タップ';

  @override
  String get phoneToolType => '入力';

  @override
  String get phoneToolScroll => 'スワイプ';

  @override
  String get phoneToolKey => 'キー操作';

  @override
  String get phoneToolTapCoordinates => '座標タップ';

  @override
  String get phoneToolHandoff => 'ユーザーへ引き継ぐ';

  @override
  String get phoneToolOpenApp => 'アプリを開く';

  @override
  String get phoneToolListApps => 'アプリ一覧を見る';

  @override
  String get phoneToolIntent => 'システム操作';

  @override
  String get phoneToolNotify => '通知を送る';

  @override
  String get phoneToolClipboard => 'クリップボード';

  @override
  String get phoneToolAction => '操作';

  @override
  String get phoneDecisionContinued => '続行を選択';

  @override
  String get phoneDecisionDone => '実行済み';

  @override
  String get phoneDecisionAllowed => '許可済み';

  @override
  String get phoneDecisionPauseExpired => '一時停止の期限切れ';

  @override
  String get phoneDecisionBlocked => 'ブロック済み';

  @override
  String get phoneDecisionTimeout => 'タイムアウト';

  @override
  String get phoneDecisionUnavailable => '利用不可';

  @override
  String get phoneDecisionScreenChanged => '画面が変化';

  @override
  String get phoneDecisionFailed => '失敗';

  @override
  String get phoneActionLogTitle => '操作ログ';

  @override
  String get phoneActionLogSubtitle => '実行内容のみ記録し、画面の内容は記録しません';

  @override
  String get phoneActionLogRefresh => '更新';

  @override
  String get phoneActionLogEmpty => '記録はまだありません';

  @override
  String get phoneActionLogEmptyHint => 'DSH がスマホ上で行った操作がここに記録されます';

  @override
  String get phoneAppRuleDeny => '操作しない';

  @override
  String get phoneAppRuleConfirm => '毎回確認する';

  @override
  String get phoneAppRuleNormal => '通常';

  @override
  String get phoneAppRuleDenyHint => '読み取りもタップも行いません（銀行・決済系のデフォルト）';

  @override
  String get phoneAppRuleConfirmHint => '読み取りは可能。タップや入力の前に確認します';

  @override
  String get phoneAppRuleNormalHint => '送信などの重要な操作の前にのみ確認します';

  @override
  String get phoneAppRulesTitle => 'アプリルール';

  @override
  String get phoneAppRulesSubtitle => '未登録のアプリは通常どおり扱われ、重要な操作の前には確認します';

  @override
  String get phoneAppRulesUnavailable => 'アプリルールを読み込めません';

  @override
  String get phoneTryLater => 'しばらくしてからお試しください';

  @override
  String get phoneAppRulesChanged => '通常 · 変更済み';

  @override
  String get phoneAppRulesAdd => 'アプリを追加';

  @override
  String get phoneAppRulesAddHint => 'パッケージ名で追加';

  @override
  String get phoneSensitiveActionsNote => 'パスワード・認証コード・決済・システム設定はユーザーが行います';

  @override
  String get phoneAppRulesSaveFailed => '保存できませんでした。しばらくしてからお試しください';

  @override
  String get phoneAppRulesAcceptRisk => 'リスクを理解して変更する';

  @override
  String get phoneAppRulesPackage => 'パッケージ名';

  @override
  String get phoneAppRulesPackageHint => '「設定 → アプリ → アプリ情報」で確認できます';

  @override
  String get phoneAlwaysAllowTitle => '常に許可';

  @override
  String get phoneAlwaysAllowOff => 'オフ';

  @override
  String phoneAlwaysAllowCount(int count) {
    return '$count個のアプリを許可済み';
  }

  @override
  String get phoneAlwaysAllowSwitchHint => '選択したアプリへ確認なしで内容を送信します';

  @override
  String get phoneAlwaysAllowWarning => 'オンにすると、DSH は確認を省いてこれらのアプリへ直接送信します。送信後は取り消せません。';

  @override
  String get phoneAlwaysAllowConfirm => 'オンにする';

  @override
  String get phoneAlwaysAllowAdd => 'アプリを追加';

  @override
  String get phoneAlwaysAllowEmpty => '許可されたアプリはまだありません';

  @override
  String get phoneAlwaysAllowRemove => '削除';

  @override
  String get phoneAlwaysAllowSaveFailed => '保存に失敗しました';

  @override
  String get phoneDndRequiresAndroid => 'Android 14 以降が必要です';

  @override
  String get phoneDndHiddenScreen => '見えないバックグラウンド画面で操作';

  @override
  String get phoneNotReadyYet => 'まだ準備できていません';

  @override
  String get phoneActionFailedLater => '完了できませんでした。しばらくしてからお試しください';

  @override
  String get phoneDndDisabled => '邪魔しないモードをオフにしました';

  @override
  String get phoneDndEnabled => '邪魔しないモードをオンにしました';

  @override
  String get phoneDndShizukuPermissionFailed => '許可されていません。Shizuku の「アプリ管理」で DSH Go を許可してください';

  @override
  String get phoneDndPairedConnect => 'ペアリングが完了しました。「接続」をタップしてください';

  @override
  String get phoneDndTitle => '邪魔しないモード';

  @override
  String get phoneDndSubtitle => '見えない画面で操作するため、スマホの使用を妨げません';

  @override
  String get phoneDndUnsupported => 'この端末では利用できません（Android 14 以降が必要）。';

  @override
  String get phoneDndRequirements => '利用条件';

  @override
  String get phoneDndKeepUnlocked => '画面を点灯し、ロック解除した状態を維持してください。';

  @override
  String get phoneDndReactivate => '端末を再起動した後は再有効化が必要です。';

  @override
  String get phoneDndKeepDebugging => 'Shizuku またはダイレクトADB を使う場合は、Wi‑Fi に接続しワイヤレスデバッグをオンに保ってください。';

  @override
  String get phoneReady => '利用可能';

  @override
  String get phoneDndDirectAdb => 'ダイレクトADB';

  @override
  String get phoneDndChannels => '接続方式';

  @override
  String get phoneDndShizukuFor => 'Shizuku アプリが入っている端末向け';

  @override
  String get phoneDndSuiFor => 'Magisk / KernelSU に Sui モジュールが入っている端末向け';

  @override
  String get phoneDndRootFor => 'root 化済みの端末向け';

  @override
  String get phoneDndAdbFor => '追加アプリ不要・ワイヤレスデバッグを使用';

  @override
  String get phoneDndStateInUse => '使用中';

  @override
  String get phoneDndStateNotReady => '未準備';

  @override
  String get phoneDndStateUsable => '利用可能';

  @override
  String get phoneDndStateNeedsGrant => '許可待ち';

  @override
  String get phoneDndStateNotRunning => '未起動';

  @override
  String get phoneDndStateNotInstalled => '未インストール';

  @override
  String get phoneDndStateNotFound => '未検出';

  @override
  String get phoneDndStateViaSui => 'Sui 経由で提供';

  @override
  String get phoneDndStateWaiting => '許可待ち';

  @override
  String get phoneDndStateDisconnected => '未接続';

  @override
  String get phoneDndStateNotPaired => '未ペアリング';

  @override
  String get phoneDndShizukuViaSui => 'この端末の Shizuku インターフェースは Sui によって提供されています。Sui をお使いください。';

  @override
  String get phoneDndSuiMissing => 'Sui が見つかりません。Magisk または KernelSU で Sui モジュールをインストールし、端末を再起動してからもう一度お試しください。';

  @override
  String get phoneDndSuiStopped => 'Sui インターフェースを利用できません。モジュールが有効か確認し、再起動してからお試しください。';

  @override
  String get phoneDndSuiAllSet => 'Sui が起動・許可されました。次にバックグラウンド画面へ接続します。';

  @override
  String get phoneDndSuiPermissionFailed => 'Sui の許可を要求できませんでした。Sui モジュールが有効か確認して再試行してください。';

  @override
  String get phoneDndRootWaiting => 'root 権限の承認を待っています。root マネージャーのダイアログで選択してください。';

  @override
  String get phoneDndRootConnected => 'root に接続しました。切断後はここで再選択が必要です。「詳細設定」で「root チャンネルを維持」をオンにすると切断時に自動で再申請します。';

  @override
  String get phoneDndRootConnectedKept => 'root に接続しました。切断後は DSH Go が自動で再申請します。';

  @override
  String get phoneDndRootRetry => 'root 権限を再申請';

  @override
  String get phoneDndInstallShizuku => '先に Shizuku（無料・オープンソース）をインストールしてください。';

  @override
  String get phoneDndOpenShizukuSite => 'Shizuku 公式サイトを開く';

  @override
  String get phoneDndStartShizuku => 'Shizuku を開き、Wi‑Fi 接続下で「ワイヤレスデバッグで開始」の手順を行ってください。戻ると自動で更新されます。';

  @override
  String get phoneDndGrantShizukuHint => 'Shizuku は起動済みです。次に DSH Go への許可を与えてください。';

  @override
  String get phoneDndGrantShizuku => 'DSH Go を許可';

  @override
  String get phoneDndShizukuAllSet => 'Shizuku が起動・許可されました。次にバックグラウンド画面へ接続します。';

  @override
  String get phoneDndShizukuCompatibility => 'この Android バージョンには公式版 Shizuku との互換性の問題があります。';

  @override
  String get phoneDndPaired => 'ペアリング済み';

  @override
  String get phoneDndConnected => '接続済み';

  @override
  String get phoneDndDeveloperOptionsStep =>
      '開発者向けオプションを有効化：「デバイス情報」で「ビルド番号」を 7回連続タップします。\n\nXiaomi は「デバイス情報 → 詳細情報と仕様」で「OS バージョン」、vivo は「ソフトウェアバージョン」をタップしてください。';

  @override
  String get phoneDndWirelessDebuggingStep => 'Wi‑Fi に接続し、開発者向けオプション（「システム」や「追加設定」内にあります）で「ワイヤレスデバッグ」をオンにします。';

  @override
  String get phoneDndStartPairingStep => 'ここに戻って「ペアリング開始」をタップすると、DSH から通知が届きます。';

  @override
  String get phoneDndGetPairingCodeStep => '「ワイヤレスデバッグ」で「ペアリングコードによるデバイスのペアリング」をタップし、6桁のコードを控えます。';

  @override
  String get phoneDndEnterPairingCodeStep => '通知パネルを開いて DSH の通知にペアリングコードを入力し、ペアリング完了後に「接続」をタップします。';

  @override
  String get phoneDndStartPairing => 'ペアリング開始';

  @override
  String get phoneDndPairingNotificationSent => '通知を送信しました。「ワイヤレスデバッグ」でペアリングコードを確認してください';

  @override
  String get phoneDndManualEntry => '手動で入力';

  @override
  String get phoneDndConnect => '接続';

  @override
  String get phoneDndManualEntryHint => '通知に入力欄がない場合は「手動で入力」を使用してください';

  @override
  String get phoneDndXiaomiUsbHint => '「USB デバッグ（セキュリティ設定）」をオンにするには SIM カードの挿入と Xiaomi アカウントへのログインが必要です。';

  @override
  String get phoneDndEnterCodeTitle => 'ペアリングコードを入力';

  @override
  String get phoneDndCodeLabel => '6桁のペアリングコード';

  @override
  String get phoneDndPortLabel => 'ポート（任意）';

  @override
  String get phoneDndPortHint => 'ペアリングコード下の「IP アドレスとポート」にあるコロンの後ろの数字';

  @override
  String get phoneDndPair => 'ペアリング';

  @override
  String get phoneConfirmAsk => '毎回確認する';

  @override
  String get phoneConfirmTask => 'このタスクでは省略';

  @override
  String get phoneConfirmAlways => '常に確認を省略';

  @override
  String get phoneConfirmAskHint => '別アプリ起動・送信・削除・決済の前に確認します';

  @override
  String get phoneConfirmTaskHint => 'このターンは1回だけ確認します';

  @override
  String get phoneConfirmAlwaysHint => '確認なしでそのまま操作します';

  @override
  String get phoneConfirmTitle => '確認方式';

  @override
  String get phoneConfirmAlwaysTitle => '常に確認を省略しますか？';

  @override
  String get phoneConfirmAlwaysBody => 'アプリ起動・タップ・送信・削除を確認なしでそのまま実行します。';

  @override
  String get phoneConfirmSaveFailed => '変更できませんでした。しばらくしてからお試しください';

  @override
  String get phoneEnableFailed => 'オンにできませんでした。しばらくしてからお試しください';

  @override
  String get phoneDisableFailed => 'オフにできませんでした。しばらくしてからお試しください';

  @override
  String get phoneEnabled => 'オン';

  @override
  String get phoneDisabled => 'オフ';

  @override
  String get phoneOpenAccessibilityFailed => 'システム設定を開けません。「設定 → ユーザー補助」から DSH を探してください';

  @override
  String get phoneOpenAppInfoFailed => 'アプリ情報を開けません。「設定 → アプリ」から DSH Go を探してください';

  @override
  String get phoneStopFailed => '停止できませんでした。フローティングバーまたは通知の「停止」をタップしてください';

  @override
  String get phoneControlTitle => 'スマホ操作';

  @override
  String get phoneControlSubtitle => '画面を読み取り、代わりにタップします（いつでも停止可能）';

  @override
  String get phoneControlWorking => 'スマホを操作中';

  @override
  String get phoneControlTaskNoConfirmHint => 'このタスクでは確認省略 · フローティングバーからも一時停止・停止可能';

  @override
  String get phoneControlFloatingBarHint => 'フローティングバーからも一時停止・停止できます';

  @override
  String get phoneControlAdvanced => '詳細設定';

  @override
  String get phoneDndMoreChannels => 'その他の接続方式（Root / Sui）';

  @override
  String get phoneDndChangeChannel => '接続方式を変更';

  @override
  String get phoneDndPairingHelp => 'ペアリングヘルプ / 手動入力';

  @override
  String get phoneDndConnectHelp => '接続できない場合';

  @override
  String get phoneDndPairNext => '先に開発者向けオプションで「ワイヤレスデバッグ」をオンにし、「ペアリング開始」をタップして通知にコードを入力してください。';

  @override
  String get phoneControlKeepAliveHint => 'システムによりユーザー補助がオフにされるのを防ぎます';

  @override
  String get phoneControlReadingEllipsis => '読み取り中…';

  @override
  String get phoneControlNotReady => '未準備';

  @override
  String get phoneControlNotEnabled => 'オフ';

  @override
  String get phoneControlLocalOnly => 'ローカルエンジンでのみ利用可能';

  @override
  String get phoneControlNeedsAccessibility => 'あと1歩：ユーザー補助をオンにしてください';

  @override
  String get phoneControlReady => 'スマホ操作の準備完了';

  @override
  String get phoneControlSetup => '準備';

  @override
  String get phoneControlAccessibilityService => 'ユーザー補助サービス';

  @override
  String get phoneControlAccessibilityReady => '画面の読み取りとタップが可能です';

  @override
  String get phoneControlAccessibilityReconnect => 'サービスが切断されています。一度オフにして再度オンにしてください';

  @override
  String get phoneControlAccessibilityHint => '画面の読み取りとタップに必要です';

  @override
  String get phoneControlGoSettings => '設定へ';

  @override
  String get phoneControlGoEnable => 'オンにする';

  @override
  String get phoneControlAccessibilityBlocked => 'ユーザー補助のスイッチを押せない場合';

  @override
  String get phoneControlRestrictedAfterAttempt => 'オンにできなかったようです。サイドロードしたアプリは先に「制限付き設定を許可」が必要です';

  @override
  String get phoneControlRestrictedHint => 'サイドロードしたアプリは先に「制限付き設定を許可」が必要です';

  @override
  String get phoneControlNotifications => '通知';

  @override
  String get phoneControlNotificationsPairingHint => '確認・停止・ペアリングコードに使用します';

  @override
  String get phoneControlNotificationsHint => '確認や「停止」ボタンの表示に使用します';

  @override
  String get phoneControlAllowed => '許可済み';

  @override
  String get phoneControlTry => '試してみる';

  @override
  String get phoneControlReadScreen => '現在の画面を読み取る';

  @override
  String get phoneControlReadScreenHint => 'DSH が読み取る内容を確認します（モデルには送信しません）';

  @override
  String get phoneControlEnableAccessibilityFirst => '先にユーザー補助サービスをオンにしてください';

  @override
  String get phoneControlLoading => '読み込み中';

  @override
  String get phoneControlRules => 'ルール';

  @override
  String get phoneControlRecentActions => '最近の操作';

  @override
  String get phoneControlRecentActionsHint => 'すべてのステップを記録します（画面の内容は含みません）';

  @override
  String get phoneControlAllActions => 'すべての記録';

  @override
  String get phoneControlModuleNotReady => 'このバージョンではスマホ操作モジュールがまだ準備できていません';

  @override
  String get phoneControlRemoteHost => '現在リモートホストに接続中';

  @override
  String get phoneControlCapabilities => 'オンにするとできること';

  @override
  String get phoneControlIntents => 'アラーム・予定作成・ナビ・共有';

  @override
  String get phoneControlNoExtraPermissions => '追加の権限は不要';

  @override
  String get phoneControlReadToTable => '画面を読み取り、表や To-Do に整理';

  @override
  String get phoneControlNeedsAccessibilityHint => 'ユーザー補助の有効化が必要';

  @override
  String get phoneControlTapType => '代わりにタップや入力を実行';

  @override
  String get phoneControlSensitiveHint => '送信や注文の前に確認します（決済はユーザーが行います）';

  @override
  String get phoneDisclosureWhatTitle => '読み取る内容';

  @override
  String get phoneDisclosureWhatBody => '現在の画面テキスト。画像認識モデル使用時はスクリーンショットを含む場合があります。';

  @override
  String get phoneDisclosureWhenTitle => '読み取るタイミング';

  @override
  String get phoneDisclosureWhenBody => 'タスク開始時または「現在の画面を読み取る」タップ時のみ読み取り、普段は読み取りません。';

  @override
  String get phoneDisclosureWhoTitle => '送信先';

  @override
  String get phoneDisclosureWhoBody => '選択したクラウドの DeepSeek モデルへ送信されます。カード番号や身分証番号は事前にマスク処理されます。';

  @override
  String get phoneDisclosureNeverTitle => 'デフォルトで行わないこと';

  @override
  String get phoneDisclosureNeverBody => 'パスワードや認証コードの入力、システム設定の変更は行わず（該当画面でユーザーへ引き継ぎます）、銀行・決済アプリにも触れません。';

  @override
  String get phoneDisclosureStopTitle => 'いつでも停止できます';

  @override
  String get phoneDisclosureStopBody => 'フローティングバーからいつでも一時停止・停止・割り込み指示ができます。操作中は画面点灯とロック解除を保ってください。';

  @override
  String get phoneDisclosureTitle => 'スマホ操作をオンにする前に';

  @override
  String get phoneDisclosureIntro => 'オンにすると、DSH が画面を読み取って代わりにタップ操作を行えます。まず以下をご確認ください：';

  @override
  String get phoneDisclosureRestartNote => 'オンにするとエンジンが一度再起動され、進行中の応答は中断されます';

  @override
  String get phoneDisclosureNotNow => '今はオンにしない';

  @override
  String get phoneDisclosureAgreeEnable => '同意してオンにする';

  @override
  String get phoneCheckUnknown => '不明';

  @override
  String get phoneCheckYes => 'はい';

  @override
  String get phoneCheckNotYet => 'まだ';

  @override
  String get phoneRomStock => '標準 Android / その他';

  @override
  String get phoneRestrictedAccessibility => 'ユーザー補助';

  @override
  String get phoneRestrictedOpenAccessibility => 'ユーザー補助を開く';

  @override
  String get phoneRestrictedTryAccessibility =>
      'まず「ユーザー補助」で DSH のスイッチを一度タップし、「制限付き設定」の表示が出たら「OK」をタップしてください（この手順を行わないと下の項目が表示されません）。';

  @override
  String get phoneRestrictedOpenInfoStep => 'ここに戻り、「アプリ情報を開く」をタップします。';

  @override
  String get phoneRestrictedBackAccessibility => '「ユーザー補助」に戻り、DSH をオンにします。';

  @override
  String get phoneRestrictedMenuStep => '右上の三点メニューをタップし、「制限付き設定を許可」を選んで画面ロックを認証します。';

  @override
  String get phoneRestrictedHuaweiAccessibility => 'Huawei HarmonyOS 4 以前では通常この手順は不要です。そのまま「ユーザー補助」で DSH をオンにしてください。';

  @override
  String get phoneRestrictedVivoNote => 'OriginOS のバージョンにより場所が異なる場合があります。右上に三点メニューがない場合はアプリ情報の一番下までスクロールしてください。';

  @override
  String get phoneRestrictedAdvancedStep => '「詳細設定」にある「制限付き設定を許可」をオンにします。';

  @override
  String get phoneRestrictedOppoNote =>
      'ColorOS でこの項目が見つからない場合は、標準の「ファイル管理」から DSH の APK を上書きインストール（アンインストール不要・データ保持）してからユーザー補助をオンにしてください。';

  @override
  String get phoneRestrictedHuaweiNote => 'ユーザー補助で「制限付き設定」と表示された場合は、「標準 Android / その他」の手順に従ってください。';

  @override
  String get phoneRestrictedTitle => '制限付き設定を許可';

  @override
  String get phoneRestrictedSteps => '手順';

  @override
  String get phoneRestrictedDiagram => '図解';

  @override
  String get phoneRestrictedOpenInfo => 'アプリ情報を開く';

  @override
  String get phoneRestrictedOpenAccessibilityFailed => 'ユーザー補助設定を開けません。「設定」で「ユーザー補助」を検索してください';

  @override
  String get phoneRestrictedFootnote => '機種により名称が異なります。見つからない場合は設定で「制限」を検索し、それでも有効にならない場合は端末を再起動してください';

  @override
  String get phoneRestrictedAppInfo => 'アプリ情報';

  @override
  String get phoneRestrictedPermissionsManager => '権限管理';

  @override
  String get phoneRestrictedBatterySaver => '省電力設定';

  @override
  String get phoneRestrictedAdvanced => '詳細設定';

  @override
  String get phoneRestrictedPermissions => '権限';

  @override
  String get phoneRestrictedBattery => 'バッテリー';

  @override
  String get phoneRestrictedDiagramAdvanced => '図解：アプリ情報で「詳細設定」をタップし、「制限付き設定を許可」をオンにします';

  @override
  String get phoneRestrictedDiagramMenu => '図解：アプリ情報で右上の三点メニューをタップし、「制限付き設定を許可」を選択します';

  @override
  String get phoneRestrictedCaptionAdvanced => '①「詳細設定」をタップ';

  @override
  String get phoneRestrictedCaptionMenu => '① 右上の三点メニューをタップ';

  @override
  String get phoneRestrictedCaptionToggle => '② このスイッチをオン';

  @override
  String get phoneRestrictedCaptionOption => '② この項目を選択';

  @override
  String get phoneScreenReadFailed => '画面を読み取れませんでした';

  @override
  String get phoneScreenUnknownReason => '原因不明';

  @override
  String get phoneScreenReadFailedHint => 'ユーザー補助がオンか確認してください。パスワードや決済画面はシステムにより読み取りが制限されます';

  @override
  String get phoneScreenCurrent => '現在の画面';

  @override
  String get phoneScreenEmpty => '（画面上に読み取れるテキストがありません）';

  @override
  String get phoneScreenReadNote => 'モデルにはこのテキストが見えます（今回の読み取り内容はモデルに送信されていません）';

  @override
  String get phoneAccentMist => 'ミストブルー';

  @override
  String get phoneAccentDaiqing => '藍緑';

  @override
  String get phoneAccentDusk => 'ダスクパープル';

  @override
  String get phoneAccentTurquoise => 'ターコイズ';

  @override
  String get phoneAccentAmber => 'アンバー';

  @override
  String get phoneAccentGraphite => 'グラファイト';

  @override
  String get phoneAccentCustom => 'カスタム';

  @override
  String phoneLogLineCount(int count) {
    return '$count行';
  }

  @override
  String phoneLogCopiedLines(int count) {
    return '$count行をコピーしました';
  }

  @override
  String phoneAppRuleDefault(String rule) {
    return 'デフォルト：$rule';
  }

  @override
  String phoneAppRulesLoosenTitle(String app) {
    return 'DSH に「$app」の操作を許可しますか？';
  }

  @override
  String phoneAppRulesSkipStepsTitle(String app) {
    return '「$app」での毎回確認をオフにしますか？';
  }

  @override
  String phoneDndBrowserFailed(String url) {
    return 'ブラウザを開けません。URL：$url';
  }

  @override
  String phoneDndChannelReady(String channel) {
    return '$channel · 利用可能';
  }

  @override
  String phoneDndChannelStatus(String channel, String reason) {
    return '$channel · $reason';
  }

  @override
  String phoneDndUsing(String channel) {
    return '使用中：$channel';
  }

  @override
  String phoneDndEnableWith(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku でオンにする',
      'sui': 'Sui でオンにする',
      'root': 'Root でオンにする',
      'adb': 'ダイレクトADB でオンにする',
      'other': '邪魔しないモードをオンにする',
    });
    return '$_temp0';
  }

  @override
  String phoneDndSwitchTo(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku に切り替え',
      'sui': 'Sui に切り替え',
      'root': 'Root に切り替え',
      'adb': 'ダイレクトADB に切り替え',
      'other': 'このチャンネルに切り替え',
    });
    return '$_temp0';
  }

  @override
  String phoneControlWorkingApp(String app) {
    return '「$app」を操作中';
  }

  @override
  String phoneControlPolicySummary(int denied, int confirmed) {
    return '操作しない $denied件 · 毎回確認 $confirmed件';
  }

  @override
  String phoneControlRemoteHint(String host) {
    return '「$host」上の DSH はこのスマホを操作できません。「ローカル」へ切り替えると利用できます';
  }

  @override
  String phoneRestrictedSubtitle(String place) {
    return 'サイドロードしたアプリはこの項目を許可すると「$place」のスイッチが押せるようになります';
  }

  @override
  String phoneRestrictedDone(String place) {
    return '「$place」はオンになりました。戻って大丈夫です';
  }

  @override
  String get phoneAppRulesLoosenBody => '銀行・決済アプリは自動操作を検知してログイン制限や口座凍結を行う場合があります。デフォルトでは DSH はパスワード入力や決済を行いません。';

  @override
  String get phoneAppRulesSkipStepsBody =>
      'WeChat などのアプリには不正対策があり、自動操作により強制ログアウトされる恐れがあります。\n\n「通常」に変更すると、メッセージ送信などの重要な操作の前にのみ確認します。';

  @override
  String get phoneReturnAfterDone => '完了後に DSH Go へ戻る';

  @override
  String get phoneReturnAfterDoneHint => 'フローティングバーを閉じ、チャット画面に戻って結果を表示';

  @override
  String get phoneFloatingBar => 'フローティングバー';

  @override
  String get phoneIdleOpacity => '待機時の不透明度';

  @override
  String get phoneAutoCollapse => '待機時に自動で折りたたむ';

  @override
  String get phoneAutoCollapseHint => 'しばらく操作がないと自動で小さな球に縮小します。オフ時は手動タップでのみ縮小します';

  @override
  String get phoneEdgeGlow => '画面エッジのグロー演出';

  @override
  String get phoneEdgeGlowHint => '操作中に画面の周囲に光の演出を表示します';

  @override
  String get phoneSystemIsland => 'システムのアイランドに表示';

  @override
  String get phoneSystemIslandHint =>
      'Android 16 ライブアップデートや HyperOS フォーカス通知対応端末（Xiaomi、OPPO/OnePlus/realme、Honor、Pixel、Samsung など）で、フローティングバーの代わりにシステムのアイランドやステータスバーカプセルを使用します';

  @override
  String get phoneSystemIslandOff => '通知設定で先に「ライブアクティビティ」をオンにしてください。オフの間はフローティングバーが表示されます';

  @override
  String get phoneSystemIslandUnsupported => 'この端末には利用できるシステムアイランドがないため、フローティングバーを使用します';

  @override
  String get phoneDndManualConnect => 'ポート指定で接続';

  @override
  String get phoneDndConnectPortLabel => '接続ポート';

  @override
  String get phoneDndConnectPortHint => '「ワイヤレスデバッグ」トップの「IP アドレスとポート」にあるコロンの後ろの数字を入力（ペアリング画面のポートではありません）。';

  @override
  String get phonePreviewTitle => 'バックグラウンド画面のライブプレビュー';

  @override
  String get phonePreviewDescription => 'プレビュー表示中のみフレームを取得します。映像は端末内に留まり、閲覧専用（タップ不可）です。';

  @override
  String get phonePreviewOpen => 'バックグラウンド画面を見る';

  @override
  String phonePreviewTask(String taskId) {
    return 'タスク $taskId をプレビュー';
  }

  @override
  String get phonePreviewInUse => '別のタスクをプレビュー中です';

  @override
  String get phonePreviewOff => 'タスクが終了したか、プレビューがオフです';

  @override
  String get phonePreviewUnavailable => '現在プレビューできないか、画面が保護されています';

  @override
  String get phonePreviewWaiting => 'バックグラウンド画面の新しい映像を待機中';

  @override
  String get phoneViewportTitle => 'バックグラウンド画面の向き';

  @override
  String get phoneViewportDescription => '次回新しくバックグラウンド画面を作成するときから反映されます（現在の画面は維持、引き継ぎ後の再作成時に適用）。アプリの回転は強制しません。';

  @override
  String get phoneViewportPortrait => '縦向き';

  @override
  String get phoneViewportLandscape => '横向き';

  @override
  String get phoneResumeTask => 'スマホ操作を再び許可';

  @override
  String get phoneResumeTaskHint => 'このチャットでの以降のスマホ操作を許可します（完了済みの操作は再実行しません）。';

  @override
  String get phoneResumeTaskFailed => '再開できませんでした。直前の操作がまだ終了処理中の可能性があります。';

  @override
  String phoneStoppedTask(int task) {
    return 'スマホタスク $task を停止しました';
  }

  @override
  String get phoneTaskDrainingHint => '直前の操作の終了とバックグラウンド画面のクリーンアップを待機中です。';

  @override
  String get phoneTaskCleanupFailedHint => 'バックグラウンド画面のクリーンアップを確認できなかったため、スマホ操作を一時ロックしています。';

  @override
  String phoneFinishingTask(int task) {
    return 'スマホタスク $task を終了処理中';
  }

  @override
  String get phoneCleanupRetry => 'クリーンアップを再試行';

  @override
  String get phoneCleanupRetryFailed => '前回のバックグラウンド画面のクリーンアップがまだ確認できていないため、画面の占有を維持しています。';

  @override
  String get phoneSelfCheckTitle => 'スマホ操作のセルフチェック';

  @override
  String get phoneOperatorModelTitle => '高速スマホ操作';

  @override
  String get phoneOperatorModelHint =>
      '各手順の操作判断に特化した高速モデル（思考レベル最低）を選び、メインモデルは目標設定に専念させます。\n\nメインモデル自体が十分高速な場合は、オフの方が速くなります。';

  @override
  String get phoneOperatorModelOff => 'オフ';

  @override
  String get phoneOperatorModelOffDetail => 'メインモデルが直接スマホを操作';

  @override
  String get phoneSelfCheckTechnicalDetails => '技術詳細';

  @override
  String get phoneLocalOcrSummary => '端末内で認識します。結果はモデルへ送信される場合があり、SDK は利用統計を収集します。';

  @override
  String get phoneLocalOcrPrivacyDetails => 'プライバシー詳細';

  @override
  String get phoneSelfCheckPartial => '部分セルフチェック：観測できた項目のみ結果が出ます';

  @override
  String get phoneTraceSelfCheckScope =>
      '現在の画面を端末内で3回連続読み取り、各計測レコードを保存・再読込して検証します（モデルは呼び出しません）。上のバックグラウンド自検レポートとは独立しています。';

  @override
  String get phoneTraceSelfCheckTiming =>
      'T はこの読取り開始から完了までの総所要時間（保存・再読込を除く）、Σ は3回の読取り区間の合計、R = T − Σ です。\n\n区間が欠けず順序どおりで R ≥ 0 のとき合計チェック合格となります。実測 0 ミリ秒はそのまま保持し、非ゼロ条件は別途判定します。';

  @override
  String get phoneSelfCheckScope =>
      '接続中のチャンネルと一時ディスプレイのみを対象とします。アプリ起動・文字入力・スクリーンショット・OCR・メイン画面への干渉は検証しません。クリーンアップ合格のみでディスプレイ作成成功は証明されません。';

  @override
  String get phoneSelfCheckStart => 'チェック開始';

  @override
  String get phoneSelfCheckCancel => 'キャンセル要求';

  @override
  String get phoneSelfCheckRefresh => '状態を更新';

  @override
  String get phoneSelfCheckSave => '匿名化レポートを保存';

  @override
  String get phoneSelfCheckSaving => '保存中…';

  @override
  String get phoneSelfCheckSaved => 'レポートを ダウンロード/DSH-Go に保存しました';

  @override
  String get phoneSelfCheckSaveFailed => 'レポートを保存できませんでした。';

  @override
  String get phoneSelfCheckReportHint => '保存をタップしたときだけ出力されます。固定結果のみを含み、スクリーンショット・認識テキスト・ログ・アカウント情報・実行 ID は含みません。';

  @override
  String phoneSelfCheckRunState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'idle': '未開始',
      'running': '部分セルフチェック実行中',
      'cleaning': 'クリーンアップ中（キャンセルしても送信済み入力は取り消されません）',
      'done': 'チェック終了（結果は「技術詳細」を参照）',
      'cancelled': 'キャンセル済み（観測済みの操作記録は保持）',
      'other': '状態を利用できません',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStepState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'not_run': '未実行 / 観測なし',
      'running': '実行中',
      'pass': '観測合格',
      'fail': '失敗',
      'skipped': 'スキップ',
      'unknown': '未確認',
      'cancelled': 'キャンセル',
      'other': '未確認',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'device': '端末の前提条件',
      'channel': '選択済みチャンネル',
      'display': '一時バックグラウンド画面の作成',
      'input_probe': 'タッチ受信の検証',
      'launch': 'アプリ起動',
      'tree': 'UI ツリー',
      'tap': 'アプリボタンのタップ',
      'scroll': 'アプリ内スクロール',
      'back': 'アプリ戻る操作',
      'text_ascii': '固定 ASCII 入力',
      'text_zh': '固定中国語入力',
      'capture': 'ローカルパターン取得',
      'continuity': '限定的制御リフレッシュ',
      'main': '限定的メイン画面観測',
      'ocr': 'ローカル OCR',
      'cleanup': '厳格クリーンアップ',
      'other': '不明な項目',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'busy': '端末またはチャンネルが使用中です。',
      'unsupported': '端末または特権側がこのセルフチェックに対応していません。',
      'cancelled': 'リクエストがキャンセルされたか失効しました。',
      'disabled': 'スマホ操作がオフです。',
      'locked': '端末がロックされています。',
      'identity': '元の実行またはチャンネルの識別子が変化しました。',
      'invalid': 'リクエストまたは結果を検証できませんでした。',
      'display': '一時ディスプレイを確認できませんでした。',
      'input': '入力の到達を確認できませんでした。送信済み入力は再送しません。',
      'cleanup': 'リソースのクリーンアップを確認できませんでした。チャンネルを再接続して確認してください。',
      'denied': 'システムによって操作が拒否されました。',
      'timeout': 'タイムアウトしました。送信済み処理は完了している場合があります。',
      'unavailable': '端末の状態または選択チャンネルが利用できません。',
      'target_unavailable': '固定ターゲットを確認できませんでした。クリーンアップ後に再試行してください。',
      'target_changed': '元のターゲットが変化しました。クリーンアップのみ続行してください。',
      'target_cleanup': 'ターゲットのクリーンアップを確認できませんでした。チャンネルを再接続して確認してください。',
      'target_main': 'ターゲットがメイン画面に表示されたため以降のステップを中止しました。クリーンアップを完了してください。',
      'target_readback': '固定ターゲットのカウントまたはテキスト読戻しが一致しませんでした。再操作せずクリーンアップを完了してください。',
      'tree_cleanup': 'UI ツリーのクリーンアップを確認できませんでした。チャンネルを再接続して確認してください。',
      'target_launch': 'ターゲット起動が拒否または未確認です。端末を確認してクリーンアップを完了してください。',
      'frame_unavailable': '利用可能なローカルパターンフレームを取得できませんでした。クリーンアップ後に再実行してください。',
      'frame_mismatch': '取得した画面が現在のターゲットまたは段階と一致しません。クリーンアップを完了してください。',
      'continuity': '限定的制御リフレッシュの連続性を確認できませんでした（フレームレート結果ではありません）。',
      'main_changed': 'メイン画面のサンプル点に変化がありました（ユーザー操作を含む可能性あり）。クリーンアップを完了してください（原因断定不可）。',
      'main_unchanged': '有限サンプル点では変化なし。サンプル間隔中の干渉有無は不明です。',
      'main_incomplete': 'メイン画面のサンプルが不完全なため、無干渉は証明できません。',
      'not_installed': 'このセルフチェックには OCR が含まれておらず、認識は検証されていません。',
      'other': '認識できない結果を受信しました。',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetScope =>
      '通常の一時バックグラウンド画面と固定ローカルターゲットを使い、起動・UI ツリー・単一タップを検証します（文字入力・スクロール・スクリーンショット・OCR は対象外）。\n\nメイン画面は実測された干渉失敗のみ記録し、合格判定は行いません。クリーンアップ完了のみでバックグラウンド画面作成は証明されません。';

  @override
  String get phoneSelfCheckProfileChoice => '次回のチェック種別を選択（下のレポートは変更されません）';

  @override
  String phoneSelfCheckProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': '入力受信プローブ（B）',
      'target_c1': '固定ターゲット検証（C1）',
      'target_c2': '固定入力と画面検証（C2）',
      'other': '不明なプロファイル',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReportProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': '今回のレポート：入力受信プローブ（B）',
      'target_c1': '今回のレポート：固定ターゲット（C1）',
      'target_c2': '今回のレポート：固定入力と画面（C2）',
      'other': '今回のレポート：プロファイル未確認',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetC2Scope =>
      '固定ローカルターゲットを使い、起動・UI ツリー・単一タップ・ASCII/中国語 ACTION_SET_TEXT 全置換読戻し・ローカルパターン取得・限定的制御リフレッシュを検証します（FPS や滑らかさの計測ではありません）。\n\n有限のメイン画面サンプルでは間隔中の無干渉を証明できません。OCR・タッチプローブ・スクロール・戻るは対象外です。クリーンアップ完了のみでディスプレイ作成は証明されません。';

  @override
  String phoneTaskWaiting(int taskId) {
    return 'タスク $taskId · リソース待機中';
  }

  @override
  String phoneTaskWaitingApp(String packageName, int seconds) {
    return 'アプリ $packageName を待機中（$seconds秒経過）。';
  }

  @override
  String phoneTaskWaitingUnknown(int seconds) {
    return '画面リソースを待機中（アプリ未特定・$seconds秒経過）。';
  }

  @override
  String phoneTaskWaitingScreen(String screen, int seconds) {
    return '$screenを待機中（$seconds秒経過）。';
  }

  @override
  String get phoneTaskMainResource => 'メイン画面';

  @override
  String get phoneTaskBackgroundResource => 'バックグラウンド画面';

  @override
  String get phoneInterruptionTitle => '前回のスマホタスクの完了が未確認です';

  @override
  String get phoneInterruptionLoading => '中断タスクの記録を読み込み中…';

  @override
  String get phoneInterruptionStorageError => 'タスク完了記録の読み書きに失敗しました。再試行してください（バックグラウンドリソースの解放完了を意味するものではありません）。';

  @override
  String get phoneInterruptionCorrupt => '以前の操作がすでに実行されている可能性があります。再構築は破損記録の修復のみ行い、操作は再実行しません。';

  @override
  String get phoneInterruptionRebuild => '記録を再構築';

  @override
  String get phoneInterruptionNoticeTitle => '前回のスマホタスクが途中で中断されました';

  @override
  String get phoneInterruptionUnknownAction => '操作内容の記録なし';

  @override
  String phoneInterruptionHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'アプリ終了時に未完了のタスクが $count件ありました（上はその最新1件です）。操作結果がすでに反映されている可能性があるため、該当アプリをご確認ください。',
      one: 'アプリ終了時にこのタスクはまだ完了していませんでした。操作結果がすでに反映されている可能性があるため、該当アプリをご確認ください。',
    );
    return '$_temp0\nスマホ操作は通常どおり利用できます。この記録を消去しても操作がやり直されることはありません。';
  }

  @override
  String get phoneInterruptionAcknowledge => '確認しました・続行';

  @override
  String get phoneInterruptionRetry => '保存・読み込みを再試行';

  @override
  String get phoneInterruptionActionFailed => 'タスク記録がまだ確認されていません。もう一度お試しください';

  @override
  String get phoneLocalOcrTitle => 'テキスト認識';

  @override
  String get phoneAutoDismissTitle => 'ポップアップを自動で閉じる';

  @override
  String get phoneAutoDismissSummary => '画面待機中に「スキップ」「後で」「了解」などのポップアップを自動でタップし、モデル呼び出しを省きます。';

  @override
  String get phoneLocalOcrUnknown => '端末内テキスト認識の設定を読み込めませんでした。更新してからお試しください。';

  @override
  String get phoneLocalOcrDisclosure =>
      '認識は端末内で完結し、スクリーンショットやテキストは Google へ送信されません。Google SDK は機種・アプリバージョン・処理時間などの統計を収集します。';

  @override
  String get phoneLocalOcrDetails =>
      'デフォルトでオンです。オフにするとテキスト認識 SDK の読み込み・初期化や新規認識を行わなくなります（実行中の処理は完了まで続く場合があります）。Remote の QR ペアリングは共有 SDK を個別に初期化しますが、テキスト認識は有効化しません。\n\nスクリーンショットと認識テキストは設定したモデルへ送信される場合があります。オフにしても SDK はアンインストールされず、過去に蓄積された SDK 統計の消去や送信停止は保証されません。';

  @override
  String get phoneBackgroundParallelTitle => 'バックグラウンドタスク上限';

  @override
  String phoneBackgroundParallelStatus(int configured, int effective, int held) {
    return '設定上限：$configured · 利用可能：$effective · 使用中：$held';
  }

  @override
  String get phoneBackgroundParallelDescription => '上限を下げても実行中のタスクには影響しません。新規タスクは引き続きアプリとメイン画面の空きを待ちます。';

  @override
  String phoneBackgroundParallelChoice(int limit) {
    return 'バックグラウンドタスクスロット $limit個';
  }

  @override
  String get phoneBackgroundParallelOff => 'バックグラウンドチャンネルはオフです。この設定を保存してもチャンネルは有効になりません。';

  @override
  String get phoneBackgroundParallelUnsupported => 'この端末では現在バックグラウンド操作を利用できません。';

  @override
  String get phoneBackgroundParallelConnection => '新しいバックグラウンドタスクを受け入れるには接続が必要です。';

  @override
  String get phoneBackgroundParallelBusy => 'バックグラウンドチャンネルの準備またはメンテナンス中のため、今は新規タスクを受け入れられません。';

  @override
  String get phoneGateRetest => 'このチャンネルを再チェック';

  @override
  String get phoneBackgroundParallelSerial => 'この接続はバックグラウンドスロット1個に対応します。設定はそのまま保持されます。';

  @override
  String phoneSkillBundleRevision(String revision) {
    return 'ルート版数：$revision';
  }

  @override
  String get phoneSkillReplayReview => 'スマホルートを確認';

  @override
  String get phoneSkillReplaySourceChanged => 'ローカルセッションまたは接続が変更されました。現在のローカルチャットから選び直してください';

  @override
  String get phoneSkillReplayUnavailable => 'このルートはこの端末では安全モードで実行できませんが、通常のスキルテンプレートとしては利用できます。';

  @override
  String get phoneSkillReplayConfirm => 'このルートと今回選択したアプリを確認しました。';

  @override
  String get phoneSkillReplayToComposer => '現在のチャットに入力';

  @override
  String phoneSkillReplayStartText(String request) {
    return '端末側でスマホルートを選択・確認済みです。引数 $request で mcp__phone__replay のみを呼び出してください。利用不可または拒否された場合はユーザー／モデルへ引き継ぎ、通常操作として再生しないでください。';
  }

  @override
  String get phoneSkillReplayQueue => 'ルートを送信（キュー）';

  @override
  String get phoneSkillReplayQueued => 'ルートメッセージを受信またはキュー登録しました（実行成功を示すものではありません）。';

  @override
  String get phoneSkillReplaySendUncertain => 'ルートメッセージの送信結果が未確認のため自動再生しませんでした。元のチャットでご確認ください。';

  @override
  String get phoneIosServiceTitle => 'iOS 自動化サービス';

  @override
  String get phoneIosServiceHint => '許可後にオンデマンドで起動し、タスク完了時に自動停止するため、システムの「Automation Running」表示も消えます。';

  @override
  String get phoneIosSetupHint => 'LocalDevVPN の接続を維持し、初回利用時に 30分間の操作を許可してください。';

  @override
  String get phoneIosReturnHint => 'タスク完了後に現在のチャットへ戻り、スマホ操作サービスを停止します。';

  @override
  String get phoneIosNeedsSetup => 'ランナーの準備ができていません。ローカルエンジンと開発者環境の設定を確認してください。';

  @override
  String get phoneBackgroundGuideTitle => 'バックグラウンドでの確認と復帰';

  @override
  String get phoneBackgroundGuideBody =>
      '承認が必要なときは DSH Go のカードがポップアップします。カードを使えない場合は通知を送るか、アプリへ切り替えます。\n\nシステム設定でスマホ操作の通知とポップアップ表示を許可してください。';

  @override
  String get phoneBackgroundOemHint => 'システム権限画面で「バックグラウンドでのポップアップ表示」（機種により名称が異なります）を許可すると、タスク終了後によりスムーズに自動で戻れます。';

  @override
  String get phoneBackgroundReturnHint =>
      'タスク終了後に自動で戻らない場合は、通知の「タスク完了 · 結果を見る」をタップしてください。通知やバックグラウンドポップアップが制限されている場合は手動で DSH Go に切り替えてください。';

  @override
  String get phoneBackgroundGotIt => '了解';

  @override
  String get phoneBackgroundOpenSettings => 'システム設定を開く';

  @override
  String get phoneBackgroundNotificationBlocked => 'スマホ操作の通知でポップアップ表示を許可してください';

  @override
  String get phonePrivilegedUpgrade => 'このバージョンではこの特権チャンネルに対応していません。DSH Go を更新してください。';

  @override
  String get phonePrivilegedSui => 'Sui';

  @override
  String get phonePrivilegedRoot => 'Root';

  @override
  String get phonePrivilegedSuiDescription => 'Sui モジュールインターフェースを使用し、タップしたときだけ許可を求めます。';

  @override
  String get phonePrivilegedRootDescription => 'Magisk・KernelSU・APatch に対応。選択した後にのみ初めて root コマンドを実行します。';

  @override
  String get phonePrivilegedRootPrepare => 'root 権限を申請';

  @override
  String get phonePrivilegedRootUnchecked => '未確認';

  @override
  String get phonePrivilegedGrantRoot => 'root で付与';

  @override
  String get phonePrivilegedGrantSui => 'Sui で付与';

  @override
  String get phonePrivilegedGrantSuiPermission => '先に Sui を許可してから権限を付与';

  @override
  String get phonePrivilegedRootRiskTitle => 'DSH Go に root 権限を付与しますか？';

  @override
  String get phonePrivilegedRootRiskBody =>
      'Magisk・KernelSU・APatch の承認ダイアログが表示されます。許可すると、DSH Go はバックグラウンドサービスを root 権限で実行します。\n\n「root チャンネルを維持」をオンにしている場合のみ、切断や再起動後に自動で再申請します。';

  @override
  String phoneKeepTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku チャンネルを維持',
      'sui': 'Sui チャンネルを維持',
      'root': 'root チャンネルを維持',
      'adb': 'ダイレクトADB チャンネルを維持',
      'other': 'このチャンネルを維持',
    });
    return '$_temp0';
  }

  @override
  String get phoneKeepRootDescription => '切断、アプリの再起動、または端末の再起動後に、DSH Go が自動で root マネージャーへ再申請します。許可するかはマネージャー側の設定に従います。';

  @override
  String get phoneKeepSharedDescription => '切断、アプリの再起動、または端末の再起動後に、既存の許可を使って自動で再接続します。新たに権限を申請することはありません。';

  @override
  String get phoneKeepAdbDescription =>
      '切断、アプリの再起動、または端末の再起動後に、Wi‑Fi 接続下で既存のペアリングを使って自動で再接続します。「ユーザー補助を自動復元」の権限がある場合は、ワイヤレスデバッグの有効化も一度試みます。';

  @override
  String get phoneKeepRestoring => '再接続中';

  @override
  String get phoneKeepWaiting => 'チャンネルが利用可能になるまで待機中';

  @override
  String get phoneKeepWaitingService => '選択したサービスが起動するまで待機中';

  @override
  String get phoneKeepWaitingPermission => '未許可です。許可すると自動で接続します';

  @override
  String get phoneKeepWaitingNetwork => 'Wi‑Fi 接続を待機中';

  @override
  String get phoneKeepNotPaired => '未ペアリングです。先にワイヤレスデバッグのペアリングを完了してください';

  @override
  String get phoneKeepFailed => '再接続できませんでした。次にアプリを開くか操作を開始する際に再試行します';

  @override
  String get phoneSkillsTitle => 'スマホスキル';

  @override
  String get phoneSkillImport => 'スマホスキルをインポート';

  @override
  String get phoneSkillImportHint => 'UTF-8 形式の .md ファイルを選択してください';

  @override
  String get phoneSkillImportPreview => 'インポートプレビュー';

  @override
  String get phoneSkillImportPreviewHint => '以下が保存される内容です。インポートしてもスマホタスクは実行されません。';

  @override
  String get phoneSkillImportConfirm => 'インポートを確定';

  @override
  String get phoneSkillImportDone => 'スマホスキルをインポートしました';

  @override
  String get phoneSkillImportExtension => '.md ファイルを選択してください。';

  @override
  String get phoneSkillImportEncoding => 'ファイルが有効な UTF-8 テキストではありません。';

  @override
  String get phoneSkillImportFileTooLarge => 'ファイルが大きすぎます（上限 96 KiB）。';

  @override
  String get phoneSkillImportTextTooLong => 'スキル本文が長すぎます（上限 32,768 UTF-16 コード単位）。';

  @override
  String get phoneSkillImportReadFailed => 'ファイルを読み込めませんでした。もう一度選択してください。';

  @override
  String get phoneSkillImportInvalid => '有効なスマホスキルではありません。スキル情報と本文の書式を確認してください。';

  @override
  String get phoneSkillImportDuplicate => '同名のスキルがすでに存在するため上書きしませんでした。ファイル内のスキル名を変更してから再度インポートしてください。';

  @override
  String get phoneSkillImportCheckList => '保存時に問題が発生しました。一覧でスキルがインポートされたかご確認ください。';

  @override
  String get phoneSkillsSummaryNone => '成功した操作がここでスキルになります';

  @override
  String phoneSkillsSummary(int count) {
    return '$count件習得済み';
  }

  @override
  String phoneSkillsSummaryDrafts(int count, int drafts) {
    return '$count件習得済み · $drafts件確認待ち';
  }

  @override
  String get phoneSkillsLearn => '成功した操作から学習';

  @override
  String get phoneSkillsLearnHint => 'スマホ操作でうまくいった手順をスキル下書きとして提案し、承認したものだけ使用します';

  @override
  String get phoneSkillsLearnOffHint => 'オフの間は新しい下書きを作りません（承認済みのスキルは引き続き利用可能）';

  @override
  String get phoneSkillsTabMine => 'マイスキル';

  @override
  String phoneSkillsTabDrafts(int count) {
    return '確認待ち $count';
  }

  @override
  String get phoneSkillsTabDraftsNone => '確認待ち';

  @override
  String get phoneSkillsEmpty => 'まだ習得したスキルがありません。スマホ操作でタスクを完了すると、DSH がスキル下書きを作成して承認を求めます。';

  @override
  String get phoneSkillsDraftsEmpty => '確認待ちの下書きはありません';

  @override
  String get phoneSkillsFootnote => 'スキルは DSH 向けの手順書です。次回同じ種類の作業をするときにまず確認してから実行します。使うほど上達します。';

  @override
  String phoneSkillStateActive(int uses) {
    return '常用 · $uses回使用';
  }

  @override
  String get phoneSkillStateTrial => '試用中 · まだ成功実績なし';

  @override
  String get phoneSkillStateSuspended => '停止中';

  @override
  String get phoneSkillStateSuspendedMisses => '停止中 · 最近の成功率低下';

  @override
  String get phoneSkillSourceWritten => '手動追加';

  @override
  String get phoneSkillUse => 'このスキルを使う';

  @override
  String get phoneSkillLearnedTitle => 'DSH が新しい手順を学びました';

  @override
  String phoneSkillUpdateTitle(String name) {
    return 'DSH が「$name」の改善を提案しています';
  }

  @override
  String get phoneSkillAccept => '採用';

  @override
  String get phoneSkillAcceptUpdate => 'この変更を採用';

  @override
  String get phoneSkillEditDraft => '編集';

  @override
  String get phoneSkillDiscard => '破棄';

  @override
  String get phoneSkillDiscarded => '下書きを破棄しました';

  @override
  String phoneSkillAccepted(String name) {
    return '「$name」を採用しました（まず試用します）';
  }

  @override
  String get phoneSkillOpenSource => '元のチャットを見る';

  @override
  String get phoneSkillLegacyTitle => '旧バージョンの保存データ';

  @override
  String get phoneSkillLegacyHint => '旧バージョンで保存されたテンプレートです。DSH では使用されないため削除できます';

  @override
  String get phoneSkillDelete => 'スキルを削除';

  @override
  String phoneSkillDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get phoneSkillDeleteBody => '削除すると、DSH は今後このスキルを使用しません。';

  @override
  String get phoneSkillRestore => '前のバージョンを復元';

  @override
  String get phoneSkillRestored => '前のバージョンを復元しました';

  @override
  String get phoneSkillUseInChat => 'チャットで使う';

  @override
  String get phoneSkillSaved => '保存しました';

  @override
  String get phoneSkillSectionEntry => '開始位置';

  @override
  String get phoneSkillSectionSteps => '手順';

  @override
  String get phoneSkillSectionPitfalls => '注意点';

  @override
  String get phoneSkillSectionSuccess => '完了条件';

  @override
  String get phoneSkillSectionHandoff => 'ユーザーへ引き継ぐタイミング';

  @override
  String get phoneSkillFieldName => '名前';

  @override
  String get phoneSkillFieldDescription => '内容';

  @override
  String get phoneSkillFieldWhen => '使うタイミング';

  @override
  String get phoneSkillEditHint => '具体的な名前・番号・文言は <パラメータ> と記述してください。DSH が実行時の依頼に合わせて当てはめます。';

  @override
  String get phoneSkillRecent => '最近の実行';

  @override
  String get phoneSkillRecentNone => '未使用';

  @override
  String get phoneSkillRecentOk => '成功';

  @override
  String get phoneSkillRecentMiss => '失敗';

  @override
  String get phoneSkillRecentVoid => '対象外';

  @override
  String get phoneSkillRecentSeparator => '、';

  @override
  String get phoneSkillErrorChanged => '編集中にこのスキルが更新されたため、上書きを中止しました。戻って最新の状態をご確認ください。';

  @override
  String get phoneSkillErrorInvalid => '空のセクションまたは書式エラーがあります。すべてのセクションを入力してから保存してください。';

  @override
  String get phoneSkillErrorSensitive => 'パスワードや認証コードなどの機密情報が含まれています。取り除いてから保存してください。';

  @override
  String get phoneSkillErrorUnavailable => 'スマホスキルは現在利用できません。しばらくしてからお試しください。';

  @override
  String phoneSkillPromoted(String name) {
    return '「$name」が成功したため常用へ昇格しました';
  }

  @override
  String phoneSkillSuspended(String name) {
    return '「$name」の成功率が低いため一時停止しました';
  }

  @override
  String get phoneSkillTurnOn => '再開';

  @override
  String phoneSkillApps(String apps) {
    return '対象：$apps';
  }

  @override
  String get phoneSkillUndo => '元に戻す';

  @override
  String get searchKwPhoneSkills => 'スキル,スマホスキル,学習,手順,習得,再現,スクリプト';

  @override
  String get phoneSkillScriptTitle => 'リプレイスクリプト';

  @override
  String phoneSkillScriptStepCount(int count) {
    return '$countステップ';
  }

  @override
  String get phoneSkillScriptParameters => 'パラメータ';

  @override
  String get phoneSkillScriptStepsTitle => 'ステップ';

  @override
  String phoneSkillScriptParamFrom(String label) {
    return '「$label」入力欄より';
  }

  @override
  String get phoneSkillScriptNote => '成功したタスクから学習したスクリプトです。再生時は手順どおりに自動実行し、一致しないステップで止まってモデルへ引き継ぎます。';

  @override
  String get phoneSkillScriptRelearn => 'アプリが更新されました。次回の再生で手順がずれた際に再学習します。';

  @override
  String phoneSkillStepOpen(String app) {
    return '$app を開く';
  }

  @override
  String phoneSkillStepTap(String target) {
    return '$target をタップ';
  }

  @override
  String phoneSkillStepLongPress(String target) {
    return '$target を長押し';
  }

  @override
  String phoneSkillStepType(String target, String text) {
    return '$target に $text を入力';
  }

  @override
  String phoneSkillStepTypeFocused(String text) {
    return '$text を入力';
  }

  @override
  String get phoneSkillStepSubmit => 'して送信';

  @override
  String phoneSkillStepScroll(String dir) {
    return '$dirへスクロール';
  }

  @override
  String phoneSkillStepKey(String key) {
    return '$keyを押す';
  }

  @override
  String phoneSkillStepWait(String condition) {
    return '$conditionまで待機';
  }

  @override
  String phoneSkillStepCollect(String target) {
    return '$target の内容を収集';
  }

  @override
  String phoneSkillStepCollectUntil(String target, String until) {
    return '$until が出るまで $target の内容を収集';
  }

  @override
  String get phoneSkillStepRead => '画面を読み取る';

  @override
  String get phoneSkillStepOptional => '（あれば実行）';

  @override
  String phoneSkillStepExpect(String condition) {
    return '確認：$condition';
  }

  @override
  String phoneSkillConditionExists(String target) {
    return '$target が表示される';
  }

  @override
  String phoneSkillConditionGone(String target) {
    return '$target が消える';
  }

  @override
  String phoneSkillConditionApp(String app) {
    return '$app が開く';
  }

  @override
  String get phoneSkillConditionChanged => '画面が変化する';

  @override
  String phoneSkillConditionTextEquals(String target, String text) {
    return '$target が $text と表示される';
  }

  @override
  String get phoneSkillConditionOr => ' または ';

  @override
  String get phoneSkillConditionAnd => ' かつ ';

  @override
  String phoneSkillQuoted(String text) {
    return '「$text」';
  }

  @override
  String get phoneSkillTargetAny => '要素';

  @override
  String get phoneSkillTargetFocused => '入力中の欄';

  @override
  String phoneSkillTargetWithin(String target, String container) {
    return '$container 内の $target';
  }

  @override
  String phoneSkillTargetIndex(String target, int n) {
    return '$n番目の$target';
  }

  @override
  String get phoneSkillRoleButton => 'ボタン';

  @override
  String get phoneSkillRoleInput => '入力欄';

  @override
  String get phoneSkillRoleList => 'リスト';

  @override
  String get phoneSkillRoleTab => 'タブ';

  @override
  String get phoneSkillRoleSwitch => 'スイッチ';

  @override
  String get phoneSkillRoleCheckbox => 'チェックボックス';

  @override
  String get phoneSkillRoleImage => '画像';

  @override
  String get phoneSkillRoleLink => 'リンク';

  @override
  String get phoneSkillDirUp => '上';

  @override
  String get phoneSkillDirDown => '下';

  @override
  String get phoneSkillDirLeft => '左';

  @override
  String get phoneSkillDirRight => '右';

  @override
  String get phoneSkillKeyBack => '戻るキー';

  @override
  String get phoneSkillKeyHome => 'ホームキー';

  @override
  String get phoneSkillKeyEnter => 'Enter';

  @override
  String phoneSkillConditionGroup(String text) {
    return '（$text）';
  }

  @override
  String phoneSkillStepPageCap(int pages) {
    return '（最大 $pagesページ）';
  }

  @override
  String phoneSkillStepScrollIn(String target, String dir) {
    return '$target 内で$dirへスクロール';
  }

  @override
  String get phoneSkillScriptRemove => '自動再生をオフ';

  @override
  String get phoneSkillScriptRemoveTitle => 'このスキルの自動再生をオフにしますか？';

  @override
  String get phoneSkillScriptRemoveBody => 'スクリプトは削除され、スキルのみ残ります。以降はモデルが一歩ずつ実行します。元に戻したい場合はスキル詳細の「前のバージョンを復元」を使ってください。';

  @override
  String get phoneSkillScriptRemoveConfirm => '自動再生をオフ';

  @override
  String get phoneSkillScriptRemoved => 'モデルがステップごとに実行するよう切り替えました';

  @override
  String get phoneSkillScriptRenameTitle => 'パラメータ名';

  @override
  String get phoneSkillScriptRenameHint => '再生時にモデルがこの名前で値を渡します';

  @override
  String get phoneSkillScriptRenamed => '名前を変更しました';

  @override
  String get phoneSkillScriptGone => 'このスキルにはもうリプレイスクリプトがありません。';

  @override
  String get phoneModeTitle => '確認方式を選択';

  @override
  String get phoneModeMessage => 'いつでも設定から変更できます';

  @override
  String get phoneModeAsk => '重要な操作は確認する';

  @override
  String get phoneModeAskHint => '別アプリ起動・送信・削除・決済の前に確認します';

  @override
  String get phoneModeAuto => 'フルオート';

  @override
  String get phoneModeAutoHint => '確認なしで自動的に最後まで実行します';

  @override
  String get phoneModeAutoNoteTitle => '以下は引き続きユーザーが操作します';

  @override
  String get phoneModeAutoNote => 'システム設定や権限画面、パスワードや認証コード、DSH Go 自身は引き続きユーザーが操作します。銀行・決済アプリはデフォルトで対象外です（設定で変更可能）。';

  @override
  String get phoneModeAutoUnlockNote => 'AI にシステム設定やパスワード入力なども任せる場合は、「設定 › スマホ操作 › 制限を解除」から有効にできます。';

  @override
  String get phoneModeConfirmAuto => 'フルオートを有効化';

  @override
  String get phoneYoursTitle => 'ユーザーが操作する項目';

  @override
  String get phoneYoursSystem => 'システム設定と権限画面';

  @override
  String get phoneYoursSecrets => 'パスワードと認証コード';

  @override
  String get phoneYoursOwnApp => 'DSH Go 自身';

  @override
  String get phoneYoursDenyList => 'アプリルールで「操作しない」に設定されたアプリ（デフォルトで銀行・決済系を含む）';

  @override
  String get phoneUnlockTitle => '制限を解除';

  @override
  String get phoneUnlockSubtitle => 'デフォルトではユーザー専用の操作を AI に許可します';

  @override
  String get phoneUnlockSystem => 'システム設定';

  @override
  String get phoneUnlockSystemHint => '権限画面・インストーラー・セキュリティセンター・通知パネルを含む';

  @override
  String get phoneUnlockSecrets => 'パスワードと認証コード';

  @override
  String get phoneUnlockSecretsHint => 'パスワード・認証コード・決済パスワードを入力';

  @override
  String get phoneUnlockOwnApp => 'DSH Go 自身';

  @override
  String get phoneUnlockOwnAppHint => 'DSH Go の画面を読み取り・開く';

  @override
  String get phoneUnlockBusy => 'タスク実行中は有効にできません。終了後にお試しください';

  @override
  String get phoneUnlockFootnote => '有効化に伴う結果は自己責任となります。必要なときだけオンにし、使い終わったらオフにすることをおすすめします。';

  @override
  String get phoneUnlockBanks => '銀行・決済アプリ';

  @override
  String get phoneUnlockBanksHint => 'アプリルールで変更';

  @override
  String get phoneUnlockNone => 'すべてオフ';

  @override
  String phoneUnlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件オン');
    return '$_temp0';
  }

  @override
  String get phoneUnlockedBadge => '制限解除中';

  @override
  String get phoneUnlockConfirmSystemTitle => 'AI にシステム設定の操作を許可しますか？';

  @override
  String get phoneUnlockConfirmSecretsTitle => 'AI にパスワードと認証コードの入力を許可しますか？';

  @override
  String get phoneUnlockConfirmOwnAppTitle => 'AI に DSH Go 自身の読み取りを許可しますか？';

  @override
  String get phoneUnlockCanTitle => '有効にすると AI ができること';

  @override
  String get phoneUnlockRiskTitle => '想定されるリスク';

  @override
  String get phoneUnlockDisclaimerTitle => '免責事項';

  @override
  String get phoneUnlockSystemCan1 => '権限・ユーザー補助・開発者向けオプションを含むシステム設定を開いて変更する';

  @override
  String get phoneUnlockSystemCan2 => 'インストーラーでアプリのインストール・更新・アンインストールを行う';

  @override
  String get phoneUnlockSystemCan3 => 'セキュリティセンターや通知パネル（通知上のボタンを含む）をタップする';

  @override
  String get phoneUnlockSystemRisk1 => 'Web ページ・メッセージ・ファイル内の悪意ある指示により、保護機能の無効化や他アプリへの権限付与・インストールへ誘導される恐れがあります';

  @override
  String get phoneUnlockSystemRisk2 => '誤って変更されたネットワーク・アカウント・セキュリティ設定はご自身で元に戻す必要があります';

  @override
  String get phoneUnlockSecretsCan1 => 'パスワード・認証コード・決済パスワード欄へ入力する';

  @override
  String get phoneUnlockSecretsCan2 => 'チャット・SMS・通知に表示された認証コードを使ってログインや認証を完了する';

  @override
  String get phoneUnlockSecretsCan3 => '操作ログには •••• のみ表示され、入力した内容は記録されません';

  @override
  String get phoneUnlockSecretsRisk1 => '悪意ある指示により、認証コードを別の場所に入力して第三者にログインを許してしまう恐れがあります';

  @override
  String get phoneUnlockSecretsRisk2 => '意図しない決済や送金が完了してしまう恐れがあります';

  @override
  String get phoneUnlockOwnAppCan1 => 'DSH Go のページを開く（タップや入力は引き続き禁止）';

  @override
  String get phoneUnlockOwnAppCan2 => 'DSH Go 画面上のチャットや設定を読み取る';

  @override
  String get phoneUnlockOwnAppRisk1 => '画面上のテキストに AI を誤誘導する指示が含まれている可能性があります';

  @override
  String get phoneUnlockOwnAppRisk2 => '画面上の内容がモデルへ送信されます';

  @override
  String get phoneUnlockDisclaimer1 => '有効にすると、AI はユーザーの確認なしで上記の操作を実行できます。';

  @override
  String get phoneUnlockDisclaimer2 => 'AI は Web ページ・メッセージ・ファイル内の内容によって誤誘導される可能性があります。';

  @override
  String get phoneUnlockDisclaimer3 => 'これによって生じたアカウント・資金・データ・端末の損害はすべてユーザー自身の責任となり、DSH Go および開発者は一切の責任を負いません。';

  @override
  String get phoneUnlockDisclaimer4 => '必要なときだけ一時的にオンにし、完了後はオフにすることを推奨します。';

  @override
  String get phoneUnlockDisclaimer5 => '決済情報や銀行情報を保存している端末では有効にしないことを推奨します。';

  @override
  String get phoneUnlockHold => 'リスクを理解した上でオンにする';

  @override
  String get phoneUnlockHoldHint => 'ボタンを約 1.5 秒間長押ししてください';

  @override
  String phoneUnlockOnNotice(String name) {
    return '「$name」をオンにしました';
  }

  @override
  String phoneUnlockOffNotice(String name) {
    return '「$name」をオフにしました';
  }

  @override
  String get searchKwPhoneUnlock => '制限解除,制限を解除,パスワード,認証コード,システム設定,DSH Go 自身,リスク,免責';

  @override
  String get pluginConfigUnsaved => '未保存';

  @override
  String get pluginConfigSecretSet => '設定済み';

  @override
  String get pluginConfigAdvanced => '詳細';

  @override
  String get pluginConfigSearchHint => '設定を検索';

  @override
  String get pluginConfigNoMatch => '一致する設定がありません';

  @override
  String get pluginConfigOpenWeb => 'Web 版で設定';

  @override
  String get pluginConfigOpenWebHint => 'プラグイン独自の設定ページ';

  @override
  String get pluginConfigResetAll => 'すべてデフォルトに戻す';

  @override
  String get pluginConfigResetAllTitle => 'すべてデフォルトに戻しますか？';

  @override
  String get pluginConfigReset => 'リセット';

  @override
  String pluginConfigChanges(int count) {
    return '$count件の変更';
  }

  @override
  String get pluginConfigAppliesOnReload => '保存するとプラグインを再読み込みします';

  @override
  String get pluginConfigSaving => '保存中…';

  @override
  String get pluginConfigReloading => '再読み込み中…';

  @override
  String get pluginConfigApplied => '反映されました';

  @override
  String get pluginConfigFailed => '反映できませんでした';

  @override
  String get pluginConfigRestored => '元の設定を復元しました';

  @override
  String get pluginConfigStopped => '反映できず、元の設定も復元できませんでした';

  @override
  String get pluginConfigRestore => '元の設定に戻す';

  @override
  String get pluginConfigDiscard => '破棄';

  @override
  String get pluginConfigNotStarted => 'プラグインが起動していません';

  @override
  String get pluginConfigNone => '設定できる項目はありません';

  @override
  String get pluginConfigInvalidOperation => 'この変更は適用できません';

  @override
  String get pluginConfigGone => 'プラグインが動作していないため一覧を更新しました';

  @override
  String get pluginConfigUnknown => '接続が中断されたため設定を再読み込みしました';

  @override
  String get pluginConfigUnsupported => 'ここでの設定にはまだ対応していません';

  @override
  String get pluginConfigSecretUnbound => 'プラグイン側の対応が必要です';

  @override
  String get pluginConfigListFailed => 'プラグイン一覧を読み込めませんでした。しばらくしてからお試しください';

  @override
  String get pluginConfigListUpdating => 'プラグイン一覧を更新中です。しばらくしてからお試しください';

  @override
  String get pluginConfigFixed => '設定ファイルで固定';

  @override
  String get pluginConfigFixedNote => '設定ファイルで固定されているため、ここでは閲覧のみ可能です';

  @override
  String get pluginConfigReadOnly => '読み取り専用';

  @override
  String pluginConfigEntryTitle(String bundle, String entry) {
    return '$bundle · $entry';
  }

  @override
  String get pluginConfigNameSpeechToText => '音声認識';

  @override
  String get pluginConfigNameSenseVoice => 'SenseVoice 認識';

  @override
  String get pluginConfigNameSpeechApi => '文字起こし API';

  @override
  String get pluginConfigNameTranslator => '翻訳サービス';

  @override
  String get pluginConfigNameSessionIndex => 'セッションインデックス';

  @override
  String get pluginConfigNameSessionSearchTool => 'セッション検索ツール';

  @override
  String get pluginConfigNameTerminalService => 'ターミナルサービス';

  @override
  String get pluginConfigNameTerminalBash => 'Bash ターミナル';

  @override
  String get pluginConfigNameTerminalPwsh => 'PowerShell ターミナル';

  @override
  String get pluginConfigNameTerminalTools => 'ターミナルツール';

  @override
  String get pluginConfigNameWorktree => 'Worktree 管理';

  @override
  String get pluginConfigNameWorktreeTools => 'Worktree ツール';

  @override
  String get pluginConfigNameRalphWorkflow => 'ワークフローエンジン';

  @override
  String get pluginConfigNameRalphTools => 'Ralph ツール';

  @override
  String get plugInputRequired => 'この項目を入力してください';

  @override
  String get plugInputInvalidValue => '無効な値です';

  @override
  String get plugInputNumber => '有効な数値を入力してください';

  @override
  String plugInputBounds(String min, String max) {
    return '$min〜$max の範囲で入力してください';
  }

  @override
  String plugInputLength(int min, int max) {
    return '$min〜$max文字で入力してください';
  }

  @override
  String get plugInputPattern => '書式が正しくありません';

  @override
  String get plugInputDate => '有効な日付を選択してください';

  @override
  String get plugInputTime => '有効な時刻を選択してください';

  @override
  String get plugInputUnavailable => 'このコンポーネントはここでは利用できません';

  @override
  String get plugInputNoPassword => 'プラグインはパスワード入力欄を使用できません';

  @override
  String get plugInputBadBinding => '入力バインディングは data 配下のフィールドパスである必要があります';

  @override
  String get plugInputDuplicateBinding => '1つのフィールドにバインドできる入力コンポーネントは1つだけです';

  @override
  String get plugInputNamedPattern => '組み込みの形式チェックのみ対応しています';

  @override
  String get plugInputNestedForm => 'フォームはネストできません';

  @override
  String get plugInputSubmitMissing => 'フォームに送信アクションがありません';

  @override
  String get plugInputTooLarge => '内容が多すぎます。短くしてから再試行してください';

  @override
  String get plugInputCheckFields => '強調表示された項目を確認してください';

  @override
  String get plugInputFailed => '保存できませんでした。もう一度お試しください';

  @override
  String get plugInputSubmit => '保存';

  @override
  String get plugInputChoose => '選択';

  @override
  String get plugInputPrevious => '前へ';

  @override
  String get plugInputNext => '次へ';

  @override
  String plugInputDecrease(String label) {
    return '$labelを減らす';
  }

  @override
  String plugInputIncrease(String label) {
    return '$labelを増やす';
  }

  @override
  String plugInputRating(String label, int value, int max) {
    return '$label：$value / $max';
  }

  @override
  String get plugInputFormula => '数式が無効または上限を超えています';

  @override
  String get plugInputDatePicker => 'プラグイン日付';

  @override
  String get plugInputTimePicker => 'プラグイン時刻';

  @override
  String get plugInputChoices => 'プラグイン選択肢';

  @override
  String get plugInputGestureRequired => 'この効果にはユーザーのタップが必要です';

  @override
  String get seamsTitle => 'アプリ内インターフェース';

  @override
  String get seamsOverlay => 'チャット画面オーバーレイ';

  @override
  String get seamsOverlayNote => 'チャット領域に常駐し、メモリ不足時は自動で退避します';

  @override
  String get seamsSidebarPage => 'サイドバー項目';

  @override
  String get seamsSettingsPage => 'プラグイン設定ページ';

  @override
  String get seamsDetailPage => 'プラグイン詳細拡張';

  @override
  String get pluginsOperationHostChanged => 'ホストが切り替わったため実行されませんでした';

  @override
  String get pluginsFile => 'ファイル';

  @override
  String get pluginsChat => 'チャット';

  @override
  String get pluginsImage => '画像';

  @override
  String get pluginsNamespaceDefaultModel => 'デフォルトモデル';

  @override
  String get pluginsNamespaceDefaultPreset => 'デフォルトプリセット';

  @override
  String get pluginsNamespaceAgent => 'エージェント';

  @override
  String get pluginsNamespaceSubagent => 'サブエージェント';

  @override
  String get pluginsNamespaceSubagentModels => 'サブエージェントモデル';

  @override
  String get pluginsNamespaceDeepSeekModel => 'DeepSeek モデル';

  @override
  String get pluginsNamespaceAccountModel => 'DeepSeek アカウントモデル';

  @override
  String get pluginsNamespaceCustomModels => 'カスタムモデルサービス';

  @override
  String get pluginsNamespaceNetwork => 'インターネット接続';

  @override
  String get pluginsNamespaceWebSearch => 'Web 検索';

  @override
  String get pluginsNamespaceSearchApi => 'Web 検索 API';

  @override
  String get pluginsNamespaceCommands => 'コマンド実行';

  @override
  String get pluginsNamespacePermissions => '権限';

  @override
  String get pluginsNamespaceChatLog => 'チャットログ';

  @override
  String get pluginsNamespaceThinkingTranslation => '思考の翻訳';

  @override
  String get pluginsNamespaceTranslation => '翻訳';

  @override
  String get pluginsNamespaceLanguage => '言語';

  @override
  String get pluginsNamespaceWebAppearance => 'Web 版の外観';

  @override
  String get pluginsNamespaceWebChat => 'Web 版チャット';

  @override
  String get pluginsNamespaceWebInput => 'Web 版入力';

  @override
  String get pluginsNamespaceWebSettings => 'Web 版設定';

  @override
  String get pluginsNamespaceWebGeneral => 'Web 版一般';

  @override
  String get pluginsNamespaceAutoReview => '自動レビュー';

  @override
  String get pluginsNamespaceAgentTeam => 'エージェントチーム';

  @override
  String get pluginsNamespaceVoiceInput => '音声入力';

  @override
  String get pluginsOfficialPlugin => '公式プラグイン';

  @override
  String get pluginsLocalUnshareable => 'ローカルインストールのため共有不可';

  @override
  String pluginsIncludesPresets(String names) {
    return 'プリセット「$names」を含む';
  }

  @override
  String get pluginsSecretsUnshareable => 'シークレットを含むため共有不可';

  @override
  String pluginsLineCount(int count) {
    return '$count行';
  }

  @override
  String get pluginsEmptyValue => '空';

  @override
  String get pluginsOnValue => 'オン';

  @override
  String get pluginsOffValue => 'オフ';

  @override
  String get pluginsOfficialUnavailable => 'このホストにはこの公式プラグインがありません';

  @override
  String get pluginsEnabled => '有効';

  @override
  String get pluginsVersionMismatch => '共有時のバージョンと異なります';

  @override
  String get pluginsCurrentVersion => '現在のバージョン';

  @override
  String get pluginsNewVersion => '新しいバージョン';

  @override
  String pluginsAddedWith(String title) {
    return '「$title」と一緒に追加';
  }

  @override
  String pluginsApplyAfterInstall(String detail) {
    return 'プラグインのインストール後に適用 · $detail';
  }

  @override
  String get pluginsSettingsReadFailed => 'このホストの設定を読み込めませんでした';

  @override
  String get pluginsSettingUnavailable => 'このホストにはこの設定がありません';

  @override
  String get pluginsSettingsReadOnly => 'このホストの設定は読み取り専用です';

  @override
  String get pluginsImportLocalOnly => 'この端末にのみインポートできます';

  @override
  String get pluginsReplaceSkill => '同名のスキルを置き換える';

  @override
  String get pluginsReplaceContent => '既存の内容を置き換える';

  @override
  String get pluginsSafeModeInstallBlocked => 'セーフモードではプラグインをインストールできません';

  @override
  String get pluginsHostInstallBlocked => 'このホストにはここからプラグインをインストールできません';

  @override
  String get pluginsInstallFailed => 'インストールに失敗しました';

  @override
  String get pluginsAfterRestart => '再起動後に反映されます';

  @override
  String get pluginsPhoneSkillNotCarried => 'ファイルをインポートしました。スマホスキルは共有で引き継がれないため、この端末で改めて学習してください';

  @override
  String get pluginsSettingsChanged => '設定が直前に変更されました';

  @override
  String get pluginsWriteFailed => '書き込めませんでした';

  @override
  String get pluginsHostUnreachable => 'ホストに接続できませんでした';

  @override
  String get pluginsFileWriteFailed => 'ファイルに書き込めませんでした';

  @override
  String get pluginsProfileTitle => 'DSH Go 設定';

  @override
  String get pluginsGistTokenInvalid => 'GitHub トークンが無効か、Gist 権限がありません';

  @override
  String pluginsGistCreateHttpFailed(int status) {
    return 'Gist を作成できませんでした（HTTP $status）';
  }

  @override
  String get pluginsGistCreateFailed => 'Gist を作成できませんでした';

  @override
  String get pluginsGitHubUnreachable => 'GitHub に接続できません';

  @override
  String get pluginsGitHubTimeout => 'GitHub への接続がタイムアウトしました';

  @override
  String get pluginsGistNotFound => 'この Gist が見つかりません';

  @override
  String get pluginsGistNoProfile => 'この Gist にはインポート可能な設定がありません';

  @override
  String get pluginsGistReadFailed => 'Gist を読み込めませんでした';

  @override
  String get pluginsListReadFailed => 'プラグイン一覧を読み込めませんでした';

  @override
  String get pluginsReadingPlugins => 'プラグインを読み込み中…';

  @override
  String get pluginsDshOfficial => 'DSH 公式';

  @override
  String get pluginsOfficialToggleOnly => '公式コンポーネントはオン／オフのみ切り替え可能で、このホストのすべてのチャットに適用されます';

  @override
  String get pluginsOfficial => '公式';

  @override
  String get pluginsNoThirdParty => 'サードパーティプラグインはまだありません';

  @override
  String get pluginsPluginsDescription => 'プラグインで DSH にツール・メモリ・モデルを追加できます';

  @override
  String get pluginsBrowseMarket => 'プラグインマーケットを見る';

  @override
  String get pluginsLoading => '読み込み中';

  @override
  String get pluginsIslandClosed => 'プラグイン画面を閉じました';

  @override
  String get pluginsReopen => 'もう一度開く';

  @override
  String pluginsOpenBrowserHost(String host) {
    return 'ブラウザで $host を開きますか？';
  }

  @override
  String get pluginsSearch => 'プラグインを検索';

  @override
  String get pluginsMarketLoading => 'プラグインディレクトリを読み込み中…';

  @override
  String get pluginsMarketLoadFailed => 'プラグインディレクトリを開けませんでした';

  @override
  String get pluginsMarketInvalid => 'ディレクトリの書式が不正です';

  @override
  String pluginsMarketCount(int count, String source) {
    return '$count個のプラグイン · 提供元：$source';
  }

  @override
  String get pluginsHideWeb => 'Web プラグインを隠す';

  @override
  String pluginsShowWebCount(int count) {
    return 'Web プラグイン $count個を表示';
  }

  @override
  String get pluginsNoCategoryPlugins => 'このカテゴリにはプラグインがありません';

  @override
  String pluginsNoSearchResults(String query) {
    return '「$query」に一致する結果はありません';
  }

  @override
  String pluginsFailureDetails(String title) {
    return '$title · タップして詳細を見る';
  }

  @override
  String get pluginsFeatured => 'おすすめ';

  @override
  String pluginsInstalledRemoteRestart(String name, String host) {
    return '「$name」をインストールしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsInstalledNamed(String name) {
    return '「$name」をインストールしました';
  }

  @override
  String get pluginsInstallCancelled => 'インストールをキャンセルしました';

  @override
  String pluginsInstallFailureNamed(String name, String reason) {
    return '「$name」$reason';
  }

  @override
  String get pluginsAllowBuildScripts => 'ビルドスクリプトを許可しますか？';

  @override
  String get pluginsBuildScriptPackages => '以下のパッケージはインストール時にスクリプトを実行します：';

  @override
  String pluginsBuildScriptWarning(String host) {
    return 'スクリプトは $host 上で DSH と同じ権限で実行され、ファイルの読み書きやネットワーク接続を行えます。\n\nこのプラグインを信頼する場合のみ許可してください。';
  }

  @override
  String get pluginsThisDevice => 'この端末';

  @override
  String get pluginsAllowRetry => '許可して再試行';

  @override
  String pluginsUpdateNamed(String name) {
    return '「$name」を更新しますか？';
  }

  @override
  String pluginsUninstallNamed(String title) {
    return '「$title」をアンインストールしますか？';
  }

  @override
  String pluginsUninstallExplanation(String host) {
    return '$host からこのプラグインを削除します。データと設定は残ります。';
  }

  @override
  String get pluginsThisHost => 'このホスト';

  @override
  String get pluginsUninstall => 'アンインストール';

  @override
  String pluginsUninstalledNamed(String title) {
    return '「$title」をアンインストールしました';
  }

  @override
  String get pluginsUninstallFailed => 'アンインストールできませんでした';

  @override
  String get pluginsThatComputer => 'そのパソコン';

  @override
  String get pluginsCommandAfterInstall => 'インストール後、そのパソコンの DSH を再起動してからここを更新してください';

  @override
  String get pluginsError => 'エラー';

  @override
  String get pluginsInventoryTitle => 'プラグイン一覧';

  @override
  String get pluginsGlobalPlugins => 'グローバルプラグイン';

  @override
  String get pluginsAgentPresets => 'エージェントプリセット';

  @override
  String get pluginsInventoryReadFailed => 'プラグイン一覧を読み込めませんでした';

  @override
  String pluginsComponentCount(int count) {
    return '$count個のコンポーネント';
  }

  @override
  String pluginsEnabledCount(int count) {
    return '$count個有効';
  }

  @override
  String pluginsErrorCount(int count) {
    return '$count件のエラー';
  }

  @override
  String get pluginsNoPlugins => 'プラグインがありません';

  @override
  String get pluginsNoMatchingPlugins => '一致するプラグインがありません';

  @override
  String get pluginsPresetLoadFailed => 'このプリセットを読み込めませんでした';

  @override
  String get pluginsPresetNoPlugins => 'このプリセットにはプラグインがありません';

  @override
  String get pluginsStandard => '標準';

  @override
  String get pluginsMinimal => 'ミニマル';

  @override
  String pluginsDefaultPresetName(String name) {
    return '$name（デフォルト）';
  }

  @override
  String get pluginsSystemComponents => 'システムコンポーネント';

  @override
  String pluginsCount(int count) {
    return '$count個';
  }

  @override
  String get pluginsSource => 'ソース';

  @override
  String get pluginsDisableCondition => '無効化条件';

  @override
  String get pluginsProvidedByPreset => 'プリセットにより提供';

  @override
  String get pluginsDetailsTitle => 'プラグイン詳細';

  @override
  String pluginsPackageInfoError(String error) {
    return 'パッケージ情報に誤りがあります：$error';
  }

  @override
  String get pluginsInstalling => 'インストール中';

  @override
  String get pluginsGet => '入手';

  @override
  String get pluginsLoadingCannotCancel => 'プラグインを読み込み中です。この手順はキャンセルできません';

  @override
  String get pluginsInstallDuration => '1〜2分ほどかかります。この画面を離れても構いません';

  @override
  String get pluginsViewInstallLogs => 'インストールログを見る';

  @override
  String get pluginsViewDetails => '詳細を見る';

  @override
  String get pluginsCopyCommand => 'コマンドをコピー';

  @override
  String get pluginsCommandCopied => 'コマンドをコピーしました';

  @override
  String get pluginsMissingFiles => 'プラグインファイルが不足しています。再インストールすると修復できます';

  @override
  String get pluginsNotDshPlugin => 'DSH プラグインではないため読み込めません';

  @override
  String get pluginsIncompatible => '現在の DSH バージョンと互換性がないため読み込まれませんでした';

  @override
  String pluginsRequiresDshVersion(String requiredVersion, String currentVersion) {
    return 'DSH $requiredVersion が必要です（現在 $currentVersion）。読み込まれませんでした';
  }

  @override
  String pluginsLoadFailure(String reason) {
    return '読み込み失敗：$reason';
  }

  @override
  String get pluginsUnknownReason => '原因不明';

  @override
  String pluginsBundleProblem(String reason) {
    return '問題：$reason';
  }

  @override
  String pluginsRefreshFailure(String reason) {
    return '更新失敗：$reason';
  }

  @override
  String get pluginsTitle => 'プラグイン';

  @override
  String get pluginsRefresh => '更新';

  @override
  String get pluginsMarketTitle => 'プラグインマーケット';

  @override
  String get pluginsConnectToManage => 'エンジンに接続するとプラグインを管理できます';

  @override
  String get pluginsSafeModeOperationsBlocked => 'セーフモードではプラグインのインストールやアンインストールはできません';

  @override
  String pluginsRelayToggleOnly(String host) {
    return '$host · 中継経由ではオン／オフのみ可能です。インストールはそのパソコン上で行ってください';
  }

  @override
  String get pluginsInstallThisPhone => 'インストール先：この端末';

  @override
  String pluginsInstallHost(String host) {
    return 'インストール先：$host';
  }

  @override
  String get pluginsOfflineDescription => 'エンジンを起動するとインストール済みプラグインが表示されます。プラグインマーケットは今すぐ閲覧できます';

  @override
  String get pluginsIconChanged => 'アプリアイコンを選択しました。ホーム画面に戻ると更新されます';

  @override
  String get pluginsIconChangeFailed => '変更できませんでした。しばらくしてからお試しください';

  @override
  String get pluginsTheme => 'テーマ';

  @override
  String get pluginsColors => 'カラー';

  @override
  String get pluginsFeatureIcons => '機能アイコン';

  @override
  String get pluginsAppIcon => 'アプリアイコン';

  @override
  String get pluginsCustomColor => 'カスタム';

  @override
  String pluginsColorLabel(String label) {
    return 'カラー：$label';
  }

  @override
  String get pluginsCoral => 'コーラル';

  @override
  String get pluginsRouge => 'ルージュ';

  @override
  String get pluginsOchre => 'オーカー';

  @override
  String get pluginsMoss => 'モス';

  @override
  String get pluginsLake => 'レイク';

  @override
  String get pluginsIndigo => 'インディゴ';

  @override
  String get pluginsHue => '色相';

  @override
  String get pluginsWallpaper => '壁紙';

  @override
  String get pluginsFollowWallpaper => '壁紙のカラーに合わせる';

  @override
  String get pluginsAllowHighPower => 'バックグラウンド高消費電力を許可';

  @override
  String pluginsVivoBatteryPath(String app) {
    return 'バッテリー › バックグラウンド消費電力管理 › $app';
  }

  @override
  String get pluginsXiaomiBatterySetting => 'バッテリーセーバー：制限なし';

  @override
  String pluginsXiaomiBatteryPath(String app) {
    return 'アプリを管理 › $app › バッテリーセーバー';
  }

  @override
  String get pluginsHuaweiBatterySetting => 'バックグラウンド活動を許可';

  @override
  String pluginsHuaweiBatteryPath(String app) {
    return '電池 › アプリ起動 › $app';
  }

  @override
  String get pluginsOppoBatterySetting => 'バックグラウンド動作を許可';

  @override
  String pluginsOppoBatteryPath(String app) {
    return 'バッテリー › アプリのバッテリー管理 › $app';
  }

  @override
  String get pluginsSamsungBatterySetting => 'バッテリー：制限なし';

  @override
  String pluginsSamsungBatteryPath(String app) {
    return 'アプリ › $app › バッテリー';
  }

  @override
  String get pluginsVivoBatteryStep => '「バックグラウンド高消費電力を許可」をオンにする';

  @override
  String pluginsXiaomiBatteryFullPath(String app) {
    return 'アプリ設定 › アプリを管理 › $app › バッテリーセーバー › 制限なし';
  }

  @override
  String get pluginsXiaomiAutostart => '同じページで「自動起動」もオンにする';

  @override
  String get pluginsHuaweiBatteryStep => '「自動で管理」をオフにし、「バックグラウンド活動を許可」をオンにする';

  @override
  String get pluginsOppoBatteryStep => '「バックグラウンド動作を許可」をオンにする';

  @override
  String get pluginsSamsungBatteryStep => '「制限なし」を選択する';

  @override
  String get pluginsBackgroundTitle => 'バックグラウンド実行';

  @override
  String get pluginsBackgroundDescription => 'バックグラウンドでもチャットを最後まで完了させます';

  @override
  String get pluginsSystem => 'システム';

  @override
  String get pluginsSystemBatteryOptimization => 'システムのバッテリー最適化';

  @override
  String get pluginsTurnedOff => 'オフ';

  @override
  String get pluginsNotTurnedOff => 'オン';

  @override
  String get pluginsStayOnline => 'オンライン維持';

  @override
  String get pluginsKeepEngineNotification => '「エンジン実行中」の通知を維持';

  @override
  String pluginsLockInRecents(String app) {
    return '最近のアプリ一覧で $app をロック';
  }

  @override
  String get pluginsPhoneBrands => '各メーカー';

  @override
  String get pluginsOtherBrands => 'その他のメーカー';

  @override
  String pluginsConnectedHost(String host) {
    return '接続済み（$host）';
  }

  @override
  String pluginsConnectionError(String error) {
    return '接続失敗：$error';
  }

  @override
  String get pluginsConnecting => '接続中';

  @override
  String get pluginsDiagnosticsCopied => '診断情報をコピーしました';

  @override
  String get pluginsDiagnostics => '診断';

  @override
  String get pluginsDiagnosticsDescription => '不具合報告に添付してください（キーやトークンは含まれません）';

  @override
  String get pluginsConnection => '接続';

  @override
  String get pluginsConfigured => '設定済み';

  @override
  String get pluginsExport => 'エクスポート';

  @override
  String get pluginsCopyDiagnostics => '診断情報をコピー';

  @override
  String get pluginsDiagnosticsContents => 'バージョンと接続状態のみを含みます';

  @override
  String get pluginsNotificationsPartlyBlocked => '一部システムでオフ';

  @override
  String get pluginsNotificationsBlocked => 'システムでオフ';

  @override
  String get pluginsTurnedOn => 'オン';

  @override
  String get pluginsNotifications => '通知';

  @override
  String get pluginsNotificationSettingsFailed => 'システム設定を開けません。「設定 › アプリ › DSH Go › 通知」から有効にしてください';

  @override
  String get pluginsSystemNotificationsOff => 'システム通知がオフです';

  @override
  String get pluginsBackgroundNoAlerts => 'バックグラウンド実行中に通知が届きません';

  @override
  String get pluginsApprovalNotificationsOff => '「承認待ち」通知がオフです';

  @override
  String get pluginsBackgroundNoApprovalAlerts => 'バックグラウンド実行中に承認待ちの通知が届きません';

  @override
  String get pluginsDoneNotificationsOff => '「ターン完了」通知がオフです';

  @override
  String get pluginsBackgroundNoDoneAlerts => 'バックグラウンド実行中に完了・エラー通知が届きません';

  @override
  String get pluginsFailedNotificationsOff => '「エラー通知」がオフです';

  @override
  String get pluginsBackgroundNoFailedAlerts => 'バックグラウンド実行中にエラー通知が届きません';

  @override
  String get pluginsSendTestNotification => 'テスト通知を送信';

  @override
  String get pluginsSendTestNotificationSubtitle => '通知音・バナー・ロック画面表示が正常か確認';

  @override
  String get pluginsSendTestAction => '送信';

  @override
  String get pluginsTestNotificationTitle => 'テスト通知';

  @override
  String get pluginsTestNotificationBody => '通知・サウンド・バナーは正常に動作しています';

  @override
  String get pluginsTestNotificationPublic => 'DSH 通知テスト';

  @override
  String get pluginsTestNotificationSent => 'テスト通知を送信しました';

  @override
  String get pluginsTestNotificationBlocked => 'システム通知がオフのためテスト通知を表示できません';

  @override
  String get pluginsTurnOn => 'オンにする';

  @override
  String get pluginsNotificationsDescription => '応答の完了や承認が必要なときに通知します';

  @override
  String get pluginsAllowNotifications => '通知を許可';

  @override
  String get pluginsNotificationsAndBanners => 'システム通知と上部バナー';

  @override
  String get pluginsAlerts => '通知項目';

  @override
  String get pluginsRemoteAlertsRequirement => 'リモートホストの通知を受け取るには、アプリが起動し接続中である必要があります';

  @override
  String get pluginsTurnComplete => 'ターン完了';

  @override
  String get pluginsReplyPreview => '応答の冒頭を含める';

  @override
  String get pluginsErrorOrStopped => 'エラーまたは停止';

  @override
  String get pluginsErrorOrStoppedDescription => 'リクエスト失敗、エンジン再起動、または停止時';

  @override
  String get pluginsApprovalDescription => 'コマンド実行やファイル編集などの承認が必要なとき';

  @override
  String get pluginsQuestions => '質問';

  @override
  String get pluginsQuestionsDescription => 'AI から回答を求められたとき';

  @override
  String get pluginsSystemSettings => 'システム設定';

  @override
  String get pluginsLockScreenPrivacy => 'ロック画面でチャット内容を隠す';

  @override
  String get pluginsSoundBannerLockScreen => 'サウンド・バナー・ロック画面';

  @override
  String get pluginsEnableFloatingNotifications => 'バナーが表示されない場合は「フローティング通知」をオンにしてください';

  @override
  String get pluginsPersonalPreferences => '個人設定';

  @override
  String get pluginsShareLink => '共有リンク';

  @override
  String get pluginsInstallPlugin => 'プラグインをインストール';

  @override
  String get pluginsImportProfile => '設定をインポート';

  @override
  String get pluginsImportTo => 'インポート先';

  @override
  String get pluginsInstallTo => 'インストール先';

  @override
  String get pluginsVerification => '検証';

  @override
  String get pluginsSize => 'サイズ';

  @override
  String get pluginsVerified => '検証済み';

  @override
  String get pluginsVerificationMismatch => '検証不一致';

  @override
  String get pluginsCannotVerify => '検証できません';

  @override
  String get pluginsVerifying => '検証中';

  @override
  String get pluginsPresets => 'プリセット';

  @override
  String get pluginsSkills => 'スキル';

  @override
  String get pluginsAdded => '追加';

  @override
  String get pluginsModified => '変更';

  @override
  String get pluginsNoChanges => '変更なし';

  @override
  String get pluginsUnavailable => '利用不可';

  @override
  String get pluginsHostProfileReadFailed => 'このホストの設定を読み込めませんでした';

  @override
  String get pluginsAlreadyMatches => 'このホストはすでに同じ状態です';

  @override
  String get pluginsUnsuccessful => '失敗';

  @override
  String get pluginsSkipped => 'スキップ';

  @override
  String get pluginsView => '確認';

  @override
  String get pluginsImport => 'インポート';

  @override
  String get pluginsHostPluginsReadFailed => 'このホストのプラグインを読み込めませんでした';

  @override
  String pluginsUpdateTo(String version) {
    return '$version に更新';
  }

  @override
  String pluginsImportCount(int count) {
    return '$count件をインポート';
  }

  @override
  String get pluginsImporting => 'インポート中';

  @override
  String get pluginsInstallingActive => 'インストール中';

  @override
  String pluginsImportFailedCount(int count) {
    return '$count件失敗';
  }

  @override
  String get pluginsCouldNotInstall => 'インストールできませんでした';

  @override
  String pluginsRemoteRestartToApply(String host) {
    return '$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsImportedCount(int count) {
    return '$count件をインポートしました';
  }

  @override
  String get pluginsLocalPluginUnshareable => 'ローカルインストールしたプラグインは共有できません';

  @override
  String get pluginsSharePlugin => 'プラグインを共有';

  @override
  String pluginsPluginCount(int count) {
    return 'プラグイン $count個';
  }

  @override
  String pluginsSettingsCount(int count) {
    return '設定 $count件';
  }

  @override
  String pluginsPresetCount(int count) {
    return 'プリセット $count個';
  }

  @override
  String pluginsSkillCount(int count) {
    return 'スキル $count個';
  }

  @override
  String get pluginsNothingSelected => '未選択';

  @override
  String get pluginsNext => '次へ';

  @override
  String get pluginsNothingToShare => '共有できる項目がありません';

  @override
  String get pluginsProfileReadFailed => '設定を読み込めませんでした';

  @override
  String get pluginsShareProfile => '設定を共有';

  @override
  String pluginsFileCount(int count) {
    return 'ファイル $count個';
  }

  @override
  String get pluginsShareNeedsUpdate => '開くにはアプリの更新が必要です';

  @override
  String get pluginsShareUnusable => 'この共有コードは使用できません';

  @override
  String get pluginsShareDamaged => 'この共有コードは不完全または破損しています';

  @override
  String get pluginsShareFileReadFailed => 'このファイルを読み込めませんでした';

  @override
  String get pluginsShareOpenFailed => 'この共有コードを開けませんでした';

  @override
  String get pluginsPluginShareTitle => 'DSH Go プラグイン';

  @override
  String get pluginsShareSheetOpenFailed => '共有メニューを開けませんでした';

  @override
  String get pluginsSavePermissionDenied => 'ストレージ権限がないため保存できませんでした';

  @override
  String get pluginsQrCode => 'QR コード';

  @override
  String get pluginsSaveAsFile => 'ファイルとして保存';

  @override
  String get pluginsGistLinkReady => 'Gist リンクを作成しました';

  @override
  String get pluginsTooLargeShareFile => '内容が多いためファイルで共有します';

  @override
  String get pluginsGenerateLink => 'リンクを作成';

  @override
  String get pluginsGitHubToken => 'GitHub トークン';

  @override
  String get pluginsGistPermissionNeeded => 'gist 権限が必要です';

  @override
  String get pluginsGenerateGistLink => 'Gist リンクを作成';

  @override
  String get pluginsShareQrCode => '共有コードの QR コード';

  @override
  String pluginsUpdateCurrentWarning(String to) {
    return '更新時は現在のバージョンをアンインストールしてから $to をインストールします。\n\nインストールに失敗した場合、プラグインは削除されるため手動で再インストールが必要です。';
  }

  @override
  String pluginsUpdateVersionWarning(String from, String to) {
    return '更新時は $from をアンインストールしてから $to をインストールします。\n\nインストールに失敗した場合、プラグインは削除されるため手動で再インストールが必要です。';
  }

  @override
  String pluginsUninstalledRestartLocal(String title) {
    return '「$title」をアンインストールしました。エンジンを再起動すると完全に削除されます';
  }

  @override
  String pluginsUninstalledRestartRemote(String title, String host) {
    return '「$title」をアンインストールしました。$host の DSH を再起動すると完全に削除されます';
  }

  @override
  String get pluginsEnableFailed => '有効にできませんでした';

  @override
  String get pluginsDisableFailed => '無効にできませんでした';

  @override
  String get pluginsEnabledRestartLocal => '有効にしました。エンジンを再起動すると反映されます';

  @override
  String pluginsEnabledRestartRemote(String host) {
    return '有効にしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String get pluginsDisabledRestartLocal => '無効にしました。エンジンを再起動すると反映されます';

  @override
  String pluginsDisabledRestartRemote(String host) {
    return '無効にしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsRelayCommandInstruction(String host) {
    return 'DSH Remote 中継経由ではオン／オフのみ対応しています。$host のターミナルで次を実行してください：';
  }

  @override
  String get pluginsPermissionLocalThirdParty =>
      'プラグインはワークスペースのサンドボックス外で DSH と同じ権限で動作し、ファイルの読み書き、コマンド実行、APIキーおよび許可済みスマホストレージへのアクセスが可能です。\nサードパーティ製であり、DSH 公式による審査は行われていません。';

  @override
  String get pluginsPermissionLocalTrusted =>
      'プラグインはワークスペースのサンドボックス外で DSH と同じ権限で動作し、ファイルの読み書き、コマンド実行、APIキーおよび許可済みスマホストレージへのアクセスが可能です。\n信頼できるプラグインのみインストールしてください。';

  @override
  String get pluginsPermissionRemoteThirdParty =>
      'プラグインはワークスペースのサンドボックス外で DSH と同じ権限で動作し、ファイルの読み書き、コマンド実行、APIキーへのアクセスが可能です。\nサードパーティ製であり、DSH 公式による審査は行われていません。';

  @override
  String get pluginsPermissionRemoteTrusted =>
      'プラグインはワークスペースのサンドボックス外で DSH と同じ権限で動作し、ファイルの読み書き、コマンド実行、APIキーへのアクセスが可能です。\n信頼できるプラグインのみインストールしてください。';

  @override
  String pluginsSelectedQrCount(int count) {
    return '$count件選択済み · QR コード作成可';
  }

  @override
  String pluginsSelectedFileCount(int count) {
    return '$count件選択済み · ファイルで共有';
  }

  @override
  String get pluginsListSeparator => '、';

  @override
  String pluginsActionFailure(String action, String reason) {
    return '$action：$reason';
  }

  @override
  String pluginsInventorySemantics(String title, String status) {
    return '$title、$status';
  }

  @override
  String pluginsSettingsChanges(String shown, int count) {
    return '$shown ほか $count件';
  }

  @override
  String get pluginsLoadStatus => '読み込み状態';

  @override
  String get pluginsLoadPartial => '一部稼働中';

  @override
  String get pluginsLoadFailed => '読み込み失敗';

  @override
  String get pluginsLoadNotReady => '未準備';

  @override
  String get pluginsLoadMetadata => 'メタデータ診断';

  @override
  String pluginsLoadRunningCount(int running, int total) {
    return '$running / $total個のコンポーネントが稼働中';
  }

  @override
  String get pluginsLoadUnreported => '未報告';

  @override
  String get pluginsLoadNoRuntimeDetail => 'ホストからランタイムエラーの詳細が返されませんでした。エンジンログをご確認ください。';

  @override
  String get pluginsLoadRemoteLogs => 'このホストのエンジンログをご確認ください。';

  @override
  String get pluginsWorkshopNeedHostForPlugins => 'プラグインをインストールできるホストに接続してください';

  @override
  String get connectorsTitle => 'コネクタと MCP';

  @override
  String get connectorsEntrySubtitle => '公式コネクタのアカウントとホスト上の MCP サーバー';

  @override
  String get connectorsHint => 'Feishu や DingTalk などの公式コネクタと、ホスト上で稼働する MCP サーバーを管理します。コネクタを開いてアカウントにログインしてください。';

  @override
  String get connectorsAccounts => 'アカウント';

  @override
  String get connectorsServers => 'MCP サーバー';

  @override
  String get connectorsEmpty => 'コネクタや MCP サーバーはまだありません';

  @override
  String get connectorsEmptyHint => 'プラグインで Feishu・DingTalk・Notion などの公式コネクタを有効にするか、ホスト設定に MCP サーバーを追加してください';

  @override
  String get connectorsFailed => '完了できませんでした。もう一度お試しください';

  @override
  String get connectorsActions => 'その他の操作';

  @override
  String get connectorsProbe => '接続テスト';

  @override
  String get connectorsRestart => '再起動';

  @override
  String get connectorsStateConnected => '接続済み';

  @override
  String get connectorsStateConnecting => '接続中';

  @override
  String get connectorsStateAuthorize => '認可が必要';

  @override
  String get connectorsStateFailed => 'エラー';

  @override
  String get connectorsStateStopped => '停止中';

  @override
  String get connectorsRemoved => '設定から削除されました（クリーンアップ未完了）';

  @override
  String connectorsProbeOk(int ms) {
    return '接続成功（$ms ms）';
  }

  @override
  String get connectorsProbeFailed => '接続できませんでした';

  @override
  String connectorsTools(int count) {
    return '$count個のツールを提供';
  }

  @override
  String get connectorsToolsTruncated => 'ツールが多すぎるため一部のみ表示しています';

  @override
  String connectorsStateTools(int count) {
    return '接続済み · $count個のツール';
  }

  @override
  String get connectorsStateCredentials => '認証情報が不足しています';

  @override
  String get plugslotsSurfaceComposerTools => 'プラスパネル';

  @override
  String get plugslotsSurfaceSessionActions => 'チャット操作';

  @override
  String get plugslotsSurfaceTurnNote => 'ターン末尾メモ';

  @override
  String get plugslotsSurfaceComposerActions => '入力欄ボタン';

  @override
  String get plugslotsSurfaceMessageActions => 'メッセージメニュー';

  @override
  String get plugslotsSurfaceComposerStrip => 'ステータスバー';

  @override
  String get plugslotsSurfacePanel => 'パネル';

  @override
  String get plugslotsNativeUi => 'ネイティブ UI';

  @override
  String plugslotsIssueCount(int count) {
    return '$count件の問題';
  }

  @override
  String get plugslotsAllGood => '正常';

  @override
  String plugslotsViewSize(String size) {
    return 'ビュー $size';
  }

  @override
  String plugslotsInvokeMs(int ms) {
    return '応答 $ms ms';
  }

  @override
  String get plugslotsLastView => '最新のビュー';

  @override
  String get plugslotsLastInvoke => '最新の応答';

  @override
  String get plugslotsProblems => '問題';

  @override
  String get plugslotsNoProblems => '問題なし';

  @override
  String plugslotsWantsDraft(String plugin) {
    return '「$plugin」が入力欄の読み取りを求めています';
  }

  @override
  String plugslotsWantsClipboard(String plugin) {
    return '「$plugin」がクリップボードの読み取りを求めています';
  }

  @override
  String plugslotsWantsBoth(String plugin) {
    return '「$plugin」が入力欄とクリップボードの読み取りを求めています';
  }

  @override
  String get plugslotsWantsWhen => 'タップしたときのみ読み取ります';

  @override
  String get plugslotsAllow => '許可';

  @override
  String plugslotsNoResponse(String plugin) {
    return '「$plugin」から応答がありません';
  }

  @override
  String plugslotsFailed(String plugin) {
    return '「$plugin」でエラーが発生しました';
  }

  @override
  String get plugslotsNeedsChat => '先にチャットを開いてください';

  @override
  String plugslotsFromPlugin(String plugin) {
    return '「$plugin」より';
  }

  @override
  String get plugslotsPanelOffline => 'プラグインに接続できません';

  @override
  String plugslotsIssueTrimmed(int max) {
    return '$max文字を超えたため省略されました';
  }

  @override
  String get plugslotsIssueNewerProtocol => 'アプリの更新が必要です';

  @override
  String plugslotsIssueUnknownEffect(String name) {
    return '未対応の効果「$name」です';
  }

  @override
  String get plugslotsIssueLate => 'タップから 3秒以上経って返されたため無視されました';

  @override
  String get plugslotsIssueHttps => 'https リンクのみ対応しています';

  @override
  String plugslotsIssueUnknownPage(String page) {
    return '「$page」というページは存在しません';
  }

  @override
  String get plugslotsIssueThrottled => '通知の頻度が高すぎるためスキップされました';

  @override
  String get plugslotsIssueMissing => '必須項目が不足しています';

  @override
  String get plugslotsIssueDuplicate => 'id が重複しているためスキップされました';

  @override
  String plugslotsWantsMessage(String plugin) {
    return '「$plugin」がこの返信の読み取りを求めています';
  }

  @override
  String get plugslotsCodeInvalidManifest => 'マニフェストが無効なため、ネイティブ機能は無効化されました';

  @override
  String get plugslotsCodeInvalidField => '書式が不正なためスキップされました';

  @override
  String get plugslotsCodeUnknownField => '不明なフィールドは無視されました';

  @override
  String get plugslotsCodeUnknownSurface => 'このスロットはまだ未対応のため無視されました';

  @override
  String get plugslotsCodeTooMany => '上限を超えた分は非表示になります';

  @override
  String get plugslotsCodeTooLong => '文字数が長すぎるため省略されました';

  @override
  String get plugslotsCodeNoHandler => 'プラグインが未対応のため一時非表示にしています';

  @override
  String get plugslotsCodeUndeclared => 'マニフェストに未宣言の項目が登録されたため無視されました';

  @override
  String get plugslotsCodeViewFile => 'ビューファイルを読み込めませんでした';

  @override
  String get plugslotsCodeBadEffect => 'アクションの書式が不正なためスキップされました';

  @override
  String plugslotsCodeViolation(int count) {
    return '$count回エラーが発生しました';
  }

  @override
  String get plugslotsCodeDegraded => 'エラーが多すぎるため、次回起動まで無効化されました';

  @override
  String get plugslotsCodeTimeout => 'プラグインの応答がタイムアウトしました';

  @override
  String get plugslotsCodeRateLimited => 'タップの間隔が短すぎます';

  @override
  String get plugslotsCodeNotFound => 'プラグインが無効または見つかりません';

  @override
  String get plugslotsCodePluginError => 'プラグインでエラーが発生しました';

  @override
  String get plugslotsCodeInvalidView => 'ビューが無効です';

  @override
  String get plugslotsCodeLimit => '購読数が上限を超えています';

  @override
  String get plugslotsCodeOther => 'その他の問題';

  @override
  String get plugslotsCodeUnknownEffect => '未対応のアクションのためスキップされました';

  @override
  String get plugslotsNotDone => '未完了';

  @override
  String get plugslotsWorking => '実行中';

  @override
  String get plugslotsTapToCancel => 'タップでキャンセル';

  @override
  String get plugslotsCodeTooManyPending => '未完了の処理が 2件残っています';

  @override
  String get plugslotsCodeNoStream => '接続が切れました';

  @override
  String plugslotsVoiceAsk(String plugin) {
    return '「$plugin」に発話の検知を許可しますか？';
  }

  @override
  String get plugslotsVoiceWhen => '読み上げ中に話し始めると自動で停止します。音声は端末内でのみ判定され、保存や送信はされません';

  @override
  String get plugslotsVoiceDeny => '許可しない';

  @override
  String get plugslotsVoiceSwitch => '発話を検知';

  @override
  String get plugslotsPickerUnavailable => 'この端末ではファイル選択に対応していません';

  @override
  String get plugslotsPickerBusy => '現在のファイル選択を先に完了してください';

  @override
  String plugslotsPickerLimit(int count) {
    return '最大 $countファイル、1件あたり 8 MiB、合計 16 MiB まで';
  }

  @override
  String get plugslotsPickerFailed => 'ファイルをプラグインに渡せませんでした。もう一度お試しください';

  @override
  String get plugslotsWebPlacesTitle => 'Web 版インターフェース';

  @override
  String get plugslotsPlaceBesideComposer => '入力欄の横';

  @override
  String get plugslotsPlaceHeader => 'チャット上部バー';

  @override
  String get plugslotsPlaceMessages => 'メッセージ内';

  @override
  String get plugslotsPlaceOverlay => 'オーバーレイ';

  @override
  String get plugslotsPlaceSidebar => 'サイドバー';

  @override
  String get plugslotsPlaceRightbar => '右サイドバー';

  @override
  String get plugslotsPlaceFiles => 'ファイルプレビュー';

  @override
  String get plugslotsPlaceSettings => '設定';

  @override
  String get plugslotsPlacePlugins => 'プラグイン画面';

  @override
  String get plugslotsPlaceNewChat => '新しいチャット画面';

  @override
  String get plugslotsPlaceElsewhere => 'その他の場所';

  @override
  String get plugslotsPlaceUnknown => '独自の Web 画面';

  @override
  String get plugslotsChatEntry => 'プラグイン';

  @override
  String plugslotsChatWebFrom(String names) {
    return 'Web プラグイン · $names';
  }

  @override
  String get plugViewInvalid => 'プラグインビューにエラーがあります';

  @override
  String get plugViewEmpty => 'データがありません';

  @override
  String get plugViewImageUnavailable => '画像を表示できません';

  @override
  String get plugViewUnavailableList => 'リストを表示できません';

  @override
  String get plugViewUnavailableKeyValue => '詳細情報を表示できません';

  @override
  String get plugViewUnavailableProgress => '進捗を表示できません';

  @override
  String get plugViewUnavailableTable => 'テーブルを表示できません';

  @override
  String get plugViewUnavailableActions => 'ボタンを表示できません';

  @override
  String plugViewFrom(String name) {
    return '$name より';
  }

  @override
  String plugViewUnknownTone(String value) {
    return '不明な tone $value は無視されました（使用可能：good, warn, bad, info, muted）';
  }

  @override
  String plugViewBadActionId(String value) {
    return 'アクション id $value が不正なため、この要素はタップできません';
  }

  @override
  String plugViewBadAction(String shape) {
    return 'アクションは id 文字列または $shape である必要があります（無視されました）';
  }

  @override
  String plugViewArgsLimit(int limit) {
    return 'アクション引数が上限（$limit バイト）を超えたため無視されました';
  }

  @override
  String plugViewUnknownIcon(String value) {
    return '不明なアイコン $value のためデフォルトアイコンを表示します';
  }

  @override
  String plugViewExpectedItems(String shape) {
    return '各要素が $shape の配列である必要があります';
  }

  @override
  String plugViewSkippedItem(String shape) {
    return '$shape である必要があるため、この項目をスキップしました';
  }

  @override
  String get plugViewBadMax => 'max は 0 より大きい数値である必要があります（100 として扱います）';

  @override
  String plugViewColumnLimit(int first, int second) {
    return '$first列あり、上限の $second列を超えています';
  }

  @override
  String plugViewFirstColumns(int limit) {
    return '先頭 $limit列のみ表示します';
  }

  @override
  String plugViewFirstRows(int limit) {
    return '先頭 $limit行のみ表示します';
  }

  @override
  String get plugViewOnePrimary => '1つのビューにプライマリボタンは1つまでです。通常ボタンとして表示します';

  @override
  String get plugViewBadImageSource => '画像はプラグインリソース asset:<パス>（png・jpg・webp・gif）または data:image/… のみ対応しています';

  @override
  String get plugViewBadAspect => 'aspect は 0.25〜4 の数値である必要があります（無視されました）';

  @override
  String plugViewImageTooLarge(int limit) {
    return 'data: 画像が上限（$limit バイト）を超えています';
  }

  @override
  String get plugViewImageDecode => '画像をデコードできません（PNG・JPEG・WebP・GIF のみ対応）';

  @override
  String get plugViewImagePixels => '画像サイズが上限を超えています（1辺 4096 ピクセル、合計 400万ピクセルまで）';

  @override
  String plugViewTooDeep(int limit) {
    return 'JSON のネストが上限（$limit階層）を超えています';
  }

  @override
  String get plugViewV2Content => 'プラグインコンテンツ';

  @override
  String plugViewVersionFallback(String version) {
    return 'ビューバージョン $version には未対応のため、互換表示を使用します';
  }

  @override
  String plugViewStyleInvalid(String values) {
    return 'スタイルが無効です（対応値：$values）';
  }

  @override
  String get plugViewStyleReserved => 'このスタイルはアプリ予約済みのため無視されました';

  @override
  String get plugViewStyleContainerOnly => 'このスタイルは stack と row でのみ使用できます';

  @override
  String get plugViewStyleTextOnly => 'このスタイルは text・metric・callout でのみ使用できます';

  @override
  String plugViewContrastAdjusted(String mode, String before, String after, String minimum) {
    return '$mode：$before を $after に補正しました（コントラスト比 $minimum:1 以上）';
  }

  @override
  String get plugViewRichLimit => 'リッチテキストが上限を超えたため省略されました';

  @override
  String plugViewBadTrend(int max) {
    return 'trend には 2〜$max個の数値（null 可）が必要です（無視されました）';
  }

  @override
  String plugViewGalleryPicture(int index) {
    return '$index枚目';
  }

  @override
  String get pullRequestRowTitle => 'PR';

  @override
  String get pullRequestDraft => 'ドラフト';

  @override
  String get pullRequestMerged => 'マージ済み';

  @override
  String get pullRequestClosed => 'クローズ済み';

  @override
  String get pullRequestOpen => 'オープン';

  @override
  String pullRequestChecksShort(int passed, int total) {
    return 'CI $passed/$total';
  }

  @override
  String get pullRequestConflicts => '競合あり';

  @override
  String get pullRequestChangesRequested => '修正要求あり';

  @override
  String get pullRequestApproved => '承認済み';

  @override
  String get pullRequestReviewRequired => 'レビュー待ち';

  @override
  String get pullRequestNoAccessValue => 'アクセス権なし';

  @override
  String get pullRequestRateLimitedValue => 'GitHub制限中';

  @override
  String get pullRequestCiFailing => '失敗したチェックあり';

  @override
  String get pullRequestCiRunning => 'チェック実行中';

  @override
  String get pullRequestCiPassing => 'すべてのチェックに合格';

  @override
  String get pullRequestCiCancelled => 'キャンセルされたチェックあり';

  @override
  String get pullRequestChecks => 'チェック';

  @override
  String pullRequestChecksFailed(int count) {
    return '$count件失敗';
  }

  @override
  String pullRequestChecksRunning(int count) {
    return '$count件実行中';
  }

  @override
  String pullRequestChecksPassed(int count) {
    return '$count件合格';
  }

  @override
  String pullRequestChecksCancelled(int count) {
    return '$count件キャンセル';
  }

  @override
  String pullRequestChecksSkipped(int count) {
    return '$count件スキップ';
  }

  @override
  String get pullRequestChecksNone => 'このコミットにチェックはありません';

  @override
  String get pullRequestChecksTruncated => '最初の100件のみ表示しています';

  @override
  String pullRequestChecksShowRest(int count) {
    return '残り$count件を表示';
  }

  @override
  String get pullRequestChecksHideRest => '折りたたむ';

  @override
  String get pullRequestReview => 'レビュー';

  @override
  String get pullRequestReviewNone => 'まだレビューはありません';

  @override
  String get pullRequestReviewWaiting => 'レビュー待ち';

  @override
  String get pullRequestMerge => 'マージ可否';

  @override
  String get pullRequestMergeReady => 'マージ可能';

  @override
  String get pullRequestMergeConflicts => '競合があるため先に解消してください';

  @override
  String get pullRequestMergeBlocked => 'ブランチ保護によりブロックされています';

  @override
  String pullRequestMergeBehind(String base) {
    return '$baseより遅れています';
  }

  @override
  String get pullRequestMergeUnknown => 'GitHubが確認中';

  @override
  String get pullRequestOpenOnGitHub => 'GitHubで開く';

  @override
  String get pullRequestOpenFailed => 'ブラウザを開けませんでした';

  @override
  String get pullRequestRefresh => '更新';

  @override
  String get pullRequestStale => '現在GitHubに接続できません。以下は前回取得した結果です。';

  @override
  String pullRequestRateLimited(String time) {
    return '未ログイン時、GitHubは同一ネットワークあたり1時間60回までに制限されます（$timeに回復）。ログインすると1時間5000回になります。';
  }

  @override
  String get readListUpdating => '更新中 · 前回の結果';

  @override
  String get readListOffline => 'オフライン · 前回の結果';

  @override
  String get readListFailed => '未更新 · 前回の結果';

  @override
  String get remoteDshMode => 'インスタンス管理';

  @override
  String get remoteManaged => 'マネージド DSH';

  @override
  String get remoteAttachOnly => '既存 DSH';

  @override
  String get remoteAgentsOnly => 'Agent のみ';

  @override
  String get remoteManagedHelp => 'アプリ管理の DSH を自動起動または再利用します。再利用できない既存インスタンスを自動で置き換えることはありません。';

  @override
  String get remoteAttachOnlyHelp => 'リモートの 127.0.0.1 の指定ポートへ転送のみ行い、DSH の起動・停止・再起動は行いません。';

  @override
  String get remoteAgentsOnlyConnected => 'SSH 接続済み（Agent のみ）';

  @override
  String get remoteDshPort => 'リモート DSH ポート';

  @override
  String get remoteDshToken => 'DSH ログイントークン';

  @override
  String get remoteDshTokenHelp => '既存インスタンスの起動リンクに含まれる token を入力してください。この端末の安全な領域にのみ保存されます。';

  @override
  String get remoteAttachWorkingDirectoryHelp => '既存インスタンスではディレクトリを自動検出しません。リモートの絶対パスを入力してください（空欄時は DSH のデフォルト）。';

  @override
  String get remoteSshCompression => 'SSH 圧縮';

  @override
  String get remoteSshCompressionHelp => 'デフォルトでオンです。認証後に圧縮をネゴシエーションし、サーバー非対応時は自動で非圧縮にフォールバックします。';

  @override
  String get remoteRestartManaged => 'マネージド DSH を再起動';

  @override
  String get remoteRestartManagedWarning =>
      'アプリが記録しているリモート DSH を停止して再起動します。他のクライアントや進行中のチャットが中断される場合があります。\n\n誰も使用していないことを確認してから続行してください。通常の接続テストでは実行されません。';

  @override
  String get remoteErrSharedInstance =>
      'リモートのマネージド DSH が稼働中ですが、起動コマンドが異なるか起動ログが不足しています。\n\n共有利用を保護するため自動再起動しませんでした。設定を確認するか、「接続のみ」に切り替えるか、「ホストを編集」から手動で「マネージド DSH を再起動」を選んでください。';

  @override
  String get remoteErrAttachSettings => '有効なリモート DSH ポートとログイントークンを入力してください';

  @override
  String get remoteDshAttached => '既存の DSH に接続しました';

  @override
  String get remoteConnectionSettings => '接続設定';

  @override
  String get remoteAutoConnectOnStartup => '前回使用したホストに自動接続';

  @override
  String get remoteAutoConnectOnStartupHint => 'オフ時はこの端末のローカルから開始します';

  @override
  String get remoteStepConnect => 'サーバーに接続';

  @override
  String get remoteStepVerifyHostKey => 'ホストのフィンガープリントを検証';

  @override
  String get remoteStepStartDsh => 'DSH を起動';

  @override
  String get remoteStepTunnel => 'トンネルを確立';

  @override
  String get remoteConnecting => '接続中';

  @override
  String get remoteConnected => '接続済み';

  @override
  String get remoteReconnecting => '再接続中';

  @override
  String remoteReconnectAttempt(int count) {
    return '再接続中 · $count回目';
  }

  @override
  String get remoteErrInvalidServer => 'サーバーアドレスが無効です';

  @override
  String get remoteErrEmailPassword => 'メールアドレスまたはパスワードが正しくありません';

  @override
  String get remoteErrHostNotInAccount => 'このアカウントにこのホストが見つかりません';

  @override
  String get remoteHostFallback => 'このホスト';

  @override
  String get remoteErrHostOffline => 'ホストは現在オフラインです';

  @override
  String remoteErrHostRemoved(String name) {
    return '$name はあなたの DSH Remote アカウントから削除されています';
  }

  @override
  String get remoteErrRelaySignInExpired => 'DSH Remote のログインが期限切れです';

  @override
  String get remoteErrIdentityKeyChanged => 'ホストの身元キーが前回と一致しません';

  @override
  String get remoteErrIdentityUnconfirmed => 'ホストの身元フィンガープリントが未確認です';

  @override
  String get remoteErrConnectionReplaced => 'リモート接続が別の接続に置き換わりました';

  @override
  String get remoteErrHostRejected => 'ホストにより接続が拒否されました';

  @override
  String get remoteErrHostNotOwned => 'このホストはあなたの DSH Remote アカウントに紐付いていません';

  @override
  String get remoteErrUpdateNeeded => 'バージョンが一致しません。DSH Go とホストの Remote プラグインを更新してください';

  @override
  String get remoteErrVersionIncompatible => 'ホスト上の DSH または Remote プラグインの更新が必要です';

  @override
  String get remoteErrSignInTimeout => 'ログインがタイムアウトしました';

  @override
  String get remoteSignInCancelled => 'ログインをキャンセルしました';

  @override
  String get remoteErrBrowserSignInUnsupported => 'サーバーがブラウザログインに対応していません';

  @override
  String get remoteErrTooManyRequests => 'リクエストが多すぎます';

  @override
  String get remoteErrHostUnreachable => 'リモートホストに接続できませんでした';

  @override
  String get remoteErrRemoteConnection => 'リモート接続に失敗しました';

  @override
  String get remoteOnline => 'オンライン';

  @override
  String get remoteOffline => 'オフライン';

  @override
  String get remoteUnavailable => '一時利用不可';

  @override
  String get remoteErrHostNotFound => 'ホストが見つかりません';

  @override
  String get remoteConnectionStopped => 'リモート接続を停止しました';

  @override
  String remoteBootstrapReusePort(int port) {
    return '稼働中の DSH を再利用します（ポート $port）';
  }

  @override
  String get remoteBootstrapStarting => 'リモートで DSH を起動中…';

  @override
  String remoteErrCommandNotFound(String command) {
    return 'リモートに「$command」が見つかりません';
  }

  @override
  String get remoteErrDshMissing => 'ホストに dsh がインストールされていません。インストールしてから再試行するか、起動コマンドにフルパスを入力してください';

  @override
  String get remoteStartCommandExample => '起動コマンドの例：~/.nvm/versions/node/v22.0.0/bin/dsh web';

  @override
  String get remoteErrDshStartTimeout => 'リモート DSH の起動がタイムアウトしました';

  @override
  String get remoteErrDshExited => 'リモート DSH が起動直後に終了しました';

  @override
  String get remoteErrDshStart => 'リモートで DSH を起動できませんでした';

  @override
  String remoteExitCode(int code) {
    return '終了コード $code';
  }

  @override
  String get remoteErrNoShell => 'ホストに利用可能な sh がありません。Windows ホストには先に Git for Windows をインストールしてください';

  @override
  String get remoteErrFingerprintChanged => 'ホストのフィンガープリントが前回と異なるため切断しました';

  @override
  String get remoteErrFingerprintUnconfirmed => 'ホストのフィンガープリントが未確認です';

  @override
  String get remoteHostTrustCancelled => 'ホストの信頼確認をキャンセルしました';

  @override
  String get remoteCheckingDsh => 'リモートの DSH を確認中…';

  @override
  String get remoteErrDshPort => 'リモート DSH ポートに接続できません';

  @override
  String get remoteDshReused => 'リモートで稼働中の DSH を再利用しました';

  @override
  String get remoteDshStarted => 'リモートで DSH を起動しました';

  @override
  String get remoteErrDshTokenRejected =>
      'リモート DSH がログイントークンを拒否したため、自動再起動しませんでした。トークンを確認するか、「ホストを編集」からマネージドインスタンスを手動で再起動してください';

  @override
  String get remoteErrDshSignIn => 'リモート DSH にログインできませんでした';

  @override
  String get remoteErrDshTunnel => 'トンネル経由で DSH に接続できませんでした';

  @override
  String get remoteErrDshSignInExpired => 'リモート DSH のログインが期限切れです';

  @override
  String get remoteErrDshStopped => 'リモート DSH が停止しました';

  @override
  String get remoteErrSshDisconnected => 'SSH 接続が切れました';

  @override
  String get remoteErrSshUnresponsive => 'SSH 接続から応答がありません';

  @override
  String remoteRetryCount(int count) {
    return '$count回再試行済み';
  }

  @override
  String get remoteErrSshNetworkChanged => 'ネットワーク切り替えにより SSH 接続が切れました';

  @override
  String get remoteErrReadFingerprint => 'ホストのフィンガープリントを読み取れませんでした';

  @override
  String get remoteErrNoFingerprint => 'サーバーからホストのフィンガープリントが提供されませんでした';

  @override
  String get remoteErrPasswordMissing => 'パスワードを入力してください';

  @override
  String remoteErrAddressUnresponsive(String host, int port) {
    return '$host:$port から応答がありません';
  }

  @override
  String get remoteErrPrivateKeyMissing => '秘密鍵を入力してください';

  @override
  String get remoteErrKeyNeedsPassword => 'この秘密鍵にはパスフレーズが必要です';

  @override
  String get remoteErrKeyPassword => '秘密鍵のパスフレーズが正しくありません';

  @override
  String get remoteErrKeyUnreadable => '秘密鍵を読み込めませんでした';

  @override
  String remotePrivateKeyFormats(String error) {
    return 'OpenSSH および PEM 形式の Ed25519・RSA・ECDSA 秘密鍵に対応しています。\n$error';
  }

  @override
  String remoteErrAddressRejected(String address) {
    return '$address に接続を拒否されました';
  }

  @override
  String remoteErrSshHostNotFound(String host) {
    return 'ホスト $host が見つかりません';
  }

  @override
  String remoteErrSshAddressUnresponsive(String address) {
    return '$address から応答がありません';
  }

  @override
  String get remoteErrUsernamePassword => 'ユーザー名またはパスワードが正しくありません';

  @override
  String get remoteErrPrivateKeyRejected => 'サーバーがこの秘密鍵を受け入れませんでした';

  @override
  String remoteAuthorizedKeysHelp(String username, String error) {
    return '公開鍵が $username の ~/.ssh/authorized_keys に登録されているか確認してください。\n$error';
  }

  @override
  String get remoteErrFingerprintUntrusted => 'ホストのフィンガープリントが信頼されていません';

  @override
  String get remoteErrSshHandshakeTimeout => 'SSH ハンドシェイクがタイムアウトしました';

  @override
  String get remoteErrSshInterrupted => 'SSH 接続が中断されました';

  @override
  String get remoteErrSshConnection => 'SSH 接続に失敗しました';

  @override
  String get remoteErrCommandTimeout => 'リモートコマンドがタイムアウトしました';

  @override
  String get remoteHostedErrNetwork => '共有サービスに接続できません。ネットワークを確認して再試行してください';

  @override
  String get remoteHostedErrTooLarge => 'チャットが大きすぎるためリンクを作成できません';

  @override
  String get remoteHostedErrRateLimited => '共有の頻度が高すぎます。しばらくしてからお試しください';

  @override
  String get remoteHostedErrCreate => 'リンクを作成できませんでした';

  @override
  String get remoteHostedErrUnavailable => '共有サービスは一時的に利用できません。しばらくしてからお試しください';

  @override
  String get remoteHostedErrGone => 'リンクの有効期限が切れたか、削除されています';

  @override
  String get remoteHostedErrForbidden => 'このリンクを削除する権限がありません';

  @override
  String get remoteHostedErrBroken => 'リンクが不完全または破損しています';

  @override
  String get remoteChat => 'チャット';

  @override
  String get remoteHostedTtlWeek => '7日間';

  @override
  String get remoteHostedTtlMonth => '30日間';

  @override
  String get remoteHostedTtlForever => '無期限';

  @override
  String get remoteReopenBrowser => 'ブラウザをもう一度開く';

  @override
  String get remoteRestoreDefault => 'デフォルトに戻す';

  @override
  String get remoteLinkCopied => 'リンクをコピーしました';

  @override
  String get remoteForumJustNow => 'たった今';

  @override
  String remoteForumMinutesAgo(int count) {
    return '$count分前';
  }

  @override
  String remoteForumHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String remoteForumDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String get remoteHostKeyTrustTitle => 'このホストを信頼しますか？';

  @override
  String remoteHostKeyFirstConnection(String name, String address) {
    return '「$name」（$address）への初回接続です。フィンガープリントを照合してご自身のホストか確認してください。';
  }

  @override
  String get remoteHostKeyTrustConnect => '信頼して接続';

  @override
  String get remoteHostKeyChangedTitle => '身元フィンガープリントが変更されました';

  @override
  String remoteRelayKeyChangedBody(String name) {
    return '「$name」の身元キーが変わっています。\n\nホストで Remote プラグインを再インストールしたことが確実な場合のみ続行してください。そうでなければなりすましの恐れがあります。';
  }

  @override
  String remoteRelayKeyFirstBody(String name) {
    return '「$name」への初回接続です。ホストの Remote プラグインに表示されたフィンガープリントと一致することを確認してから続行してください。';
  }

  @override
  String get remoteHostKeyChangeWarning => '今後フィンガープリントが変化した場合、アプリは接続を拒否します。';

  @override
  String get remoteHostKeyTrustAgain => '再度信頼する';

  @override
  String get remoteHostKeyReading => 'ホストのフィンガープリントを読み取り中…';

  @override
  String remoteHostSwitcherSemantics(String name, String status) {
    return '現在のホスト：$name、$status。ホストを切り替え';
  }

  @override
  String get remoteSwitchHost => 'ホストを切り替え';

  @override
  String get remoteRemoteLabel => 'リモート';

  @override
  String remoteRemotePlatform(String platform) {
    return 'リモート · $platform';
  }

  @override
  String get remoteConnectComputer => 'パソコンやサーバーに接続';

  @override
  String get remoteManageHosts => 'リモートホストを管理';

  @override
  String get remoteConnectionMethods => 'SSH または DSH Remote 経由';

  @override
  String get remoteRelayLoginRequired => 'サーバーアドレス、メールアドレス、パスワードを入力してください';

  @override
  String get remoteErrSignIn => 'ログインできませんでした';

  @override
  String get remoteSelfHostedServer => 'セルフホストサーバー';

  @override
  String get remoteSelfHostedSignInHelp => 'サーバーアドレスを入力してメールアドレスとパスワードでログインするか、先にそのサーバーへ切り替えて他のログイン方法を選べます。';

  @override
  String get remoteUseServer => 'このサーバーを使用';

  @override
  String get remoteServerAddress => 'サーバーアドレス';

  @override
  String get remoteEmail => 'メールアドレス';

  @override
  String get remotePassword => 'パスワード';

  @override
  String get remoteRestoreServer => 'デフォルトサーバー dsh.r2049.cn に戻す';

  @override
  String get remoteConsole => 'リモートコンソール';

  @override
  String get remoteHostsIntro => 'パソコンやサーバー上の DSH をスマホからそのまま使えます';

  @override
  String get remoteSshHosts => 'SSH ホスト';

  @override
  String get remoteSshRequirements => 'ホストで SSH が有効なら利用可能。エージェントのみ（DSH 不要）またはフル DSH に対応';

  @override
  String get remoteAddSshHost => 'SSH ホストを追加';

  @override
  String get remoteSshDirect => 'サードパーティサーバーを経由しない';

  @override
  String get remoteWebConsole => 'Web リモートコンソール';

  @override
  String get remoteWebConsoleProvider => 'dsh.r2049.cn · サードパーティページ';

  @override
  String remoteActiveHost(String name) {
    return '「$name」を使用中';
  }

  @override
  String get remoteSwitchToPhone => 'ローカルに戻す';

  @override
  String get remoteSignInAgain => '再ログイン';

  @override
  String get remoteHostSettings => 'ホスト設定';

  @override
  String get remoteReconnect => '再接続';

  @override
  String get remoteReconnectingEllipsis => '再接続中…';

  @override
  String remoteReconnectReason(String reason) {
    return '再接続中 · $reason';
  }

  @override
  String get remoteConnectedEncrypted => '接続済み · エンドツーエンド暗号化';

  @override
  String remoteConnectedVia(String path) {
    return '接続済み · $path · エンドツーエンド暗号化';
  }

  @override
  String get remotePathDirect => '直接接続';

  @override
  String get remotePathTurn => 'TURN';

  @override
  String get remotePathRelay => 'Relay 中継';

  @override
  String remoteConnectedSsh(String address) {
    return '接続済み · SSH $address';
  }

  @override
  String get remoteErrRefreshHosts => 'ホスト一覧を更新できませんでした';

  @override
  String remoteHostOfflineHint(String name) {
    return '「$name」はオフラインです。パソコンで DSH を起動してから再試行してください';
  }

  @override
  String get remoteRefreshHosts => 'ホスト一覧を更新';

  @override
  String get remoteSignOut => 'ログアウト';

  @override
  String get remoteErrHostsRetry => 'ホスト一覧を取得できませんでした · タップで再試行';

  @override
  String get remoteNoHosts => 'ホストはまだありません';

  @override
  String get remoteRelaySetupHelp => 'ホストの DSH に Remote プラグインをインストールしてログインしてください';

  @override
  String get remoteRelaySignOutTitle => 'DSH Remote からログアウトしますか？';

  @override
  String get remoteRelaySignOutBody => 'このスマホをアカウントから解除します。ホスト上の DSH とチャットには影響せず、いつでも再ログインできます。';

  @override
  String get remoteRelaySignInTitle => 'DSH Remote にログイン';

  @override
  String get remoteRelaySignInHelp => 'DSH Remote アカウントで複数パソコンをネットワーク越しに同期（任意）';

  @override
  String get remoteBrowserSignIn => 'ブラウザでログイン';

  @override
  String remoteSignInWithProvider(String provider) {
    return '$provider でログイン';
  }

  @override
  String get remoteComingSoon => '近日対応';

  @override
  String get remoteSelfHostedEmailSignIn => 'セルフホストサーバー · メールログイン';

  @override
  String get remoteBrowserSignInPending => 'ブラウザでログインを完了してください…';

  @override
  String get remoteCopySignInLink => 'ログインリンクをコピー';

  @override
  String get remoteSshAddressRequired => 'ホストアドレス（IP またはドメイン）を入力してください';

  @override
  String get remoteSshUsernameRequired => 'ログインユーザー名を入力してください';

  @override
  String get remoteSshPasswordRequired => 'SSH パスワードを入力するか、秘密鍵を使用してください';

  @override
  String get remoteSshKeyRequired => '秘密鍵（-----BEGIN から始まる全文）を貼り付けてください';

  @override
  String get remoteHostKeyResetTitle => 'ホストのフィンガープリントをリセットしますか？';

  @override
  String get remoteHostKeyResetBody => 'ホストを再インストールまたは交換した場合のみ使用してください。次回接続時に再度フィンガープリントを確認します。';

  @override
  String get remoteReset => 'リセット';

  @override
  String remoteDeleteHostTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteDeleteHostBody => 'このホストの設定とスマホに保存されているパスワード・秘密鍵を削除します。ホスト上の DSH とチャットには影響しません。';

  @override
  String remoteErrReadKey(String error) {
    return '読み込めませんでした：$error';
  }

  @override
  String get remoteErrPublicKeyFile => '秘密鍵ファイルではありません。.pub の付いていないファイル（例：id_ed25519）を選んでください';

  @override
  String get remotePrivateKeyImported => '秘密鍵をインポートしました。元のファイルは削除して構いません';

  @override
  String get remoteEditHost => 'ホストを編集';

  @override
  String get remoteSshHostIntro => 'パソコンやサーバー上の DSH に接続';

  @override
  String get remoteHostBasicInfo => '基本情報';

  @override
  String get remoteHostNameHint => '例：パソコン、自宅の Mac';

  @override
  String get remoteHost => 'ホスト';

  @override
  String get remoteHostAddressHint => '192.168.1.20 または example.com';

  @override
  String get remoteUsername => 'ユーザー名';

  @override
  String get remotePort => 'ポート';

  @override
  String get remoteAuthentication => '認証方法';

  @override
  String get remotePasswordStorageHelp => 'この端末にのみ保存され、Android Keystore で暗号化されます';

  @override
  String get remoteKeyStorageHelp => 'この端末にのみ保存され、Android Keystore で暗号化されます。Ed25519・RSA・ECDSA に対応';

  @override
  String get remotePasswordStorageHelpIos => 'この端末にのみ保存され、システムのキーチェーンで暗号化されます';

  @override
  String get remoteKeyStorageHelpIos => 'この端末にのみ保存され、システムのキーチェーンで暗号化されます。Ed25519・RSA・ECDSA に対応';

  @override
  String get remotePrivateKey => '秘密鍵';

  @override
  String get remotePrivateKeySavedKeep => '秘密鍵を保存済み（空欄で維持）';

  @override
  String get remotePasswordSavedKeep => 'パスワードを保存済み（空欄で維持）';

  @override
  String get remotePassphraseSavedKeep => 'パスフレーズを保存済み（空欄で維持）';

  @override
  String get remoteAttachTokenSavedKeep => 'ログイントークンを保存済み（空欄で維持）';

  @override
  String get remoteShow => '表示';

  @override
  String get remoteImportKeyFile => 'ファイルからインポート';

  @override
  String get remotePrivateKeyPassword => '秘密鍵のパスフレーズ（任意）';

  @override
  String get remoteStartCommand => '起動コマンド';

  @override
  String get remoteStartCommandHelp => 'nvm でインストールした場合はフルパスを指定できます';

  @override
  String get remoteWorkingDirectory => '作業ディレクトリ（任意）';

  @override
  String get remoteWorkingDirectoryHelp => '新しいチャットのデフォルトフォルダ（~/ 対応）';

  @override
  String get remoteHostFingerprint => 'ホストのフィンガープリント';

  @override
  String get remoteHostKeyNotConfirmed => '未確認';

  @override
  String get remoteHostKeyFirstCheck => '初回接続時にフィンガープリントの確認を求めます';

  @override
  String get remoteDeleteHost => 'このホストを削除';

  @override
  String get remoteTesting => 'テスト中';

  @override
  String get remoteTestConnection => '接続テスト';

  @override
  String get remoteHostedUpdateRequired => 'このリンクを開くにはアプリの更新が必要です';

  @override
  String get remoteHostedCannotOpen => 'このリンクを開けません';

  @override
  String get remoteOpening => '開いています…';

  @override
  String get remoteHostedNeverExpires => '無期限';

  @override
  String get remoteHostedExpired => '期限切れ';

  @override
  String get remoteHostedExpiresToday => '本日まで有効';

  @override
  String get remoteHostedExpiresTomorrow => '明日まで有効';

  @override
  String remoteHostedExpiresOn(String date) {
    return '$date まで有効';
  }

  @override
  String get remoteHostedDeleteTitle => 'このリンクを削除しますか？';

  @override
  String remoteHostedDeleteBody(String title) {
    return '「$title」のリンクは直ちに無効になります';
  }

  @override
  String get remoteHostedLinkDeleted => 'リンクを削除しました';

  @override
  String get remoteUndo => '元に戻す';

  @override
  String get remoteHostedMyLinks => 'マイ共有リンク';

  @override
  String get remoteHostedNoLinks => '共有リンクはまだありません';

  @override
  String get remoteHostedErrDeleteNetwork => '削除できませんでした。ネットワークを確認して再試行してください';

  @override
  String get remoteHostedErrDelete => '削除できませんでした。しばらくしてからお試しください';

  @override
  String get remoteDirectoryPickerTitle => 'フォルダを選択';

  @override
  String get remoteDirectoryChoose => '選択';

  @override
  String get remoteDirectoryDefault => 'デフォルト作業ディレクトリ';

  @override
  String get remoteDirectoryHome => 'ホーム';

  @override
  String get remoteDirectoryPhoneStorage => '端末ストレージ';

  @override
  String get remoteDirectoryLocations => '場所';

  @override
  String get remoteDirectoryRecent => '最近';

  @override
  String get remoteDirectoryEnterPath => 'パスを入力';

  @override
  String get remoteDirectoryGo => '移動';

  @override
  String get remoteDirectoryAbsolutePath => 'フルパスを入力（例：/root/workspace または C:/Users/me）';

  @override
  String get remoteDirectoryNewFolder => '新規フォルダ';

  @override
  String remoteDirectoryParentCaption(String name) {
    return '「$name」内';
  }

  @override
  String get remoteDirectoryFolderName => 'フォルダ名';

  @override
  String get remoteDirectoryRoot => 'ルート';

  @override
  String get remoteDirectoryErrCreate => 'フォルダを作成できませんでした';

  @override
  String get remoteDirectoryNoSubfolders => 'サブフォルダがありません';

  @override
  String get remoteDirectoryHideHidden => '隠しフォルダを非表示';

  @override
  String remoteDirectoryShowHidden(int count) {
    return '隠しフォルダ $count個を表示';
  }

  @override
  String get remoteDirectoryTruncated => 'フォルダが多すぎるため、先頭の一部のみ表示しています';

  @override
  String get remoteWorkspaceAdd => 'ワークスペースを追加';

  @override
  String remoteWorkspaceAdded(String name) {
    return '「$name」を追加しました';
  }

  @override
  String get remoteWorkspaceErrAdd => 'ワークスペースを追加できませんでした';

  @override
  String get remoteWorkspaceNoChats => 'チャットなし';

  @override
  String remoteWorkspaceChatCount(int count) {
    return 'チャット $count件';
  }

  @override
  String get remoteWorkspaceErrRename => '名前を変更できませんでした';

  @override
  String remoteWorkspaceRemoved(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get remoteWorkspaceErrRemove => 'ワークスペースを削除できませんでした';

  @override
  String get remoteWorkspaceRename => 'ワークスペース名を変更';

  @override
  String get remoteWorkspaceName => 'ワークスペース名';

  @override
  String get remoteWorkspaceNameRequired => '名前を入力してください';

  @override
  String remoteWorkspaceRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteWorkspaceRemoveBody => 'フォルダとチャットはそのまま残ります';

  @override
  String get remoteWorkspaceRemove => '削除';

  @override
  String get remoteWorkspace => 'ワークスペース';

  @override
  String get remoteWorkspaceNewChatHere => 'ここで新しいチャット';

  @override
  String get remoteWorkspaceUnpin => '固定を解除';

  @override
  String get remoteWorkspaceGroup => 'グループ';

  @override
  String get remoteWorkspaceUngrouped => '未分類';

  @override
  String get remoteWorkspaceRemoveAction => 'ワークスペースを削除';

  @override
  String get remoteWorkspaceNewGroup => '新規グループ';

  @override
  String get remoteWorkspaceGroupName => 'グループ名';

  @override
  String remoteDirectoryPhonePath(String path) {
    return '端末ストレージ/$path';
  }

  @override
  String get remoteDirectoryInvalidName => '名前に「/」は使えません';

  @override
  String get remoteWorkspaceErrNameConflict => '同名のワークスペースがすでに存在します';

  @override
  String get remoteWorkspaceErrInvalidPath => 'このフォルダはワークスペースとして使用できません';

  @override
  String get remoteWorkspaceErrNotFound => 'このワークスペースはもう存在しません';

  @override
  String get remoteDirectoryErrUnreadable => 'このフォルダを開けませんでした';

  @override
  String get remoteDirectoryErrExists => '同名のフォルダがすでに存在します';

  @override
  String get remoteDirectoryErrUnavailable => 'このホストではここからフォルダを閲覧できません';

  @override
  String get remoteDirectorySystemPicker => 'システムウィンドウで選択';

  @override
  String get remoteWorkspaceErrUnsupported => 'このホストはこの操作に対応していません';

  @override
  String get remoteWorkspaceAllChats => 'すべてのチャット';

  @override
  String remoteWorkspaceSwitcherSemantics(String name) {
    return 'ワークスペース：$name。ワークスペースを切り替え';
  }

  @override
  String get remoteWorkspaceManage => 'ワークスペース管理';

  @override
  String get remoteWorkspaceErrLoad => 'ワークスペースを読み込めませんでした';

  @override
  String get remoteWorkspaceEmpty => 'ワークスペースはまだありません';

  @override
  String get remoteWorkspaceEmptyHint => 'よく使うフォルダを追加してください';

  @override
  String remoteWorkspaceCount(int count) {
    return 'ワークスペース $count個';
  }

  @override
  String remoteDirectoryConfirmFolder(String action, String name) {
    return '「$name」を$action';
  }

  @override
  String remoteHostKeyMismatchDetail(String saved, String received, String type) {
    return 'ホストの再インストールや交換を確認できた場合は、ホスト設定からフィンガープリントをリセットできます。\n保存済み：$saved\n今回受信：$received（$type）';
  }

  @override
  String remoteForumYearDate(int year, String month, int day) {
    return '$year年$month月$day日';
  }

  @override
  String remoteHostedMonthDate(String month, int day) {
    return '$month月$day日';
  }

  @override
  String remoteHostedYearDate(int year, String month, int day) {
    return '$year年$month月$day日';
  }

  @override
  String remoteHostKeyVerifyCommand(String command) {
    return 'ホストで $command を実行すると同じフィンガープリントを確認できます。今後変化した場合は接続が拒否されます。';
  }

  @override
  String remoteSshInstallCommand(String command) {
    return 'DSH が未インストールですか？ホストで $command を実行してください';
  }

  @override
  String remoteRelayProvider(String project) {
    return '$project により提供';
  }

  @override
  String remoteRelayProviderServer(String project, String server) {
    return '$project により提供 · 現在のサーバー：$server';
  }

  @override
  String remoteQuotedHostName(String name) {
    return '「$name」';
  }

  @override
  String remoteErrorDetail(String message, String detail) {
    return '$message（$detail）';
  }

  @override
  String get remotePathLan => 'LAN';

  @override
  String get remotePathP2p => 'P2P';

  @override
  String get remoteNetworkDetails => 'ネットワーク詳細';

  @override
  String get remoteNetworkAutomatic => 'LAN → P2P → TURN → Relay の順で自動試行し、通信はすべてエンドツーエンドで暗号化されます。';

  @override
  String get remoteNetworkCurrentPath => '現在の経路';

  @override
  String get remoteNetworkConnectDuration => '接続所要時間';

  @override
  String get remoteNetworkRoundTripTime => '往復遅延（RTT）';

  @override
  String get remoteNetworkUnmeasured => '未計測';

  @override
  String get remoteNetworkUnknownPath => '未確認';

  @override
  String remoteNetworkMilliseconds(int value) {
    return '$value ms';
  }

  @override
  String get remoteNetworkMeasure => 'ネットワーク更新 / 遅延を計測';

  @override
  String get remoteNetworkMeasuring => '計測中…';

  @override
  String get remoteNetworkMeasureFailed => '一時的に計測できませんでした。後ほど再試行してください';

  @override
  String get remoteNetworkDisconnected => '接続が切れています。再接続後に計測できます';

  @override
  String get remoteNetworkFallback => 'フォールバック理由';

  @override
  String get remoteNetworkFallbackUnknown => '直接接続に失敗したため、利用可能な経路へ自動切り替えしました';

  @override
  String get remoteNetworkFallbackWebrtcUnavailable => 'この端末では WebRTC を利用できないため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackDirectFailed => 'LAN / P2P 直接接続に失敗したため、代替経路を試行しました';

  @override
  String get remoteNetworkFallbackDirectTimeout => 'LAN / P2P 直接接続がタイムアウトしたため、代替経路を試行しました';

  @override
  String get remoteNetworkFallbackDirectRecentlyFailed => '直近の直接接続が失敗したため、今回は中継経路を使用しています';

  @override
  String get remoteNetworkFallbackTurnUnavailable => 'TURN サービスを利用できないため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackTurnFailed => 'TURN へ接続できなかったため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackTurnTimeout => 'TURN 接続がタイムアウトしたため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackPathUnverified => 'WebRTC 経路タイプがまだ確認できていません';

  @override
  String get remoteNetworkSnapshotHint => '前回計測した経路と遅延を表示しています。更新すると再計測します';

  @override
  String get remoteNetworkObservedAt => '最終確認';

  @override
  String get remoteHostedLoadFailed => '保存済みの共有リンクを読み込めませんでした。再試行してください';

  @override
  String get remoteHostedSaveFailed => '共有リンクの変更を保存できませんでした。再試行してください';

  @override
  String get remoteHostedDeleteSaveFailed => '削除を保存できなかったため、リンクはまだ有効です。再試行してください';

  @override
  String get remoteHostedUndoUnsaved =>
      '今回の削除は取り消されましたが、元に戻す操作を保存できなかったため再起動後に削除が再開される可能性があります。「マイ共有リンク」で保存を再試行してください。';

  @override
  String get remoteHostedUndoFailed => '共有を復元できませんでした。削除が始まっている可能性があります。「マイ共有リンク」をご確認ください。';

  @override
  String get remoteHostedCreatedUnsaved => 'リンクは作成され利用可能ですが、端末に保存できませんでした。リンクを控えた上で「マイ共有リンク」から保存を再試行してください。';

  @override
  String get remoteHostedStopFailed => '共有を停止できなかったため、リンクはまだ有効です。再試行してください';

  @override
  String get remoteNetworkLocalIpVersion => 'スマホ側 ICE IP バージョン';

  @override
  String get remoteNetworkRemoteIpVersion => 'ホスト側 ICE IP バージョン';

  @override
  String get remoteNetworkIceProtocol => 'ICE プロトコル';

  @override
  String get remoteCompactHistory => 'コンパクト履歴';

  @override
  String get remoteErrHistoryModeChanged => 'このホストはコンパクト履歴に非対応になりました。別ホストへ切り替えて戻すか、アプリを再起動して再読み込みしてください';

  @override
  String get remoteCompactHistoryHint =>
      '過去メッセージのツール詳細を簡略化します（リアルタイムの応答や承認には影響しません）。\n\nホスト切り替えまたはアプリ再起動後に反映されます。旧バージョンのホストでは引き続き完全な履歴が送信されます。';

  @override
  String get searchKwRemoteCompactHistory => 'コンパクト 軽量 スリム 履歴 ツール 通信量 リモート compact slim lite';

  @override
  String get devicesTitle => 'ログイン中の端末';

  @override
  String get devicesHint => 'このホストにログインしたスマホ・パソコン・ブラウザの一覧です。心当たりのない端末はログアウトさせられます。';

  @override
  String get devicesEntryHint => 'このホストに接続している端末を確認';

  @override
  String get devicesLoadFailed => '端末一覧を読み込めませんでした';

  @override
  String get devicesUnavailable => 'このホストは端末一覧を提供していません';

  @override
  String get devicesThisDevice => 'この端末';

  @override
  String get devicesOnline => 'オンライン';

  @override
  String devicesLastSignIn(String when) {
    return '$when にログイン';
  }

  @override
  String get devicesInsecure => '暗号化なし';

  @override
  String get devicesKindPhone => 'スマホ';

  @override
  String get devicesKindDesktop => 'デスクトップ版';

  @override
  String get devicesKindBrowser => 'ブラウザ';

  @override
  String get devicesKindOther => 'その他の端末';

  @override
  String get devicesSignOut => 'ログアウト';

  @override
  String devicesSignOutTitle(String name) {
    return '「$name」をログアウトさせますか？';
  }

  @override
  String get devicesSignOutBody => 'このホストへ再接続するにはもう一度ログインが必要になります。';

  @override
  String devicesSignedOut(String name) {
    return '「$name」をログアウトさせました';
  }

  @override
  String devicesSignOutUnconfirmed(String name) {
    return '「$name」が完全にログアウトされたか確認できませんでした。一部セッションは無効化されている可能性があります。しばらくしてから再確認してください';
  }

  @override
  String get devicesSignOutNotFound => 'この端末が見つかりません。すでにログアウト済みの可能性があります';

  @override
  String get devicesSignOutInProgress => 'ログアウト処理中です。少し経ってからご確認ください';

  @override
  String get devicesSignOutUnsupported => 'この端末のログイン方式はリモートログアウトに対応していません';

  @override
  String get devicesSignOutFailed => 'ログアウトできませんでした。再試行してください';

  @override
  String get dsImportTitle => 'DeepSeek からチャットをインポート';

  @override
  String dsImportHint(int max) {
    return 'DeepSeek のチャット履歴をこのワークスペースに1会話1セッションとしてインポートします（1回あたり最大 $max件）。';
  }

  @override
  String get dsImportUnavailable => 'このホストは DeepSeek チャットのインポートに対応していません';

  @override
  String get dsImportFromAccount => 'ホストでログイン中の DeepSeek アカウントからインポート';

  @override
  String get dsImportFromAccountHint => 'ホストが DeepSeek へエクスポートを依頼し、ダウンロードして取り込みます（数分かかる場合があります）';

  @override
  String get dsImportFromArchive => 'エクスポート ZIP を選択';

  @override
  String get dsImportFromArchiveHint => 'DeepSeek の設定で「すべてのチャット履歴をエクスポート」して得られたファイル';

  @override
  String get dsImportStarting => '開始中…';

  @override
  String get dsImportExporting => 'DeepSeek でエクスポートを準備中…';

  @override
  String dsImportDownloading(String received, String total) {
    return 'エクスポートをダウンロード中 $received / $total MB';
  }

  @override
  String dsImportProgress(int done, int total) {
    return 'インポート中 $done / $total';
  }

  @override
  String get dsImportKeepsWritten => '途中でキャンセルまたは切断されても、インポート済みのチャットは残ります';

  @override
  String dsImportDone(int count) {
    return '$count件のチャットをインポートしました';
  }

  @override
  String dsImportSkipped(int count) {
    return '$count件はインポートできませんでした';
  }

  @override
  String dsImportOmitted(int count) {
    return '1回の上限を超えたため、残り $count件は未インポートです';
  }

  @override
  String get dsImportOpen => '最初の1件を開く';

  @override
  String get dsImportCancelled => 'キャンセルしました。インポート済みのチャットは保持されます';

  @override
  String get dsImportInterrupted => '接続が切れました。インポート済みのチャットは残っているため、再度インポートできます';

  @override
  String get dsImportFailed => 'インポートに失敗しました。再試行してください';

  @override
  String get dsImportBusy => 'ホスト上で別のインポートが進行中です。しばらくしてからお試しください';

  @override
  String get dsImportSignedOut => 'ホストで DeepSeek アカウントにログインしていないか、チャットがありません';

  @override
  String get dsImportExportTimeout => 'DeepSeek のエクスポートがタイムアウトしました。しばらくしてからお試しください';

  @override
  String get dsImportExportFailed => 'DeepSeek からエクスポートを取得できませんでした。しばらくしてからお試しください';

  @override
  String get dsImportTooLarge => 'ファイルがホストの許容上限を超えています';

  @override
  String get dsImportNotExport => 'DeepSeek のエクスポート ZIP ではないか、ファイルが破損しています';

  @override
  String get dsImportEmpty => 'エクスポート内にチャットがありません';

  @override
  String get dsImportNoWorkspace => 'このワークスペースはもう存在しません';

  @override
  String get dsImportPhaseExport => 'エクスポート';

  @override
  String get dsImportPhaseDownload => 'ダウンロード';

  @override
  String get dsImportPhaseWrite => '書き込み';

  @override
  String get dsImportWriting => 'セッションを書き込み中';

  @override
  String get devicesSignOutShort => 'ログアウト';

  @override
  String get execHostTitle => '実行先';

  @override
  String get execHostLocal => 'このホスト';

  @override
  String get execHostLocalHint => 'コマンド実行やファイル読み書きは DSH が動作するマシン上で行われます';

  @override
  String get execHostHint => 'このセッションのコマンドやファイル読み書きを行うマシンを選びます。他のパソコンには SSH で接続し、フォルダを選択します。';

  @override
  String get execHostPickFolder => 'フォルダを選択';

  @override
  String get execHostFailed => '変更できませんでした。再試行してください';

  @override
  String get execHostListFailed => 'このパソコンのフォルダを読み込めませんでした';

  @override
  String get execHostNoFolders => 'サブフォルダがありません';

  @override
  String get execHostTruncated => 'フォルダが多すぎるため一部のみ表示しています';

  @override
  String execHostRunHere(String folder) {
    return '「$folder」で実行';
  }

  @override
  String get execHostRunHereEmpty => 'ここで実行';

  @override
  String get execHostLocalPhone => 'このスマホ';

  @override
  String get execHostLocalPhoneHint => 'コマンド実行やファイル読み書きはこのスマホ上で行われます';

  @override
  String get execHostEmptyTitle => '実行に使えるパソコンがまだありません';

  @override
  String get execHostEmptyRemote => 'DSH が動作しているパソコンの ~/.ssh/config に Host を追加すると、ここに表示されます。';

  @override
  String get execHostEmptyLocal => '「リモート」で追加したパソコンがここに表示されます。選択するとコマンドはそのパソコンで実行され、チャットはこのスマホに残ります。';

  @override
  String get execHostAdd => 'パソコンを追加';

  @override
  String execHostConnecting(String host) {
    return '$host に接続中…';
  }

  @override
  String get execHostPreparing => '初回接続時はこのパソコンに実行環境を準備するため、30秒ほどかかる場合があります';

  @override
  String get execHostHome => 'ホーム';

  @override
  String get execHostEnterPath => 'パスを入力';

  @override
  String get execHostPathHint => 'フルパス';

  @override
  String execHostHiddenCount(int count) {
    return 'ほか隠しフォルダ $count個';
  }

  @override
  String get execHostShowHidden => '表示';

  @override
  String get execHostErrNoFolder => 'このパソコンにこのフォルダはありません';

  @override
  String get execHostErrUnknownHost => 'このパソコンは選択一覧から外れています';

  @override
  String get execHostErrRefused => 'このセッションは現在実行先を変更できません';

  @override
  String get execHostErrHostKey => 'このパソコンのホストフィンガープリントが記録と一致しないため接続しませんでした';

  @override
  String get execHostErrAuth => 'ログインが拒否されました。ユーザー名と鍵を確認してください';

  @override
  String get execHostErrNoHost => 'このパソコンが見つかりません。アドレスを確認してください';

  @override
  String get execHostErrConnRefused => 'このパソコンに接続を拒否されました。SSH サービスが起動しているか確認してください';

  @override
  String get execHostErrNetwork => 'このパソコンに接続できません。ネットワークを確認してください';

  @override
  String get execHostErrPrepare => 'このパソコンに実行環境を準備できませんでした';

  @override
  String get execHostErrUnavailable => 'このパソコンに接続できません';

  @override
  String get remoteSshConnectionMode => '接続モード';

  @override
  String get remoteSshModeAgentHostHelp => 'DSH のインストール不要。ホストに Node 22+ があればエージェントを自動管理し、ハイブにも参加できます';

  @override
  String get remoteSshAgentHostFooter => 'ホストに Node 22+ があれば、初回接続時に軽量なエージェントホストを自動配置します。';

  @override
  String get remoteSshJoinHive => 'ハイブに自動参加';

  @override
  String get remoteSshJoinHiveHelp => 'ホストを切り替えずにハイブからこのホストのエージェントを直接呼び出せます';

  @override
  String get remoteRemoveHost => 'ホストを削除';

  @override
  String remoteRemoveHostTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteRemoveHostBody => 'この端末とホスト間の接続許可を解除します。アカウント内の他の端末には影響しません。再接続する場合は再度ペアリングまたはログインしてください。';

  @override
  String remoteHostRemoved(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get remoteErrRemoveHostUnsupported => 'このサーバーはホストの直接削除にまだ対応していません。Web コンソールで管理してください。';

  @override
  String get remoteOpenConsoleShort => 'Web コンソール';

  @override
  String get remotePairTitle => 'パソコンをペアリング';

  @override
  String get remotePairSubtitle => 'Remote アカウント登録不要。DeepSeek のパスワードや認証情報は送信されません';

  @override
  String get remotePairNeedsDeepSeek => '先に DeepSeek アカウントにログインしてください';

  @override
  String get remotePairNeedsDeepSeekBody =>
      'まず DSH Go で DeepSeek アカウントにログインしてください。\n\nペアリングではこのスマホを識別するためのアカウント ID のみを使用し、パスワード・Cookie・トークンは一切送信しません。';

  @override
  String get remotePairScanHint => 'パソコンの Remote プラグインに表示されたペアリング QR コードに向けてください';

  @override
  String get remotePairPasteLink => 'ペアリングリンクを貼り付け';

  @override
  String get remotePairPasteEmpty => 'クリップボードにペアリングリンクがありません';

  @override
  String get remotePairScannerFailed => 'QR スキャナーを利用できません。代わりにペアリングリンクを貼り付けて続行できます';

  @override
  String get remotePairFromImage => '写真から読み取る';

  @override
  String get remotePairImageNoCode => 'この画像から QR コードが見つかりませんでした';

  @override
  String get remotePairCameraDenied => 'カメラの権限がありません。システム設定で許可するか、「写真から読み取る」「ペアリングリンクを貼り付け」をご利用ください';

  @override
  String get remotePairCameraFailed => 'カメラを開けませんでした。「写真から読み取る」または「ペアリングリンクを貼り付け」をお試しください';

  @override
  String get remotePairSystemScan => 'スキャン';

  @override
  String get remotePairSystemScanHint => 'システムのスキャナーを使用（写真からのスクリーンショット選択にも対応）';

  @override
  String get remotePairReading => 'ペアリング情報を読み込み中…';

  @override
  String get remotePairConfirmTitle => 'このパソコンに接続しますか？';

  @override
  String get remotePairComputer => 'パソコン';

  @override
  String get remotePairServer => 'サーバー';

  @override
  String get remotePairFingerprint => 'パソコンのフィンガープリント';

  @override
  String get remotePairFingerprintHint => 'パソコンの Remote プラグインに表示されているフィンガープリントと一致しているか確認してから続行してください';

  @override
  String get remotePairConfirm => 'このパソコンとペアリング開始';

  @override
  String get remotePairNotThis => '違うパソコン・再スキャン';

  @override
  String get remotePairClaiming => '確認コードを生成中…';

  @override
  String get remotePairCodeTitle => 'パソコンでこの 8桁の確認コードを入力してください';

  @override
  String remotePairCodeSemantics(String digits) {
    return '確認コード $digits';
  }

  @override
  String get remotePairCodeHint => 'パソコンの Remote プラグインに入力して「紐付けを確定」をクリックしてください。スマホ側はこのまま待機します';

  @override
  String get remotePairOneAttempt => '入力チャンスは1回のみ：間違えると無効になり、パソコン側で QR コードを再生成する必要があります';

  @override
  String remotePairWaiting(String countdown) {
    return 'パソコンの確認待ち · 残り $countdown';
  }

  @override
  String get remotePairApproved => 'パソコン側で確認されました。紐付けを完了しています…';

  @override
  String get remotePairCodeExpired => '確認コードの有効期限が切れました。パソコンで QR コードを再生成してください';

  @override
  String remotePairConnecting(String name) {
    return 'ペアリング完了、$name に接続中…';
  }

  @override
  String get remotePairFailedTitle => 'ペアリングできませんでした';

  @override
  String remotePairOtherServerBody(String server) {
    return 'この QR コードは現在の Remote サーバーとは異なる $server のものです。\n\n切り替えてペアリングを続けますか？双方のログインは保持されます。';
  }

  @override
  String get remotePairSwitchServer => 'サーバーを切り替えて続行';

  @override
  String get remotePairScanAgain => 'もう一度スキャン';

  @override
  String get remotePairErrInvalidCode => 'DSH Go のペアリング用 QR コードではありません';

  @override
  String get remotePairErrOtherServer => '別の Remote サーバーの QR コードです';

  @override
  String get remotePairErrUnsupported => 'この Remote サーバーは QR スキャンペアリングにまだ対応していません';

  @override
  String get remotePairErrExpired => 'QR コードの有効期限切れまたは使用済みです。パソコンで新しく生成してください';

  @override
  String get remotePairErrCodeRejected => '確認コードが間違っていたため、このペアリングは無効になりました。パソコンで QR コードを再生成してスキャンしてください';

  @override
  String get remotePairErrCancelled => 'ペアリングをキャンセルしました';

  @override
  String get remotePairErrAccountConflict =>
      'このスマホはパソコンとは別の Remote アカウントにログインしています。\n\n現在のログインは保持されます。切り替えるには先に現在の Remote アカウントからログアウトしてください。';

  @override
  String get remotePairErrIdentity => '端末検証が一致しなかったためペアリングを中止しました。パソコンで QR コードを再生成してください';

  @override
  String get remotePairErrHostLimit => 'このアカウントに紐付けできるパソコンの上限に達しています';

  @override
  String get remotePairErrNetwork => 'Remote サーバーに接続できません。ネットワークを確認してから再試行してください';

  @override
  String get remotePairErrFailed => 'ペアリングが完了しませんでした。もう一度スキャンしてください';

  @override
  String remotePairSwitchFailedTitle(String name) {
    return '$name とペアリングしました';
  }

  @override
  String get remotePairSwitchFailedBody => 'まだ切り替えできていません。再試行するか、「リモートホスト」から手動で選択してください';

  @override
  String get remotePairDone => '完了';

  @override
  String get remotePairErrPinSave => 'ペアリングは完了しましたが、パソコンのフィンガープリントを保存できませんでした。パソコンで QR コードを再生成してもう一度スキャンしてください';

  @override
  String get stateWorkspaceFilesHint => '現在のワークスペースにアップロードされたファイル：';

  @override
  String get stateRemoteUploadNameInvalid => 'ホストがこのファイル名に対応していません。特殊文字を取り除くか短くしてからお試しください';

  @override
  String get stateRemoteUploadWorkspaceUnavailable => 'このチャットには書き込み可能な作業フォルダがありません';

  @override
  String get stateRemoteUploadWorkspaceChanged => '作業フォルダが変更されました。確認してからもう一度アップロードしてください';

  @override
  String get stateRemoteUploadLimit => 'ホストによりアップロードが拒否されました。ファイルサイズを確認するか、しばらくしてからお試しください';

  @override
  String get stateRemoteUploadUnsupported => 'このホストはファイルアップロードに対応していません。ホスト上の Remote プラグインを更新してから再接続してください';

  @override
  String get stateRemoteUploadTooLarge => 'ファイルがリモートアップロードプロトコルのサイズ上限を超えています';

  @override
  String get remoteWebTitle => 'DSH Web';

  @override
  String get remoteWebOpening => 'DSH Web を開いています…';

  @override
  String get remoteWebFailed => 'DSH Web を開けませんでした';

  @override
  String get remoteWebRefresh => 'ホームを更新';

  @override
  String get remoteWebBusy => 'アクセスが集中しています。しばらくしてからお試しください';

  @override
  String get remoteWebPairingRequired => '接続認可の期限が切れました。ホストへ再接続または再ペアリングしてください。';

  @override
  String get remoteWebHostNotReady => 'ホストの Web 版が準備できていません。DSH Web を起動し、Remote プラグインを 0.6.6 以降に更新してください。';

  @override
  String get remoteWebReconnect => '接続が切れています。ホストに再接続してから開き直してください。';

  @override
  String get remoteWebUnsafeUrl => 'Web アドレスを検証できなかったため表示を中止しました。ホスト設定を確認してください。';

  @override
  String get remoteWebExchangeRejected => 'アクセス検証に失敗しました。もう一度お試しください。';

  @override
  String get remoteWebSessionExpired => 'Web 接続の期限が切れました。もう一度お試しください。';

  @override
  String get remoteWebPlatformUnavailable => '現在のプラットフォームはこの Web 入口にまだ対応していません。ネイティブのリモート画面をご利用ください。';

  @override
  String get remoteWebTryAgain => '一時的にページを開けません。ホスト接続を確認してから再試行してください。';

  @override
  String get remoteWebUnavailable => '一時的に開けません。しばらくしてからお試しください';

  @override
  String get riskDontShowAgain => '今後表示しない';

  @override
  String get riskAskAi => '迷ったらAIに聞く';

  @override
  String get riskConfirmAlwaysAction => '常に確認をスキップ';

  @override
  String get riskFullAccessAction => 'フルアクセスを有効化';

  @override
  String get riskAutoReviewAction => '自動レビューを有効化';

  @override
  String get riskAllowForChatTitle => 'このチャットではすべて許可しますか？';

  @override
  String get riskAllowForChatBody => 'このチャットでの以降のコマンド実行と変更を確認なしで許可します。入力欄の上からいつでもオフにできます。';

  @override
  String get riskAllowForChatAction => 'すべて許可';

  @override
  String riskAllowForRoomTitle(String name) {
    return 'このルームで$nameを許可しますか？';
  }

  @override
  String riskAllowForRoomBody(String name) {
    return 'このルームでの$nameの以降の操作を確認なしで許可します。メンバー権限からいつでも戻せます。';
  }

  @override
  String riskAllowForRoomAction(String name) {
    return '$nameを許可';
  }

  @override
  String get riskPetOverlayTitle => '他のアプリの上に重ねて表示しますか？';

  @override
  String get riskPetOverlayBody => 'システム設定でDSH Goに「他のアプリの上に重ねて表示」を許可すると、他のアプリの上にもペットを表示できます。';

  @override
  String get riskPetOverlayAction => '設定を開く';

  @override
  String get askAiTooltip => 'AIに聞く';

  @override
  String get askAiHelpTitle => 'ヘルプ';

  @override
  String askAiAboutApp(String question) {
    return 'DSH Goアプリについて：$question';
  }

  @override
  String askAiWithGuide(String question) {
    return 'DSH Goアプリについて：$question\n添付の使い方ガイドに沿って回答してください。';
  }

  @override
  String get askAiNoGuide => 'このホストにはDSH Goの使い方ガイドがないため、回答が正確でない場合があります';

  @override
  String get askAiQuestionOverview => 'DSH Goで何ができますか？どこから始めればいいですか？';

  @override
  String get askAiQuestionPhoneControl => 'スマホ操作はどのような仕組みですか？どんなリスクがありますか？';

  @override
  String get askAiQuestionPhoneAlways => 'スマホ操作で「常に確認をスキップ」を選ぶとどうなりますか？「毎回確認する」と比べてどんなリスクがありますか？';

  @override
  String get askAiQuestionAppRules => 'スマホ操作のアプリ一覧は何のためですか？銀行や決済系アプリを許可するとどんなリスクがありますか？';

  @override
  String get askAiQuestionFullAccess => '「フルアクセス」をオンにするとどうなりますか？どんなリスクがありますか？';

  @override
  String get askAiQuestionPhoneFiles => '「スマホのファイルにアクセス」をオンにすると、AIはどのファイルを読み書きできますか？どうやってオフにしますか？';

  @override
  String get askAiQuestionAllowForChat => '「このチャットではすべて許可」ではどの操作が許可されますか？どうやってオフにしますか？';

  @override
  String get askAiQuestionPlugins => 'プラグインで何ができますか？サードパーティ製プラグインを入れる際の注意点は？';

  @override
  String get askAiQuestionRemote => '自分のPCやサーバーにはどうやって接続しますか？スマホ単体で使う場合とどう違いますか？';

  @override
  String get rootTerminalTitle => 'Root ターミナル';

  @override
  String get rootTerminalRevokedTitle => 'Root 権限が取り消されました';

  @override
  String get rootTerminalDenied => 'Root マネージャーが許可しませんでした';

  @override
  String get rootAuthorizeRiskTitle => 'DSH Go に Root 権限を渡しますか？';

  @override
  String get rootAuthorizeRiskBody =>
      '続けて Root マネージャーが許可を求めます。許可すると、有効な Root プラグインが UID 0 でシステムファイルの読み書きやコマンド実行をできるようになります。各操作は設定した方法で確認されます。';

  @override
  String get rootAuthorizeRiskAction => 'Root を許可';

  @override
  String get rootPolicyRiskTitle => 'Root 要求の確認をゆるめますか？';

  @override
  String get rootPolicyRiskBody =>
      'プラグインの一部の Root 操作は 1 件ずつ確認されなくなります。誤操作でシステムが壊れたりデータが漏れたりする可能性があります。いつでも「毎回確認する」に戻せます。';

  @override
  String get rootPolicyRiskAction => '確認をゆるめる';

  @override
  String get rootTerminalRiskTitle => 'Root ターミナルを開きますか？';

  @override
  String get rootTerminalRiskBody => 'これはこの端末の UID 0 ターミナルで、サンドボックスの外にあります。入力したコマンドはシステムに直接作用し、端末が起動しなくなるおそれがあります。';

  @override
  String get rootTerminalRiskAction => 'Root ターミナルを開く';

  @override
  String get androidShellRootRiskTitle => 'AI Shell に Root でコマンドを実行させますか？';

  @override
  String get androidShellRootRiskBody => 'AI が始めるコマンドは UID 0 で実行され、どのシステムファイルも変更できます。1 件ずつ確認は必要ですが、確認前に内容をよく見てください。';

  @override
  String get androidShellRootRiskAction => 'Root を使う';

  @override
  String get selfUpdateRootRiskTitle => 'Root で更新をサイレントインストールしますか？';

  @override
  String get selfUpdateRootRiskBody =>
      '署名を確認したこの更新を UID 0 で直接インストールし、システムのインストール確認は表示されません。先に Root マネージャーが許可を求める場合があります。';

  @override
  String get selfUpdateRootRiskAction => 'Root でインストール';

  @override
  String get androidShellRootBackend => 'Root';

  @override
  String get androidShellErrorRootPluginRequired => 'Root プラグインがオフまたは削除されました。再び有効にするか、Shizuku / ADB に戻してください。';

  @override
  String get androidShellErrorRootCancelled => 'Root の許可がキャンセルされました';

  @override
  String get androidShellErrorRootStartFailed => 'Root チャネルを開始できませんでした。Root マネージャーの許可を確認してください';

  @override
  String get androidShellRootHint => 'Root バックエンドは UID 0 でコマンドを実行し、1 件ずつ確認が必要です。Root プラグインが有効なときだけ使えます。';

  @override
  String get androidShellConnectRoot => 'Root チャネルに接続';

  @override
  String get androidShellRootAvailable => 'Root プラグイン有効';

  @override
  String get selfUpdateRoot => 'Root';

  @override
  String get selfUpdateRootHint => '検証済みのこのアプリの更新だけを UID 0 でインストールします。Root マネージャーが許可を求める場合があります。';

  @override
  String get schemaDocumentationTitle => 'フィールド説明';

  @override
  String get schemaDocumentationOverview => '概要';

  @override
  String get schemaDocumentationEach => '各項目';

  @override
  String schemaDocumentationPosition(int position) {
    return '項目 $position';
  }

  @override
  String schemaDocumentationOption(int option) {
    return '選択肢 $option';
  }

  @override
  String get searchApiKey => 'APIキー';

  @override
  String get searchNeedsLocal => 'ローカルエンジン接続時に利用可能';

  @override
  String get searchNeedsPhoneControl => 'スマホ操作をオンにすると利用可能';

  @override
  String get searchNeedsNativeUi => 'ネイティブ画面で利用可能';

  @override
  String get searchNeedsEngineField => '現在のホストが対応している場合に利用可能';

  @override
  String get searchNeedsAnimations => 'アニメーションがオンの時に利用可能';

  @override
  String get searchNeedsChat => 'チャットを開いている時に利用可能';

  @override
  String get searchKwTheme => '外観,配色,カラー,テーマカラー,アクセントカラー,アイコン';

  @override
  String get searchKwPerformance => '省電力,滑らか,重い,発熱,軽量,フル,速度';

  @override
  String get searchKwNotifications => '通知,リマインド,プッシュ,バナー,メッセージ,サウンド';

  @override
  String get searchKwSharedLinks => '共有リンク,リンク,公開リンク,共有';

  @override
  String get searchKwPhone => 'ユーザー補助,スマホ操作,自動タップ,代行操作,タップ';

  @override
  String get searchKwAppRules => 'リスト,ブラックリスト,ホワイトリスト,禁止,アプリ一覧';

  @override
  String get searchKwDnd => '邪魔しないモード,おやすみモード,Shizuku,Sui,root,ADB,バックグラウンド操作';

  @override
  String get searchKwBackground => 'バックグラウンド,常駐,バッテリー最適化,自動起動,タスクキル,省電力';

  @override
  String get searchKwSystemAccess => '権限一覧,許可,オーバーレイ,ユーザー補助,バックグラウンドポップアップ,マイク,ファイルアクセス,通知権限,制限付き設定';

  @override
  String get searchKwDiagnostics => 'ログ,トラブルシューティング,診断パッケージ,問題報告,エラー';

  @override
  String get searchKwModels => 'モデルプロバイダ,プロバイダ,モデル切替,OpenRouter,ChatGPT,Claude';

  @override
  String get searchKwEngineParams => 'エンジン設定,詳細設定,パラメータ,サブエージェント,コマンド実行';

  @override
  String get searchKwSubagent => 'サブエージェント設定,再帰,並列,サブタスク';

  @override
  String get searchKwAgentLoop => 'ループ,並列,ツール呼び出し';

  @override
  String get searchKwShell => 'コマンド,タイムアウト,出力,ターミナル,Shell,bash';

  @override
  String get searchKwWebSearch => '検索,ウェブ検索,ネット検索,APIキー';

  @override
  String get searchKwGeneral => '一般,Web版設定';

  @override
  String get searchKwPluginInventory => 'プラグイン一覧,インストール済みプラグイン';

  @override
  String get searchKwPlugins => '拡張機能,マーケット,プラグイン導入,プラグインマーケット';

  @override
  String get searchKwAllFeatures => '機能,カタログ,すべての機能';

  @override
  String get searchKwAccount => 'アカウント,残高,チャージ,ログイン,ログアウト,APIキー,使用量,DeepSeek';

  @override
  String get searchKwRemote => 'リモート,SSH,PC,サーバー,DSH Remote,PC接続';

  @override
  String get searchKwPermission => '権限,確認不要,確認,承認,自動許可,読み取り専用,フルアクセス,コマンド自動実行';

  @override
  String get searchKwAgentPresets => 'プリセット,モード,エージェントモード';

  @override
  String get searchKwUiMode => 'ネイティブ,Web,Webモード,インターフェース,画面切替';

  @override
  String get searchKwLanguage => '日本語,英語,中国語,言語,language,locale';

  @override
  String get searchKwPhoneFiles => 'ストレージ,ファイル,写真,ダウンロード,端末ストレージ';

  @override
  String get searchKwTextSize => '文字サイズ,フォント,フォントサイズ,大きな文字';

  @override
  String get searchKwTableTint => 'テーブル,背景色,ヘッダー,ストライプ,縞模様';

  @override
  String get searchKwFoldTurns => '折りたたむ,手順,ステップ';

  @override
  String get searchKwWebPhoneLayout => 'Web版スマホレイアウト,レイアウト';

  @override
  String get searchKwShareConfig => '共有,設定エクスポート,共有コード,設定';

  @override
  String get searchKwOpenWeb => 'Web版,Web,ブラウザ,DSH Web';

  @override
  String get searchKwVersion => 'バージョン,アプリについて,ビルド';

  @override
  String get searchKwUpdate => 'アップデート,更新,新バージョン';

  @override
  String get searchKwUpdateAuto => '自動更新,アップデート確認';

  @override
  String get searchKwHelp => 'ヘルプ,ガイド,AIに聞く,使い方,説明';

  @override
  String get searchKwStar => 'GitHub,スター,Star';

  @override
  String get searchKwLicenses => 'ライセンス,オープンソース,License';

  @override
  String get searchKwDarkMode => 'ダーク,ライト,ダークモード,夜間,テーマ,システムに従う,外観';

  @override
  String get searchKwAccent => 'カラー,テーマカラー,アクセントカラー,壁紙,配色';

  @override
  String get searchKwTileStyle => 'アイコンスタイル,タイル';

  @override
  String get searchKwAppIcon => 'アプリアイコン,アイコン';

  @override
  String get searchKwBlur => 'ぼかし,ガラス,すりガラス';

  @override
  String get searchKwAnimations => 'アニメーション,モーション,視差効果を減らす';

  @override
  String get searchKwFluidMotion => 'フルイド,スプリング,バウンス,光彩,滑らか';

  @override
  String get searchKwMotionDetails => 'モーション詳細,段階的ぼかし,シマー,スクランブル,ツールバー';

  @override
  String get searchKwNotifyEnabled => '通知スイッチ,通知をオフ';

  @override
  String get searchKwNotifyDone => '完了通知,返信完了';

  @override
  String get searchKwNotifyFailed => 'エラー通知,失敗,停止';

  @override
  String get searchKwNotifyApproval => '承認通知,確認通知';

  @override
  String get searchKwNotifyQuestion => '質問通知';

  @override
  String get searchKwNotifyLive => 'ダイナミックアイランド,ライブアクティビティ,ライブアップデート,カプセル,ステータスバー進捗,ロック画面進捗';

  @override
  String get searchKwNotifySystem => 'サウンド,バナー,ロック画面,システム通知';

  @override
  String get searchKwPhoneConfirm => '確認不要,毎回確認,常に確認をスキップ,確認';

  @override
  String get searchKwPhoneAutoCollapse => 'フローティングバー,折りたたみ,バブル';

  @override
  String get searchKwPhoneEdgeGlow => 'エッジグロー,光彩,エフェクト,枠線';

  @override
  String get searchKwPhoneSystemIsland => 'ダイナミックアイランド,ライブアップデート,フローティングバー,カプセル';

  @override
  String get searchKwPhoneReturn => '戻る,完了後に戻る';

  @override
  String get searchKwPhoneBackgroundGuide => 'バックグラウンド確認,アプリに戻る';

  @override
  String get searchKwAddProvider => 'モデル追加,新規プロバイダ,カスタムモデル,Base URL';

  @override
  String get searchKwSubagentDepth => '再帰の深さ,階層数';

  @override
  String get searchKwParallelCalls => '並列,同時呼び出し';

  @override
  String get searchKwCommandTimeout => 'タイムアウト,コマンドタイムアウト,時間制限';

  @override
  String get searchKwWebSearchKey => '検索キー,ウェブ検索キー';

  @override
  String get searchKwChatLogUpload => 'プライバシー,ログ,ログ送信,チャットログ';

  @override
  String get searchKwPairComputer => 'PC,QRコード,ペアリング,デスクトップ版,LAN';

  @override
  String get searchKwAddSshHost => 'SSH,ホスト追加,PC接続';

  @override
  String get searchKwRemoteAutoConnect => '自動接続,起動時に接続';

  @override
  String get searchKwPermissionCurrent => 'このチャットではすべて許可,現在の権限';

  @override
  String get searchKwPermissionDefault => 'デフォルト権限,読み取り専用,ワークスペース内編集,フルアクセス,コマンド自動実行,確認不要';

  @override
  String get searchSettingsHint => '設定を検索';

  @override
  String get searchSuggestDark => 'ダークモード';

  @override
  String get searchSuggestBackground => 'バックグラウンド実行';

  @override
  String get searchSuggestPermission => '権限';

  @override
  String get searchSuggestTextSize => '文字サイズ';

  @override
  String get searchCommon => 'よく使う設定';

  @override
  String get searchRecent => '最近';

  @override
  String get searchFeatures => '機能';

  @override
  String get searchNoResults => '該当する設定が見つかりません';

  @override
  String searchAskAi(String query) {
    return 'AIに聞く：「$query」';
  }

  @override
  String get searchKwPersonalization => 'パーソナライズ,好み,スタイル,設定';

  @override
  String get searchKwInterface => 'ネイティブ,Web,Webモード,Web版,一般設定';

  @override
  String get searchKwPrivacy => 'プライバシー,データ,ログ,共有,統計';

  @override
  String get searchKwAbout => 'アプリについて,バージョン,更新,ライセンス,dsh-go';

  @override
  String get searchKwPhoneConfirmEntry => '確認方法,スマホ操作,確認不要';

  @override
  String get searchKwWebCodingView => 'コードビュー,作業ビュー,Web版';

  @override
  String get searchKwWebCollapse => '作業手順,折りたたむ,Web版';

  @override
  String get searchKwWebBusySend => '送信,キュー,割り込み,AI稼働中';

  @override
  String get searchKwPluginsMarket => 'プラグインマーケット,プラグイン導入,マーケット';

  @override
  String get searchKwUsageStats => '統計,利用統計,匿名,プライバシー,データ,改善,テレメトリ,分析';

  @override
  String get searchKwQuickPanel => '左スワイプ,クイックアクセス,ジェスチャー,スワイプ,ショートカット,よく使う入口';

  @override
  String get searchKwAgents => 'エージェント,Claude,Codex,Antigravity,agy,外部エージェント,エージェントログイン,権限モード';

  @override
  String get selfUpdateTransport => 'インストール経路';

  @override
  String get selfUpdateSystem => '通常インストール（デフォルト）';

  @override
  String get selfUpdateShizuku => 'Shizuku';

  @override
  String get selfUpdateAdb => 'ローカルADB';

  @override
  String get selfUpdateSecurityNote =>
      'いずれの方法もAPK署名およびシステムのセキュリティポリシーに従い、スキャンのスキップは保証されません。rootには非対応で、失敗しても自動で別経路に切り替わりません。';

  @override
  String get selfUpdateNativeConfirm =>
      '検証済みの本アプリ更新のみをインストールし、システムの確認ダイアログが引き続き必要です。Shizukuの承認は自動インストールを意味せず、スマホ操作をオンにする必要もありません。';

  @override
  String get selfUpdateAuthorize => '更新用のShizuku権限をリクエスト';

  @override
  String get selfUpdateRefresh => '経路の状態を更新';

  @override
  String selfUpdateShizukuStatus(String status) {
    return 'Shizuku：$status';
  }

  @override
  String get selfUpdateReady => '承認済み';

  @override
  String get selfUpdatePermissionRequired => '先にShizukuをインストール・起動・承認してください';

  @override
  String get selfUpdateUnsupportedIdentity => 'shell（UID 2000）のみ対応しています。rootや他の権限には非対応です';

  @override
  String get selfUpdateAdbHint =>
      '端末のワイヤレスデバッグのペアリングを再利用し、インストールを押した時だけ接続します。スマホ操作やAI Shellを有効にする必要はありません。ペアリングコードやポート番号は保存もログ記録もしません。';

  @override
  String get selfUpdatePairing => 'Android Shellペアリングガイドを開く';

  @override
  String get selfUpdateAdbPaired => 'ローカルADBペアリング済み';

  @override
  String get selfUpdateAdbNotPaired => 'ローカルADB未ペアリング';

  @override
  String get selfUpdatePendingTitle => 'インストール結果を確認中';

  @override
  String get selfUpdatePendingMessage => 'システム側でまだインストール中の可能性があります（自動再試行や経路切替は行いません）。システムの通知を確認してから下のボタンで状態を確認してください。';

  @override
  String get selfUpdateUnknownTitle => 'インストール結果が不明です';

  @override
  String get selfUpdateUnknownMessage => 'タイムアウトや切断は失敗を意味しません（自動再試行や経路切替は行いません）。まず実際のインストール状態を確認してください。';

  @override
  String get selfUpdateReadResult => '実際のインストール状態を確認';

  @override
  String get selfUpdateVerifiedTitle => '現在のインストールバージョンを確認しました';

  @override
  String selfUpdateVerifiedVersion(String version, int code) {
    return '現在 $version（ビルド $code）で、ネイティブ検証を通過しています。';
  }

  @override
  String get selfUpdateFailedTitle => 'インストールが完了しませんでした';

  @override
  String get selfUpdateFailedMessage => '今回のインストールは失敗しました。システムの案内とエラーコードを確認し、手動で経路を選んで再試行してください。';

  @override
  String selfUpdateErrorCode(String code) {
    return 'エラーコード：$code';
  }

  @override
  String get selfUpdateEndWaiting => '待機を終了';

  @override
  String get selfUpdateEndWaitingNote =>
      'システム側でインストールが終了したことを確認してから押してください。アプリ側の待機状態を解除するだけで、システムのインストールを中断したり自動再試行したりはしません。再インストール時は引き続き確認が必要です。';

  @override
  String get backupRecordFailed => '復元記録をローカルに保存できませんでした。上のチャットIDを控えたうえで、重複インポートを避けるため先に対象ホストを確認してください。';

  @override
  String get backupSearchKeywords => 'バックアップ,復元,移行,チャットコピー,同期,backup,restore';

  @override
  String get backupTitle => 'チャットバックアップ';

  @override
  String get backupHint => 'チャットをこのスマホに保存し、別のホストの既存ワークスペースにも復元できます。復元時は新しいチャットが作成され、添付ファイル・ソースコード・チャット間の関連付けは含まれません。';

  @override
  String get backupCancelled => 'キャンセルしました。以前に保存したバックアップはそのまま利用できます。';

  @override
  String get backupUnknown => '復元結果が不明です（自動再インポートは行いません）。対象ホストに再接続して確認するか、ホスト側で直接確認してください。';

  @override
  String backupPartial(String id) {
    return '対象ホストにチャット（ID：$id）を作成しましたが、履歴が不完全な可能性があります。重複インポートせず先に確認してください。';
  }

  @override
  String backupFailed(String code) {
    return '操作に失敗しました（$code）。ネットワークや空き容量を確認して再試行してください。';
  }

  @override
  String backupSaved(int count) {
    return '$count件のバックアップを保存しました。';
  }

  @override
  String backupSavedCloseFailed(int count) {
    return '$count件のバックアップを保存しました。元ホストのエクスポートセッションが時間内に閉じませんでしたが、切断またはアイドル後に自動解放されます。';
  }

  @override
  String backupRestoreConfirm(String title, String workspace) {
    return '「$title」を「$workspace」に復元しますか？新しいチャットが作成され、既存の履歴は上書きされません。';
  }

  @override
  String backupRestored(String id) {
    return '復元しました。新しいチャット：$id';
  }

  @override
  String backupRestoredDetached(String id) {
    return '履歴は復元されましたが、ワークスペースに紐付けられていません（ID：$id）。重複インポートせず対象ホストで直接探してください。';
  }

  @override
  String get backupOriginalDevice => '元のRemoteデバイスIDで対象ホストに再接続してから確認してください。';

  @override
  String get backupStorageFailed => 'バックアップの読み込みに失敗しました。ストレージとシステムキーを確認してください。既存のバックアップは無事です。';

  @override
  String get backupConnectHost => 'ペアリング済みのRemoteホストに接続するとバックアップや復元ができます。';

  @override
  String get backupNoWorkspace => 'ワークスペースを読み込んでいます…まだない場合は先にホスト上で作成してください。';

  @override
  String get backupWorkspace => 'ワークスペース全体';

  @override
  String get backupToPhone => 'スマホにバックアップ';

  @override
  String get backupExportUnsupported => 'このホストはエクスポートに対応していません。先にホスト側のRemoteプラグインを更新してください。';

  @override
  String get backupImportUnsupported => 'このホストは復元に対応していません。先にホスト側のRemoteプラグインを更新してください。';

  @override
  String get backupPending => '確認待ちの復元';

  @override
  String get backupCheck => '確認';

  @override
  String get backupAcknowledge => '対象側で確認済み';

  @override
  String get backupAcknowledgeConfirm => '対象ホスト側で確認を済ませましたか？この確認待ち記録を消すと手動で再インポートできるようになりますが、チャットが重複する可能性があります。';

  @override
  String get backupOnPhone => 'スマホ内のバックアップ';

  @override
  String get backupEmpty => 'バックアップはまだありません。バックアップはこのスマホ内にのみ保存され、アプリをアンインストールすると一緒に消えます。';

  @override
  String get backupRestore => '現在のワークスペースに復元';

  @override
  String get backupDeleteConfirm => 'このスマホ上のバックアップと復元記録を削除しますか？ホスト上の元のチャットには影響しません。';

  @override
  String get shellDeletePermanently => '完全に削除';

  @override
  String get shellDeleteNoUndo => '元に戻せません（アーカイブとは異なります）';

  @override
  String get shellDeleteChecking => 'このホストが完全削除に対応しているか確認しています…';

  @override
  String get shellDeleteUnsupported => 'このホストは完全削除に対応していません。代わりにアーカイブをご利用ください。';

  @override
  String get shellDeleteUnavailable => '完全削除は現在利用できません。ホストに再接続するか更新してください（自動アーカイブは行っていません）。';

  @override
  String shellDeleteChatConfirmation(String title) {
    return '「$title」を完全に削除しますか？';
  }

  @override
  String shellDeleteChatsConfirmation(int count) {
    return '$count件のチャットを完全に削除しますか？';
  }

  @override
  String get shellDeleteWarning =>
      '選択したチャットとそのサブエージェントチャットを完全に削除します。この操作は元に戻せません。\n\n作業フォルダ、ファイル、フォークしたチャット、共有添付ファイル、クラウド共有は残ります（クラウド共有は個別に削除が必要です）。実行中またはスケジュールタスク付きのチャットはスキップされます。';

  @override
  String get shellDeleteOwnerChanged => 'ホストまたは接続が変更されたため、元の確認は無効になりました。キャンセルしてやり直してください。';

  @override
  String get shellDeletingChats => 'チャットを削除しています…';

  @override
  String shellChatsDeleted(int count) {
    return '$count件のチャットを完全に削除しました';
  }

  @override
  String shellDeletePartial(int deleted, int failed) {
    return '$deleted件を削除、$failed件が失敗しました';
  }

  @override
  String get shellDeleteRunning => '先に実行中のタスク（アクティブな処理やスケジュールタスクを含む）を停止してください。';

  @override
  String get shellDeleteRelated => 'このチャットにはスケジュールタスクが残っているため、ホストが削除をブロックしました。';

  @override
  String get shellDeleteWriterHeld => '別のプロセスがこのチャットを使用中です。そちらを閉じてから再試行してください。';

  @override
  String get shellDeleteNotFound => 'ホスト上にこのチャットが見つかりません。一覧を更新してください。';

  @override
  String get shellDeleteConnectionLost => '接続が切れたため削除できたか確認できません。まず一覧を更新して確認してください。';

  @override
  String get shellDeleteArchivePending => 'このチャットはアーカイブ処理中です。完了または取り消してから削除してください。';

  @override
  String get shellDeleteInventoryChanged => 'チャット一覧が更新されました。一覧を再読み込みして選び直してください。';

  @override
  String get shellDeleteProtocolError => '削除が完了したか確認できません。一覧を更新して確認してください。';

  @override
  String get shellDeleteNotAttempted => 'まだ削除されていません。一覧を確認してから再試行してください。';

  @override
  String get shellDeleteFailed => 'ホストから削除結果を確認できませんでした。一覧を更新してから判断してください。';

  @override
  String get shellApiKeyPrefixWarning => 'DeepSeekキーは通常 sk- で始まります。コピー漏れがないか確認してください';

  @override
  String get shellApiKeyIncompleteWarning => 'キーが不完全なようです。全文がコピーされているか確認してください';

  @override
  String get shellBrowserUrlCopied => 'ブラウザを開けなかったため、URLをコピーしました';

  @override
  String get shellSaveTryAgain => '保存できませんでした。もう一度お試しください';

  @override
  String get shellApiKeyUpdated => 'APIキーを更新しました';

  @override
  String get shellReplaceApiKey => 'APIキーを変更';

  @override
  String get shellEnterApiKey => 'APIキーを入力';

  @override
  String get shellApiKeyBilling => '料金はDeepSeekオープンプラットフォームの従量課金となります';

  @override
  String get shellSaving => '保存中';

  @override
  String get shellSaveContinue => '保存して続行';

  @override
  String get shellSetUpLater => 'あとで設定';

  @override
  String get shellClearField => 'クリア';

  @override
  String get shellShow => '表示';

  @override
  String get shellApiKeyEncrypted => 'この端末に暗号化して保存';

  @override
  String get shellGetApiKey => 'APIキーを取得';

  @override
  String get shellWelcomeMessage => 'DeepSeekエージェントを\nポケットに';

  @override
  String get shellGetStarted => 'はじめる';

  @override
  String get shellOfficialChannelsTitle => '公式ダウンロード経路をご確認ください';

  @override
  String get shellOfficialChannelsMessage =>
      '最近DSH Goになりすました偽サイトや改ざんパッケージが出回っており、マルウェア混入の恐れがあります。必ず下記の公式経路のみからダウンロードし、第三者サイトからは入手しないでください。';

  @override
  String get shellOfficialDownloadSection => '唯一の公式ダウンロード経路';

  @override
  String get shellOfficialGithubRepo => 'GitHubリポジトリ';

  @override
  String get shellOfficialWebsite => '公式サイト';

  @override
  String shellOfficialAuthorSection(String author) {
    return '作者プロフィール · $author';
  }

  @override
  String get shellOfficialChannelsContinue => '理解して続行';

  @override
  String get shellUsagePrivacyNotice => '利用規約とプライバシー案内';

  @override
  String get shellUsageTermsTitle => 'オープンソースライセンスと利用';

  @override
  String get shellUsageTermsBody =>
      'DSH GoはDeepSeek Harnessをベースにした非公式のオープンソースアプリ（AGPL-3.0）です。ご利用になるモデル、リモートホスト、プラグインにはそれぞれの規約が適用されます。';

  @override
  String get shellUsageDisclaimerTitle => 'リスク案内と免責事項';

  @override
  String get shellUsageDisclaimerBody =>
      'AIも誤ることがあります。コマンド実行、ファイル編集、スマホ操作の前には重要な操作を確認し、必要最小限の権限のみ付与してください。法令で許される範囲で現状有姿にて提供され、法定の権利を制限するものではありません。';

  @override
  String get shellUsagePrivacyTitle => 'プライバシーについて';

  @override
  String get shellUsagePrivacyBody =>
      'エンジンが端末上で動作してもモデル自体はオフラインとは限りません。クラウドモデル、リモートホスト、サードパーティ製プラグインはそれぞれのサービスへデータを送信する場合があり、画面読み取り等をオンにすると関連内容がモデルに送信されることがあります。';

  @override
  String get shellUsagePrivacyStats => '匿名の利用統計はデフォルトでオンです（チャット・ファイル・アカウント情報は含みません）。「設定 › プライバシーと共有」からオフにできます。';

  @override
  String get shellUsagePrivacyAndroid =>
      '匿名統計をオフにしても、Androidでは基本的な日次アクティブ数を送信します。文字認識とQRペアリングにはGoogle ML Kitを使用しており、そのSDKが独自にGoogleへ統計を送信する場合があります（このスイッチでは制御できません）。';

  @override
  String get shellSearchChats => 'チャットを検索';

  @override
  String get shellCollapseChatList => 'チャット一覧を折りたたむ';

  @override
  String get shellExpandChatList => 'チャット一覧を展開';

  @override
  String get shellChatList => 'チャット一覧';

  @override
  String get shellChatDetails => 'チャット詳細';

  @override
  String get shellCollapseDetails => '詳細を折りたたむ';

  @override
  String get shellExpand => '展開';

  @override
  String get shellUndo => '元に戻す';

  @override
  String shellFolderDeleted(String name) {
    return '「$name」を削除しました';
  }

  @override
  String shellMovedToFolder(String name) {
    return '「$name」へ移動しました';
  }

  @override
  String get shellMovedOutOfFolder => 'フォルダから取り出しました';

  @override
  String get shellUnpinFailed => 'ピン留めを解除できませんでした。しばらくしてから再試行してください';

  @override
  String get shellPinFailed => 'ピン留めできませんでした。しばらくしてから再試行してください';

  @override
  String shellChatsUnpinned(int count) {
    return '$count件のチャットのピン留めを解除しました';
  }

  @override
  String shellChatsPinned(int count) {
    return '$count件のチャットをピン留めしました';
  }

  @override
  String get shellArchiveFailed => 'アーカイブできませんでした。しばらくしてから再試行してください';

  @override
  String shellChatsStoppedArchived(int count) {
    return '$count件のチャットを停止してアーカイブしました';
  }

  @override
  String shellChatsArchived(int count) {
    return '$count件のチャットをアーカイブしました';
  }

  @override
  String shellFilterLabel(String label) {
    return 'フィルタ：$label';
  }

  @override
  String get shellFolders => 'フォルダ';

  @override
  String get shellNoRunningChats => '実行中のチャットはありません';

  @override
  String get shellNoPendingChats => '確認待ちのチャットはありません';

  @override
  String get shellNoUnreadChats => '未読のチャットはありません';

  @override
  String get shellNoChatsYet => 'チャットはまだありません';

  @override
  String shellFolderLabel(String name) {
    return 'フォルダ「$name」';
  }

  @override
  String shellFolderChatCount(String name, int count) {
    return 'フォルダ「$name」、$count件のチャット';
  }

  @override
  String get shellSort => '並び替え';

  @override
  String get shellRecentActivity => '最近のアクティビティ';

  @override
  String get shellCreatedTime => '作成日時';

  @override
  String get shellNewFolder => '新しいフォルダ';

  @override
  String get shellManageFolders => 'フォルダを管理';

  @override
  String get shellMultiSelect => '複数選択';

  @override
  String get shellFolderNameExists => '同名のフォルダがすでにあります';

  @override
  String get shellEditFolder => 'フォルダを編集';

  @override
  String get shellFolderMark => 'マーク';

  @override
  String shellFolderColor(int number) {
    return 'カラー $number';
  }

  @override
  String get shellMoveToFolder => 'フォルダに移動';

  @override
  String get shellMoveOutOfFolder => 'フォルダから出す';

  @override
  String get shellDeleteFolder => 'フォルダを削除';

  @override
  String get shellDragToReorder => 'ドラッグして並び替え';

  @override
  String get shellSelectChats => 'チャットを選択';

  @override
  String shellSelectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get shellDeselectAll => 'すべて解除';

  @override
  String get shellSelectAll => 'すべて選択';

  @override
  String get shellUnpin => 'ピン留め解除';

  @override
  String get shellArchive => 'アーカイブ';

  @override
  String get shellCurrentlyRunning => '実行中';

  @override
  String get shellUnread => '未読';

  @override
  String get shellPinned => 'ピン留め済み';

  @override
  String get shellEngineNotRunning => 'エンジン停止中';

  @override
  String shellHostNotConnected(String name) {
    return '「$name」にまだ接続していません';
  }

  @override
  String get shellSearchAfterConnecting => '接続後に検索できます';

  @override
  String get shellChatsLoadFailed => 'チャット一覧を読み込めませんでした';

  @override
  String shellSearchHostChats(String name) {
    return '「$name」のチャットを検索';
  }

  @override
  String get shellSearchTitlesHint => 'タイトルで検索（アーカイブ済みを含む）';

  @override
  String get shellSearchContentHint => 'タイトルと本文で検索（アーカイブ済みを含む）';

  @override
  String get shellLoadingChatsEllipsis => 'チャットを読み込み中…';

  @override
  String get shellNoMatchingChats => '該当するチャットがありません';

  @override
  String get shellSearchDifferentKeywords => '別のキーワードを試すか、スペースで複数語を区切ってください';

  @override
  String get shellArchived => 'アーカイブ済み';

  @override
  String get shellRestoreBeforeOpening => 'アーカイブ済みのチャットを開くには先に復元してください';

  @override
  String get shellRestoreAndOpen => '復元して開く';

  @override
  String get shellRestoreFailed => '復元できませんでした。しばらくしてから再試行してください';

  @override
  String get shellSearchingMessages => 'メッセージ本文を検索中…';

  @override
  String get shellHostTitleSearchOnly => 'このホストはタイトル検索のみ対応しています';

  @override
  String get shellContentSearchFailed => '本文検索に失敗したため、タイトル一致のみ表示しています';

  @override
  String get shellContentSearchLimit => '本文検索では関連度の高い上位20件を表示します';

  @override
  String get shellMoveToOtherFolder => '別のフォルダへ移動';

  @override
  String get shellArchiveStopsTurn => '進行中のターンは停止されます';

  @override
  String get shellRenameFailed => '名前を変更できませんでした。しばらくしてから再試行してください';

  @override
  String shellChatStoppedArchived(String title) {
    return '「$title」を停止してアーカイブしました';
  }

  @override
  String shellChatArchived(String title) {
    return '「$title」をアーカイブしました';
  }

  @override
  String get shellRenameChat => 'チャット名を変更';

  @override
  String get shellChatTitle => 'チャットタイトル';

  @override
  String shellUnreadCount(int count) {
    return '未読 $count件';
  }

  @override
  String get shellLoadingChats => 'チャットを読み込み中';

  @override
  String get shellWorkspaceNoChats => 'ここにはまだチャットがありません';

  @override
  String get shellWorkspaceNewChatsHint => '新しいチャットはここに作成されます。以前のチャットは自動移動されず「すべてのチャット」に残ります。';

  @override
  String get shellNewChatsHint => '新しいチャットがここに表示されます';

  @override
  String shellHostUnreachable(String name) {
    return '「$name」に接続できません';
  }

  @override
  String shellHostReconnecting(String name) {
    return '「$name」に再接続中…';
  }

  @override
  String get shellRetryNow => '今すぐ再試行';

  @override
  String shellHostConnecting(String name) {
    return '「$name」に接続中…';
  }

  @override
  String get shellHostChatsAfterConnecting => '接続するとこのホストのチャットが表示されます';

  @override
  String shellCurrentHostLabel(String name, String view) {
    return '現在のホスト：$name、$view。ホストを切り替え';
  }

  @override
  String get shellChatGone => 'このチャットはもう存在しません';

  @override
  String get shellAccentMist => 'ミスト';

  @override
  String get shellAccentDaiqing => 'ティール';

  @override
  String get shellAccentDusk => 'ダスク';

  @override
  String get shellAccentTurquoise => 'アクア';

  @override
  String get shellAccentAmber => 'アンバー';

  @override
  String get shellAccentGraphite => 'スレート';

  @override
  String get shellHideTurnFooter => 'ターンフッター';

  @override
  String get shellHideTokenCount => 'トークン数';

  @override
  String get shellHideReasoning => '思考プロセス';

  @override
  String get shellHideActivityStrip => 'アクティビティバー';

  @override
  String get shellHideWhaleTail => 'クジラの尾';

  @override
  String get shellHideTodoPill => 'ToDoバー';

  @override
  String get shellHideGoalBar => 'ゴールバー';

  @override
  String get shellToday => '今日';

  @override
  String get shellThisWeek => '今週';

  @override
  String get shellEarlier => 'それ以前';

  @override
  String get shellSeatNative => 'ネイティブ';

  @override
  String get shellSeatIsland => '埋め込みWeb';

  @override
  String get shellSeatWeb => 'DSH Webで開く';

  @override
  String get shellPlugins => 'プラグイン';

  @override
  String get shellHeaderActions => 'ヘッダーボタン';

  @override
  String get shellAllHidden => 'すべて非表示';

  @override
  String shellSettingCount(int count) {
    return '$count件';
  }

  @override
  String get shellQuickActions => 'クイックアクション';

  @override
  String get shellSuggestionCards => 'おすすめカード';

  @override
  String shellSuggestionCardCount(int count) {
    return '$count枚';
  }

  @override
  String get shellDrawerGroups => 'ドロワーグループ';

  @override
  String get shellDrawerSort => 'ドロワー並び順';

  @override
  String get shellDrawerFilter => 'ドロワーフィルタ';

  @override
  String get shellPending => '承認待ち';

  @override
  String get shellAll => 'すべて';

  @override
  String get shellDensity => '表示密度';

  @override
  String get shellCompact => 'コンパクト';

  @override
  String get shellSpacious => 'ゆったり';

  @override
  String get shellThemeMode => '外観モード';

  @override
  String get shellAccentColor => 'アクセントカラー';

  @override
  String get shellPet => 'ペット';

  @override
  String get shellConfigured => '設定済み';

  @override
  String get shellShortcuts => 'キーボードショートカット';

  @override
  String get shellConfigFileTooLarge => 'ファイルサイズが64 KiBを超えています';

  @override
  String get shellConfigRootNotObject => '最上位はオブジェクトである必要があります';

  @override
  String get shellConfigVersionMissing => 'version がありません';

  @override
  String get shellConfigVersionNotInt => 'version は整数である必要があります';

  @override
  String get shellConfigVersionTooLow => 'version は1以上にしてください';

  @override
  String shellConfigVersionTooHigh(int version) {
    return 'バージョン $version を使うにはアプリを更新してください';
  }

  @override
  String get shellConfigNotObject => 'オブジェクトを指定してください';

  @override
  String get shellConfigNotArray => '配列を指定してください';

  @override
  String get shellConfigNotString => '文字列を指定してください';

  @override
  String get shellConfigNotBool => 'true または false を指定してください';

  @override
  String get shellConfigEmpty => '空にはできません';

  @override
  String get shellConfigUnknownKey => '不明なキーのため無視しました';

  @override
  String get shellConfigDuplicateKey => '重複したキーは最後の定義のみ有効です';

  @override
  String get shellConfigDuplicateItem => '重複のため無視しました';

  @override
  String shellConfigMissing(String key) {
    return '$key がありません';
  }

  @override
  String shellConfigTruncated(int count) {
    return '$count文字を超えたため切り詰めました';
  }

  @override
  String shellConfigTooLong(int count) {
    return '$count文字を超えています';
  }

  @override
  String shellConfigTooMany(int count) {
    return '最大$count件までです（超過分は無視しました）';
  }

  @override
  String get shellConfigValueNoun => '値';

  @override
  String shellConfigUnsupportedValue(String noun, String value) {
    return '非対応の$noun「$value」です';
  }

  @override
  String get shellConfigHeaderItem => 'ボタンIDまたはオブジェクトを指定してください';

  @override
  String get shellConfigHeaderId => 'IDは小文字英字で始め、英数字と - のみ使用できます';

  @override
  String get shellConfigIdTaken => 'IDが重複しています';

  @override
  String get shellConfigCommandSlash => 'コマンド名に / は不要なため除去しました';

  @override
  String get shellConfigCommandName => 'コマンド名には英数字と : . _ - のみ使用できます';

  @override
  String get shellConfigNoNewline => '改行は使えません';

  @override
  String get shellConfigHttpsOnly => 'httpsリンクのみ対応しています';

  @override
  String get shellConfigBadUrl => 'URL形式が正しくありません';

  @override
  String get shellConfigAccentFormat => 'カラーは #RRGGBB 形式で指定してください';

  @override
  String get shellConfigAccentBoth => 'accentPreset とどちらか一方のみ指定できます（accentPresetを適用しました）';

  @override
  String get shellConfigPetId => 'IDには小文字英数字と - のみ使用できます';

  @override
  String get shellConfigKeysFormat => '形式が正しくありません（例：ctrl+k）';

  @override
  String get shellConfigSystemKey => 'システムキーは使用できません';

  @override
  String get shellConfigNeedModifier => 'ctrl または alt を含めてください';

  @override
  String get shellConfigReservedKey => 'システムまたはIMEで予約されています';

  @override
  String shellConfigDuplicateShortcut(String pointer) {
    return '$pointer と重複しています';
  }

  @override
  String get shellConfigSlotName => 'slot名の形式が正しくありません';

  @override
  String get shellConfigUnknownSlot => '現在のDSHにこのslotはまだありません（保持します）';

  @override
  String get shellConfigUnseatableSlot => 'この位置にはプラグインを配置できません';

  @override
  String get shellConfigPackageName => 'パッケージ名の形式が正しくありません';

  @override
  String get shellConfigActionNoun => 'アクション';

  @override
  String get shellConfigPageNoun => 'ページ';

  @override
  String get shellConfigButtonNoun => 'ボタン';

  @override
  String get shellConfigIconNoun => 'アイコン';

  @override
  String get shellConfigNotTextFile => 'テキストファイルではありません';

  @override
  String shellJsonPosition(int line, int column, String reason) {
    return '$line行$column列：$reason';
  }

  @override
  String get shellJsonEmptyFile => 'ファイルが空です';

  @override
  String get shellJsonExtraContent => '末尾に余分な内容があります';

  @override
  String get shellJsonIncompleteFile => 'ファイルが不完全です';

  @override
  String get shellJsonCommentsUnsupported => 'コメントには対応していません';

  @override
  String get shellJsonDoubleQuotes => '文字列はダブルクォートで囲んでください';

  @override
  String get shellJsonMissingValue => '値が不足しています';

  @override
  String shellJsonUnknownContent(String value) {
    return '認識できない内容「$value」です';
  }

  @override
  String get shellJsonTooDeep => 'ネストが深すぎます';

  @override
  String get shellJsonExtraComma => '余分なカンマがあります';

  @override
  String get shellJsonQuotedKey => 'キーはダブルクォートで囲んでください';

  @override
  String get shellJsonExpectedKey => 'ここにはキーが必要です';

  @override
  String get shellJsonMissingColon => 'キーの後ろにコロンがありません';

  @override
  String get shellJsonMissingComma => 'ここにカンマがありません';

  @override
  String shellJsonUnexpectedContent(String value) {
    return 'ここに「$value」は記述できません';
  }

  @override
  String get shellJsonUnterminatedString => '文字列が閉じられていません';

  @override
  String get shellJsonBadEscape => '文字列内のエスケープが不正です';

  @override
  String get shellJsonStringNewline => '文字列内に直接改行は入れられません';

  @override
  String get shellJsonControlCharacter => '文字列内に制御文字が含まれています';

  @override
  String get shellJsonBadNumber => '数値の形式が不正です';

  @override
  String shellSkillInstallPrompt(String skill) {
    return 'このホストにDSH Goのインターフェーススキル $skill をインストールしてください：';
  }

  @override
  String shellSkillInstallDirectory(String skill) {
    return '1. 保存先ディレクトリは `\$DSH_HOME/skills/$skill/`（DSH_HOME未設定時は `~/.dsh/skills/$skill/`）です。なければ作成してください。';
  }

  @override
  String get shellSkillInstallFiles => '2. 以下の各ファイルを指定の相対パスに、内容を1文字も変えずそのまま書き込んでください。';

  @override
  String get shellSkillInstallConfirm => '4. インストールできたら教えてください。';

  @override
  String shellSkillInstallFile(String path) {
    return 'ファイル `$path`：';
  }

  @override
  String get shellFromUiJson => 'ui.json から読み込み';

  @override
  String get shellViewSource => 'ソースを見る';

  @override
  String get shellSourcePosition => '場所';

  @override
  String get shellRestoreDefaults => 'デフォルトに戻す';

  @override
  String get shellConfigNotApplied => '未適用';

  @override
  String shellConfigDroppedCount(int count) {
    return '$count件が未適用';
  }

  @override
  String shellConfigAppliedCount(int count) {
    return '$count件を適用済み';
  }

  @override
  String get shellInterfaceConfig => 'UI設定';

  @override
  String get shellSkillNotInstalled => 'スキル未インストール';

  @override
  String get shellInstallInterfaceSkill => 'インターフェーススキルを導入';

  @override
  String get shellInstallInterfaceSkillMessage => '導入すると、チャットで伝えるだけでAIがUIを調整してくれます';

  @override
  String get shellNoUiJson => 'ui.json がありません';

  @override
  String get shellConfigUsingPrevious => '未適用のため前回の設定を維持します';

  @override
  String get shellConfigDroppedHeading => '未適用';

  @override
  String get shellConfigNotesHeading => 'ヒント';

  @override
  String get shellConfigAppliedHeading => '適用済み';

  @override
  String shellConfigValueOptions(String noun, String value, String options) {
    return '非対応の$noun「$value」です。選択可能：$options';
  }

  @override
  String get shellListSeparator => '、';

  @override
  String shellSkillInstallCheck(String command) {
    return '3. 書き込み後に $command を実行し、動作すれば完了です（まだ ui.json がないという表示は正常です）。';
  }

  @override
  String get shellSemanticsSeparator => '、';

  @override
  String shellChatsArchivedPartial(int count, int failed) {
    return '$count件のチャットをアーカイブしました（$failed件失敗）';
  }

  @override
  String get shellPanelOverview => '情報';

  @override
  String get shellPanelWorkspace => 'ワークスペース';

  @override
  String get shellPanelModel => 'モデル';

  @override
  String get shellPanelHost => 'ホスト';

  @override
  String get shellPanelOpenFull => 'フルページで開く';

  @override
  String get shellPanelNoPlugins => 'このチャットにはまだプラグインパネルがありません';

  @override
  String shellPanelTokensUsed(String tokens) {
    return '$tokens トークン使用';
  }

  @override
  String shellPanelMore(int count) {
    return '他 $count件';
  }

  @override
  String shellPanelTodosLeft(int count) {
    return '残りToDo $count件';
  }

  @override
  String get shellQuickPanel => 'クイックアクセス';

  @override
  String shellQuickPanelHint(String path) {
    return '「$path」で調整できます';
  }

  @override
  String get autoResumeTitle => '再起動後の復旧';

  @override
  String autoResumeWaiting(int count) {
    return 'ホスト再起動により$count件のセッションが中断されました';
  }

  @override
  String get autoResumeWaitingBody => '再開すると、DSHが途切れた箇所から続きを行います';

  @override
  String autoResumeMoving(int count) {
    return '$count件のセッションを復旧中';
  }

  @override
  String get autoResumeMovingBody => '復旧が完了するとここでお知らせします';

  @override
  String get autoResumeSettled => '再起動後の復旧が完了しました';

  @override
  String autoResumeSettledBody(int resumed, int failed) {
    return '$resumed件を再開し、$failed件は復旧できませんでした';
  }

  @override
  String get autoResumeAll => 'すべて再開';

  @override
  String get autoResumeDetails => '詳細を見る';

  @override
  String get autoResumeClear => '了解';

  @override
  String get autoResumeFailed => '送信できませんでした。もう一度お試しください';

  @override
  String get autoResumeNothing => '現在復旧対象のセッションはありません';

  @override
  String autoResumeSheetHint(int limit) {
    return 'ホスト再起動時に実行中だったセッションです。再開したいものを最大$limit件まで選んでください（未選択のものはそのまま終了します）。';
  }

  @override
  String get autoResumeSheetSettled => '今回の再起動に伴う各セッションの復旧結果です。';

  @override
  String get autoResumeGroupWaiting => '選択待ち';

  @override
  String get autoResumeGroupNow => '今回';

  @override
  String get autoResumeGroupEarlier => '以前';

  @override
  String get autoResumeLetGo => 'すべて再開しない';

  @override
  String autoResumeChosen(int count) {
    return '$count件を再開';
  }

  @override
  String get autoResumeQueued => '待機中';

  @override
  String get autoResumeResuming => '復旧中';

  @override
  String get autoResumeResumed => '再開済み';

  @override
  String get autoResumeUnflushed => '復旧済み（末尾の出力が保存されていない可能性があります）';

  @override
  String get autoResumeFailedItem => '復旧できませんでした';

  @override
  String get autoResumeUntitled => '無題のセッション';

  @override
  String get speechCallTile => '音声通話';

  @override
  String get starSettingsTitle => 'DSH GoにStarをつける';

  @override
  String get hubStartPage => 'スタートページ';

  @override
  String get hubChatSuggestions => 'チャット候補';

  @override
  String get hubChatSuggestionsHint => 'スタートページにチャット候補を表示します';

  @override
  String get searchKwChatSuggestions => 'スタートページ,空のページ,新しいチャット,チャット候補,おすすめカード';

  @override
  String get stateDiagnosticsSubject => 'DSH Go 診断パッケージ';

  @override
  String get stateStoragePermission => 'ストレージ権限がないため「ダウンロード」に保存できません';

  @override
  String get stateDiagnosticsStorageFull => '空き容量が不足しているため診断パッケージを作成できませんでした';

  @override
  String get stateDiagnosticsExportFailed => '診断パッケージをエクスポートできませんでした';

  @override
  String get stateBrowserOpenFailed => 'ブラウザを開けませんでした';

  @override
  String get stateFileOpenFailed => 'このファイルを開けませんでした';

  @override
  String get stateLinkOpenFailed => 'このリンクを開けませんでした';

  @override
  String get stateAlertPublicDone => 'ターンが完了しました';

  @override
  String get stateAlertPublicFailed => 'ターンでエラーが発生しました';

  @override
  String get stateAlertPublicStopped => 'ターンが停止しました';

  @override
  String get stateAlertPublicApproval => '承認待ちのステップがあります';

  @override
  String get stateAlertPublicQuestion => '回答待ちの質問があります';

  @override
  String get stateAlertTurnDone => 'このターンは完了しました';

  @override
  String get stateAlertOutputLimit => '終了 · 1回あたりの出力長上限に到達';

  @override
  String get stateAlertTurnBlocked => 'このターンはブロックされました';

  @override
  String get stateAlertEngineRestarted => '中断 · このターンは正常に終了しませんでした';

  @override
  String get stateAlertMissingKey => 'エラー · APIキーが未設定です';

  @override
  String get stateAlertTurnFailed => 'このターンでエラーが発生しました';

  @override
  String get stateRunCommand => 'コマンドを実行';

  @override
  String get stateWriteFile => 'ファイルに書き込み';

  @override
  String get stateEditFile => 'ファイルを編集';

  @override
  String get stateOpenPage => 'ウェブページを開く';

  @override
  String get stateWebSearch => 'ウェブ検索';

  @override
  String get stateAlertQuestion => '質問があります';

  @override
  String get statePhoneNotReady => 'スマホ操作モジュールが準備できていません';

  @override
  String get stateDeepSeekAccount => 'DeepSeekアカウント';

  @override
  String get stateAccountUnreachable => 'DeepSeekに接続できません';

  @override
  String get stateAccountUnavailable => '現在DeepSeekにログインできません';

  @override
  String get stateSignInIncomplete => 'ログインが完了しませんでした';

  @override
  String get stateSignInTimeout => 'ログインがタイムアウトしました';

  @override
  String get stateSignInSaveFailed => 'ログイン情報を保存できませんでした';

  @override
  String get stateEngineNotReady => 'エンジンの準備ができていません';

  @override
  String get stateSignInInterrupted => 'ログインが中断されました';

  @override
  String get stateAccountUnsupported => '現在のエンジンはアカウントログインに対応していません';

  @override
  String get stateCheckPhoneNetwork => '端末のネットワークを確認して再試行してください';

  @override
  String get stateServiceUnavailableRetry => 'サービスが一時的に利用できません。しばらくしてから再試行してください';

  @override
  String get stateAuthorizationFailed => '認証に失敗しました。もう一度ログインしてください';

  @override
  String get stateAuthorizationExpired => '認証ページの有効期限が切れました。もう一度ログインしてください';

  @override
  String get stateRestartEngineRetry => '「エンジン」画面で再起動してからお試しください';

  @override
  String get stateEngineStartingRetry => 'エンジンを起動中です。しばらくしてから再試行してください';

  @override
  String get stateEngineDisconnectedSignIn => 'エンジンとの接続が切れました。もう一度ログインしてください';

  @override
  String get stateUpdateRuntimeOrKey => '実行環境を更新するか、APIキーを使用してください';

  @override
  String get stateEngineDisconnected => 'エンジン未接続';

  @override
  String get stateAgentError => 'エラー';

  @override
  String get stateNotRunning => '停止中';

  @override
  String get stateAgentOneShot => '単発';

  @override
  String get stateAgentContinuable => '継続可能';

  @override
  String get stateAgentExternal => '外部タスク';

  @override
  String get stateSubagent => 'サブエージェント';

  @override
  String get stateParentChat => '親チャット';

  @override
  String get statePreparing => '準備中';

  @override
  String get stateIconMist => 'ミストブルー';

  @override
  String get stateIconNight => 'ナイトフォール';

  @override
  String get stateIconFrost => 'フロストホワイト';

  @override
  String get stateIconInk => 'インク';

  @override
  String get stateAppDisclaimer => 'DeepSeek Harnessベース · DeepSeek非公式アプリ';

  @override
  String get stateWallpaper => '壁紙';

  @override
  String get stateFileMissing => 'ファイルが見つかりません。削除または移動された可能性があります';

  @override
  String get stateFileNoApp => 'この種類のファイルを開けるアプリがこの端末にありません';

  @override
  String get stateFileConnectionLimit => 'ファイルが大きすぎるため、この接続では転送できません';

  @override
  String get stateFileReadUnsupported => 'この接続はファイルの読み取りに対応していません';

  @override
  String get stateArtifactImage => '画像';

  @override
  String get stateArtifactDocument => 'ドキュメント';

  @override
  String get stateArtifactSheet => 'スプレッドシート';

  @override
  String get stateArtifactSlides => 'プレゼンテーション';

  @override
  String get stateArtifactArchive => 'アーカイブ';

  @override
  String get stateArtifactAudio => '音声';

  @override
  String get stateArtifactVideo => '動画';

  @override
  String get stateArtifactWeb => 'ウェブページ';

  @override
  String get stateArtifactText => 'テキスト';

  @override
  String get stateArtifactFile => 'ファイル';

  @override
  String get statePrivateKeyTooLarge => 'ファイルが大きすぎるため秘密鍵ではないようです';

  @override
  String get stateBotTeamBusy => '別のDSHがこのチームを使用中です';

  @override
  String get stateBotOperationFailed => '操作を完了できませんでした。もう一度お試しください';

  @override
  String get stateBotMissing => 'このホストにはDS Botがありません';

  @override
  String get stateHostAuthFailed => 'ホストの認証に失敗しました';

  @override
  String get stateUnexpectedError => '問題が発生しました';

  @override
  String get stateGroupChat => 'グループチャット';

  @override
  String get stateBotNewMessage => 'Botに新しいメッセージがあります';

  @override
  String get stateChatAgentBusy => 'AIが処理中です。しばらくしてから再試行してください';

  @override
  String get stateChatWriterHeld => 'このチャットは別の場所で使用中です';

  @override
  String get stateChatModelUnavailable => 'このモデルは現在利用できません';

  @override
  String get stateChatAttachmentInvalid => 'この添付ファイルは送信できません';

  @override
  String get stateChatForkUnavailable => 'ここからはフォークできません';

  @override
  String get stateChatPresetBroken => '現在のプリセットで読み込めなかったプラグインがあります';

  @override
  String get stateChatPresetMissing => '現在のプリセットが見つかりません';

  @override
  String stateChatPresetGone(String preset) {
    return 'プリセット「$preset」が見つかりません。提供元のプラグインが削除されたか、現在のエンジンバージョンと互換性がない可能性があります';
  }

  @override
  String get stateChatImagesTooLarge => '画像サイズが大きすぎます。枚数を減らして送信してください';

  @override
  String get stateChatSyncInterrupted => 'チャットの同期が中断されました';

  @override
  String get stateChatSynchronizing => 'チャットを同期中';

  @override
  String get stateChatSyncRetry => '再同期';

  @override
  String get stateChatSyncRequired => 'チャットがまだ同期されていません。再同期してからお試しください';

  @override
  String get stateChatAutoApproveFailed => '自動許可に失敗しました';

  @override
  String get stateCommandMissing => 'このコマンドは存在しません';

  @override
  String get stateCommandFailed => 'コマンドを実行できませんでした';

  @override
  String get stateChatStopSteered => 'このターンを停止できなかったため、割り込み指示として送信しました';

  @override
  String get stateChatTextOnlyModel => 'モデルが画像認識に対応していないためファイルとして送信しました。モデルを切り替えるか、入力タイプを「テキストと画像」に設定してください';

  @override
  String get stateAttachmentUploadFailed => '添付ファイルのアップロードに失敗しました';

  @override
  String get stateChatImageModelRequired => 'モデルが画像認識に対応していません。モデルを切り替えるか、入力タイプを「テキストと画像」に設定してから送信してください';

  @override
  String get stateSendFailed => '送信に失敗しました';

  @override
  String get stateChatStopFailed => '停止できませんでした。もう一度お試しください';

  @override
  String get stateChatTurnEnded => 'このターンは終了したため、メッセージは新しいターンとして送信されます';

  @override
  String get stateChatSteerFailed => '割り込み指示の送信に失敗しました';

  @override
  String get stateChatUndoTooLate => 'AIがすでにこのメッセージを読み込んだため取り消せません';

  @override
  String get stateChatUndoFailed => '取り消しに失敗しました';

  @override
  String get stateChatApprovalFailed => '承認の送信に失敗しました';

  @override
  String get stateChatAnswerFailed => '回答の送信に失敗しました';

  @override
  String get stateChatModelSwitchFailed => 'モデルの切り替えに失敗しました';

  @override
  String get stateChatHistoryFailed => '履歴の読み込みに失敗しました';

  @override
  String get stateChatBranchLastReply => '完了したターンの最後の返信からのみフォークできます';

  @override
  String get stateChatBranchFailed => 'フォークに失敗しました';

  @override
  String get stateChatEarlierHistoryFailed => '過去の履歴を読み込めませんでした';

  @override
  String get stateChatNoEarlierHistory => 'この操作には以前の履歴が必要ですが、取得できません';

  @override
  String get stateCommandNewDescription => '新しいチャットを開始';

  @override
  String get stateModelLabel => 'モデル';

  @override
  String get stateCommandModelDescription => 'モデルと思考の深さを切り替え';

  @override
  String get stateCommandExportLabel => 'ログ出力';

  @override
  String get stateCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有または「ダウンロード」に保存';

  @override
  String get stateAllFeatures => 'すべての機能';

  @override
  String get stateCommandFeaturesDescription => 'DSH Webの各機能へのショートカット';

  @override
  String get stateCompactLabel => '圧縮';

  @override
  String get stateCommandCompactDescription => 'ここまでの会話を圧縮してコンテキストを空ける';

  @override
  String get statePermissionLabel => '権限';

  @override
  String get stateCommandPermissionDescription => '権限プリセット（サンドボックスと承認ポリシー）を切り替え';

  @override
  String get stateCommandPermissionHint => '<プリセット名>';

  @override
  String get statePlanLabel => 'プラン';

  @override
  String get stateCommandPlanDescription => 'プランモードに入る／終了する';

  @override
  String get stateGoalLabel => 'ゴール';

  @override
  String get stateCommandGoalDescription => '長時間タスクのゴールを設定または表示';

  @override
  String get stateFeedbackLabel => 'フィードバック';

  @override
  String get stateCommandFeedbackDescription => 'このチャットに関するフィードバックを送信';

  @override
  String get stateCommandFeedbackHint => '<内容>';

  @override
  String get stateShareFileTooLarge => 'サイズが大きすぎるため追加されなかったファイルがあります';

  @override
  String get stateShareFileUnreadable => '読み込めなかったファイルがあります';

  @override
  String get stateShareImagesOnly => 'このホストには画像のみ送信できます';

  @override
  String get stateComposerInserted => '入力欄に追加しました';

  @override
  String get stateCordisPending => '承認待ち';

  @override
  String get stateCordisStarting => '起動中';

  @override
  String get stateCordisRunFailed => '実行失敗';

  @override
  String get stateCordisNoApproval => '実行許可が得られませんでした';

  @override
  String get stateCordisBackendFailed => 'バックエンド部分を起動できませんでした';

  @override
  String get stateCordisClientLoadFailed => 'UIを読み込めませんでした';

  @override
  String get stateCordisRenderFailed => 'UIの表示中にエラーが発生しました';

  @override
  String get stateCordisFailed => '実行できませんでした';

  @override
  String get stateDrawerAll => 'すべて';

  @override
  String get stateDrawerUnread => '未読';

  @override
  String get stateDrawerToday => '今日';

  @override
  String get stateDrawerThisWeek => '今週';

  @override
  String get stateDrawerEarlier => 'それ以前';

  @override
  String get stateEngineAuthFailed => 'エンジンの認証に失敗しました';

  @override
  String get stateChatMissing => 'このチャットはもう存在しません';

  @override
  String get stateChatFormatUnsupported => '現在のエンジンはこのチャット形式に非対応です。診断パッケージを出力して確認してください';

  @override
  String get stateEngineUnsupported => '現在のエンジンバージョンでは非対応です';

  @override
  String get stateEngineServiceUnavailable => 'エンジンサービスの準備ができていません。ログを確認するか診断パッケージを出力してください';

  @override
  String get stateEngineOperationUnavailable => '現在エンジンはこの操作を実行できません。ログを確認してください';

  @override
  String get stateSettingsRefreshed => '別の場所で変更されたため更新しました';

  @override
  String get stateCredentialFromEnvironment => 'このキーはエンジンの起動環境から提供されており、ここでは変更できません';

  @override
  String get stateSettingsFromFile => '設定ファイルで固定';

  @override
  String get stateSettingsInteger => '整数を入力してください';

  @override
  String get stateSettingsInvalidFormat => '形式が正しくありません';

  @override
  String get stateSettingsReadOnly => 'エンジン設定は読み取り専用です';

  @override
  String get statePluginDisabled => 'プラグインは無効です';

  @override
  String get stateSettingsRestartRequired => 'この項目を変更するにはエンジンの再起動が必要です';

  @override
  String get stateSettingsInvalidValue => '値が不正です';

  @override
  String get stateSettingsRejected => 'エンジンがこの値を受け付けませんでした';

  @override
  String get stateInventoryEnabled => '有効';

  @override
  String get stateInventoryDisabled => '無効';

  @override
  String get stateLoading => '読み込み中';

  @override
  String get stateInventoryWaiting => '依存関係待ち';

  @override
  String get stateInventoryConditional => '条件付き有効';

  @override
  String get stateBundleBuiltIn => 'DSH組み込み';

  @override
  String get stateBundleHeadless => 'ヘッドレス実行';

  @override
  String get stateConfigFile => '設定ファイル';

  @override
  String get stateGoalEmpty => 'ゴールは空にできません';

  @override
  String get stateGoalPauseFailed => '一時停止できませんでした';

  @override
  String get stateGoalResumeFailed => '再開できませんでした';

  @override
  String get stateGoalClearOffline => 'クリアできませんでした：エンジンに接続できません';

  @override
  String get stateGoalClearFailed => 'クリアできませんでした';

  @override
  String get stateGoalStale => 'ゴールが更新されました。もう一度お試しください';

  @override
  String get stateGoalMissing => 'ゴールはもう存在しません';

  @override
  String get stateGoalChatNotReady => 'チャットの準備ができていません。しばらくしてから再試行してください';

  @override
  String get stateGoalTurnsExhausted => '残りターンがありません';

  @override
  String get stateGoalStateChanged => 'ゴールの状態が変わりました';

  @override
  String get stateSshHost => 'SSHホスト';

  @override
  String get stateHostBrowserFailed => 'ブラウザを開けませんでした。ログインリンクをコピーして手動で開いてください。';

  @override
  String get stateSignInFailed => 'ログインできませんでした';

  @override
  String get stateMarketTooLarge => 'プラグインカタログが大きすぎるためダウンロードを中止しました';

  @override
  String get stateMarketUnreachable => 'プラグインカタログに接続できませんでした';

  @override
  String get stateMarketInsecure => 'プラグインカタログと安全な接続を確立できませんでした';

  @override
  String get stateMarketTimeout => 'プラグインカタログの読み込みがタイムアウトしました';

  @override
  String get stateMarketInterrupted => 'プラグインカタログのダウンロードが中断されました';

  @override
  String get stateRegistryDefault => 'デフォルトレジストリ';

  @override
  String get stateRegistryNpm => 'npm公式レジストリ';

  @override
  String get stateRegistryMirror => 'npmmirrorミラー';

  @override
  String get statePluginIncompatible => 'このプラグインは現在のDSHバージョンに対応していません。';

  @override
  String get statePluginInstallCancelled => 'インストールをキャンセルしました';

  @override
  String get statePluginNoChanges => '何も変更されませんでした';

  @override
  String get statePluginIncompatibleTitle => '現在のDSHと非互換';

  @override
  String get statePluginNetworkFailed => 'ネットワークに接続できません';

  @override
  String get statePluginSourceUnreachable => 'プラグインのソースサイトに接続できません';

  @override
  String get statePluginDownloadTimeout => 'ダウンロードがタイムアウトしました';

  @override
  String get statePluginRegistryUnavailable => 'レジストリが応答していません';

  @override
  String get statePluginPnpmMissing => 'pnpmが見つかりません';

  @override
  String get statePluginPhonePnpmMissing => 'この端末にpnpmがありません';

  @override
  String get statePluginHostPnpmMissing => 'このホストにpnpmがありません';

  @override
  String get statePluginNotFound => 'このプラグインが見つかりません';

  @override
  String get statePluginPackageMissing => 'レジストリにこのパッケージがありません';

  @override
  String get statePluginTooNew => 'バージョンが新しすぎます';

  @override
  String get statePluginWaitForRelease => '公開から24時間経過後にインストールできます';

  @override
  String get statePluginVersionMissing => 'このバージョンが見つかりません';

  @override
  String get statePluginRegistryVersionMissing => 'レジストリにまだこのバージョンがありません';

  @override
  String get stateDeviceStorageFull => '端末の空き容量が不足しています';

  @override
  String get statePluginNoWritePermission => '書き込み権限がありません';

  @override
  String get statePluginConfigReadOnly => 'エンジン設定ディレクトリに書き込めません';

  @override
  String get statePluginIntegrityFailed => 'ファイルの整合性検証に失敗しました';

  @override
  String get statePluginDownloadIncomplete => 'ダウンロードしたファイルが不完全です';

  @override
  String get statePluginBuildScripts => 'ビルドスクリプトの実行が必要です';

  @override
  String get statePluginBuildApproval => 'ビルドスクリプトの承認待ち';

  @override
  String get statePluginAlreadyInstalled => 'すでにインストール済みです';

  @override
  String get statePluginUninstallFirst => 'バージョンを変更するには先にアンインストールしてください';

  @override
  String get statePluginInvalid => 'DSHプラグインではありません';

  @override
  String get statePluginNoEntry => 'このパッケージにプラグインのエントリーがないため、インストールを取り消しました';

  @override
  String get statePluginInUse => 'プラグインは使用中です';

  @override
  String get statePluginHasDependents => '他のプラグインがこれに依存しています';

  @override
  String get statePluginManagedElsewhere => 'ここでは変更できません';

  @override
  String get statePluginEngineManaged => 'このプラグインはエンジン側で管理されています';

  @override
  String get statePluginAuthorizationExpired => '認可の有効期限が切れました';

  @override
  String get statePluginBuildChanged => 'ビルドスクリプトが変更されたため再インストールが必要です';

  @override
  String get statePluginInvalidAddress => 'インストールURLが無効です';

  @override
  String get statePluginCatalogInvalidAddress => 'プラグインカタログのインストールURLが不正です';

  @override
  String get statePluginOperationIncomplete => '操作が完了しませんでした';

  @override
  String get statePluginRemoteForbidden => 'このホストはリモートインストールを許可していません';

  @override
  String get statePluginRelayToggleOnly => 'リレー接続ではプラグインのオン／オフ切替のみ可能です';

  @override
  String get statePluginManagementUnsupported => 'ホストがプラグイン管理に対応していません';

  @override
  String get statePluginEngineUnsupported => '現在のエンジンはプラグイン管理に対応していません';

  @override
  String get statePluginResultMissing => 'インストール結果を取得できませんでした';

  @override
  String get statePluginResultPending => 'インストール結果の確認待ち';

  @override
  String get statePluginDisconnected => '接続が切れました';

  @override
  String get statePluginQueued => '待機中';

  @override
  String get statePluginRemoving => '旧バージョンをアンインストール中';

  @override
  String get statePluginInstalling => 'ダウンロードしてインストール中';

  @override
  String get statePluginApplying => '有効化中';

  @override
  String get statePluginCancelling => 'キャンセル中';

  @override
  String get statePluginInstalledRestart => 'インストール済み（再起動後に反映）';

  @override
  String get statePluginInstallFailed => 'インストールに失敗しました';

  @override
  String get statePluginConnectFirst => '接続するとプラグインをインストールできます';

  @override
  String get stateProviderOpenAi => 'OpenAI互換';

  @override
  String get stateProviderAnthropic => 'Anthropic互換';

  @override
  String get stateProviderUrlRequired => 'Base URLを入力してください';

  @override
  String get stateProviderUrlInvalid => 'http:// または https:// で始まる完全なURLを入力してください';

  @override
  String get stateProviderUrlSuffix => '? や # 以降の部分を取り除いてください';

  @override
  String get stateProviderKeyRequired => 'APIキーを入力してください';

  @override
  String get stateProviderKeyOnly => '変数名は含めずキー本体のみ貼り付けてください';

  @override
  String get stateProviderKeyQuotes => '前後の引用符を取り除いてください';

  @override
  String get stateProviderKeyInvalid => 'キーに無効な文字が含まれています';

  @override
  String get stateProviderModelRequired => 'モデルIDを入力してください';

  @override
  String get stateProviderModelSpaces => 'モデルIDにスペースは含められません';

  @override
  String get stateProviderAlreadyAdded => 'すでに追加済みです';

  @override
  String get stateProviderConflict => 'プロバイダが変更されました。戻ってから再試行してください';

  @override
  String get stateProviderUnsupported => '現在のエンジンバージョンではこの操作に対応していません';

  @override
  String get stateProviderKeyRejected => 'APIキーが無効か権限がありません';

  @override
  String get stateProviderModelsMissing => 'モデル一覧が見つかりませんでした。Base URLを確認するか、非対応の場合は手動で追加してください';

  @override
  String get stateProviderRateLimited => 'リクエストが多すぎます。しばらくしてから再試行してください';

  @override
  String get stateProviderResponseTooLarge => '応答が大きすぎます';

  @override
  String get stateProviderUnreachable => 'このアドレスに接続できません。Base URLとネットワークを確認してください';

  @override
  String get stateProviderModelsUnreadable => 'モデル一覧を読み取れませんでした。Base URLを確認してください';

  @override
  String get stateProviderManualModels => 'このプロトコルはモデル一覧取得に対応していません。手動で追加してください';

  @override
  String get stateProviderConfigRejected => 'エンジンがこの設定を拒否しました。プロトコルとモデルを確認してください';

  @override
  String get stateProviderOffline => 'エンジンに接続できません';

  @override
  String get stateScheduleNotCreated => 'チャットは終了しましたが自動化タスクは作成されませんでした';

  @override
  String get stateScheduleChatFailed => 'チャットでエラーが発生しました';

  @override
  String get stateScheduleResultPending => '結果をまだ待機中です';

  @override
  String get statePlanPending => 'プラン確認待ち';

  @override
  String get stateQuestionPending => '回答待ち';

  @override
  String get stateExportRelayUnsupported => 'リレー接続ではエクスポートにまだ対応していません';

  @override
  String get stateExportChatMissing => 'このチャットが見つかりませんでした';

  @override
  String get stateExportFailed => 'エクスポートできませんでした';

  @override
  String get stateSubscriptionUnsupported => '現在のエンジンはサブスクリプションログインに対応していません';

  @override
  String get stateSubscriptionUnreachable => 'ログインサービスに接続できません。ネットワークを確認して再試行してください';

  @override
  String get stateSubscriptionSignInFailed => 'ログインを完了できませんでした。もう一度お試しください';

  @override
  String get stateSubscriptionTimeout => 'リクエストがタイムアウトしました。ネットワークを確認して再試行してください';

  @override
  String get stateSubscriptionDisconnected => 'エンジンとの接続が切れました。しばらくしてから再試行してください';

  @override
  String get stateTerminalLimit => 'ターミナル数が上限に達しました';

  @override
  String get stateTerminalStartFailed => 'ターミナルを起動できませんでした';

  @override
  String get stateTerminalDisabledOnHost => 'PC側でリモートターミナルがオフになっています。PCのRemote設定で「ターミナル」をオンにして再試行してください';

  @override
  String get stateTileDuotone => 'デュオトーン';

  @override
  String get stateTileGeometric => 'ジオメトリック';

  @override
  String get stateTileGlassy => 'グラス';

  @override
  String get stateUiNative => 'ネイティブ';

  @override
  String get stateDefaultWorkspace => 'デフォルトワークスペース';

  @override
  String stateDiagnosticsSaved(String where) {
    return '$where に保存しました';
  }

  @override
  String get stateDownloadsPrefix => 'ダウンロード/';

  @override
  String stateAlertCompletedReply(String reply) {
    return '完了 · $reply';
  }

  @override
  String stateAlertErrorDetail(String detail) {
    return 'エラー · $detail';
  }

  @override
  String stateAlertUseTool(String name) {
    return 'ツール $name を使用';
  }

  @override
  String stateAlertApprovalAction(String action) {
    return '承認待ち：$action';
  }

  @override
  String stateAlertApprovalReason(String action, String reason) {
    return '承認待ち：$action · $reason';
  }

  @override
  String stateAlertQuestions(String question, int count) {
    return '質問：$question（全$count件）';
  }

  @override
  String stateAlertQuestionText(String question) {
    return '質問：$question';
  }

  @override
  String stateAttachmentEmpty(String name) {
    return '「$name」は空のファイルです';
  }

  @override
  String stateAttachmentImageLimit(String name) {
    return '画像「$name」が20 MBを超えています';
  }

  @override
  String stateAttachmentFileLimit(String name) {
    return 'ファイル「$name」が200 MBを超えています';
  }

  @override
  String get stateAttachmentTotalLimit => '添付ファイルの合計サイズが400 MBを超えています';

  @override
  String stateBotFinished(String name) {
    return '$name の作業が完了しました';
  }

  @override
  String stateBotQuestion(String name, String text) {
    return '$name からの質問：$text';
  }

  @override
  String stateBotApproval(String name, String text) {
    return '$name が承認を求めています：$text';
  }

  @override
  String get stateCommandPlanHint => '[off | 要望]';

  @override
  String get stateCommandGoalHint => '[ゴール | clear | pause | resume]';

  @override
  String stateShareReadFailed(String name) {
    return '「$name」を読み込めませんでした';
  }

  @override
  String stateShareAttachmentLimit(int count) {
    return '1メッセージあたり最大$count件まで添付できます';
  }

  @override
  String stateShareNamedFileTooLarge(String name) {
    return '「$name」は大きすぎるため追加されませんでした';
  }

  @override
  String stateShareTextTruncated(int count) {
    return '文字が長すぎるため先頭$count文字のみ保持しました';
  }

  @override
  String stateSettingsMinimum(String bound) {
    return '$bound 以上にしてください';
  }

  @override
  String stateSettingsMaximum(String bound) {
    return '$bound 以下にしてください';
  }

  @override
  String stateSettingsMultiple(String bound) {
    return '$bound の倍数にしてください';
  }

  @override
  String stateSettingsMinLength(int count) {
    return '$count文字以上';
  }

  @override
  String stateSettingsMaxLength(int count) {
    return '$count文字以内';
  }

  @override
  String stateEngineHttpRejected(int status) {
    return 'エンジンがリクエストを拒否しました（$status）';
  }

  @override
  String stateGoalActionOffline(String action) {
    return '$action：エンジンに接続できません';
  }

  @override
  String stateHostRemoteLabel(String name) {
    return '$name · リモート';
  }

  @override
  String stateMarketHttpError(int status) {
    return 'プラグインカタログを開けませんでした（HTTP $status）';
  }

  @override
  String statePluginRuntimeIncompatible(String version) {
    return 'このプラグインは現在のDSHバージョン（$version）に対応していません。';
  }

  @override
  String statePluginRequiredVersion(String wanted, String current) {
    return 'このプラグインにはDSH $wanted が必要です（現在：$current）。';
  }

  @override
  String get statePluginRegistryUnreachable => 'レジストリに接続できませんでした';

  @override
  String statePluginNamedRegistryUnreachable(String registry) {
    return 'レジストリ（$registry）に接続できませんでした';
  }

  @override
  String statePluginBuildsPending(String builds) {
    return '承認待ち：$builds';
  }

  @override
  String statePluginRegistryProgress(String registry, int attempt, int attempts) {
    return '「$registry」からダウンロード中（$attempt/$attempts番目のレジストリ）';
  }

  @override
  String stateProviderServiceUnavailable(int status) {
    return 'サービスが一時的に利用できません（$status）';
  }

  @override
  String stateProviderServiceStatus(int status) {
    return 'サービスから $status が返されました';
  }

  @override
  String stateProviderKeySaveFailed(String reason) {
    return 'プロバイダは保存しましたがキーの保存に失敗しました：$reason';
  }

  @override
  String get stateListSeparator => '、';

  @override
  String stateScheduleCreatePrompt(String title, String rule, String args) {
    return '自動化タスク「$title」（$rule）を作成してください。\nschedule_create を1回だけ、以下の引数をそのまま使って呼び出してください。タスク内容は今すぐ実行しないでください。\n\n```json\n$args\n```';
  }

  @override
  String stateActionReason(String action, String reason) {
    return '$action：$reason';
  }

  @override
  String stateAlertPreviewRun(String value) {
    return '実行：$value';
  }

  @override
  String stateAlertPreviewWrite(String value) {
    return '書き込み：$value';
  }

  @override
  String stateAlertPreviewEdit(String value) {
    return '編集：$value';
  }

  @override
  String stateAlertPreviewOpen(String value) {
    return '開く：$value';
  }

  @override
  String stateAlertPreviewUse(String value) {
    return 'ツール使用：$value';
  }

  @override
  String get stateUiWeb => 'Web';

  @override
  String statePluginRegistryProgressUnknown(String registry, int attempt) {
    return '「$registry」からダウンロード中（$attempt番目のレジストリ）';
  }

  @override
  String get stateProviderTokenCountInvalid => '数値を入力してください（例：128K）';

  @override
  String get appSlogan => 'いつでもどこでも、思い立ったらGo！';

  @override
  String get statePasteEmpty => 'クリップボードに貼り付け可能なテキストがありません';

  @override
  String get statePasteDenied => '貼り付け権限が許可されませんでした。もう一度「貼り付け」をタップしてください';

  @override
  String get statePasteBusy => '貼り付け確認ダイアログがまだ閉じていません。完了またはキャンセルしてから再試行してください';

  @override
  String get statePasteFailed => 'クリップボードを読み取れませんでした。再試行するか手動で入力してください';

  @override
  String get systemActionsOpenedUi => '画面を開きました';

  @override
  String get systemActionsResultUnknown => '結果不明';

  @override
  String get systemActionsNotSupported => '非対応';

  @override
  String get systemActionsNotRun => '未実行';

  @override
  String get systemActionsDisclosureTitle => 'システム操作をオンにする前に';

  @override
  String get systemActionsDisclosureIntro => 'オンにすると、AI がチャットからアプリやシステム画面を開けるようになります。以下をご確認ください：';

  @override
  String get systemActionsDisclosureWhatTitle => 'できること';

  @override
  String get systemActionsDisclosureWhatBody =>
      'アプリ・リンクや、カレンダー・電話・共有・ナビ画面の起動、通知送信、クリップボード書き込み、およびユーザーへの手順引き継ぎを行えます。\n\nこのバージョンでシステムリマインダーが有効な場合は、アラームやタイマーも設定できます。';

  @override
  String get systemActionsDisclosureWhenTitle => '実行されるタイミング';

  @override
  String get systemActionsDisclosureWhenBody => 'チャットで必要になり、かつ DSH Go が前面にあるときだけ実行されます。デフォルトは毎回確認します（「フルアクセス」チャットを除く）。';

  @override
  String get systemActionsDisclosureWhoTitle => '結果の送信先';

  @override
  String get systemActionsDisclosureWhoBody => '実行結果はチャットに返され、選択中のモデルへ送信されます。';

  @override
  String get systemActionsDisclosureNeverTitle => '行わないこと';

  @override
  String get systemActionsDisclosureNeverBody => '画面の閲覧、他アプリのタップ、クリップボードの読み取りは行いません。発信・共有・予定作成の最終ステップは常にユーザーが確認します。';

  @override
  String get systemActionsDisclosureStopTitle => '停止方法';

  @override
  String get systemActionsDisclosureStopBody => 'いつでもここでオフにできます。引き継ぎ案内で「停止」をタップすることもできます。';

  @override
  String get systemActionsResultOpened => '画面を開きましたが、その先で完了したかは確認できません。';

  @override
  String get systemActionsResultContinued => '「続行」がタップされました。これは確認の記録のみで、他アプリ内の手順完了を保証するものではありません。';

  @override
  String get systemActionsResultNotified => '通知を送信しましたが、確認されたかは分かりません。';

  @override
  String get systemActionsResultReminder => 'システムリマインダーに登録しました。時間になるとシステムが発火し、エンジンは起動しません。';

  @override
  String get systemActionsResultClipboard => 'テキストをクリップボードに書き込みました。';

  @override
  String get systemActionsResultUnknownDetail => '呼び出しが実行された可能性がありますが、結果不明です。自動再試行はしないため、実際の状態をご確認ください。';

  @override
  String get systemActionsResultUnsupported => 'HarmonyOS 版ではこの操作に対応していないため、実行されませんでした。';

  @override
  String get systemActionsResultOffScreen => 'DSH Go が画面に表示されていなかったため、実行されませんでした。';

  @override
  String get systemActionsResultUnavailable => 'システム操作がオフまたは接続できないため実行されませんでした。「設定 → システム操作」を確認してください。';

  @override
  String get systemActionsResultStopped => '停止しました。';

  @override
  String get systemActionsResultTimeout => 'タイムアウトしたため結果が得られませんでした。';

  @override
  String get systemActionsResultNotRun => '実行されませんでした。';

  @override
  String get tavernTemperature => '温度';

  @override
  String tavernNumberRange(String min, String max) {
    return '$min から $max までの数値を入力してください';
  }

  @override
  String get updateCheck => 'アップデートを確認';

  @override
  String get updateAutoCheck => '自動でアップデートを確認';

  @override
  String get updateAutoCheckDaily => '1日1回確認';

  @override
  String get updateTileDownloading => 'ダウンロード中';

  @override
  String updateTileDownloadingPercent(int percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateTileVerifying => '検証中';

  @override
  String get updateTileReady => 'インストール可能';

  @override
  String get updateTileInstalling => 'インストール中';

  @override
  String updateTileSkipped(String version) {
    return '$version をスキップ済み';
  }

  @override
  String updateTileNewVersion(String version) {
    return '新バージョン $version';
  }

  @override
  String get updateTileUpToDate => '最新です';

  @override
  String get updateTileUnavailable => '現在確認できません';

  @override
  String get updateUpToDate => '最新バージョンです';

  @override
  String get updateCheckUnavailable => '現在アップデートを確認できません。しばらくしてから再試行してください';

  @override
  String get updateDownloadInterrupted => 'ダウンロードが中断されました';

  @override
  String get updateDownloadInterruptedMessage => 'ネットワークが切断されたか速度が遅すぎます。再試行すると続きからダウンロードします。';

  @override
  String get updateDownloadUnavailable => 'ダウンロード先を開けませんでした';

  @override
  String get updateDownloadUnavailableMessage => 'しばらくしてから再試行するか、リリースページから手動でダウンロードしてください。';

  @override
  String get updateChecksumFailed => 'パッケージの検証に失敗しました';

  @override
  String get updateChecksumFailedMessage => 'ファイルがリリースと一致しないため削除しました。再試行してください。';

  @override
  String get updateChecksumMissing => '検証情報がありません';

  @override
  String get updateChecksumMissingMessage => '安全のためアプリ内ではインストールしません。リリースページから手動でダウンロードしてください。';

  @override
  String get updateStorageWriteFailed => 'パッケージを保存できませんでした';

  @override
  String get updateStorageWriteFailedMessage => '空き容量が不足している可能性があります。容量を確保してから再試行してください。';

  @override
  String get updateFreeSpaceRetry => '空き容量を確保してから再試行してください。';

  @override
  String updateSpaceRequired(String size) {
    return '約 $size の空き容量が必要です。容量を確保してから再試行してください。';
  }

  @override
  String get updateSettingsOpenFailed => 'システム設定を開けませんでした';

  @override
  String get updateSettingsOpenFailedMessage => '「設定 → アプリ → DSH Go」で「不明なアプリのインストール」を許可してから戻ってください。';

  @override
  String get updateInstallCancelled => 'インストールをキャンセルしました';

  @override
  String get updateInstallCancelledMessage => 'パッケージは保存されているため、いつでも再インストールできます。';

  @override
  String get updateInstallUnconfirmed => 'インストール結果が未確認です';

  @override
  String get updateInstallUnconfirmedMessage => 'パッケージは保持されています。システムの通知を確認してから再試行するか、システムインストーラーで開いてください。';

  @override
  String get updateSignatureMismatch => '署名が一致しないため上書きできません';

  @override
  String get updateSignatureMismatchMessage =>
      '現在インストールされている版は署名が異なります（テストビルドなど）。先に旧版をアンインストールしてから新版をインストールしてください。\n\n注意：アンインストールすると、すべてのチャット、Linux環境、設定が消去されます。';

  @override
  String get updateWrongPackage => 'DSHのパッケージではありません';

  @override
  String get updateWrongPackageMessage => '誤ったファイルがダウンロードされたため削除しました。しばらくしてから再試行してください。';

  @override
  String get updateDowngradeBlocked => 'ダウングレードできません';

  @override
  String get updateDowngradeBlockedMessage => 'この端末のDSHの方がこのパッケージより新しいバージョンです。';

  @override
  String get updateIncompatible => 'この端末には非対応です';

  @override
  String get updateIncompatibleMessage => 'パッケージが要求するOSバージョンまたはCPUアーキテクチャがこの端末と一致しません。';

  @override
  String get updatePackageCorrupt => 'パッケージが破損しています';

  @override
  String get updatePackageCorruptMessage => '削除しました。もう一度ダウンロードしてください。';

  @override
  String get updateInstallBlocked => 'インストールがブロックされました';

  @override
  String get updateInstallBlockedMessage =>
      'システムのダイアログでインストールを許可してください。システムにブロックされる場合（Xiaomi端末など）は、下の「インストール経路」でShizukuまたはローカルADBをお試しください（再署名は不要です）。';

  @override
  String get updateInstallIncomplete => 'インストールが完了しませんでした';

  @override
  String get updateInstallIncompleteMessage => '再試行するか、リリースページから手動でダウンロードしてください。';

  @override
  String updateBrowserOpenFailed(String host, String path) {
    return 'ブラウザを開けませんでした。手動で $host$path にアクセスしてください';
  }

  @override
  String updateUpToDateVersion(String version) {
    return '最新バージョン $version です';
  }

  @override
  String updateCurrentVersion(String version) {
    return '現在 $version';
  }

  @override
  String get updateNewVersionFound => '新しいバージョンがあります';

  @override
  String get updateReleaseNotes => '更新内容';

  @override
  String get updateNoReleaseNotes => 'このバージョンのリリースノートはありません。';

  @override
  String get updateInstallKeepsData => 'インストール時にDSH Goは一度終了しますが、チャットと設定はそのまま残ります';

  @override
  String get updateNoCompatiblePackage => 'この端末に対応するパッケージがありません';

  @override
  String get updateDownloading => 'ダウンロード中';

  @override
  String updateDownloadSource(String source) {
    return '$source 経由';
  }

  @override
  String get updateDownloadInBackgroundNote => 'この画面を閉じてもダウンロードは継続します';

  @override
  String get updateVerifyingPackage => 'パッケージを検証中…';

  @override
  String get updateVerifyingPackageNote => 'リリースと一致するか確認しています';

  @override
  String get updateInstalling => 'インストール中…';

  @override
  String get updateConfirmInstallNote => 'システムのダイアログでインストールを確認してください';

  @override
  String get updatePackageDownloaded => 'パッケージをダウンロードしました';

  @override
  String get updateReadyToInstall => '検証を通過しました。インストールできます。';

  @override
  String get updateAllowInstall => 'DSH Goによるアプリのインストールを許可';

  @override
  String get updateAllowInstallMessage => 'システム設定で「不明なアプリのインストール」をオンにすると、戻った後に自動で続行します。';

  @override
  String get updateOpenReleasePage => 'リリースページを開く';

  @override
  String get updateUpdateNow => '今すぐ更新';

  @override
  String get updateSkipVersion => 'このバージョンをスキップ';

  @override
  String get updateInstallWithSystem => 'システムインストーラーでインストール';

  @override
  String get updateSystemInstallerFailed => 'システムインストーラーを開けませんでした';

  @override
  String get updateExportApk => 'パッケージを保存';

  @override
  String get updateExportApkTitle => 'パッケージを保存しますか？';

  @override
  String get updateExportApkMessage =>
      '検証済みのパッケージを「ダウンロード/DSH-Go」にコピーし、MTマネージャー等で再署名インストールできるようにします。\n\n注意：自己署名は公式署名と異なるため、今後のアプリ内更新はすべて「署名不一致」となり毎回手動での再署名が必要です。\n\n単にシステムにブロックされる場合（Xiaomi端末など）は、先に「インストール経路」のShizukuまたはローカルADBをお試しください（再署名不要）。';

  @override
  String updateExportApkDone(String path) {
    return '「ダウンロード/$path」に保存しました';
  }

  @override
  String get updateExportApkFailed => 'パッケージを保存できませんでした';

  @override
  String get updateCancelDownload => 'ダウンロードをキャンセル';

  @override
  String get updateDownloadInBackground => 'バックグラウンドで続行';

  @override
  String get updateVerifying => '検証中…';

  @override
  String get updateInstallingBusy => 'インストール中…';

  @override
  String get updateOpenPermissionSettings => '設定を開く';

  @override
  String updateNoAbiPackage(String abi) {
    return 'このバージョンにはまだ $abi 用パッケージがありません。リリースページをご確認ください。';
  }

  @override
  String get updateNoPackage => 'このバージョンにはまだパッケージがありません。リリースページをご確認ください。';

  @override
  String updateDownloadingPercent(int percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateDesktopInstallRestart => 'インストールして再起動';

  @override
  String get updateDesktopInstallingNote => 'インストーラーを起動しています。更新完了後にアプリは自動で再起動します。';

  @override
  String get updateDesktopOpenInstaller => 'インストーラーを手動で開く';

  @override
  String get usageStatsTitle => '匿名の利用統計を送信';

  @override
  String get usageStatsSection => 'DSH Goの改善に協力';

  @override
  String get usageStatsFooter =>
      'DSH Goの機能利用回数、トークン使用量、端末・バージョン情報のみを集計します。チャット内容、キャラクターカード、ファイル、アカウント情報は含まれません。Google ML Kit SDKの計測には影響しません。';

  @override
  String get usageNoticeBody => 'チャット内容や個人情報は含まれません。いつでもオフにできます。';

  @override
  String get usageUpgradeNotice => 'DSH Goの改善に役立てるため、匿名の利用統計機能を追加しました。\nチャット内容や個人情報は含まれません。';

  @override
  String get usageV4Welcome => '機能の利用状況とトークン使用量を日単位で集計します。チャット内容は含まれず、いつでもオフにできます。';

  @override
  String get usageV4Notice => '機能の利用状況、トークン使用量、クラッシュ情報を日単位で集計します。チャット内容は含まれません。';

  @override
  String get usageUpgradeLearn => '詳しく見る';

  @override
  String get usageUpgradeOff => 'オフにする';

  @override
  String get usageStatsAndroidFooter => '匿名の機能統計を送信します（チャット、ファイル、アカウント情報は含みません）。オフにするとAndroidでは基本的な日次アクティブ数のみを集計します。';

  @override
  String viewArtifactSaved(String value) {
    return '$valueに保存しました';
  }

  @override
  String get viewDownloadFolder => 'ダウンロード/';

  @override
  String get viewArtifactNoPreview => 'プレビューできません';

  @override
  String get viewArtifactNotText => 'テキストファイルではありません';

  @override
  String get viewArtifactLarge => 'ファイルが大きすぎます';

  @override
  String get viewArtifactMissing => 'ファイルが見つかりません';

  @override
  String get viewArtifactNotFile => 'ファイルではありません';

  @override
  String get viewArtifactOpenFailed => '開けませんでした';

  @override
  String get viewArtifactMore => 'その他の操作';

  @override
  String get viewWorkspace => 'ワークスペース';

  @override
  String get viewArtifactEmpty => '空のファイル';

  @override
  String viewArtifactLines(int count) {
    return 'ファイルが大きいため先頭$count行のみ表示します';
  }

  @override
  String viewArtifactRows(int count) {
    return '先頭$count行のみ表示します';
  }

  @override
  String get viewArtifactColumns => '先頭200列のみ表示します';

  @override
  String viewArtifactWorksheet(int value) {
    return 'シート $value';
  }

  @override
  String get viewArtifactEmptySheet => '空のシート';

  @override
  String get viewArtifactEmptyTable => '空の表';

  @override
  String get viewArtifactConvertFailed => '変換できませんでした';

  @override
  String get viewArtifactConverting => 'PDFプレビューに変換中…';

  @override
  String get viewArtifactImageFailed => 'この画像を表示できません';

  @override
  String get viewArtifactPhoneOpen => '端末のアプリで開く';

  @override
  String get viewArtifactPdfFailed => 'このPDFを開けません。ほかのアプリでお試しください';

  @override
  String viewArtifactPages(int count) {
    return '全$countページ';
  }

  @override
  String viewArtifactPage(int value) {
    return '$valueページ';
  }

  @override
  String get viewBalanceInvalidKey => 'キーが無効なため残高を確認できません';

  @override
  String get viewBalancePrefix => '残高 ';

  @override
  String get viewBalanceLowSuffix => '・残高不足';

  @override
  String get viewBalanceUnavailableSuffix => '・利用不可';

  @override
  String get viewBalanceTopUp => 'チャージ';

  @override
  String get viewBalanceTitle => 'DeepSeek残高';

  @override
  String get viewBalanceKeyRequired => 'APIキーを入力すると残高を確認できます';

  @override
  String get viewBalanceKeyInvalid => 'APIキーが無効なため残高を確認できません';

  @override
  String viewBalancePaid(String value) {
    return 'チャージ分 $value';
  }

  @override
  String viewBalanceGranted(String value) {
    return '付与分 $value';
  }

  @override
  String get viewBalanceLow => '残高不足';

  @override
  String get viewBalanceUnavailable => '現在利用できません';

  @override
  String get viewBalanceChecking => '残高を確認中…';

  @override
  String get viewBalanceCheckFailed => '現在残高を確認できません';

  @override
  String get viewBalanceNoAlert => '通知しない';

  @override
  String get viewBalanceBannerHidden => '今回の起動中は残高通知を表示しません';

  @override
  String get viewBalanceTurnOff => '通知をオフ';

  @override
  String viewBalanceBelow(String value) {
    return '$value未満';
  }

  @override
  String get viewBalanceAlert => '低残高アラート';

  @override
  String get viewBalanceThreshold => '通知しきい値';

  @override
  String get viewBalanceGoTopUp => 'チャージへ';

  @override
  String viewBalanceRemaining(String value) {
    return '残高はあと$valueです';
  }

  @override
  String get viewBalanceModelDisabled => '残高不足のためモデルを停止しました';

  @override
  String get viewBalanceRestore => 'チャージ後に再開';

  @override
  String get viewUiIncomplete => 'ビューの生成が完了していません';

  @override
  String get viewUiInvalid => 'このビューは書式エラーがあります';

  @override
  String get viewUiResend => '再送信を依頼';

  @override
  String viewChartUnit(String value) {
    return '単位：$value';
  }

  @override
  String viewChartSeries(int value) {
    return '系列 $value';
  }

  @override
  String get viewChartTotal => '合計';

  @override
  String get viewChartBar => '棒グラフ';

  @override
  String get viewChartHorizontalBar => '横棒グラフ';

  @override
  String get viewChartLine => '折れ線グラフ';

  @override
  String get viewChartDonut => 'ドーナツチャート';

  @override
  String viewUiResendMessage(Object value) {
    return '前の dsh-ui ビューを表示できませんでした：$value。修正して再送信してください。';
  }

  @override
  String viewUiBytesLimit(int first, int second) {
    return 'ビューが$firstバイトあり、上限の$secondバイトを超えています';
  }

  @override
  String get viewUiEmptyCode => 'コードブロックが空です';

  @override
  String viewUiInvalidJson(String message) {
    return '有効なJSONではありません（$message）';
  }

  @override
  String get viewUiJsonRepaired => 'コメントまたは末尾カンマを無視しました';

  @override
  String get viewUiExpectedObject => 'コンポーネントオブジェクトである必要があります';

  @override
  String viewUiDepthLimit(int first, int second) {
    return '階層が$first層あり、上限の$second層を超えています';
  }

  @override
  String get viewUiMissingType => 'type がありません';

  @override
  String viewUiUnknownComponent(String value) {
    return '不明なコンポーネント $value';
  }

  @override
  String viewUiAvailableTypes(String first, String second) {
    return '$first；利用可能：$second';
  }

  @override
  String viewUiExpectedChildren(int limit) {
    return '1〜$limit個のコンポーネントの配列である必要があります';
  }

  @override
  String viewUiHiddenItems(int count) {
    return '省略済み：ほか$count件が非表示です';
  }

  @override
  String viewUiNodeLimit(int first, int second) {
    return 'コンポーネントが$first個を超えたため、末尾$second件を省略しました';
  }

  @override
  String viewUiChildLimit(int first, int second) {
    return '項目が$first件を超えたため、末尾$second件を省略しました';
  }

  @override
  String get viewUiExpectedString => '文字列である必要があります';

  @override
  String viewUiTextLimit(int first, int second) {
    return '$first文字あり、上限の$second文字を超えています';
  }

  @override
  String get viewUiTextTruncated => '省略済み：文字数が長すぎます';

  @override
  String get viewUiExpectedFinite => '有限の数値である必要があります';

  @override
  String get viewUiYes => 'はい';

  @override
  String get viewUiNo => 'いいえ';

  @override
  String get viewUiExpectedStringNumber => '文字列または数値である必要があります';

  @override
  String viewUiUnknownTone(String value) {
    return '不明な tone $value を無視しました。利用可能：good, warn, bad';
  }

  @override
  String viewUiUnknownChart(String value) {
    return '不明なチャート $value のため棒グラフとして描画しました。利用可能：bar, hbar, line, donut';
  }

  @override
  String get viewUiExpectedCategories => '空でないラベル配列である必要があります';

  @override
  String viewUiCategoryLimit(int first, int second) {
    return 'カテゴリが$first個あり、上限の$second個を超えています';
  }

  @override
  String viewUiFirstPoints(int limit) {
    return '先頭$limit個の点のみ表示します';
  }

  @override
  String viewUiExpectedSeries(String shape) {
    return '各要素が $shape である空でない配列である必要があります';
  }

  @override
  String get viewUiSkippedSeries => '数値の配列である必要があります。この系列をスキップしました';

  @override
  String viewUiValuesCategories(int first, int second) {
    return '値$first個に対してカテゴリ$second個のため、余分を切り捨て不足を空欄にしました';
  }

  @override
  String viewUiNonFiniteValues(int count) {
    return '有限数でない値$count個を空欄にしました';
  }

  @override
  String get viewUiNoSeries => '描画できる系列がありません';

  @override
  String viewUiDonutSeries(int count) {
    return 'ドーナツチャートは1系列のみ描画するため、残りの$count系列を無視しました';
  }

  @override
  String get viewUiFirstSeries => '最初の1系列のみ描画します';

  @override
  String viewUiSeriesLimit(int first, int second) {
    return '系列が$first組あり、上限の$second組を超えています';
  }

  @override
  String viewUiFirstSeriesCount(int limit) {
    return '先頭$limit系列のみ表示します';
  }

  @override
  String get viewUiNoFiniteValues => '有効な有限数値がありません';

  @override
  String viewUiTruncated(String value) {
    return '省略済み：$value';
  }

  @override
  String viewUiExpectedCompare(int limit, String shape) {
    return '各要素が $shape である2〜$limit件の配列である必要があります';
  }

  @override
  String viewUiItemLimit(int first, int second) {
    return '$first件あり、上限の$second件を超えています';
  }

  @override
  String viewUiFirstItems(int limit) {
    return '先頭$limit件のみ表示します';
  }

  @override
  String viewUiSkippedCompare(String shape) {
    return '$shape である必要があります。スキップしました';
  }

  @override
  String get viewUiSkippedItemLabel => '空でない文字列である必要があります。この項目をスキップしました';

  @override
  String viewUiRowLimit(int first, int second) {
    return '$first行あり、上限の$second行を超えています';
  }

  @override
  String get viewUiSkippedRow => '[名前, 値] である必要があります。スキップしました';

  @override
  String get viewUiNoItems => '描画できる項目がありません';

  @override
  String viewUiFirstRows(int limit) {
    return '各項目とも先頭$limit行のみ表示します';
  }

  @override
  String viewUiExpectedSteps(String shape) {
    return '各要素が $shape である空でない配列である必要があります';
  }

  @override
  String viewUiStepLimit(int first, int second) {
    return '$firstステップあり、上限の$secondステップを超えています';
  }

  @override
  String viewUiFirstSteps(int limit) {
    return '省略済み：先頭$limitステップのみ表示します';
  }

  @override
  String viewUiSkippedStep(String shape) {
    return '$shape である必要があります。スキップしました';
  }

  @override
  String viewUiUnknownStatus(String value) {
    return '不明なステータス $value のため todo として描画しました。利用可能：done, current, todo, failed';
  }

  @override
  String get viewUiNoSteps => '描画できるステップがありません';

  @override
  String viewUiUnknownCalloutTone(String value) {
    return '不明な tone $value のため info として描画しました。利用可能：info, good, warn, bad';
  }

  @override
  String viewUiExpectedOptions(int limit, String shape) {
    return '各要素が $shape である1〜$limit個の選択肢配列である必要があります';
  }

  @override
  String viewUiOptionLimit(int first, int second) {
    return '選択肢が$first個あり、上限の$second個を超えています';
  }

  @override
  String viewUiFirstOptions(int limit) {
    return '省略済み：先頭$limit個の選択肢のみ表示します';
  }

  @override
  String viewUiDuplicateLabel(String value) {
    return '重複した label $value をスキップしました';
  }

  @override
  String get viewUiNoOptions => '使用できる選択肢がありません';

  @override
  String viewUiSummaryBody(String value) {
    return '[ビュー] $value';
  }

  @override
  String viewUiSummaryTitleBody(String first, String second) {
    return '[ビュー] $first：$second';
  }

  @override
  String get viewUiSummaryInvalid => '[ビュー]（書式エラーのため表示できませんでした）';

  @override
  String viewUiSummaryText(String value) {
    return 'テキスト：$value';
  }

  @override
  String viewUiSummaryChart(String summary) {
    return 'チャート：$summary';
  }

  @override
  String viewUiSummaryCompare(String value) {
    return '比較：$value';
  }

  @override
  String viewUiSummarySteps(String value) {
    return 'ステップ：$value';
  }

  @override
  String viewUiSummaryCallout(String value) {
    return '補足：$value';
  }

  @override
  String viewUiSummaryOptions(String value) {
    return '選択肢：$value';
  }

  @override
  String viewUiSummaryConfirm(String first, String second) {
    return '確認：$first/$second';
  }

  @override
  String viewUiReplyChoice(String value) {
    return '選択：$value';
  }

  @override
  String viewUiReplyConfirm(String value) {
    return '確認：$value';
  }

  @override
  String viewUiReplyCancel(String value) {
    return 'キャンセル：$value';
  }

  @override
  String viewUiReplyOther(String value) {
    return 'その他：$value';
  }

  @override
  String get viewUiFreeTextHint => 'その他（自由入力）';

  @override
  String viewUiChosenOther(String value) {
    return '入力済み：$value';
  }

  @override
  String viewUiChosen(String value) {
    return '選択済み：$value';
  }

  @override
  String get viewUiConfirmed => '確認済み';

  @override
  String viewUiConfirmedValue(String value) {
    return '確認済み：$value';
  }

  @override
  String viewUiCancelledValue(String value) {
    return 'キャンセル済み：$value';
  }

  @override
  String get viewUiReplied => '返信済み';

  @override
  String get viewUiGenerating => 'ビューを生成中';

  @override
  String get viewUiReplyAfterEnd => '返信の完了後に選択できます';

  @override
  String get viewUiExpired => '期限切れ';

  @override
  String get viewUiNotStarted => '未開始';

  @override
  String get viewUiMultiple => '複数選択可';

  @override
  String get viewSuggestWorkspace => 'ワークスペースを見る';

  @override
  String get viewSuggestWorkspacePrompt => 'ワークスペースにあるファイルやプロジェクトを確認して、簡潔に紹介してください。';

  @override
  String get viewSuggestWordCount => 'スクリプトを書く';

  @override
  String get viewSuggestWordCountPrompt => 'テキストファイル内で出現頻度の高い上位20語を集計するPythonスクリプトを書いて実行し、結果を見せてください。';

  @override
  String get viewSuggestNode => 'プロジェクトを作成';

  @override
  String get viewSuggestNodePrompt => 'ワークスペースにTypeScriptと最小限のユニットテストを備えたNode.jsプロジェクトを新規作成してください。';

  @override
  String get viewSuggestGit => 'Gitを解説';

  @override
  String get viewSuggestGitPrompt => '具体例を使って git rebase と git merge の違いと、それぞれの使い分けを説明してください。';

  @override
  String get viewSuggestWorkspaceHint => 'ファイルとプロジェクトを一覧';

  @override
  String get viewSuggestWordCountHint => '単語頻度を集計して実行';

  @override
  String get viewSuggestNodeHint => 'テスト付きNode.js';

  @override
  String get viewSuggestGitHint => 'rebaseとmergeの違い';

  @override
  String get viewTipNext => '次のヒント';

  @override
  String viewTipLabel(String value) {
    return 'ヒント：$value';
  }

  @override
  String get viewTipSteer => '生成中に送信ボタンを長押しすると、軌道修正・キュー追加・割り込みができます';

  @override
  String get viewTipMidRun => 'AIの作業中でもメッセージを送れます。次のステップですぐ確認されます';

  @override
  String get viewTipSlash => '/ を入力するとコマンドを呼び出せます（コンテキスト圧縮・モデル切替など）';

  @override
  String get viewTipMention => '@ を入力するとワークスペースのファイルや別のチャットを直接参照できます';

  @override
  String get viewTipReplyMenu => 'AIの返信を長押しすると、コピー・引用・再生成ができます';

  @override
  String get viewTipEditResend => '自分のメッセージを長押しして編集・再送信しても、元のチャットは残ります';

  @override
  String get viewTipQuote => '返信の一部を選択して「引用」をタップすると、その部分だけ深掘りできます';

  @override
  String get viewTipTitleDetails => '上部のチャットタイトルをタップすると、変更履歴・ファイル・ターミナルを見られます';

  @override
  String get viewTipContextRing => '＋ボタンの外側のリングはコンテキスト使用量です。タップして詳細を確認できます';

  @override
  String get viewTipDrawerMenu => 'サイドバーのチャットを長押しすると、ピン留め・名前変更・アーカイブができます';

  @override
  String get viewTipSearch => '全文検索対応のホストでは、タイトルだけでなくチャット本文も検索できます';

  @override
  String get viewTipSettingsSearch => 'サイドバーの設定ボタンを長押しすると、設定項目を直接検索できます';

  @override
  String get viewTipQuickPanel => 'チャット画面で左へスワイプすると、クイックパネルが開きます';

  @override
  String get viewTipFolderNewChat => 'サイドバーのフォルダを長押しすると、その中ですぐ新しいチャットを始められます';

  @override
  String get viewTipSwitchHost => 'サイドバー下部のホスト名をタップすると、パソコン上のDSHに切り替えられます';

  @override
  String get viewTipPasteImage => 'キーボードのスクリーンショットや画像は、そのまま入力欄に貼り付けられます';

  @override
  String get viewTipLauncher => 'アプリアイコンを長押しすると、音声質問や新しいチャットをすぐ開けます';

  @override
  String get viewTipActivityStrip => '生成中にステータスバーをタップすると、このターンの詳細トレースを見られます';

  @override
  String get viewTipImageZoom => '画像表示中はダブルタップやピンチで拡大縮小、長押しで保存できます';

  @override
  String get viewTipQueuedRecall => '送信待ちのメッセージは入力欄へ戻して編集し直せます';

  @override
  String get viewTipKeyboard => 'キーボード接続時：Ctrl+Enterで送信、Escを2回押して停止';

  @override
  String get viewTipShareIn => 'ほかのアプリから文字や画像をDSH Goへ共有すると、すぐ新しいチャットを始められます';

  @override
  String get viewTipShareSelect => 'チャット共有時は長押ししてなぞると、複数のメッセージをまとめて選べます';

  @override
  String get viewTipChartDrag => '返信内のチャートは左右にドラッグして各ポイントの数値を確認できます';

  @override
  String get viewTipCopyPath => '変更カード内のファイルを長押しすると、ファイルパスをコピーできます';

  @override
  String get viewTipAnswerInline => 'AIから質問されたときは、入力欄にそのまま入力すれば回答できます';

  @override
  String get viewTipWallpaper => '壁紙はドラッグや拡大縮小に加えて、ぼかしや明るさも調整できます';

  @override
  String get viewTipModelHere => 'この場でモデル・プリセット・権限を変更できます（このチャットのみ適用）';

  @override
  String get viewNewChatFolder => 'フォルダ';

  @override
  String get viewNewChatPresetTitle => 'このチャットのプリセット';

  @override
  String get viewNewChatPermissionTitle => 'このチャットの権限';

  @override
  String get viewNewChatDefault => 'デフォルト';

  @override
  String get viewNewChatUnavailable => '利用不可';

  @override
  String get viewNewChatChange => '変更';

  @override
  String get viewNewChatModesFailed => 'プリセットまたは権限を設定できなかったため、メッセージは送信されませんでした';

  @override
  String get viewGreetingMorning => 'おはようございます';

  @override
  String get viewGreetingNoon => 'こんにちは';

  @override
  String get viewGreetingAfternoon => 'こんにちは';

  @override
  String get viewGreetingEvening => 'こんばんは';

  @override
  String get viewGreetingNight => '遅くまでお疲れさまです';

  @override
  String get viewEmptySubtitle => '今日は何をしましょうか？';

  @override
  String get viewEmptyStarting => 'エンジンを起動中…';

  @override
  String get viewEmptyConnecting => 'エンジンに接続中…';

  @override
  String get viewEmptyDisconnected => 'エンジン未接続';

  @override
  String get viewEmptyReconnect => '再接続';

  @override
  String viewEmptyWorkspace(String value) {
    return '「$value」内';
  }

  @override
  String get viewEmptySwitchWorkspace => 'ワークスペースを切り替え';

  @override
  String get viewEmptyHostDefaultDirectory => 'ホストの既定フォルダ';

  @override
  String get viewScheduleTitle => '自動化タスク';

  @override
  String get viewScheduleRefreshFailed => '更新できませんでした';

  @override
  String get viewScheduleNone => '進行中のタスクはありません';

  @override
  String viewScheduleNext(String value) {
    return '次回 $value';
  }

  @override
  String get viewScheduleUntitled => '無題のタスク';

  @override
  String get viewScheduleSendFailed => '送信できませんでした';

  @override
  String get viewScheduleEnded => '終了済み';

  @override
  String get viewScheduleUpcoming => '次回の予定';

  @override
  String get viewScheduleSending => '送信中…';

  @override
  String get viewScheduleRunNow => '今すぐ実行';

  @override
  String get viewScheduleManage => '管理';

  @override
  String viewScheduleToday(String value) {
    return '今日 $value';
  }

  @override
  String viewScheduleTomorrow(String value) {
    return '明日 $value';
  }

  @override
  String viewScheduleYesterday(String value) {
    return '昨日 $value';
  }

  @override
  String viewScheduleWeekday(String first, String second) {
    return '$first曜 $second';
  }

  @override
  String get viewScheduleDue => 'まもなく実行';

  @override
  String viewScheduleDaysAhead(int count) {
    return '$count日後';
  }

  @override
  String viewScheduleDaysOverdue(int count) {
    return '$count日超過';
  }

  @override
  String viewScheduleSingleLabel(String title) {
    return '自動化タスク：$title';
  }

  @override
  String viewScheduleCountLabel(int count) {
    return '$count件の自動化タスク';
  }

  @override
  String get viewModelSelect => 'モデルを選択';

  @override
  String get viewModelThinkingOff => 'オフ';

  @override
  String get viewModelThinkingMinimal => '最小';

  @override
  String get viewModelThinkingLow => '低';

  @override
  String get viewModelThinkingMedium => '中';

  @override
  String get viewModelThinkingHigh => '高';

  @override
  String get viewModelThinkingMax => '最大';

  @override
  String viewModelLabel(String value) {
    return 'モデル：$value';
  }

  @override
  String viewModelEffortLabel(String value) {
    return '思考レベル $value';
  }

  @override
  String get viewModelLoadFailed => 'モデル一覧の読み込みに失敗しました';

  @override
  String get viewModelDisconnected => 'エンジン未接続';

  @override
  String get viewModelConnectHint => '接続するとモデルを選択できます';

  @override
  String get viewModelEffort => '思考レベル';

  @override
  String get viewModelKeyRequired => 'APIキーが必要です';

  @override
  String get viewModelProvidersHint => 'DeepSeekおよびその他のモデルチャンネルに対応';

  @override
  String get viewModelEnterKey => 'APIキーを入力';

  @override
  String get viewModelAddProvider => 'ほかのチャンネルを追加';

  @override
  String get viewModelNone => '利用可能なモデルがありません';

  @override
  String get viewModelKeyHint => 'キーがまだ有効になっていないか期限切れの可能性があります';

  @override
  String get viewModelManageProviders => 'チャンネルを管理';

  @override
  String get viewContinuePrompt => '添付したチャットの続きを話してください：';

  @override
  String viewContinueRange(int first, int second, int third) {
    return '第$first〜$secondターン（全$thirdターン）';
  }

  @override
  String viewContinueHeader(String value) {
    return '> 共有されたDSH Goチャット・$value\n';
  }

  @override
  String get viewContinueUser => '\n## ユーザー\n\n';

  @override
  String viewImageCount(int count) {
    return '画像$count枚';
  }

  @override
  String viewContinueAttachments(String value) {
    return '\n（添付：$value）\n';
  }

  @override
  String get viewContinueAssistant => '\n## アシスタント\n\n';

  @override
  String get viewContinueInterrupted => '\n（返信が中断されました）\n';

  @override
  String get viewContinueFailed => '（失敗）';

  @override
  String get viewContinueDeclined => '（拒否されました）';

  @override
  String get viewContinueCancelled => '（キャンセル済み）';

  @override
  String get viewLinkWeek => '7日間';

  @override
  String get viewLinkMonth => '30日間';

  @override
  String get viewLinkForever => '無期限';

  @override
  String get viewShareChat => 'チャット';

  @override
  String get viewShareNoPermission => 'ストレージ権限がないため保存できませんでした';

  @override
  String get viewShareOpenFailed => '共有メニューを開けませんでした';

  @override
  String get viewShareLinkFailed => 'リンクを作成できませんでした。しばらくしてからお試しください';

  @override
  String viewShareLinkText(String first, String second) {
    return '「$first」・DSH Goチャット\n$second';
  }

  @override
  String get viewShareEmpty => 'このチャットにはまだ内容がありません';

  @override
  String viewShareMessageCount(int count) {
    return '$count件のメッセージ';
  }

  @override
  String viewShareToolCount(int count) {
    return 'ツール呼び出し$count回';
  }

  @override
  String get viewShareFileHint => 'DSH Goで再生して続きを話せます';

  @override
  String get viewShareWebHint => 'オフラインでもあらゆるブラウザで開けます';

  @override
  String get viewShareMarkdownHint => 'プレーンテキストでどこでも読めます';

  @override
  String get viewShareLinkHint => 'エンドツーエンド暗号化。サーバーは内容を読めません';

  @override
  String get viewSharePreview => 'プレビュー';

  @override
  String get viewShareWhole => 'チャット全体';

  @override
  String get viewShareScopeReply => 'この返信';

  @override
  String get viewShareScopePicked => '選択したメッセージ';

  @override
  String get viewShareThinking => '思考プロセス';

  @override
  String get viewShareIncludeTools => 'ツール呼び出し';

  @override
  String get viewShareChatFile => 'チャットファイル';

  @override
  String get viewShareWebPage => 'Webページ';

  @override
  String get viewShareLink => 'リンク';

  @override
  String get viewShareAsImage => '画像';

  @override
  String get viewShareAsFile => 'ファイル';

  @override
  String get viewShareAsText => 'テキスト';

  @override
  String get viewShareRedacted => '機密キーをマスク済み';

  @override
  String get viewShareAdjust => '調整';

  @override
  String viewShareTooLarge(int value) {
    return '$value MBを超えています。範囲を狭めてください';
  }

  @override
  String get viewShareCreateLink => 'リンクを作成';

  @override
  String get viewShareStop => '共有を停止';

  @override
  String get viewShareStopTitle => '共有を停止しますか？';

  @override
  String get viewShareStopped => '共有を停止しました';

  @override
  String get viewQrCode => 'QRコード';

  @override
  String viewShareTurn(int value) {
    return '第$valueターン';
  }

  @override
  String get viewReplayContinue => '続きを話す';

  @override
  String viewReplayTurns(int first, int second) {
    return '第$first〜$secondターン';
  }

  @override
  String viewReplaySeconds(int count) {
    return '$count秒';
  }

  @override
  String viewReplayMinutes(int count) {
    return '$count分';
  }

  @override
  String get viewReplayFull => '全文';

  @override
  String get viewReplayPause => '一時停止';

  @override
  String get viewReplayRestart => '最初から再生';

  @override
  String get viewReplayPlay => '再生';

  @override
  String viewReplaySpeed(int value) {
    return '再生速度 $value×';
  }

  @override
  String get viewTemplatePaper => 'ペーパー';

  @override
  String get viewTemplateGlass => 'グラス';

  @override
  String get viewTemplateCard => 'カード';

  @override
  String get viewShareProjectQr => 'プロジェクトQRコード';

  @override
  String get viewShareBrandLine => 'スマホで使うDSH・スキャンして入手';

  @override
  String get viewShareBrandLineNoQr => 'スマホで使うDSH';

  @override
  String viewShareSteps(int count) {
    return '$countステップ';
  }

  @override
  String get viewShareWebSearch => 'Web検索';

  @override
  String get viewShareOpenPage => 'Webページを開く';

  @override
  String get viewShareRunCommand => 'コマンド実行';

  @override
  String get viewShareReadFile => 'ファイル閲覧';

  @override
  String get viewShareEditFile => 'ファイル編集';

  @override
  String get viewShareSubagent => 'サブエージェント';

  @override
  String get viewShareSkill => 'スキル使用';

  @override
  String get viewSharePresentFiles => 'ファイル出力';

  @override
  String get viewShareWorkflow => 'ワークフロー';

  @override
  String get viewSharePlugin => 'プラグイン呼び出し';

  @override
  String get viewShareStars => 'Star';

  @override
  String viewSharePluginTitle(String value) {
    return 'DSHプラグイン「$value」';
  }

  @override
  String viewShareInstallCommand(String value) {
    return 'インストール：dsh plugin add $value';
  }

  @override
  String viewSharePhoneInstall(String value) {
    return 'スマホでワンタップ導入：$value';
  }

  @override
  String get viewShareImages => '画像';

  @override
  String get viewSharePickMessages => 'メッセージを選択';

  @override
  String viewShareDoneCount(int count) {
    return '完了（$count）';
  }

  @override
  String get viewShareImageMarker => '〔画像〕';

  @override
  String viewShareImagesMarker(int count) {
    return '〔画像$count枚〕';
  }

  @override
  String get viewShareYou => 'あなた';

  @override
  String get viewShareImageFailed => '画像を作成できませんでした。もう一度お試しください';

  @override
  String get viewShareQuestion => '質問';

  @override
  String get viewShareModelSteps => 'モデルと手順';

  @override
  String get viewShareImagePreview => '共有画像プレビュー';

  @override
  String get viewShareSaveImage => '画像を保存';

  @override
  String viewScheduleHoursAhead(int count) {
    return '$count時間後';
  }

  @override
  String viewScheduleHoursOverdue(int count) {
    return '$count時間超過';
  }

  @override
  String viewScheduleMinutesAhead(int count) {
    return '$count分後';
  }

  @override
  String viewScheduleMinutesOverdue(int count) {
    return '$count分超過';
  }

  @override
  String viewScheduleSecondsAhead(int count) {
    return '$count秒後';
  }

  @override
  String viewScheduleSecondsOverdue(int count) {
    return '$count秒超過';
  }

  @override
  String viewScheduleDate(String date, String clock) {
    return '$date $clock';
  }

  @override
  String viewScheduleYearDate(String year, String date, String clock) {
    return '$year年$date $clock';
  }

  @override
  String viewScheduleWeekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': '月',
      '2': '火',
      '3': '水',
      '4': '木',
      '5': '金',
      '6': '土',
      'other': '日',
    });
    return '$_temp0';
  }

  @override
  String viewReplayDate(String month, int day) {
    return '$month月$day日';
  }

  @override
  String viewReplayHours(int count) {
    return '$count時間';
  }

  @override
  String viewReplayHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String viewUiHundredMillion(String value) {
    return '$value億';
  }

  @override
  String viewUiTenThousand(String value) {
    return '$value万';
  }

  @override
  String viewUiMillion(String value) {
    return '${value}M';
  }

  @override
  String get viewListSeparator => '、';

  @override
  String get viewAttachmentSeparator => '、';

  @override
  String viewUiInvalidJsonOffset(String message, int offset) {
    return '有効なJSONではありません（$message、$offset文字目付近）';
  }

  @override
  String get viewUiUnavailableChart => 'チャートを表示できません';

  @override
  String get viewUiUnavailableMetric => '指標を表示できません';

  @override
  String get viewUiUnavailableCompare => '比較を表示できません';

  @override
  String get viewUiUnavailableSteps => 'ステップを表示できません';

  @override
  String get viewUiUnavailableCallout => '補足を表示できません';

  @override
  String get viewUiUnavailableOptions => '選択肢を表示できません';

  @override
  String get viewUiUnavailableConfirm => '確認を表示できません';

  @override
  String get viewUiUnavailableText => 'テキストを表示できません';

  @override
  String get viewUiUnavailableGroup => 'このグループを表示できません';

  @override
  String get viewUiUnavailablePart => 'この部分を表示できません';

  @override
  String viewScheduleSingleNextLabel(String title, String when) {
    return '自動化タスク：$title、次回$when';
  }

  @override
  String viewScheduleCountNextLabel(int count, String when) {
    return '$count件の自動化タスク、次回$when';
  }

  @override
  String get viewUiSkippedStepLabel => '文字列である必要があります。このステップをスキップしました';

  @override
  String viewLabeledValue(String label, String value) {
    return '$label：$value';
  }

  @override
  String viewDescribedValue(String label, String description) {
    return '$label、$description';
  }

  @override
  String get viewSemicolonSeparator => '；';

  @override
  String viewChartSemantics(String kind, String data) {
    return '$kind。$data';
  }

  @override
  String viewMetricSemantics(String label, String value) {
    return '$label $value';
  }

  @override
  String viewMetricCaptionSemantics(String label, String value, String caption) {
    return '$label $value、$caption';
  }

  @override
  String viewScheduleZone(String rule, String city, String offset) {
    return '$rule（$city・$offset）';
  }

  @override
  String viewContinueNotice(String text) {
    return '\n（$text）\n';
  }

  @override
  String viewShareAltMarker(String alt) {
    return '〔$alt〕';
  }

  @override
  String get viewModelThinkingXhigh => '超高度';

  @override
  String viewUiDialectWebOnly(String kind) {
    return '$kind・Web版で表示';
  }

  @override
  String get viewUiDialectKindInteractive => 'インタラクティブ要素';

  @override
  String get viewUiDialectKindChart => 'チャート';

  @override
  String get viewUiDialectKindDiagram => '図解';

  @override
  String get viewUiDialectKindImage => '画像';

  @override
  String get viewUiDialectKindAudio => '音声';

  @override
  String get viewUiDialectKindVideo => '動画';

  @override
  String get viewUiDialectKindScene => '3Dシーン';

  @override
  String get viewUiDialectKindFiles => 'ファイルツリー';

  @override
  String get viewUiDialectKindMap => '地図';

  @override
  String get viewUiDialectKindOther => 'この部分';

  @override
  String get viewUiDialectInvalid => 'このブロックはWeb版で表示されます';

  @override
  String get viewUiDialectNote => 'Web版で表示';

  @override
  String get viewShowSource => 'ソースを見る';

  @override
  String get viewShowRendered => '表示を見る';

  @override
  String get viewPageClosed => 'ページを閉じました';

  @override
  String get viewPreviewBackdrop => '背景を変更';

  @override
  String get viewAudioUnsupported => 'この端末ではこの音声を直接再生できません';

  @override
  String viewZipSummary(int count, String size) {
    return '$count件のファイル・展開後 $size';
  }

  @override
  String get viewZipFilter => 'ファイルを絞り込む';

  @override
  String get viewZipNoMatch => '一致するファイルがありません';

  @override
  String get viewZipEmpty => 'アーカイブが空です';

  @override
  String get viewZipUnreadable => 'アーカイブ内の目次を読み込めません';

  @override
  String get viewZipEncrypted => '暗号化済み';

  @override
  String get viewAudioBack => '15秒戻る';

  @override
  String get viewAudioForward => '15秒進む';

  @override
  String get viewPlaybackSpeed => '再生速度';

  @override
  String get viewUiPlotRange => '範囲は [最小, 最大] の形式で指定してください';

  @override
  String get viewUiPlotEmpty => '描画できる関数・点・マーカーがありません';

  @override
  String get viewUiQuizAnswer => 'answer には0始まりのインデックスか選択肢の原文を指定してください';

  @override
  String viewUiSummaryPlot(String value) {
    return '関数グラフ：$value';
  }

  @override
  String viewUiSummaryQuiz(String value) {
    return 'クイズ：$value';
  }

  @override
  String viewUiReplyForm(String value) {
    return '送信：$value';
  }

  @override
  String get viewUiSubmitted => '送信済み';

  @override
  String viewUiSubmittedValue(String value) {
    return '送信済み：$value';
  }

  @override
  String get viewUiSubmitAfterEnd => '返信の完了後に送信できます';

  @override
  String get viewUiQuizCorrect => '正解です';

  @override
  String get viewUiQuizWrong => 'もう少し考えてみましょう';

  @override
  String viewUiQuizAnswerIs(String value) {
    return '正解：$value';
  }

  @override
  String get viewUiQuizCheck => '答え合わせ';

  @override
  String get viewUiQuizRetry => 'もう一度試す';

  @override
  String get viewUiQuizPickAll => '当てはまるものをすべて選択';

  @override
  String get viewChartArea => '面グラフ';

  @override
  String get viewAppUntitled => 'ミニアプリ';

  @override
  String get viewAppStreaming => 'ミニアプリを作成中';

  @override
  String get viewAppWriting => '作成中';

  @override
  String viewAppLines(int count) {
    return '$count行';
  }

  @override
  String get viewAppIncomplete => 'ミニアプリの作成が完了しませんでした';

  @override
  String viewAppTooLarge(int size, int limit) {
    return 'ミニアプリのサイズが$size KBあり、上限の$limit KBを超えているため実行しませんでした';
  }

  @override
  String get viewAppUnsupported => 'この端末ではミニアプリを実行できません。以下はソースコードです';

  @override
  String get viewAppStarting => 'ミニアプリを起動中';

  @override
  String get viewAppTapToRun => 'タップして実行';

  @override
  String get viewAppInFullscreen => '全画面で実行中';

  @override
  String get viewAppFullscreen => '全画面';

  @override
  String get viewAppReload => '再実行';

  @override
  String get viewAppSource => 'ソース';

  @override
  String get viewAppClosed => 'ミニアプリを停止しました';

  @override
  String viewAppErrors(int count) {
    return '$count件のエラー';
  }

  @override
  String get viewAppFix => 'AIに修正を依頼';

  @override
  String viewAppFixMessage(String title, String errors) {
    return 'ミニアプリ「$title」の実行中にエラーが発生しました：\n$errors\n修正したうえで完全な dsh-app をもう一度出力してください。';
  }

  @override
  String viewAppOpenLink(String host) {
    return 'ブラウザで $host を開きますか？';
  }

  @override
  String get viewAppOk => 'OK';

  @override
  String get viewAppLeft => 'ミニアプリが自身のページから移動しようとしたため再読み込みしました';

  @override
  String get viewChartScatter => '散布図';

  @override
  String get viewChartBubble => 'バブルチャート';

  @override
  String get viewChartRadar => 'レーダーチャート';

  @override
  String get viewChartGauge => 'ゲージ';

  @override
  String get viewChartHeatmap => 'ヒートマップ';

  @override
  String get viewChartStackedBar => '積み上げ縦棒グラフ';

  @override
  String get viewChartStackedHorizontalBar => '積み上げ横棒グラフ';

  @override
  String get viewChartStackedArea => '積み上げ面グラフ';

  @override
  String get viewChartCombo => '複合グラフ（棒・折れ線）';

  @override
  String viewChartUnitRight(String value) {
    return '右軸：$value';
  }

  @override
  String viewChartAxisTitle(String label, String unit) {
    return '$label（$unit）';
  }

  @override
  String get viewChartX => 'x';

  @override
  String get viewChartY => 'y';

  @override
  String get viewChartSize => 'サイズ';

  @override
  String viewChartTarget(String value) {
    return '目標 $value';
  }

  @override
  String get viewChartNoData => 'データなし';

  @override
  String viewChartPointsSemantics(int count, String xLow, String xHigh, String yLow, String yHigh) {
    return '$count個の点、xは$xLowから$xHigh、yは$yLowから$yHigh';
  }

  @override
  String viewChartTrendSemantics(String value) {
    return 'トレンド傾き $value';
  }

  @override
  String viewChartGaugeSemantics(String value, String low, String high) {
    return '$value、範囲 $low〜$high';
  }

  @override
  String viewChartHeatSemantics(int rows, int columns, String high, String low) {
    return '$rows行 × $columns列、最大 $high、最小 $low';
  }

  @override
  String viewChartSummaryPoints(String kind, int count) {
    return '$kind、$count個の点';
  }

  @override
  String viewChartSummaryHeat(int rows, int columns, String where, String value) {
    return 'ヒートマップ $rows×$columns、最大 $where=$value';
  }

  @override
  String viewChartUnknownKind(String value) {
    return '不明なチャート種別 $value のため棒グラフとして描画しました。利用可能：bar, hbar, line, area, donut, scatter, radar, gauge, heatmap, gantt, funnel, waterfall, boxplot, candlestick';
  }

  @override
  String viewChartRadarAxes(int count) {
    return 'レーダーチャートには3〜12個の軸（categories）が必要ですが$count個のため、棒グラフとして描画しました';
  }

  @override
  String get viewChartStackedKinds => '積み上げできるのは bar・hbar・area のみのため、stacked を無視しました';

  @override
  String get viewChartSkippedPoints => '各点が x と y を持つ配列である必要があります。この系列をスキップしました';

  @override
  String viewChartBadPoints(int count) {
    return '$count個の点に有効な x または y（いずれも有限数）がないためスキップしました';
  }

  @override
  String viewChartPointLimit(int first, int second) {
    return '点が$first個あり、上限の$second個を超えています';
  }

  @override
  String viewChartGaugeRange(String low, String high) {
    return 'max は min より大きい必要があるため、$low〜$highに変更しました';
  }

  @override
  String viewChartBadBands(int count) {
    return 'bands の$count件に to または tone がないため無視しました';
  }

  @override
  String get viewChartExpectedMatrix => '2次元配列（各行が数値の配列）である必要があります';

  @override
  String viewChartHeatLimit(int max, int maxRows, int maxColumns, int rows, int columns) {
    return 'ヒートマップの上限は最大$maxRows行・$maxColumns列・合計$maxセルのため、先頭$rows行・$columns列のみ描画します';
  }

  @override
  String viewChartFirstCells(int rows, int columns) {
    return '先頭$rows行 × $columns列のみ描画します';
  }

  @override
  String get viewChartGantt => 'ガントチャート';

  @override
  String get viewChartFunnel => 'ファネルチャート';

  @override
  String get viewChartWaterfall => 'ウォーターフォールチャート';

  @override
  String get viewChartBoxplot => '箱ひげ図';

  @override
  String get viewChartCandlestick => 'ローソク足チャート';

  @override
  String get viewChartToday => '今日';

  @override
  String get viewChartMilestone => 'マイルストーン';

  @override
  String get viewChartProgress => '進捗';

  @override
  String viewChartDayCount(int count) {
    return '$count日';
  }

  @override
  String viewChartHoursText(String value) {
    return '$value時間';
  }

  @override
  String viewChartDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String viewChartTaskSemantics(String name, String from, String to) {
    return '$name：$from〜$to';
  }

  @override
  String viewChartProgressSemantics(String value) {
    return '進捗 $value';
  }

  @override
  String viewChartMilestoneSemantics(String name, String at) {
    return '$name：$at、マイルストーン';
  }

  @override
  String viewChartSummaryGantt(int count, String from, String to) {
    return 'ガントチャート、$count件、$from〜$to';
  }

  @override
  String get viewChartShareOfFirst => '初期段階比';

  @override
  String get viewChartConversion => '転換率';

  @override
  String viewChartStageSemantics(String label, String value, String rate) {
    return '$label $value、転換率 $rate';
  }

  @override
  String get viewChartRunningTotal => '累計';

  @override
  String viewChartStepSemantics(String label, String change, String total) {
    return '$label $change、累計 $total';
  }

  @override
  String viewChartTotalSemantics(String label, String total) {
    return '$label：合計 $total';
  }

  @override
  String get viewChartMedian => '中央値';

  @override
  String viewChartOutliers(int count) {
    return '外れ値$count件';
  }

  @override
  String viewChartBoxSemantics(String label, String min, String q1, String median, String q3, String max) {
    return '$label：最小 $min、第1四分位 $q1、中央値 $median、第3四分位 $q3、最大 $max';
  }

  @override
  String viewChartMedianOf(String label, String value) {
    return '$label 中央値 $value';
  }

  @override
  String get viewChartOpen => '始値';

  @override
  String get viewChartHigh => '高値';

  @override
  String get viewChartLow => '安値';

  @override
  String get viewChartClose => '終値';

  @override
  String get viewChartVolume => '出来高';

  @override
  String get viewChartChange => '騰落';

  @override
  String viewChartCandleSemantics(
    int count,
    String from,
    String to,
    String high,
    String low,
    String close,
    String change,
  ) {
    return '$count本、$from〜$to：高値 $high、安値 $low、最終終値 $close、騰落 $change';
  }

  @override
  String viewChartSummaryCandles(int count, String close, String change) {
    return 'ローソク足$count本、最終終値 $close（$change）';
  }

  @override
  String get viewChartExpectedTasks => '各項目に name・start と end または days を持つタスク配列である必要があります';

  @override
  String viewChartBadTasks(int count) {
    return '$count件に読み取り可能な start 日付（例：2026-12-01）がないためスキップしました';
  }

  @override
  String viewChartTaskSwapped(int count) {
    return '$count件で end が start より前のため入れ替えました';
  }

  @override
  String get viewChartBadDate => '2026-12-01 のような日付である必要があります';

  @override
  String viewChartItemLimit(int count, int limit) {
    return '$count件あり、上限の$limit件を超えています';
  }

  @override
  String viewChartFirstItems(int limit) {
    return '先頭$limit件のみ描画します';
  }

  @override
  String get viewChartExpectedStages => '各項目に label と value を持つ段階配列である必要があります';

  @override
  String viewChartNegativeStages(int count) {
    return '$count個の段階が0未満のため0として描画しました';
  }

  @override
  String get viewChartExpectedSteps => '各項目に label と value を持つステップ配列である必要があります（合計項目は total: true）';

  @override
  String get viewChartExpectedBoxes => '各項目に values または min・q1・median・q3・max を持つ箱配列である必要があります';

  @override
  String viewChartBadBoxes(int count) {
    return '$count個の箱から数値を読み取れないためスキップしました';
  }

  @override
  String viewChartBoxOrder(int count) {
    return '$count個の箱で5つの数値が昇順になっていないため並べ替えました';
  }

  @override
  String viewChartBoxValueLimit(int limit) {
    return '各箱で読み取る数値は最大$limit件です';
  }

  @override
  String get viewChartExpectedCandles => '各要素に t・o・h・l・c を持つローソク足配列である必要があります';

  @override
  String viewChartBadCandles(int count) {
    return '$count本に有効な始値・高値・安値・終値がないためスキップしました';
  }

  @override
  String viewChartCandleRange(int count) {
    return '$count本で高値／安値が始値・終値を含んでいないため拡張しました';
  }

  @override
  String viewChartLastCandles(int limit) {
    return '直近$limit本のみ描画します';
  }

  @override
  String get viewChartOutliersName => '外れ値';

  @override
  String get viewChartCountName => '個数';

  @override
  String get viewChartQuartiles => '四分位';

  @override
  String get viewChartWhiskers => 'ひげの範囲';

  @override
  String viewChartLongTasks(int count, int years) {
    return '$count件のタスクが$years年を超えているため$years年として描画しました';
  }

  @override
  String get viewFullOpen => '全画面で見る';

  @override
  String get viewFullReset => 'リセット';

  @override
  String get viewFullPlotHint => 'ピンチで拡大縮小・ドラッグで移動・ダブルタップでリセット';

  @override
  String get viewFullChartHint => 'ピンチで拡大縮小・左右にスワイプ';

  @override
  String get viewFullChart => 'チャート';

  @override
  String get viewFullPlot => '関数グラフ';

  @override
  String get viewFullTable => '表';

  @override
  String get viewCardShareImage => '画像を共有';

  @override
  String get viewCardCopyText => 'テキストをコピー';

  @override
  String get viewCardCopyData => 'データをコピー';

  @override
  String viewTimerAlarmText(String length) {
    return '$lengthが経過しました';
  }

  @override
  String viewTimerAlarmHours(int count) {
    return '$count時間';
  }

  @override
  String viewTimerAlarmMinutes(int count) {
    return '$count分';
  }

  @override
  String viewTimerAlarmSeconds(int count) {
    return '$count秒';
  }

  @override
  String get viewTimerAlarmChannel => 'タイマー';

  @override
  String get viewTimerAlarmOff => '通知がオフのため、アプリがバックグラウンドにあるときは時間になってもお知らせできません';

  @override
  String get viewTimerAlarmSettings => 'オンにする';

  @override
  String get viewUiTimerStart => '開始';

  @override
  String get viewUiTimerPause => '一時停止';

  @override
  String get viewUiTimerResume => '再開';

  @override
  String get viewUiTimerReset => 'リセット';

  @override
  String get viewUiTimerPaused => '一時停止中';

  @override
  String get viewUiTimerDone => '時間になりました';

  @override
  String viewUiTimerDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '日');
    return '$_temp0';
  }

  @override
  String get viewUiTimerLeftTitle => 'カウントダウン';

  @override
  String get viewUiTimerSinceTitle => '経過時間';

  @override
  String viewUiTimerLeft(int days, String rest) {
    return '残り$days日 $rest';
  }

  @override
  String viewUiTimerSince(int days, String rest) {
    return '$days日 $rest経過';
  }

  @override
  String get viewUiTimerUntil => 'カウントダウンには読み取り可能な日時が必要です（例：2026-12-31T00:00:00+08:00）';

  @override
  String get viewUiTimerSeconds => 'タイマーの長さは1秒から1日の間で指定してください';

  @override
  String viewUiSummaryTimer(String value) {
    return 'タイマー：$value';
  }

  @override
  String viewUiChecklistFirst(int limit) {
    return '先頭$limit件のみ表示';
  }

  @override
  String viewUiChecklistProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get viewUiChecklistAllDone => 'すべて完了';

  @override
  String get viewUiChecklistClear => 'チェックをクリア';

  @override
  String viewUiSummaryChecklist(String value) {
    return 'チェックリスト：$value';
  }

  @override
  String viewUiSummaryApp(String value) {
    return '[ミニアプリ] $value';
  }

  @override
  String get visitCalendarTitle => '訪れた日';

  @override
  String get visitStreakLabel => '連続来訪';

  @override
  String visitDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '日');
    return '$_temp0';
  }

  @override
  String get visitThisMonth => '今月';

  @override
  String get visitInAll => '合計';

  @override
  String get visitMonthPrevious => '先月';

  @override
  String get visitMonthNext => '来月';

  @override
  String visitDayCame(String date) {
    return '$date、来訪';
  }

  @override
  String get visitMilestoneFirst => 'はじめての泡、海辺へようこそ';

  @override
  String get visitMilestone3 => '3日連続、クジラがあなたを覚えました';

  @override
  String get visitMilestone7 => 'まる1週間、海辺におなじみの顔ができました';

  @override
  String get visitMilestone14 => '2週間連続、波までもあなたを見覚えています';

  @override
  String get visitMilestone30 => '30日連続、1か月分の泡がたまりました';

  @override
  String get visitMilestone100 => '100日目、この海の一部はあなたのものです';

  @override
  String get visitMilestone365 => 'まる1年、毎日会いに来てくれてありがとう';

  @override
  String visitTopLine(int count) {
    return '$count日訪れました';
  }

  @override
  String get talkHeatPastYear => '過去1年間のチャット';

  @override
  String talkHeatTurnsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ターン');
    return '$_temp0';
  }

  @override
  String get talkHeatLess => '少';

  @override
  String get talkHeatMore => '多';

  @override
  String talkHeatBest(int count) {
    return '最多の日は$countターン話しました';
  }

  @override
  String get talkHeatEmpty => '1ターンチャットすると、今日のマスが灯ります';

  @override
  String get talkHeatFilling => '過去のチャットを読み込んでいます…';

  @override
  String get wallpaperTitle => '壁紙';

  @override
  String get wallpaperDefault => 'デフォルト';

  @override
  String get wallpaperCustom => 'カスタム';

  @override
  String get wallpaperFrame => '位置を調整';

  @override
  String get wallpaperBlur => 'ぼかし';

  @override
  String get wallpaperLighten => '明るくする';

  @override
  String get wallpaperDim => '暗くする';

  @override
  String get wallpaperGuard => '文字の視認性を自動で保つ';

  @override
  String get wallpaperGuardHint => 'オフにすると上のスライダー設定がそのまま反映され、0にすると元の画像が表示されます';

  @override
  String get wallpaperGuardMotionHint => 'アニメーション再生中は文字色のみを調整し、画像にオーバーレイを重ねません';

  @override
  String get wallpaperPlay => 'アニメーションを再生';

  @override
  String get wallpaperPlayHint => '視差効果を減らす設定がオンのときは最初のフレームのみ表示します';

  @override
  String get wallpaperPlayVideo => '動画を再生';

  @override
  String get wallpaperPlayVideoHint => '視差効果を減らす設定またはライトモード時は最初のフレームのみ表示します';

  @override
  String get wallpaperVolume => '動画の音声';

  @override
  String get wallpaperReplaceMedia => '画像または動画を変更';

  @override
  String get wallpaperReplace => '画像を変更';

  @override
  String get wallpaperPreview => 'プレビュー';

  @override
  String get wallpaperPreviewPaused => 'プレビュー・アニメーション一時停止中';

  @override
  String get wallpaperPreviewReducedMotion => 'プレビュー・視差効果低減のため最初のフレームのみ表示';

  @override
  String get wallpaperPreviewLightweight => 'プレビュー・ライトモードのため最初のフレームのみ表示';

  @override
  String get wallpaperFooter =>
      'ホーム・チャット・ドロワーに適用されます。ライトモードでは「明るくする」、ダークモードでは「暗くする」が有効になります。PNG、JPEG、WebP、GIF（15 MB以内）';

  @override
  String get wallpaperFooterMedia =>
      'ホーム・チャット・ドロワーに適用されます。ライトモードでは「明るくする」、ダークモードでは「暗くする」が有効になります。画像（PNG、JPEG、WebP、GIF）は15 MB以内、MP4動画は30 MB以内でループ再生され、音声は既定でオフです';

  @override
  String get wallpaperChanged => '壁紙を変更しました';

  @override
  String get wallpaperTooLarge => '画像サイズが15 MBを超えています';

  @override
  String get wallpaperOverLimit => 'ファイルサイズが30 MBを超えています';

  @override
  String get wallpaperUnsupported => 'PNG、JPEG、WebP、GIFに対応しています';

  @override
  String get wallpaperUnsupportedMedia => 'PNG、JPEG、WebP、GIF、MP4に対応しています';

  @override
  String get wallpaperUnreadable => 'この画像を読み込めませんでした';

  @override
  String get wallpaperUnavailable => '写真ライブラリを開けませんでした';

  @override
  String get wallpaperBroken => '読み込めません';

  @override
  String get wallpaperEditorHint => 'ドラッグ・ピンチで拡大縮小';

  @override
  String get wallpaperEditorReset => 'リセット';

  @override
  String get wallpaperSampleTitle => '週末は海へ';

  @override
  String get wallpaperSampleStatus => 'たった今';

  @override
  String get wallpaperSampleQuestion => '今週の土曜日は海に行くのに向いていますか？';

  @override
  String get wallpaperSampleAnswer => 'はい。土曜日の午後は晴れ、風も穏やかで波は50cm未満と、今週でいちばん良いコンディションです。';

  @override
  String get wallpaperSampleNote => '夕方は急に冷え込むので、薄手の上着を持っていくと安心です。';

  @override
  String get wallpaperSampleTool => '3つの天気ソースを確認しました';

  @override
  String get searchKwWallpaper => '背景,背景画像,チャット背景,カスタム背景,背景変更,ぼかし,壁紙画像,アニメーション,ライブ壁紙,GIF,動画壁紙,MP4,壁紙音声';

  @override
  String get webTitle => 'DSH Web';

  @override
  String get webSshAppOnly => 'SSHトンネル経由のURLはアプリ内でのみ開けます';

  @override
  String get webRelayUnavailable => 'DSH Remote経由ではDSH Webを開けません。対象のPC上で開いてください';

  @override
  String get webSshHost => 'SSHホスト';

  @override
  String get webNativeFeatures => 'ネイティブ機能';

  @override
  String get webSwitchToNative => 'ネイティブ画面に戻る';

  @override
  String get webAppSettings => 'アプリ設定';

  @override
  String get webSwitchHost => 'ホストを切り替え';

  @override
  String get webAttachmentTooLarge => '添付ファイルが大きすぎるためDSH Webに渡せませんでした';

  @override
  String get webTextCopied => 'テキストをコピーしました。入力欄に貼り付けてください';

  @override
  String get webAttachmentFailed => '添付ファイルをDSH Webに渡せませんでした';

  @override
  String get webHostUnavailable => 'このホストではDSH Webを利用できません';

  @override
  String get webChatGone => 'このチャットはもう存在しません';

  @override
  String get webPageClosed => 'ページが閉じられました';

  @override
  String get webChatsWorkspaces => 'チャットとワークスペース';

  @override
  String get webRefresh => '更新';

  @override
  String get webOpenInBrowser => 'ブラウザで開く';

  @override
  String get webBrowserUnavailable => 'ブラウザでは開けません';

  @override
  String get webReopen => '開き直す';

  @override
  String get webPageNotOpened => 'ページを開けませんでした';

  @override
  String get webCheckConnection => 'ネットワークやエンジン状態を確認して再試行してください';

  @override
  String get webTargetSessionMissing => 'DSH Webでこのチャットが見つかりませんでした。ホームページを表示しています';

  @override
  String get webTargetNotLoaded => 'DSH Webの読み込みが完了していません';

  @override
  String get webTargetSettingsMissing => 'この設定ページが見つかりませんでした。ログインまたは対応プラグインの有効化が必要な場合があります';

  @override
  String get webTargetPluginMissing => 'このプラグインが見つかりませんでした。現在のプロファイルに含まれていない可能性があります';

  @override
  String get webTargetSidebarFailed => 'サイドバーを開けませんでした。先にDSH Webでこのチャットを開いてから再試行してください';

  @override
  String get webTargetCordisMissing => 'Cordisパネルが見つかりませんでした。プラグインが削除された可能性があります';

  @override
  String get webTargetNewChatFailed => '新しいチャットを作成できませんでした。DSH Webのホームページを表示しています';

  @override
  String get webTargetPageFailed => 'このページを直接開けませんでした。DSH Webのホームページを表示しています';

  @override
  String webConnectHostFirst(String name) {
    return '「$name」に未接続です。接続してからDSH Webを開いてください';
  }

  @override
  String get webTargetTabMissing => 'このタブが見つかりませんでした。対応プラグインが無効になっている可能性があります';
}
