load "library/bruck-bose.m";

diagonalBiquadricFibrationImplementation:=function(q,fibration,bireguli);

	if not(IsPrimePower(q)) then print "q is not a prime power"; return 0; end if;
	if IsEven(q) then print "q must be odd"; return 0; end if;
	if #bireguli ne (q+1) div 2 then print "bireguli must have length (q+1)/2"; return 0; end if;
	if not(SequenceToSet(bireguli) subset {0,1}) then print "bireguli must have all entries in {0,1}"; return 0; end if;
	
	F:=GF(q);
	W,phi:=VectorSpace(F,PrimeField(F));
	if #fibration ne (2*Dimension(W)*(q+1)) then print "fibration must have length equal to 2(q+1)e, where q=p^e with p prime."; return 0; end if;
	
	V:=VectorSpace(F,4);
	b2:=Partition(fibration,4*Dimension(W));
	spread:={sub<V|{V![1,0,0,0],V![0,0,1,0]}>,sub<V|{V![0,1,0,0],V![0,0,0,1]}>};
	for i in [1..(q+1) div 2] do
		b1:=Partition(b2[i],Dimension(W));
		gamma:=(W!b1[1])@@phi;
		delta:=(W!b1[2])@@phi;
		lambda1:=(W!b1[3])@@phi;
		lambda2:=(W!b1[4])@@phi;
		if bireguli[i] eq 0 then
			if (gamma eq 0) and (delta eq 0) then
				reg1:={OrthogonalComplement(V,sub<V|V![1,t,0,0],V![0,0,t,-lambda1]>):t in F|t ne 0};
				reg2:={OrthogonalComplement(V,sub<V|V![1,0,0,-lambda2*t],V![0,1,t,0]>):t in F|t ne 0};
			else
				reg1:={OrthogonalComplement(V,sub<V|V![t,lambda1*delta,0,-lambda1],V![0,gamma*t,-1,-t]>):t in F|t ne 0};
				reg2:={OrthogonalComplement(V,sub<V|V![t,-gamma,0,1],V![0,lambda2*delta*t,1,-lambda2*t]>):t in F|t ne 0};
			end if;
		else
			if (gamma eq 0) and (delta eq 0) then
				reg1:={OrthogonalComplement(V,sub<V|V![1,t,0,0],V![0,0,t,-lambda2]>):t in F|t ne 0};
				reg2:={OrthogonalComplement(V,sub<V|V![1,0,0,-lambda1*t],V![0,1,t,0]>):t in F|t ne 0};
			else
				reg1:={OrthogonalComplement(V,sub<V|V![t,lambda2*delta,0,-lambda2],V![0,gamma*t,-1,-t]>):t in F|t ne 0};
				reg2:={OrthogonalComplement(V,sub<V|V![t,-gamma,0,1],V![0,lambda1*delta*t,1,-lambda1*t]>):t in F|t ne 0};
			end if;
		end if;
		spread join:= reg1 join reg2;
	end for;
	Pi:=buildTranslationPlane(spread);
	return Pi;
end function;