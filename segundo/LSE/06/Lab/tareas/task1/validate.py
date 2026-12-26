"""Validate plans for the single-crane, fixed-duration original domain."""
from pathlib import Path
import re
import csv
import statistics

durations = {'pick-up':5, 'put-down':6, 'stack':10, 'unstack':12}
def problem(n):
    txt=Path(f'prob_containers-{n}.pddl').read_text().lower()
    objects=re.search(r':objects\s+(.*?)\s*-\s*container', txt, re.S).group(1).split()
    initial, goal=txt.split('(:goal',1)
    initial=initial.split('(:init',1)[1]
    on=dict(re.findall(r'\(on\s+(\w+)\s+(\w+)\)',initial))
    floor=set(re.findall(r'\(onfloor\s+(\w+)\)',initial))
    assert set(objects)==set(on)|floor and not(set(on)&floor)
    target=dict(re.findall(r'\(on\s+(\w+)\s+(\w+)\)',goal))
    return {**on,**{x:'floor' for x in floor}},target

def verify(n,plan):
    pos,target=problem(n)
    holding=None
    last=0
    actions=0
    for start,act,params,dur in re.findall(r'(?m)^\s*([\d.]+):\s*\(([\w-]+)\s+([^)]*)\)\s*\[([\d.]+)\]',plan.read_text().lower()):
        start,dur=float(start),float(dur)
        assert start>=last-1e-5, (plan,'overlap')
        assert dur==durations[act],(plan,'duration')
        x,*ys=params.split()
        assert x in pos
        clear=lambda z:z not in pos.values()
        if act=='pick-up':
            assert holding is None and pos[x]=='floor' and clear(x)
            holding=x; pos[x]='held'
        elif act=='unstack':
            y,=ys
            assert holding is None and pos[x]==y and clear(x)
            holding=x; pos[x]='held'
        elif act=='put-down':
            assert holding==x
            holding=None; pos[x]='floor'
        elif act=='stack':
            y,=ys
            assert holding==x and y!=x and y in pos and clear(y) and pos[y]!='held'
            holding=None; pos[x]=y
        last=start+dur; actions+=1
    assert actions and all(pos[x]==y for x,y in target.items()), (plan,'goal')
    assert holding is None
    makespan=float(re.search(r'; MakeSpan ([\d.]+)',plan.read_text()).group(1))
    assert abs(makespan-last)<max(0.1,actions*0.001), (plan,'makespan')
    return makespan,actions

rows=[]
for n in [4,5,8,17]:
    sets=[('initial',Path(f'plan_prob_containers-{n}.pddl_1.SOL'))]
    sets += [(f'seed_{s}',Path(f'experiments/n{n}_seed{s}/plan_1.SOL')) for s in range(1,6)]
    sets += [('incremental',p) for p in sorted(Path(f'improved/n{n}').glob('*.SOL'))]
    for mode,p in sets:
        makespan,actions=verify(n,p)
        rows.append([n,mode,str(p),makespan,actions])
    best=min((r for r in rows if r[0]==n),key=lambda r:r[3])
    print(n, 'best:',best[3], 'actions:',best[4], 'plan:',best[2])
with open('results.csv','w',newline='') as f:
    w=csv.writer(f); w.writerow(['containers','mode','plan','makespan','actions']); w.writerows(rows)
print('Validated', len(rows),'plans')
