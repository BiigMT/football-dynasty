from pathlib import Path
import sys
root=Path(sys.argv[1])
p=root/'lib/screens/become_legend_screen.dart'
s=p.read_text(encoding='utf-8')
imp="import '../widgets/pixel_art.dart';\nimport 'pixel_match_screen.dart';"
if imp not in s:
    anchor="import '../domain/player_simulation_engine.dart';"
    if anchor not in s: raise SystemExit('pixel import anchor missing')
    s=s.replace(anchor,anchor+"\n"+imp,1)
# Keep the legacy title string so existing navigation/widget tests remain valid.
s=s.replace("title:const Text('PLAYER CAREER HUB',style:TextStyle(fontWeight:FontWeight.w900))","title:const Text('BECOME A LEGEND',style:TextStyle(fontWeight:FontWeight.w900))")
# Add a pixel-art stadium/player hero and playable match launch to the existing career page.
anchor="      const SizedBox(height:12),\n      Row(children:[metric('APPS'"
insert="""      const SizedBox(height:12),
      PixelStadiumBanner(title:'YOUR CAREER. YOUR LEGACY.',subtitle:'PIXEL FOOTBALL • PLAYER CAREER'),
      const SizedBox(height:8),
      Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF1E252E),borderRadius:BorderRadius.circular(13)),child:Row(children:[
        PixelPlayerSprite(kit:const Color(0xFF2E6F5E),number:10,scale:1.05),
        const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text(p.name.toUpperCase(),style:const TextStyle(color:Color(0xFFE8DFD1),fontSize:16,fontWeight:FontWeight.w900)),
          Text(p.club+' • '+p.position+' • '+p.nationality,style:const TextStyle(color:Color(0xFF9AA5B4),fontSize:10)),
          const SizedBox(height:6),const Text('MATCH DAY READY',style:TextStyle(color:Color(0xFFD4A373),fontSize:9,fontWeight:FontWeight.w900))
        ]))
      ])),
      const SizedBox(height:10),
      SizedBox(width:double.infinity,child:FilledButton.icon(
        style:FilledButton.styleFrom(backgroundColor:const Color(0xFFD95D39),foregroundColor:const Color(0xFFE8DFD1),padding:const EdgeInsets.symmetric(vertical:14)),
        onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const PixelMatchScreen())),
        icon:const Icon(Icons.sports_soccer),label:const Text('PLAY PIXEL MATCH • MOVE / PASS / SHOOT'))),
      const SizedBox(height:12),
      Row(children:[metric('APPS'"""
if anchor not in s:
    if "PixelMatchScreen()" not in s: raise SystemExit('career stats insertion anchor missing')
else:
    s=s.replace(anchor,insert,1)
p.write_text(s,encoding='utf-8')
# Convert squad portrait cards to the same block-art player sprites.
sq=root/'lib/screens/squad_screen.dart'
if sq.exists():
    q=sq.read_text(encoding='utf-8')
    q=q.replace("import '../widgets/player_avatar_painter.dart';","import '../widgets/pixel_art.dart';")
    q=q.replace("ProceduralPlayerAvatar(playerName:p.name,jerseyColor:Color(career.userClub.colorValue),size:58)","PixelPlayerSprite(kit:Color(career.userClub.colorValue),number:p.number,scale:.52)")
    sq.write_text(q,encoding='utf-8')
# Give the agent screen a pixel player identity while retaining its contract controls.
ag=root/'lib/screens/agent_contracts_screen.dart'
if ag.exists():
    a=ag.read_text(encoding='utf-8')
    if "pixel_art.dart" not in a:
        a="import '../widgets/pixel_art.dart';\\n"+a
    a=a.replace("CircleAvatar(radius:27,backgroundColor:green,child:Icon(Icons.person_outline,color:bone,size:30))","const PixelPlayerSprite(kit:green,number:10,scale:.48)")
    ag.write_text(a,encoding='utf-8')
print('Pixel career hub, squad, agent identity and playable pixel match connected.')
