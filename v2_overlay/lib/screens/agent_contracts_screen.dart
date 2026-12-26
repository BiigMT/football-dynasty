import 'package:flutter/material.dart';

class AgentContractsScreen extends StatefulWidget {
  const AgentContractsScreen({super.key});
  @override State<AgentContractsScreen> createState() => _AgentContractsScreenState();
}
class _AgentContractsScreenState extends State<AgentContractsScreen> {
  static const bg=Color(0xFF14191F), panel=Color(0xFF1E252E), bone=Color(0xFFE8DFD1), muted=Color(0xFF9AA5B4), terracotta=Color(0xFFD95D39), green=Color(0xFF2E6F5E), gold=Color(0xFFD4A373);
  String tab='OFFERS';
  double wage=1200, clause=450000;
  bool sent=false;
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor:bg,
    appBar:AppBar(backgroundColor:bg,title:const Text('AGENT & CONTRACTS',style:TextStyle(color:bone,fontWeight:FontWeight.w900))),
    body:ListView(padding:const EdgeInsets.all(16),children:[
      const Text('WEEK 24  /  JANUARY TRANSFER WINDOW',style:TextStyle(color:muted,fontSize:10,letterSpacing:1.2)),
      const SizedBox(height:14),
      Row(children:['OFFERS','SPONSORS','PR & RUMORS'].map((v)=>Expanded(child:GestureDetector(onTap:()=>setState(()=>tab=v),child:Container(margin:const EdgeInsets.only(right:4),padding:const EdgeInsets.symmetric(vertical:12),decoration:BoxDecoration(color:tab==v?terracotta:panel,borderRadius:BorderRadius.circular(7)),child:Text(v,textAlign:TextAlign.center,style:const TextStyle(color:bone,fontSize:9,fontWeight:FontWeight.w900)))))).toList()),
      const SizedBox(height:15),
      Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(12)),child:const Row(children:[
        CircleAvatar(radius:27,backgroundColor:green,child:Icon(Icons.person_outline,color:bone,size:30)),SizedBox(width:12),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('YOUR REPRESENTATIVE',style:TextStyle(color:muted,fontSize:9)),SizedBox(height:4),Text('MARCUS BANDA',style:TextStyle(color:bone,fontWeight:FontWeight.w900,fontSize:16)),Text('Regional network • 82 rating',style:TextStyle(color:gold,fontSize:11))])),
        Text('8%',style:TextStyle(color:terracotta,fontSize:21,fontWeight:FontWeight.w900))
      ])),
      const SizedBox(height:15),
      if(tab=='OFFERS') Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(12),border:Border.all(color:gold.withOpacity(.35))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Row(children:[Expanded(child:Text('TRANSFER APPROACH',style:TextStyle(color:gold,fontSize:10,fontWeight:FontWeight.w900))),Text('SAMPLE OFFER',style:TextStyle(color:muted,fontSize:9))]),
        const SizedBox(height:12),const Row(children:[CircleAvatar(radius:24,backgroundColor:green,child:Icon(Icons.shield_outlined,color:bone,size:27)),SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('KAFUE UNITED',style:TextStyle(color:bone,fontSize:18,fontWeight:FontWeight.w900)),Text('Domestic Premier Division • 3-year contract',style:TextStyle(color:muted,fontSize:10))]))]),
        const SizedBox(height:13),const Row(children:[Icon(Icons.verified,color:green,size:16),SizedBox(width:6),Text('GUARANTEED STARTER',style:TextStyle(color:green,fontWeight:FontWeight.w900,fontSize:10))]),
        const SizedBox(height:12),const Text('PROJECTED MINUTES',style:TextStyle(color:muted,fontSize:9)),const SizedBox(height:5),
        ClipRRect(borderRadius:BorderRadius.circular(8),child:const LinearProgressIndicator(value:.78,minHeight:8,color:green,backgroundColor:Color(0xFF343D46))),
        const SizedBox(height:16),Text('WEEKLY WAGE • K'+wage.round().toString(),style:const TextStyle(color:bone,fontWeight:FontWeight.bold,fontSize:12)),
        Slider(value:wage,min:500,max:3000,divisions:25,activeColor:terracotta,onChanged:(v)=>setState(()=>wage=v)),
        Text('RELEASE CLAUSE • K'+clause.round().toString(),style:const TextStyle(color:bone,fontWeight:FontWeight.bold,fontSize:12)),
        Slider(value:clause,min:100000,max:1000000,divisions:18,activeColor:gold,onChanged:(v)=>setState(()=>clause=v)),
        const Row(children:[Text('CLUB PATIENCE',style:TextStyle(color:muted,fontSize:9)),Spacer(),Text('GOOD',style:TextStyle(color:green,fontWeight:FontWeight.w900,fontSize:10))]),
        const SizedBox(height:12),Container(width:double.infinity,padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:bg,borderRadius:BorderRadius.circular(9)),child:const Text('AGENT ADVICE\nA guaranteed starting role could accelerate your development. Consider the wage and release clause before responding.',style:TextStyle(color:bone,fontSize:11,height:1.5))),
        const SizedBox(height:14),SizedBox(width:double.infinity,child:FilledButton(onPressed:()=>setState(()=>sent=true),style:FilledButton.styleFrom(backgroundColor:terracotta,foregroundColor:bone,padding:const EdgeInsets.symmetric(vertical:15)),child:Text(sent?'COUNTER-OFFER SUBMITTED':'SUBMIT COUNTER-OFFER',style:const TextStyle(fontWeight:FontWeight.w900)))),
        if(sent)const Padding(padding:EdgeInsets.only(top:9),child:Text('Your agent has sent these terms. Await the club response.',style:TextStyle(color:green,fontSize:11)))
      ]))
      else Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(12)),child:Text(tab=='SPONSORS'?'No sponsor approaches yet. Your agent will update you when brands show interest.':'Your agent is monitoring press coverage and transfer rumours.',style:const TextStyle(color:muted,fontSize:12))),
      const SizedBox(height:12),const Text('Illustrative contract scenario — not a live real-world transfer offer.',style:TextStyle(color:muted,fontSize:9))
    ]),
  );
}
