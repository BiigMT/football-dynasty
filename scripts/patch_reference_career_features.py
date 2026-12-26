from pathlib import Path
import sys
root=Path(sys.argv[1])
p=root/'lib/screens/agent_contracts_screen.dart'
p.parent.mkdir(parents=True,exist_ok=True)
p.write_text("""import 'package:flutter/material.dart';
class AgentContractsScreen extends StatefulWidget {
 const AgentContractsScreen({super.key});
 @override State<AgentContractsScreen> createState()=>_AgentContractsScreenState();
}
class _AgentContractsScreenState extends State<AgentContractsScreen> {
 static const bg=Color(0xFF14191F), panel=Color(0xFF1E252E), bone=Color(0xFFE8DFD1), terracotta=Color(0xFFD95D39), green=Color(0xFF2E6F5E), gold=Color(0xFFD4A373);
 int tab=0, wage=850, clause=1200000, choice=-1; double patience=.72; String notice='';
 @override Widget build(BuildContext context)=>Scaffold(backgroundColor:bg,appBar:AppBar(backgroundColor:bg,title:const Text('AGENT & CONTRACTS',style:TextStyle(fontWeight:FontWeight.w900))),body:ListView(padding:const EdgeInsets.all(16),children:[
 Row(children:[const Text('WEEK 24',style:TextStyle(color:gold,fontWeight:FontWeight.w900)),const Spacer(),Text('JANUARY TRANSFER WINDOW',style:TextStyle(color:bone.withOpacity(.6),fontSize:10))]),const SizedBox(height:14),
 Row(children:[for(final entry in ['OFFERS','SPONSORS','PR & RUMORS'].asMap().entries) Expanded(child:Padding(padding:const EdgeInsets.only(right:5),child:InkWell(onTap:()=>setState(()=>tab=entry.key),child:Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:tab==entry.key?terracotta:panel,borderRadius:BorderRadius.circular(8)),child:Text(entry.value,textAlign:TextAlign.center,style:const TextStyle(fontSize:10,fontWeight:FontWeight.w900))))))]),
 const SizedBox(height:16),if(tab==0)...offer() else if(tab==1)...sponsors() else ...rumors()])));
 Widget box(Widget c)=>Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(13)),child:c);
 List<Widget> offer()=>[box(Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('YOUR REPRESENTATIVE',style:TextStyle(color:gold,fontSize:9,fontWeight:FontWeight.w900)),const SizedBox(height:5),const Text('M. Banda • Player Agent',style:TextStyle(color:bone,fontSize:18,fontWeight:FontWeight.w900)),const Text('Commission 8% • Network rating 82',style:TextStyle(color:green,fontSize:11)),
 const Divider(height:25,color:Colors.white12),const Text('TRANSFER OFFER',style:TextStyle(color:gold,fontSize:10,fontWeight:FontWeight.w900)),const SizedBox(height:8),const Text('LUSAKA ATHLETIC',style:TextStyle(color:bone,fontSize:23,fontWeight:FontWeight.w900)),const Text('Zambian Super League • 3-year contract',style:TextStyle(color:bone,fontSize:11)),
 const SizedBox(height:12),const Text('GUARANTEED STARTER • 84% PROJECTED MINUTES',style:TextStyle(color:green,fontSize:10,fontWeight:FontWeight.w900)),const SizedBox(height:6),const LinearProgressIndicator(value:.84,color:green,backgroundColor:bg),
 const SizedBox(height:15),Text('WEEKLY WAGE • K'+wage.toString(),style:const TextStyle(color:bone,fontWeight:FontWeight.bold)),Slider(value:wage.toDouble(),min:300,max:1800,divisions:30,activeColor:terracotta,onChanged:(v)=>setState(()=>wage=v.round())),
 Text('RELEASE CLAUSE • K'+clause.toString(),style:const TextStyle(color:bone,fontWeight:FontWeight.bold)),Slider(value:clause.toDouble(),min:300000,max:3000000,divisions:27,activeColor:gold,onChanged:(v)=>setState(()=>clause=v.round())),
 const SizedBox(height:8),const Text('CLUB PATIENCE',style:TextStyle(color:gold,fontSize:10,fontWeight:FontWeight.w900)),LinearProgressIndicator(value:patience,color:green,backgroundColor:bg),
 const SizedBox(height:12),const Text('YOUR AGENT SAYS',style:TextStyle(color:gold,fontSize:10,fontWeight:FontWeight.w900)),const Text('They want you in the starting eleven. Push too hard and the offer could disappear.',style:TextStyle(color:bone,fontSize:12)),
 Wrap(spacing:6,children:[for(int i=0;i<3;i++)ChoiceChip(label:Text(['Accept','Ask for more','Signing bonus'][i]),selected:choice==i,onSelected:(_)=>setState(()=>choice=i),selectedColor:terracotta,backgroundColor:bg,labelStyle:const TextStyle(color:bone,fontSize:10))]),
 if(notice.isNotEmpty)Text(notice,style:const TextStyle(color:gold,fontSize:11)),const SizedBox(height:8),SizedBox(width:double.infinity,child:FilledButton(style:FilledButton.styleFrom(backgroundColor:terracotta,foregroundColor:bone),onPressed:()=>setState(()=>notice=choice<0?'Choose a negotiation approach first.':choice==0?'Offer accepted in this career scenario.':'Counter-offer submitted. Club patience reduced slightly.'),child:const Text('SUBMIT COUNTER-OFFER')))])),
 const SizedBox(height:10),const Text('Illustrative in-game offer • not a live club bid',textAlign:TextAlign.center,style:TextStyle(color:Colors.white38,fontSize:9))];
 List<Widget> sponsors()=>[box(const Text('SPONSORSHIP DESK\\nBoot deal • K2,500 signing bonus\\nPerformance bonus: K250 per goal contribution',style:TextStyle(color:bone,height:1.8)))];
 List<Widget> rumors()=>[box(const Text('DRESSING-ROOM TALK\\n“Scouts have been asking about your recent form.”\\nA strong run of ratings could attract interest from bigger clubs.',style:TextStyle(color:bone,height:1.8)))];
}
""",encoding='utf-8')
p2=root/'lib/screens/become_legend_screen.dart'
s=p2.read_text(encoding='utf-8')
imp="import 'agent_contracts_screen.dart';"
if imp not in s:s=s.replace("import 'package:flutter/material.dart';","import 'package:flutter/material.dart';\n"+imp,1)
old="appBar:AppBar(backgroundColor:const Color(0xFF1E252E),title:const Text('BECOME A LEGEND',style:TextStyle(fontWeight:FontWeight.w900))),"
new="appBar:AppBar(backgroundColor:const Color(0xFF1E252E),title:const Text('PLAYER CAREER HUB',style:TextStyle(fontWeight:FontWeight.w900)),actions:[IconButton(tooltip:'Agent & Contracts',icon:const Icon(Icons.handshake_outlined),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AgentContractsScreen())))],),"
if old in s:s=s.replace(old,new,1)
else:raise SystemExit('AppBar anchor not found')
# Add hub-style status strip and next fixture card above the existing stats.
needle="    return ListView(padding:const EdgeInsets.all(15),children:["
insert="""    return ListView(padding:const EdgeInsets.all(15),children:[
      Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:const Color(0xFF1E252E),borderRadius:BorderRadius.circular(14),border:Border.all(color:const Color(0xFFD4A373).withOpacity(.35))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('PLAYER CAREER • WEEK 24',style:TextStyle(color:Color(0xFFD4A373),fontSize:10,fontWeight:FontWeight.w900,letterSpacing:1)),
        const SizedBox(height:7),Row(children:[const Icon(Icons.sports_soccer,color:Color(0xFFD95D39)),const SizedBox(width:8),Expanded(child:Text(p.club+'  •  '+p.position,style:const TextStyle(color:Color(0xFFE8DFD1),fontWeight:FontWeight.w900))),Text('OVR '+p.overall.toString(),style:const TextStyle(color:Color(0xFFD95D39),fontWeight:FontWeight.w900))]),
        const SizedBox(height:10),Row(children:[_status('SHARPNESS','GOOD'),_status('COACH TRUST','RISING'),_status('FAN HYPE','BUILDING')]),
        const SizedBox(height:10),const Text('NEXT FIXTURE  •  LEAGUE MATCH',style:TextStyle(color:Color(0xFFD4A373),fontSize:9,fontWeight:FontWeight.w900)),
        const Text('Kafue FC  vs  Lusaka Athletic',style:TextStyle(color:Color(0xFFE8DFD1),fontWeight:FontWeight.bold)),
        const Text('OBJECTIVE  •  Earn a match rating of 7.0 or higher',style:TextStyle(color:Colors.white60,fontSize:10))
      ])),
"""
if needle not in s:raise SystemExit('Career list anchor missing')
s=s.replace(needle,insert,1)
# Add small status helper inside state class before metric method.
needle2="  Widget metric(String label,String value)=>"
helper="""  Widget _status(String label,String value)=>Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(color:Colors.white54,fontSize:7)),Text(value,style:const TextStyle(color:Color(0xFF2E6F5E),fontSize:9,fontWeight:FontWeight.w900))]));
"""
if helper not in s:s=s.replace(needle2,helper+needle2,1)
p2.write_text(s,encoding='utf-8')
