import 'dart:math' as math;
import 'package:flutter/material.dart';

const fdNight=Color(0xFF101820), fdPanel=Color(0xFF1B2830), fdBone=Color(0xFFE8DFD1), fdGold=Color(0xFFD4A373), fdGreen=Color(0xFF2E6F5E), fdRed=Color(0xFFD95D39);

/// Crisp block-by-block footballer sprite. No external image assets required.
class PixelPlayerSprite extends StatelessWidget {
 final Color kit; final int number; final double scale;
 const PixelPlayerSprite({super.key,this.kit=fdGreen,this.number=10,this.scale=1});
 @override Widget build(BuildContext context)=>CustomPaint(size:Size(72*scale,112*scale),painter:_PixelPlayerPainter(kit,number));
}
class _PixelPlayerPainter extends CustomPainter {
 final Color kit; final int number; _PixelPlayerPainter(this.kit,this.number);
 @override void paint(Canvas c,Size s){
  final u=s.width/12; void px(int x,int y,int w,int h,Color color){c.drawRect(Rect.fromLTWH(x*u,y*u,w*u,h*u),Paint()..color=color);}
  final skin=const Color(0xFF9A6247),dark=const Color(0xFF17191D),shorts=const Color(0xFF202B38),boot=const Color(0xFFDDD7C9);
  // hair, face, neck
  px(4,0,4,1,dark);px(3,1,6,1,dark);px(3,2,6,4,skin);px(4,1,4,1,skin);px(5,4,1,1,dark);px(7,4,1,1,dark);px(5,6,2,1,const Color(0xFF653B32));px(5,6,2,2,skin);
  // shirt and arms
  px(4,7,4,1,kit);px(3,8,6,5,kit);px(2,8,2,4,skin);px(8,8,2,4,skin);px(4,9,1,3,kit.withValues(alpha:.75));px(7,9,1,3,kit.withValues(alpha:.75));
  // shorts, socks, legs, boots
  px(3,13,6,3,shorts);px(4,16,2,5,skin);px(7,16,2,5,skin);px(4,20,2,2,fdBone);px(7,20,2,2,fdBone);px(3,22,3,1,boot);px(7,22,3,1,boot);
  // jersey number
  px(5,9,2,2,fdBone);px(5,10,1,1,kit);px(6,10,1,1,kit);
 }
 @override bool shouldRepaint(covariant _PixelPlayerPainter old)=>old.kit!=kit||old.number!=number;
}
class PixelStadiumBanner extends StatelessWidget {
 final String title,subtitle; const PixelStadiumBanner({super.key,required this.title,required this.subtitle});
 @override Widget build(BuildContext context)=>Container(height:158,decoration:BoxDecoration(borderRadius:BorderRadius.circular(14),color:fdNight,border:Border.all(color:fdGold.withOpacity(.3))),child:ClipRRect(borderRadius:BorderRadius.circular(14),child:CustomPaint(painter:_StadiumPainter(),child:Padding(padding:const EdgeInsets.all(13),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(color:fdBone,fontSize:16,fontWeight:FontWeight.w900,shadows:[Shadow(color:Colors.black,blurRadius:5)])),const Spacer(),Text(subtitle,style:const TextStyle(color:fdGold,fontSize:9,fontWeight:FontWeight.w900,letterSpacing:1))])))));
 }
}
class _StadiumPainter extends CustomPainter {
 @override void paint(Canvas c,Size s){final p=Paint();p.color=const Color(0xFF293844);c.drawRect(Rect.fromLTWH(0,0,s.width,s.height*.55),p);p.color=const Color(0xFF53606A);c.drawRect(Rect.fromLTWH(0,s.height*.16,s.width,s.height*.24),p);
  for(int y=0;y<3;y++)for(int x=0;x<70;x++){p.color=[fdRed,fdGold,fdBone,fdGreen][(x+y*3)%4].withOpacity(.75);c.drawRect(Rect.fromLTWH(x*s.width/70,s.height*(.19+y*.065),2.5,3),p);}
  p.color=const Color(0xFF1D573E);c.drawRect(Rect.fromLTWH(0,s.height*.55,s.width,s.height*.45),p);p.color=const Color(0xFF91B58D);p.style=PaintingStyle.stroke;p.strokeWidth=1;c.drawRect(Rect.fromLTWH(s.width*.08,s.height*.63,s.width*.84,s.height*.3),p);c.drawLine(Offset(s.width/2,s.height*.63),Offset(s.width/2,s.height*.93),p);c.drawCircle(Offset(s.width/2,s.height*.78),s.height*.075,p);
  p.style=PaintingStyle.fill;p.color=Colors.white.withOpacity(.5);for(int i=0;i<4;i++)c.drawCircle(Offset(s.width*(.12+i*.25),s.height*.1),3,p);
 }
 @override bool shouldRepaint(covariant CustomPainter old)=>false;
}
