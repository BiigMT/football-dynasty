from pathlib import Path
import sys
root=Path(sys.argv[1])
p=root/'lib/screens/become_legend_screen.dart'
s=p.read_text(encoding='utf-8')
imp="import 'agent_contracts_screen.dart';"
if imp not in s:
    anchor="import '../domain/player_simulation_engine.dart';"
    if anchor not in s: raise SystemExit('Career screen import anchor missing')
    s=s.replace(anchor,anchor+"\n"+imp,1)
anchor="const Text('PLAYER CAREER • BUILD YOUR LEGACY',"
if anchor in s:
    s=s.replace(anchor,"""SizedBox(width:double.infinity,child:OutlinedButton.icon(
        onPressed:()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const AgentContractsScreen())),
        icon:const Icon(Icons.handshake_outlined),label:const Text('AGENT & CONTRACTS'),
        style:OutlinedButton.styleFrom(foregroundColor:const Color(0xFFD95D39),side:const BorderSide(color:Color(0xFFD95D39)),padding:const EdgeInsets.symmetric(vertical:14)))),
      const SizedBox(height:8),
      const Text('PLAYER CAREER • BUILD YOUR LEGACY',""",1)
elif "AgentContractsScreen()" not in s:
    raise SystemExit('Career footer anchor missing')
p.write_text(s,encoding='utf-8')
print('Connected Agent & Contracts from Player Career Hub.')
