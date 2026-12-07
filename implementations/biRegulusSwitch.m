load "implementations/czerwinskiOakden.m";
load "implementations/mathonRoyle.m";
load "implementations/mcKayRoyle.m";
load "library/bruck-bose.m";

biRegulusSwitchImplementation:=function(sourcePlane,biregulus);
	
	case sourcePlane[3..4]:
		when "25":
			sourceID:=sourcePlane[6..7];
			spreadSet:=czerwinskiOakdenImplementation(sourceID:spreadSetOnly:=true);
			q:=5;
		when "49":
			sourceID:=StringToInteger(sourcePlane[6..#sourcePlane]);
			spreadSet:=mathonRoyleImplementation(sourceID:spreadSetOnly:=true);
			q:=7;
		when "64":
			sourceID:=StringToInteger(sourcePlane[6..#sourcePlane]);
			spreadSet:=mcKayRoyleImplementation(sourceID:spreadSetOnly:=true);
			q:=8;
	end case;
	
	if Type(spreadSet) eq RngIntElt then print "sourcePlane is not formatted correctly."; return 0; end if;
	if #biregulus ne 2*(q-1) or exists{x:x in biregulus|x notin {1..q^2+1}} then print "biregulus is not properly formatted."; return 0; end if;
	
	F:=GF(q);
	V:=VectorSpace(F,4);
	ell:=sub<V|{V![0,0,0,1],V![0,0,1,0]}>;
	spreadLines:=[sub<V|{V![0,1,spreadSet[i][3],spreadSet[i][4]],V![1,0,spreadSet[i][1],spreadSet[i][2]]}>:i in [1..#spreadSet]] cat [ell];
	
	bireg:=[spreadLines[i]:i in biregulus];
	biregSet:=SequenceToSet(bireg);
	flag:=false;
	for i in [1..#bireg] do
		e1:=bireg[i].1;
		e2:=bireg[i].2;
		for j in [(i+1)..#bireg] do
			for k in [(j+1)..#bireg] do
				e1p:=Rep({x:x in bireg[j]|e1+x in bireg[k]});
				e2p:=Rep({x:x in bireg[j]|e2+x in bireg[k]});
				r1:={bireg[i]} join {sub<V|{f*e1+e1p,f*e2+e2p}>:f in F};
				r1opp:={sub<V|{e1,e1p}>} join {sub<V|{f*e1+e2,f*e1p+e2p}>:f in F};
				if #(r1 meet biregSet) eq q-1 then flag:=true; break i;
				end if;
			end for;
		end for;
	end for;
	
	if not(flag) then print "Set does not form a bi-regulus."; return 0; end if;
	biregRemnant:=SetToSequence(biregSet diff r1);
	e1:=biregRemnant[1].1;
	e2:=biregRemnant[1].2;
	e1p:=Rep({x:x in biregRemnant[2]|e1+x in biregRemnant[3]});
	e2p:=Rep({x:x in biregRemnant[2]|e2+x in biregRemnant[3]});
	r2:={biregRemnant[1]} join {sub<V|{f*e1+e1p,f*e2+e2p}>:f in F};
	r2opp:={sub<V|{e1,e1p}>} join {sub<V|{f*e1+e2,f*e1p+e2p}>:f in F};
	
	spreadDeleted:={spreadLines[i]:i in [1..#spreadLines]|spreadLines[i] notin r1 join r2};
	spread:=spreadDeleted join (r2opp diff r1) join (r1opp diff r2);
	
	Pi:=buildTranslationPlane(spread);
	return Pi;
end function;