# Heimbeck Planes admitting q quaternion group of homologies

## Reference
G. Heimbeck, Translationsebenen der Ordnung 49 mit Scherungen. Geom. Dedicata, 27:87-100, 1988.

## Instance Data
label
=====
Type: String
Description: A Roman numeral between 1 (I) and 10 (X) matching the table given in the reference.

### Example
```json
{"label":"VIII"}
```

## Implementation

### Function

heimbeckQuaternionImplementation(label:spreadSetOnly:=false);

### Input

label: string indexing the desired plane
spreadSetOnly (optional): return a spread set of matrices for the spread instead of the plane object

### Output

A Magma PlaneProj object modeling the plane obtained from the spreads found by Heimbeck.