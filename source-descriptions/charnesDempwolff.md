# Planes from Charnes and Dempwolff's search

## Reference
C. Charnes and U. Dempwolff. The translation planes of order 49 and their automorphism groups. Math. Comp. 67(223):1207-1224, 1998.

## Instance Data
label
=====
Type: String
Description: The index of the translation plane in Charnes and Dempwolff's survey. Allowable values satisfy the regular expression: [0-9][a-d][a-z]t?, where 9cu is the last index lexicographically. Whether or not a "t" is allowed depends on whether its mate is polar or not, and is best determined in connection with the referenced paper.

### Example
```json
{"label":"4bet"}
```

## Implementation

### Function

charnesDempwolffImplementation(label:spreadSetOnly:=false);

### Input

label: string indexing the desired plane
spreadSetOnly (optional): return a spread set of matrices for the spread instead of the plane object

### Output

A Magma PlaneProj object modeling the plane found by Charnes and Dempwolff in their search, unless spreadSetOnly is true, in which case the function provides a sequence of sequences of integers that represent a spread set of matrices.

### Notes
The source data was extracted via archive.org from a backup of Dempwolff's website. Note that there is no direct indexing of the label to the ordering in the plane; using ChatGPT, we believe the ordering is lexicographic, i.e., 0aa is first, 0ab is second, and a spot check of computed invariants does line up correctly.