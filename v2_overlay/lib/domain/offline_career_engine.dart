import 'dart:math';

enum CareerEventType { training, match, recovery, media, nationalTeam, relationship }

class CareerEvent {
  const CareerEvent(this.day, this.type, this.title, this.description);
  final int day;
  final CareerEventType type;
  final String title, description;
}

class FeedPost {
  const FeedPost({required this.id, required this.week, required this.author,
    required this.handle, required this.text, required this.likes});
  final String id, author, handle, text;
  final int week, likes;
}

class CharacterReplyBank {
  CharacterReplyBank._();
  /// Exactly 2,000 distinct local replies per character, assembled offline.
  static List<String> forCharacter(String character) {
    final name = character.trim().isEmpty ? 'Friend' : character.trim();
    const openers = ['I have been thinking about you','I saw what happened today','I wanted to check in','You have been on my mind','I watched your progress','Can we talk for a moment','I heard the latest news','I hope you are doing alright','I have something to tell you','I am proud of your effort'];
    const middles = ['and I believe in you','and keep your head up','and remember to stay focused','and do not forget your people','and take it one day at a time','and your hard work is showing','and there is more ahead','and you deserve some rest','and celebrate the small wins','and keep being yourself'];
    const endings = ['How are you feeling?','Tell me when you are free.','I am here if you need me.','What is your plan tomorrow?','Do not let one bad day define you.','Keep pushing.','I will cheer you on.','Get some rest.','I want to hear all about it.','We will talk soon.','You can do this.','I am listening.','That is all I wanted to say.','Stay safe.','One step at a time.','I hope that makes you smile.','Let me know what happens next.','You have got this.','I am happy to hear from you.','Take care of yourself.'];
    final lines = <String>[];
    for (final a in openers) { for (final b in middles) { for (final c in endings) { lines.add('$name: $a, $b. $c'); } } }
    return List.unmodifiable(lines);
  }
}

class OfflineCareerEngine {
  OfflineCareerEngine({int seed = 20261226, DateTime? start})
      : _random = Random(seed),
        currentDate = DateTime(start?.year ?? 2026, start?.month ?? 7, start?.day ?? 1);
  final Random _random;
  DateTime currentDate;
  int overall=60, sharpness=75, stamina=90, confidence=65;
  int relationshipTrust=70, relationshipAffection=65;
  int goals=0, assists=0, appearances=0, totalRatingTenths=0, nationalCaps=0;
  int contractWeeks=52, followers=120, _lastFeedWeek=-1;
  final List<CareerEvent> events=[];
  final List<FeedPost> feed=[];
  final List<String> notifications=[];
  int get dayNumber => currentDate.difference(DateTime(currentDate.year,1,1)).inDays+1;
  int get weekNumber => (dayNumber-1)~/7+1;

  /// One tap advances exactly one in-game calendar day.
  void advanceOneDay() {
    currentDate=currentDate.add(const Duration(days:1));
    if(currentDate.weekday==DateTime.monday) { contractWeeks=max(0,contractWeeks-1); _refreshWeeklyFeed(); }
    if(currentDate.weekday==DateTime.saturday) { stamina=min(100,stamina+8); sharpness=min(100,sharpness+2); }
    events.add(CareerEvent(dayNumber,CareerEventType.recovery,'Career day ${currentDate.day}','A new day begins.'));
  }

  /// Stops on the next match day; it does not play the match automatically.
  int advanceUntilNextMatch({int maxDays=35}) {
    for(var i=1;i<=maxDays;i++) {
      advanceOneDay();
      if(currentDate.weekday==DateTime.saturday) {
        events.add(CareerEvent(dayNumber,CareerEventType.match,'Match day','Your next fixture is ready.'));
        return i;
      }
    }
    return maxDays;
  }

  void _refreshWeeklyFeed() {
    if(_lastFeedWeek==weekNumber) return;
    _lastFeedWeek=weekNumber;
    const authors=[('Kafue Football Daily','@KafueDaily'),('Zambia Match Centre','@ZMMatchCentre'),('The Touchline','@TheTouchline'),('Football Fans Zambia','@FansZambia'),('Scout Watch Africa','@ScoutWatchAfrica'),('Club Media Desk','@ClubMedia')];
    const posts=['A new week, a fresh chance to make a statement.','Training ground reports suggest the squad is working hard.','Supporters are discussing the latest performances.','The next fixture is getting closer. Who will step up?','Young talent continues to make headlines across the league.','Consistency separates promising players from great ones.','The coaching staff will be watching performances closely.','Fans are sharing predictions for the coming match.','A big opportunity could be waiting for a player in good form.','The football calendar never stops. Stay ready.'];
    final order=List<int>.generate(posts.length,(i)=>i)..shuffle(_random);
    for(var i=0;i<10;i++) {
      final author=authors[_random.nextInt(authors.length)];
      feed.insert(0,FeedPost(id:'w${weekNumber}_$i',week:weekNumber,author:author.$1,handle:author.$2,text:posts[order[i]],likes:20+_random.nextInt(1800)));
    }
    if(feed.length>120) feed.removeRange(120,feed.length);
    notifications.add('New fictional social posts for week $weekNumber.');
  }

  double playTextMatch({required int shots,required int keyPasses,required int tackles,required int errors,required int minutes}) {
    final raw=6.0+shots*.12+keyPasses*.16+tackles*.10+confidence/100*.25-errors*.28+(minutes >= 75 ? .15 : 0);
    final rating=(raw.clamp(4.0,10.0)*10).round()/10;
    appearances++; totalRatingTenths+=(rating*10).round();
    stamina=max(20,stamina-max(8,minutes~/5));
    confidence=(confidence+(rating>=7?3:-2)).clamp(0,100);
    events.add(CareerEvent(dayNumber,CareerEventType.match,'Full-time • $rating','$shots shots, $keyPasses key passes, $tackles tackles.'));
    return rating;
  }
  void train({required String attribute}) {
    sharpness=max(0,sharpness-4); stamina=max(0,stamina-6);
    overall=min(99,overall+(_random.nextInt(100)<8?1:0));
    events.add(CareerEvent(dayNumber,CareerEventType.training,'Training completed','$attribute session completed.'));
  }
  void recordGoal({bool assist=false}) { if(assist){assists++;}else{goals++;} }
  void nationalTeamCallUp() { nationalCaps++; events.add(CareerEvent(dayNumber,CareerEventType.nationalTeam,'National team call-up','Selected for international duty.')); }
  void relationshipChoice({required bool supportive}) {
    relationshipTrust=(relationshipTrust+(supportive?4:-6)).clamp(0,100);
    relationshipAffection=(relationshipAffection+(supportive?3:-4)).clamp(0,100);
    events.add(CareerEvent(dayNumber,CareerEventType.relationship,'Relationship update',supportive?'You made time for someone important.':'Your choice caused some tension.'));
  }
  double get averageMatchRating => appearances==0?0:totalRatingTenths/10/appearances;
}
