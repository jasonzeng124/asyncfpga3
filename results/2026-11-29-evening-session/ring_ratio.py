import csv,statistics as st,sys
A={};T={}
for f,D in ((sys.argv[1],A),(sys.argv[2],T)):
    for r in csv.DictReader(open(f),delimiter='\t'): D[(r['g'],r['b'])]=(float(r['measured_ps']),int(r['links']))
k=[x for x in A if x in T]; rat=sorted(T[x][0]/A[x][0] for x in k)
print("RING n=%d median %.4f p05 %.4f p95 %.4f min %.4f max %.4f"%(len(k),st.median(rat),rat[len(rat)//20],rat[-len(rat)//20],rat[0],rat[-1]))
for L in sorted({A[x][1] for x in k}):
    rr=[T[x][0]/A[x][0] for x in k if A[x][1]==L]; print("  links %2d: n=%d median %.4f"%(L,len(rr),st.median(rr)))
print("%.4f"%st.median(rat), file=open(sys.argv[3],'w'))
