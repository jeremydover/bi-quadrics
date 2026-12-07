# Bi-regulus Switching

## Reference
J.M. Dover, Bi-quadric fibrations, preprint.

## Instance Data
sourcePlane
===========
Type: String
Description: Identifier for a plane to switch. Valid formats identical to those used in:
  czerwinskiOakden.m for planes of order 25
  mathonRoyle.m for planes of order 49
  mcKayRoyle.m for planes of order 64
  
biregulus
=========
Type: Sequence of integers
Description: The biregulus is a sequence of integers that indicate elements of the spread set of the sourcePlane whose corresponding lines form a biregulus.

### Example
```json
{"sourcePlane":"pp25-A1","biregulus":[3,4,15,17,19,20,23,24]}
```

## Implementation

### Function

biRegulusSwitchImplementation(sourcePlane,biregulus);

### Input

sourcePlane: unique identifier for plane
biregulus: sequence of indices into spread set of matrices that define the biregulus lines in the spread

### Output

A Magma PlaneProj object modeling the plane obtained by reversing the biregulus in the source spread, and performing the Bruck-Bose construction with the resulting spread.