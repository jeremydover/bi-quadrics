# Pabst-Sherk/Ebert (q+1)-nest/H-Fibrations

## Reference
Pabst-Sherk
===========
Pabst, G. and Sherk, F.A., Indicator sets, reguli and a new class of spreads. Canad. J. Math. 29:132–154, 1977.

(q+1)-nests
===========
Ebert, G.L., Spreads admitting regular elliptic covers. Europ. J. Combin. 10:319–330, 1989.

H-Fibration
===========
Baker, R.D., Dover, J.M., Ebert, G.L., and Wantz K.L., Hyperbolic fibrations in PG(3,q). Europ. J. Combin. 20:1–16, 1999.

## Instance Data
q
=
Type: Integer
Description: Order of ground field for H-fibration construction; q must be an odd prime power.

mu
==
Type: Sequence of integers
Description: The vector representation over the prime field of an element mu of GF(q) which satisfies: mu is a non-square and 1-4mu is a non-square.

r
=
Type: Sequence of integers
Description: The vector representation over the prime field of an element r of GF(q) that is a square root of beta/(1-4*mu), where beta=w^(q+1) for w the standard primitive element of GF(q^2) for this dataset.

t0
==
Type: Sequence of integers
Description: The vector representation over the prime field of an element t0 of GF(q) such that t0^2(1-4 mu)-1 is a non-square in GF(q)

reguli
======
Type: Sequence of integers
Description: This sequence indicates which regulus we should pick from each quadric in the hyperbolic fibration. The ordering of the quadrics in the fibration is fixed within the construction, and the two reguli in each quadric are constructed in a deterministic manner. Thus, this sequence merely needs to pick 0 or 1 for each regulus to pick which of the reguli to use, so a valid sequence is exactly a sequence of q-1 0s and 1s.

### Example
```json
{"q":7,"mu":[3],"r":[1],"t0":[3],"reguli":[0,1,0,0,0,1]}}
```

## Implementation

### Function

hHyperbolicFibrationImplementation(q,mu,r,t0,reguli);

### Input

q: integer that is a power of an odd prime, possibly itself a prime
mu: a sequence of integers as described above
r: a sequence of integers as described above
t0: r: a sequence of integers as described above
reguli: a sequence of q-1 0/1 integers indicating which regulus should be picked from each quadric

### Output

If successful, a Magma PlaneProj object modeling a plane spawned from the H-fibration which gives rise to the Pabst-Sherk/(q+1)-nest family of projective planes.

### Notes
There are several different presentations of these planes; computationally we prefer the presentation as a hyperbolic fibration, as it allows us to utilize the general machinery for hyperbolic fibrations to create any spread spawned from the hyperbolic fibration, without reference to any predecessor construction.