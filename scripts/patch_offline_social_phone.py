from pathlib import Path
import sys
root=Path(sys.argv[1])
p=root/'lib/screens/become_legend_screen.dart'
s=p.read_text(encoding='utf-8')
imp="import 'offline_social_phone_screen.dart';"
if imp not in s:
    anchor="import 'agent_contracts_screen.dart';"
    if anchor not in s: raise SystemExit('Agent screen import anchor missing')
    s=s.replace(anchor,anchor+"\n"+imp,1)
old="actions:[IconButton(tooltip:'Agent & Contracts',icon:const Icon(Icons.handshake_outlined),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AgentContractsScreen())))],),"
new="actions:[IconButton(tooltip:'Player Phone',icon:const Icon(Icons.smartphone),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const OfflineSocialPhoneScreen()))),IconButton(tooltip:'Agent & Contracts',icon:const Icon(Icons.handshake_outlined),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AgentContractsScreen())))],),"
if new not in s:
    if old not in s: raise SystemExit('Career app bar action anchor missing')
    s=s.replace(old,new,1)
p.write_text(s,encoding='utf-8')
print('Connected persistent offline Player Phone to the Become a Legend hub.')
