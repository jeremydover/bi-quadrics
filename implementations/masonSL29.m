load "library/bruck-bose.m";
masonSL29Implementation:=function(label);

	if Type(label) ne RngIntElt or label lt 3 or label gt 4 then print "Label must be either 3 or 4"; return 0; end if;

	/* Find a 4-dimensional representation of SL(2,9) over GF(7) */
	Sigma:=SL(2,9);
	Gamma:=GL(4,7);
	F:=GF(7);
	W:=VectorSpace(F,4);
	cand4:={x:x in IrreducibleModules(Sigma,F)|Dimension(x) eq 4};
	M:=MatrixAlgebra(F,4);
	
	/* Now we need to find one where the Frobenius map extends to a matrix representative. This code was designed by ChatGPT.*/
	frob:=map<Sigma->Sigma|x :-> Sigma![x[1][1]^3,x[1][2]^3,x[2][1]^3,x[2][2]^3]>;
	candf:={};
	for x in cand4 do
		rho:=GModuleAction(x);
		pairs:=[<Matrix(rho(k)),Matrix(rho(frob(k)))>:k in Generators(Sigma)];
		C:=Matrix(F,16,16*#pairs,&cat[ &cat[ElementToSequence(p[1]*E-E*p[2]):p in pairs]:E in Basis(M)]);
		N:=NullspaceMatrix(C);
		T:=M!ElementToSequence(N);
		c:=(T^2)[1,1];
		if IsSquare(c) then
			T:=T/Sqrt(c);
			Include(~candf,<x,T>);
		end if;
	end for;
	
	/* Identify the elements r1 and r3 */
	K:=MatrixGroup(Rep(candf)[1]);
	G:=sub<Gamma|K,Rep(candf)[2]>;
	R:=SylowSubgroup(G,3);
	C:=ConjugacyClasses(G);
	r1:=Rep(Conjugates(G,Rep({x[3]:x in C|x[1] eq 3 and Rank(Matrix(x[3])-Matrix(G!1)) eq 2})) meet Set(R));
	r3:=Rep(Conjugates(G,Rep({x[3]:x in C|x[1] eq 3 and Rank(Matrix(x[3])-Matrix(G!1)) eq 4})) meet Set(R));
		
	/* Determine the groups H1, H2 and H3 */
	Hs:={x`subgroup:x in Subgroups(G:OrderEqual:=48)|Order(Q1) eq 8 and #{x:x in Q1|Order(x) eq 2} eq 1 and not(IsAbelian(Q2)) and #{x:x in Q2|Order(x) eq 2} eq 1 where Q1 is FittingSubgroup(x`subgroup) where Q2 is SylowSubgroup(x`subgroup,2)};

	H1C:=Rep({x:x in Hs|exists{y:y in Conjugates(G,x)|r1 in y}});
	H1:=Rep({x:x in Conjugates(G,H1C)|r1 in x});
	H2C:=Rep({x:x in Hs|not(x subset K)});
	H2:=Rep({x:x in Conjugates(G,H2C)|r3 in x});
	H3C:=Rep(Hs diff {H1C,H2C});
	H3:=Rep({x:x in Conjugates(G,H3C)|r3 in x and Order(H2 meet x) eq 24});

	/* Now start constructing the spread */
	A:={r1^m:m in K};
	S0:=SetToSequence({Nullspace(Matrix(x)-Matrix(K!1)):x in A});
	
	if label eq 3 then
		V:=GModule(H3);
	else
		/* Note: this is where our implementation differs from Mason. */
		V:=GModule(H2);
	end if;
	B:=MinimalSubmodules(V);
	V1:=[];
	for i in {1..#B} do
		phi:=Morphism(B[i],V);
		Append(~V1,sub<W|{W!(ElementToSequence(phi(v))):v in Basis(B[i])}>);
	end for;
	S:=S0 cat SetToSequence({V1[1]*Matrix(m):m in G}); 
	
	return buildTranslationPlane(S);
end function;
