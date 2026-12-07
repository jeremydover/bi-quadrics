/* This is a function to find bi-reguli within a spread. The spread is given via a spread set of "matrices", which ultimately is a sequence of q^2 sequences of length 4, whose elements are in the field GF(q). */

load "library/spread-set.m";
load "library/reference-model.m";

findBireguli:=function(q,spreadSet);
	F:=GF(q);
	V:=VectorSpace(F,4);
	G,P:=PGammaL(V);
	ell:=sub<V|{V![0,0,0,1],V![0,0,1,0]}>;
	
	spreadLines:=[sub<V|{V![0,1,x[3],x[4]],V![1,0,x[1],x[2]]}>:x in spreadSet] cat [ell];
	spreadLineSet:=SequenceToSet(spreadLines);
	spreadIndices:=AssociativeArray();
	for j in {1..#spreadLines} do
		spreadIndices[spreadLines[j]]:=j;
	end for;
	
	/* First find all reguli that meet spread in exactly q-1 lines */
	candidates:=Subsets({1..#spreadLines},3);
	bireghalves:=[];
	while #candidates gt 0 do
		S1:=Rep(candidates);
		S:=SetToSequence(S1);
		e1:=spreadLines[S[1]].1;
		e2:=spreadLines[S[1]].2;
		e1p:=Rep({x:x in spreadLines[S[2]]|e1+x in spreadLines[S[3]]});
		e2p:=Rep({x:x in spreadLines[S[2]]|e2+x in spreadLines[S[3]]});
		reg:={spreadLines[S[1]]} join {sub<V|{f*e1+e1p,f*e2+e2p}>:f in F};
		if #(reg meet spreadLineSet) eq q-1 then Append(~bireghalves,<reg,reg diff spreadLineSet>); end if;
		candidates diff:= {{spreadIndices[x]:x in T}:T in Subsets(reg meet spreadLineSet,3)};
	end while;
	
	/* Attempt to pair them */
	myBireguli:=[];
	while #bireghalves gt 0 do
		R1:=bireghalves[#bireghalves];
		Prune(~bireghalves);
		for i in [1..#bireghalves] do
			R2:=bireghalves[i];
			if {Dimension(x meet y):x in R1[1],y in R2[2]} eq {1} and {Dimension(x meet y):x in R1[2],y in R2[1]} eq {1} then
				Append(~myBireguli,(R1[1] diff R1[2]) join (R2[1] diff R2[2]));
				Remove(~bireghalves,i);
				break;
			end if;
		end for;
	end while;
	
	/* Now sort isomorphism. Only do the expensive group calculations if there are bireguli to sort. */
	oReg:=[PowerSet(PowerSet(Integers())) |];
	if #myBireguli gt 0 then
		groupEll:={Position(P,V![0,0,0,1])} join {Position(P,V![0,0,1,a]):a in F};
		L:=Orbit(G,groupEll);
		LG:=GSet(G,L);
		groupLines:=[{Position(P,V![0,1,x[3],x[4]])} join {Position(P,V![1,a,x[1]+a*x[3],x[2]+a*x[4]]):a in F}:x in spreadSet] cat [groupEll];

		/* Find orbit representatives */
		ss:=SequenceToSet(groupLines);
		H:=Stabilizer(G,LG,ss);
		myBireguliGroup:={{groupLines[spreadIndices[y]]:y in x}:x in myBireguli};
		while #myBireguliGroup gt 0 do
			x:=Rep(myBireguliGroup);
			Append(~oReg,x);
			O:=IndexedSetToSet(Orbit(H,LG,x));
			myBireguliGroup diff:= O;
		end while;
	end if;
	return oReg;
end function;