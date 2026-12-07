/* The actual diagonal fibration search code*/
q:=5;
F:=GF(q);
Z<x0,x1,x2,x3>:=PolynomialRing(F,4);
Ford:=[x:x in F|x ne F!0];
Fcand:={f:f in F|f notin {F!0,F!1}};
Ftemp:={};
while #Fcand gt 0 do
  x:=Rep(Fcand);
  Include(~Ftemp,x);
  Fcand:=Fcand diff {x,x^(-1)};
end while;
Fcand:=SetToSequence(Ftemp);
endSize:=(q+1) div 2;
results:=[];

nextStepGamma:=function(Bcands,currentSize);
	minCount:=(q-1)*Binomial(q-1,2);
	minGamma:=F!0;
	for gamma in Keys(Bcands[currentSize]) do
		deltas:=Keys(Bcands[currentSize][gamma]);
		if #deltas eq 0 then myCount:=0; else myCount:=&+[Binomial(#Bcands[currentSize][gamma][delta],2):delta in deltas]; end if;
		if myCount lt minCount then
			minCount:=myCount;
			minGamma:=gamma;
		end if;
	end for;
	return minGamma;
end function;

createCandidateList:=function(Bcands,currentSize,gamma);
	deltas:=Keys(Bcands[currentSize][gamma]);
	if #deltas eq 0 then return []; else return &cat[[<gamma,delta,lambda2>:lambda2 in Subsets(Keys(Bcands[currentSize][gamma][delta]),2)]:delta in deltas]; end if;
end function;

newCandidateQuadrics:=function(Bcands,currentSize,biquadric);
	gamma:=biquadric[1];
	delta:=biquadric[2];
	lambdas:=biquadric[3];
	C:=AssociativeArray(F:Default:=AssociativeArray(F:Default:=AssociativeArray()));
	for i in [1..#Ford] do
		alpha:=Ford[i];
		if not(IsInKeys(Bcands[currentSize-1],alpha)) or alpha in {gamma,delta} then continue; end if;
		for j in [(i+1)..#Ford] do
			beta:=Ford[j];
			if not(IsInKeys(Bcands[currentSize-1][alpha],beta)) or beta in {gamma,delta} then continue; end if;
			for mu in Keys(Bcands[currentSize-1][alpha][beta]) do
				e1:=mu*(alpha+beta);
				e2:=mu*alpha*beta;
				if forall{lambda:lambda in lambdas| not(IsSquare((Bcands[currentSize-1][gamma][delta][lambda][1]-e1)^2-4*(Bcands[currentSize-1][gamma][delta][lambda][2]-e2)*(lambda-mu)))} then
					C[alpha][beta][mu]:=<e1,e2>;
					C[beta][alpha][mu]:=<e1,e2>;
				end if;
			end for;
			if #C[alpha][beta] lt 2 then
				Remove(~C[alpha],beta);
				Remove(~C[beta],alpha);
			end if;
		end for;
	end for;
	return C;
end function;

Q0cands:=AssociativeArray();
for i in [1..#Ford] do
  gamma:=Ford[i];
  Q0cands[gamma]:=AssociativeArray();
  for j in [1..#Ford] do
    if j eq i then continue; end if;
	delta:=Ford[j];
	Q0cands[gamma][delta]:=AssociativeArray();
  end for;
end for;

for i in [1..#Ford] do
	gamma:=Ford[i];
	for j in [(i+1)..#Ford] do
		delta:=Ford[j];
		for lambda in Ford do
			if not(IsSquare((lambda*(gamma+delta)+1)^2 - 4*lambda^2*gamma*delta)) then
				Q0cands[gamma][delta][lambda]:=<lambda*(gamma+delta),lambda*gamma*delta>;
				Q0cands[delta][gamma][lambda]:=<lambda*(gamma+delta),lambda*gamma*delta>;
			end if;
		end for;
	end for;
end for;

for f in Fcand do
	Bcands:=[AssociativeArray(F:Default:=AssociativeArray(F:Default:=AssociativeArray()))];
	for i in [1..#Ford] do
		gamma:=Ford[i];
		for j in [(i+1)..#Ford] do
			delta:=Ford[j];
			for lambda in Keys(Q0cands[gamma][delta]) do
				if not(IsSquare((lambda*(gamma+delta)+f)^2 - 4*lambda^2*gamma*delta)) then
					Bcands[1][gamma][delta][lambda]:=Q0cands[gamma][delta][lambda];
					Bcands[1][delta][gamma][lambda]:=Q0cands[delta][gamma][lambda];
				end if;
			end for;
			/* If there are less than two legal values for lambda, then we cannot use this
			   pair. We want to delete the key so that it cannot be picked.*/
			if #Bcands[1][gamma][delta] lt 2 then
				Remove(~Bcands[1][gamma],delta);
				Remove(~Bcands[1][delta],gamma);
			end if;
		end for;
	end for;
	currentSize:=1;
	B:=[<F!0,F!0,{1,f}>];
	gamma:=nextStepGamma(Bcands,currentSize);
	candidates:=[createCandidateList(Bcands,currentSize,gamma)];
	state:=1;
	
	while state lt 3 do
		if state eq 1 then
			/*We have our list of candidates; take the next available.*/
			if #candidates[currentSize] eq 0 then state:=2;
			else
				/* Select the candidate, and remove it from the candidate list */
				biquadric:=candidates[currentSize][1];
				Remove(~candidates[currentSize],1);
				
				/* Update next step state. */
				currentSize+:=1;
				Append(~B,biquadric);
				if currentSize eq endSize then
					/* This is a fibration. */
					Append(~results,B);
					/* Add dummy structures to the other state arrays so they can be pruned correctly. */
					Append(~Bcands,AssociativeArray());
					Append(~candidates,[]);
					state:=2;
				else
					Append(~Bcands,newCandidateQuadrics(Bcands,currentSize,biquadric));
					gamma:=nextStepGamma(Bcands,currentSize);
					if gamma eq F!0 then
						/* Append dummy structure for correct pruning. */
						Append(~candidates,[]);
						state:=2;
					else
						Append(~candidates,createCandidateList(Bcands,currentSize,gamma));
					end if;
				end if;
			end if;
		elif state eq 2 then
			currentSize-:=1;
			if currentSize eq 0 then state:=3;
			else
				Prune(~B);
				Prune(~Bcands);
				Prune(~candidates);
				state:=1;
			end if;
		end if;
	end while;
end for;


/*At this point we have finished the depth-first search, and need to sort candidates for projective equivalence. Our method is  naive, and using automorphism group calculations to directly determine isomorphism rather than using combinatorial invariants to reduce group calculations.*/
V:=VectorSpace(F,4);
G,P:=PGammaL(V);
convertGDLToPoints:=function(gamma,delta,lambda);
	if gamma eq F!0 and delta eq F!0 then
		return {Position(P,Normalize(x)):x in V|x ne 0 and x[1]*x[3]+lambda*x[2]*x[4] eq 0};
	else
		return {Position(P,Normalize(x)):x in V|x ne 0 and x[1]*x[3]+lambda*(gamma*x[2]-x[4])*(delta*x[2]-x[4]) eq 0};
	end if;
end function;

H1:=Stabilizer(G,{Position(P,V![1,0,0,0]),Position(P,V![0,0,1,0])});
H:=Stabilizer(H1,{Position(P,V![0,0,0,1])} join {Position(P,V![0,1,0,f]):f in F});
Q0:={Position(P,Normalize(x)):x in V|x ne V!0 and x[1]*x[3]+x[2]*x[4] eq 0};
Z:=GSet(H,{Q0});
exemplars:=[];
quads:=[];
for biq in results do
	flag:=true;
	myQ:= &join {{convertGDLToPoints(x[1],x[2],y):y in x[3]}:x in biq};
	for i in [1..#exemplars] do
		test:=IsConjugate(H,Z,myQ,quads[i]);
		if test then flag:=false;
			break;
		end if;
	end for;
	if flag then
		Append(~exemplars,biq);
		Append(~quads,myQ);
	end if;
end for;

/*We now have a list of diagonal fibrations sorted by projective equivalence. This code finds all planes spawned by a fibration, and sorts them by isomorphism, using Magma's native IsIsomorphic command. Here we do pre-filter based on automorphism group structure and pRank.*/
load "implementations/diagonalBiquadricFibration.m";
W,phi:=VectorSpace(F,PrimeField(F));
SetColumns(0);

classify:=function(Pi);
  G,Y,Z:=AutomorphismGroup(Pi);
  q:=Order(Pi);
  p:=#PrimeField(GF(q));
  str:=Sprintf("\"pRanks\":{\"%o\":%o},\"automorphismGroupSize\":%o,\"pointOrbits\":[",p,pRank(Pi,p),Order(G));
  first:=true;
  for i in Sort([#O:O in Orbits(G,Y)]) do
   if first then
     first:=false;
   else
     str cat:= ",";
   end if;
   str cat:=IntegerToString(i);
  end for;
  str cat:= "],\"lineOrbits\":[";
  first:=true;
  for i in Sort([#O:O in Orbits(G,Z)]) do
   if first then
     first:=false;
   else
     str cat:= ",";
   end if;
   str cat:=IntegerToString(i);
  end for;
  str cat:= "]";
  return str;
end function;

spawnedPlanes:=function(fibration);
	b:=&cat[ElementToSequence(phi(y[1])) cat ElementToSequence(phi(y[2])) cat &cat[ElementToSequence(z):z in phi(y[3])]: y in fibration];
	planes:=[];
	metadata:=[];
	biqs:=[];
	m:=(q+1) div 2;
	for i in [0..2^m-1] do
		s:=IntegerToSequence(i,2);
		biq:=[0:i in {1..m-#s}] cat s;
		Pi:=diagonalBiquadricFibrationImplementation(q,b,biq);
		c:=classify(Pi);
		flag:=true;
		for j in [1..#planes] do
			if (metadata[j] eq c) and IsIsomorphic(Pi,planes[j]) then
				flag:=false;
				break;
			end if;
		end for;
		if flag then
			Append(~planes,Pi);
			Append(~metadata,c);
			Append(~biqs,biq);
		end if;
	end for;
	return planes, metadata, biqs;
end function;