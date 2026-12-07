load "library/spread-set.m";
heimbeckQuaternionImplementation:=function(label:spreadSetOnly:=false);

	F:=GF(7);
	G:=GeneralLinearGroup(2,F);
	sigma0:=sub<G|G![0,1,-1,0],G![2,3,3,-2],G![3,-2,-2,-3]>;
	Sp:=sub<G|sigma0,G![2,0,1,-3]>;
	S:=sub<G|Sp,G![2,2,-2,2]>;
	
	spreadSets:=AssociativeArray();
	spreadSets["I"]:=[ElementToSequence(x):x in S] cat [[0,0,0,0]];
	spreadSets["II"]:=[ElementToSequence(x):x in Sp] cat [ElementToSequence(G![2,0,0,2]*x):x in S|x notin Sp] cat [[0,0,0,0]];
	spreadSets["III"]:=[ElementToSequence(x):x in Sp] cat [ElementToSequence(G![2,2,-2,2]*y*x):x in sigma0, y in sub<G|G![2,0,0,2]>] cat [[0,0,0,0]];
	spreadSets["IV"]:=[ElementToSequence(y*x):x in sigma0, y in sub<G|G![2,0,0,2]>] cat
					  [ElementToSequence(G![2,2,-2,2]*y*x):x in sigma0, y in sub<G|G![2,0,0,2]>] cat
					  [[0,0,0,0]];
	spreadSets["V"]:=[ElementToSequence(x):x in sigma0] cat
					 [ElementToSequence(G![3,0,0,3]*x):x in sigma0] cat
				     [ElementToSequence(G![-2,0,2,2]*x):x in sigma0] cat
					 [ElementToSequence(G![-2,2,0,2]*x):x in sigma0] cat
					 [ElementToSequence(G![1,1,3,-1]*x):x in sigma0] cat
					 [ElementToSequence(G![1,3,1,-1]*x):x in sigma0] cat
					 [[0,0,0,0]];
	spreadSets["VI"]:=[ElementToSequence(x):x in sigma0] cat
					  [ElementToSequence(G![3,0,0,3]*x):x in sigma0] cat
				      [ElementToSequence(G![2,0,2,-2]*x):x in sigma0] cat
					  [ElementToSequence(G![2,2,0,-2]*x):x in sigma0] cat
					  [ElementToSequence(G![1,1,1,2]*x):x in sigma0] cat
					  [ElementToSequence(G![3,3,3,-1]*x):x in sigma0] cat
					  [[0,0,0,0]];
	spreadSets["VII"]:=[ElementToSequence(x):x in sigma0] cat
					   [ElementToSequence(G![3,0,0,3]*x):x in sigma0] cat
				       [ElementToSequence(G![2,0,2,-2]*x):x in sigma0] cat
					   [ElementToSequence(G![2,2,0,-2]*x):x in sigma0] cat
					   [ElementToSequence(G![3,3,-3,3]*x):x in sigma0] cat
					   [ElementToSequence(G![-2,1,1,1]*x):x in sigma0] cat
					   [[0,0,0,0]];
	spreadSets["VIII"]:=[ElementToSequence(x):x in sigma0] cat
					    [ElementToSequence(G![2,0,1,-3]*x):x in sigma0] cat
				        [ElementToSequence(G![3,0,3,2]*x):x in sigma0] cat
					    [ElementToSequence(G![2,-3,0,3]*x):x in sigma0] cat
					    [ElementToSequence(G![1,2,-1,-3]*x):x in sigma0] cat
					    [ElementToSequence(G![-3,1,-2,1]*x):x in sigma0] cat
					    [[0,0,0,0]];
	spreadSets["IX"]:=[ElementToSequence(x):x in sigma0] cat
					  [ElementToSequence(G![2,0,1,-3]*x):x in sigma0] cat
				      [ElementToSequence(G![2,-2,0,3]*x):x in sigma0] cat
					  [ElementToSequence(G![3,0,2,2]*x):x in sigma0] cat
					  [ElementToSequence(G![-2,1,1,-1]*x):x in sigma0] cat
					  [ElementToSequence(G![3,-3,-3,1]*x):x in sigma0] cat
					  [[0,0,0,0]];
	spreadSets["X"]:=[ElementToSequence(x):x in sigma0] cat
				     [ElementToSequence(G![3,0,3,2]*x):x in sigma0] cat
				     [ElementToSequence(G![2,0,0,-3]*x):x in sigma0] cat
				     [ElementToSequence(G![1,2,-1,-3]*x):x in sigma0] cat
				     [ElementToSequence(G![2,2,2,-1]*x):x in sigma0] cat
				     [ElementToSequence(G![3,-1,0,2]*x):x in sigma0] cat
				     [[0,0,0,0]];
					  

	if IsDefined(spreadSets,label) eq false then print "Label must be a Roman numeral btween 1 (I) and 10 (X)"; return 0; end if;

	if spreadSetOnly then return spreadSets[label];
	else return buildTranslationPlane(7,spreadSets[label]);
	end if;
end function;
