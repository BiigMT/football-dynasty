import 'package:flutter_test/flutter_test.dart';
import '../lib/domain/offline_career_engine.dart';

void main() {
  test('each character has 2,000 unique offline replies', () {
    final replies=CharacterReplyBank.forCharacter('Mum');
    expect(replies.length,2000);
    expect(replies.toSet().length,2000);
  });
  test('calendar advances one day and next-match simulation stops at match day', () {
    final engine=OfflineCareerEngine(start:DateTime(2026,7,1));
    final before=engine.currentDate;
    engine.advanceOneDay();
    expect(engine.currentDate.difference(before).inDays,1);
    engine.advanceUntilNextMatch();
    expect(engine.currentDate.weekday,DateTime.saturday);
  });
  test('weekly feed refreshes automatically with fresh posts', () {
    final engine=OfflineCareerEngine(start:DateTime(2026,7,1));
    for(var i=0;i<7;i++){engine.advanceOneDay();}
    expect(engine.feed.length,10);
    for(var i=0;i<7;i++){engine.advanceOneDay();}
    expect(engine.feed.length,20);
    expect(engine.feed.map((p)=>p.id).toSet().length,20);
  });
  test('match rating, career stats and relationship choices update', () {
    final engine=OfflineCareerEngine();
    final rating=engine.playTextMatch(shots:2,keyPasses:1,tackles:2,errors:0,minutes:90);
    expect(rating,inInclusiveRange(4,10));
    expect(engine.appearances,1);
    engine.relationshipChoice(supportive:true);
    expect(engine.relationshipTrust,74);
  });
}
