load "library/bruck-bose.m";

biquadricFibrationImplementation:=function(q,fibration,bireguli);

	if not(IsPrimePower(q)) then print "q is not a prime power"; return 0; end if;
	if IsEven(q) then print "q must be odd"; return 0; end if;
	if #bireguli ne (q+1) div 2 then print "bireguli must have length (q+1)/2"; return 0; end if;
	if not(SequenceToSet(bireguli) subset {0,1}) then print "bireguli must have all entries in {0,1}"; return 0; end if;
	
	F:=GF(q);
	W,phi:=VectorSpace(F,PrimeField(F));
	if #fibration ne (17*Dimension(W)*(q+1) div 2) then print "fibration must have length equal to 17e(q+1)/2, where q=p^e with p prime."; return 0; end if;
	
	V:=VectorSpace(F,4);
	M:=MatrixAlgebra(F,4);
	b2:=Partition(fibration,17*Dimension(W));
	spread:={sub<V|{V![1,0,0,0],V![0,0,1,0]}>,sub<V|{V![0,1,0,0],V![0,0,0,1]}>};
	for i in [1..(q+1) div 2] do
		b1:=Partition(b2[i],Dimension(W));
		T1:=M![(W!b1[j])@@phi:j in {1..16}];
		if Rank(T1) ne 4 then print "One of the biregulus representations is not full rank"; return 0; end if;
		T:=(Transpose(T1))^(-1); /*The rows of this matrix are the corner points of the biquadric.*/
		f:=(W!b1[17])@@phi;
		if bireguli[i] eq 0 then
			reg1:={sub<V|V![1,0,0,-t]*T,V![0,t,1,0]*T>:t in F|t ne 0};
			reg2:={sub<V|V![1,0,t,0]*T,V![0,t,0,-1/f]*T>:t in F|t ne 0};
		else
			reg1:={sub<V|V![1,0,t,0]*T,V![0,t,0,-1]*T>:t in F|t ne 0};
			reg2:={sub<V|V![1,0,0,-t/f]*T,V![0,t,1,0]*T>:t in F|t ne 0};
		end if;
		spread join:= reg1 join reg2;
	end for;
	Pi:=buildTranslationPlane(spread);
	return Pi;
end function;