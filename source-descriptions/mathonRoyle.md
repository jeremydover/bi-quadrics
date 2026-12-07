# Planes from Mathon and Royle's search

## Reference
R. Mathon and G.F. Royle. The translation planes of order 49. Des. Codes Cryptogr. 5:57–72, 1995.

G.F. Royle, private communication.

## Instance Data
label
=====
Type: Integer
Description: The integral index of the translation plane in Mathon and Royle's survey. Allowable values are between 1 and 1347, inclusive.

### Example
```json
{"label":547}
```

## Implementation

### Function

mathonRoyleImplementation(label);

### Input

label: integer indexing the desired plane

### Output

A Magma PlaneProj object modeling the plane found by Mathon and Royle in their search.

### Notes
The data used in the implementation was provided to the curator by Prof. Gordon Royle in a private communication in 2019. Other than some regular expression based transforms to format the data for indexing and Magma usage, we have not edited this file, and in particular there was no hand-transcription in this process.