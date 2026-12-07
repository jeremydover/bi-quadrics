# Diagonal bi-quadric fibration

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
Description: This sequence defines the hyperbolic quadrics in the fibration, and as such its length must be 2e(q+1), where e is the degree of GF(q) over its prime field. The sequence is interpreted as (q+1)/2 segments of length 4e, with each segment representing a single bi-quadric. The segment is interpreted as a sequence of 4 field elements, each represented as a vector over its prime field, using a polynomial basis with the polynomials described in library/bruck-bose.m.

With these conventions, each bi-quadric is represented by a quadruple (gamma, delta, lambda1, lambda2), and has components
if gamma and delta are non-zero:
V(x0 x2 + lambda1 (gamma x1 - x3)(delta x1 - x3)) and
V(x0 x2 + lambda2 (gamma x1 - x3)(delta x1 - x3))

if gamma and delta are zero:
V(x0 x2 + lambda1 x1 x3) and
V(x0 x2 + lambda2 x1 x3)
  
bireguli
========
Type: Sequence of integers
Description: bireguli is a 0/1-sequence of length (q+1)/2 that defines which ruling family to select from each bi-quadric; the decisions are applied in the same order that the bi-quadrics appear in fibration.

### Example
```json
{"q":5,"fibration":[0,0,1,4,1,4,2,3,2,3,1,4],"bireguli":[0,1,1]}
```

## Implementation

### Function

diagonalBiquadricFibrationImplementation(q,fibration,bireguli);

### Input

q: order of ambient projective space
fibration: sequence of integers describing the bi-quadrics in the fibration
bireguli: 0/1 sequence defining which ruling family to take from each bi-quadric

### Output

A Magma PlaneProj object modeling the plane obtained by the Bruck-Bose construction applied to the spread obtained from assembling the selected ruling lines from each bi-quadric with the two common axes.