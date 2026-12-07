# Bi-quadric fibration

## Reference
J.M. Dover, Bi-quadric fibrations, preprint.

## Instance Data
q
=
Type: Integer
Description: Order of the projective space PG(3,q) in which the fibration is built. q must be an odd prime power greater than 3.

fibration
=========
Type: Sequence of integers
Description: This sequence defines the hyperbolic quadrics in the fibration, and as such its length must be 17e(q+1)/2, where e is the degree of GF(q) over its prime field. Yes, 17. The sequence is interpreted as (q+1)/2 segments of length 17e, with each segment representing a single bi-quadric. The segment is interpreted as a sequence of 17 field elements, each represented as a vector over its prime field, using a polynomial basis with the polynomials described in library/bruck-bose.m.

With these conventions, each bi-quadric is represented by a 17-tuple (a0[0:3],a1[0:3],a2[0:3],a3[0:3],f). Each ai represents the linear polynomial ai[0] x0 + ai[1] x1 + ai[2] x2 + ai[3] x3; call this polynomial Ai. Then the bi-quadric represented by this 17-tuple has components:
V(A0 A1 + A2 A3) and
V(A0 A1 + f A2 A3).

Note: the fibration MUST be oriented so that <(1,0,0,0),(0,0,1,0)> and <(0,1,0,0),(0,0,0,1)> are the carriers of the fibration.
  
bireguli
========
Type: Sequence of integers
Description: bireguli is a 0/1-sequence of length (q+1)/2 that defines which ruling family to select from each bi-quadric; the decisions are applied in the same order that the bi-quadrics appear in fibration.

### Example
```json
{"q":9,"fibration":[1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,2,0,1,0,0,0,0,0,0,2,1,0,0,0,0,0,0,1,0,0,0,1,1,0,0,0,0,0,1,0,1,2,0,0,2,0,1,0,0,0,0,0,2,2,1,0,0,0,0,0,1,1,0,0,1,2,2,1,0,0,0,0,1,0,1,0,0,0,2,0,1,0,0,0,0,0,2,1,1,0,0,0,0,0,1,2,0,0,0,1,2,2,0,0,0,0,1,0,0,1,0,0,2,0,1,0,0,0,0,0,2,0,1,0,0,0,0,0,1,0,0,0,1,2,0,1,0,0,0,0,1,0,1,1,0,0,2,0],"bireguli":[0,0,0,0,0]}
```

## Implementation

### Function

biquadricFibrationImplementation(q,fibration,bireguli);

### Input

q: order of ambient projective space
fibration: sequence of integers describing the bi-quadrics in the fibration
bireguli: 0/1 sequence defining which ruling family to take from each bi-quadric

### Output

A Magma PlaneProj object modeling the plane obtained by the Bruck-Bose construction applied to the spread obtained from assembling the selected ruling lines from each bi-quadric, and then adding the carriers <(1,0,0,0),(0,0,1,0)> and <(0,1,0,0),(0,0,0,1)>.