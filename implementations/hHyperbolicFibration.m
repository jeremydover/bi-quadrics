load "library/hyperbolic-fibration.m";

hHyperbolicFibrationImplementation:=function(q,mu,r,t0,reguli);
	if not(IsPrimePower(q)) then print "q is not a prime power"; return 0; end if;
	if IsEven(q) then print "q must be odd"; return 0; end if;
	
	if #reguli ne q-1 or exists{x:x in reguli|x notin {0,1}} then print "reguli is not properly formatted."; return 0; end if;
	
	F:=GF(q);
	K<beta>:=ext<F|2>;
	w:=beta^(q+1);
	M,chi:=VectorSpace(F,PrimeField(F));
	
	if Type(mu) eq RngIntElt then print "mu must be a sequence, even if only length 1."; return 0; end if;
	if #mu ne Degree(F) then print "The sequence for mu is the wrong length for this field."; return 0; end if;
	mu:=(M!mu)@@chi;
	if IsSquare(mu) or IsSquare(1-4*mu) then print "mu and 1-4mu must be non-squares in GF(q)"; return 0; end if;
	
	if Type(r) eq RngIntElt then print "r must be a sequence, even if only length 1."; return 0; end if;
	if #r ne Degree(F) then print "The sequence for r is the wrong length for this field."; return 0; end if;
	r:=(M!r)@@chi;
	if r^2 ne w/(1-4*mu) then print "r must be a square root of w/(1-4 mu)"; return 0; end if;
	
	if Type(t0) eq RngIntElt then print "t0 must be a sequence, even if only length 1."; return 0; end if;
	if #t0 ne Degree(F) then print "The sequence for t0 is the wrong length for this field."; return 0; end if;
	t0:=(M!t0)@@chi;
	if IsSquare(t0^2*(1-4*mu)-1) then print "t0^2(1-4 mu)-1 must be a non-square in GF(q)"; return 0; end if;
	
	hypFib:=[<t,t,t*mu,1,1,mu>:t in F|t ne F!0 and not(IsSquare((t-t0)^2*(1-4*mu)-1))];
	
	alpha:=beta^((q-1) div 2);
	C1:=[alpha^i:i in [1..2*q+1 by 4]];
	epsilon:=beta^((q+1) div 2);
	V,phi:=VectorSpace(K,F,[1,epsilon]);
	
	for x in C1 do
		z0:=phi(x)[1];
		z1:=phi(x)[2];
		Append(~hypFib,<t0+z1*r,t0+z0+z1*r,t0*mu+1/2*z0+1/2*r*(1-2*mu)*z1,1,1,mu>);
	end for;
	
	Q:=enumeratePointsInQuadrics(hypFib);
	reg:=findReguliInQuadricSets(Q);
	if Type(reg) eq RngIntElt then return 0; end if;
	W:=Generic(Rep(reg[1][1]));
	sp:={sub<W|W![1,0,0,0],W![0,1,0,0]>,sub<W|W![0,0,1,0],W![0,0,0,1]>} join (&join [reg[i][reguli[i]+1]:i in [1..q-1]]);
	return buildTranslationPlane(sp);
end function;
