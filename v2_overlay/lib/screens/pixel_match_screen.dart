import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/pixel_art.dart';

class PixelMatchScreen extends StatefulWidget { const PixelMatchScreen({super.key}); @override State<PixelMatchScreen> createState()=>_PixelMatchScreenState(); }
class _PixelMatchScreenState extends State<PixelMatchScreen> {
 double x=.28,y=.56,bx=.35,by=.58; int score=0,passes=0,shots=0,minute=1; String message='MOVE WITH THE ARROWS'; Timer? timer; bool moving=false;
 @override void initState(){super.initState();timer=Timer.periodic(const Duration(seconds:1),(_){if(mounted)setState(()=>minute=(minute+1).clamp(1,90).toInt());});}
 @override void dispose(){timer?.cancel();super.dispose();}
 void move(double dx,double dy){setState((){x=(x+dx).clamp(.08,.9).toDouble();y=(y+dy).clamp(.27,.9).toDouble();if((x-bx).abs()<.2&&(y-by).abs()<.2){bx=x+.04;by=y+.02;}message='PLAYER IN POSSESSION';});}
 void pass(){setState((){passes++;bx=(x+.28).clamp(.08,.92).toDouble();by=(y-.13).clamp(.28,.88).toDouble();message='PASS COMPLETED • TEAMMATE RECEIVES';});}
 void shoot(){setState((){shots++;bx=.5;by=.29;if(shots%2==1){score++;message='GOOOOOAL! • TOP CORNER';}else{message='SHOT SAVED • KEEP ATTACKING';}});}
 @override Widget build(BuildContext context)=>Scaffold(backgroundColor:fdNight,appBar:AppBar(backgroundColor:fdNight,title:const Text('PIXEL MATCH • LIVE'),actions:[TextButton(onPressed:(){setState((){score=0;passes=0;shots=0;minute=1;x=.28;y=.56;bx=.35;by=.58;message='NEW MATCH KICK-OFF';});},child:const Text('RESET'))]),body:Column(children:[
  Padding(padding:const EdgeInsets.all(12),child:Row(children:[_stat('KAFUE FC','$score'),const Spacer(),Text(' $minute′ ',style:const TextStyle(color:fdGold,fontWeight:FontWeight.w900,fontSize:18)),const Spacer(),_stat('LUSAKA ATH.', '0')])),
  Expanded(child:Padding(padding:const EdgeInsets.fromLTRB(12,0,12,8),child:ClipRRect(borderRadius:BorderRadius.circular(12),child:CustomPaint(painter:_PitchPainter(x,y,bx,by),child:Stack(children:[
    Positioned(left:MediaQuery.of(context).size.width*x*.78,top:MediaQuery.of(context).size.height*y*.53,child:const PixelPlayerSprite(scale:.55)),
    Positioned(left:MediaQuery.of(context).size.width*bx*.78,top:MediaQuery.of(context).size.height*by*.53,child:const Icon(Icons.sports_soccer,color:Colors.white,size:17)),
    Positioned(left:10,right:10,top:10,child:Text(message,textAlign:TextAlign.center,style:const TextStyle(color:fdBone,fontSize:10,fontWeight:FontWeight.w900,shadows:[Shadow(color:Colors.black,blurRadius:5)]))),
  ]))))),
  Padding(padding:const EdgeInsets.fromLTRB(14,4,14,18),child:Column(children:[
    Text('PASS  $passes     SHOTS  $shots',style:const TextStyle(color:fdGold,fontSize:10,fontWeight:FontWeight.w900)),
    const SizedBox(height:8),Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[
      _control('↑',()=>move(0,-.06)),_control('←',()=>move(-.06,0)),_control('↓',()=>move(0,.06)),_control('→',()=>move(.06,0)),
    ]),
    const SizedBox(height:10),Row(children:[Expanded(child:FilledButton.icon(onPressed:pass,icon:const Icon(Icons.swap_horiz),label:const Text('PASS'),style:FilledButton.styleFrom(backgroundColor:fdGreen))),const SizedBox(width:10),Expanded(child:FilledButton.icon(onPressed:shoot,icon:const Icon(Icons.sports_soccer),label:const Text('SHOOT'),style:FilledButton.styleFrom(backgroundColor:fdRed)))])
  ]))
 ]));
 Widget _stat(String name,String value)=>Column(children:[Text(name,style:const TextStyle(color:Colors.white54,fontSize:8)),Text(value,style:const TextStyle(color:fdBone,fontWeight:FontWeight.w900,fontSize:20))]);
 Widget _control(String label,VoidCallback fn)=>SizedBox(width:54,height:42,child:Padding(padding:const EdgeInsets.symmetric(horizontal:3),child:FilledButton(onPressed:fn,style:FilledButton.styleFrom(backgroundColor:fdPanel,padding:EdgeInsets.zero),child:Text(label,style:const TextStyle(fontSize:18)))));
}
class _PitchPainter extends CustomPainter {
 final double x,y,bx,by;_PitchPainter(this.x,this.y,this.bx,this.by);
 @override void paint(Canvas c,Size s){final p=Paint();p.color=const Color(0xFF1D573E);c.drawRect(Offset.zero& s,p);for(int i=0;i<10;i++){p.color=i.isEven?const Color(0xFF245F43):const Color(0xFF1D573E);c.drawRect(Rect.fromLTWH(0,i*s.height/10,s.width,s.height/10),p);}
  p.color=const Color(0xFFD9E6D4);p.style=PaintingStyle.stroke;p.strokeWidth=2;c.drawRect(Rect.fromLTWH(8,8,s.width-16,s.height-16),p);c.drawLine(Offset(s.width/2,8),Offset(s.width/2,s.height-8),p);c.drawCircle(Offset(s.width/2,s.height/2),s.width*.12,p);c.drawRect(Rect.fromLTWH(s.width*.32,8,s.width*.36,s.height*.16),p);c.drawRect(Rect.fromLTWH(s.width*.32,s.height*.84,s.width*.36,s.height*.16),p);
  p.style=PaintingStyle.fill;for(int i=0;i<6;i++){p.color=i.isEven?fdBone:fdRed;final ex=s.width*(.14+i*.14);final ey=s.height*(.22+(i%3)*.2);c.drawRect(Rect.fromLTWH(ex,ey,8,12),p);c.drawRect(Rect.fromLTWH(ex+1,ey-4,6,5),p);}
  p.color=fdGold;c.drawRect(Rect.fromLTWH(s.width*x,s.height*y,10,13),p);p.color=Colors.white;c.drawCircle(Offset(s.width*bx,s.height*by),5,p);
 }
 @override bool shouldRepaint(covariant _PitchPainter o)=>o.x!=x||o.y!=y||o.bx!=bx||o.by!=by;
}
