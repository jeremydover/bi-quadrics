# Planes from McKay and Royle's search

## Reference
B.D. McKay and G.F. Royle. There are 2834 spreads of lines in PG(3,8). Retrieved 24 August 2026 from the arXiv database, arXiv:1404.1643, 2014.

## Instance Data
label
=====
Type: Integer
Description: The integral index of the translation plane in McKay and Royle's survey. Allowable values are between 1 and 2834, inclusive.

### Example
```json
{"label":1234}
```

## Implementation

### Function

mcKayRoyleImplementation(label);

### Input

label: integer indexing the desired plane

### Output

A Magma PlaneProj object modeling the plane found by McKay and Royle in their search.