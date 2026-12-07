# Mason Planes admitting SL(2,9)

## Reference
G. Mason, Some translation planes of order 7^2 which admit SL(2,9). Geom. Dedicata, 17:297-305, 1985.

## Instance Data
label
=====
Type: Integer
Description: One of the integers 3 or 4, indicating which of Mason's planes is being created.

### Example
```json
{"label":3}
```

## Implementation

### Function

masonSL29Implementation(label);

### Input

label: integer indexing the desired plane

### Output

A Magma PlaneProj object modeling the planes discovered by Mason.

### Note
In implementing the construction of Mason, we found a discepancy in the description of the plane obtained from the union of S0 and S4. Lemma 3.5 indicates that the group J leaves 8 lines invariant, which break into two orbits of size 2 and one of size 4 under the normalizer of J. One of the orbits of size 2 gives rise to the spread which is the union of S0 and S3, and Mason claims that the other spread can be obtained from the union of S0 and the orbit of one of the lines in the length 4 orbit under the group K. However, our computations indicate that it is the other orbit of size 2 that yields a spread.

It is possible that our computations do not correlate exactly with Mason's, but our results are consistent with the Mason planes reported by Charnes and Dempwolff in their exhaustive census of spreads of PG(3,7).