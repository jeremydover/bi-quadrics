# Dataset supporting "Bi-quadric Fibrations"

## Overview
This dataset is a companion to the paper "Bi-quadric Fibrations". It contains all of the bi-reguli found in small order spreads, and describes how switching these bi-reguli transform one translation plane to another. In addition, this dataset contains all bi-quadric fibrations we have found, both diagonal and non-coaxial, and for some small orders provides a mapping to translation planes obtained from spreads spawned by these fibrations.

## Scope

There are several types of data in this dataset:
  - Translation plane implementations (some constructive, some descriptive) which provide evidence of external provenance to which we wish to tie bi-reguli and bi-quadric fibrations. These are limited to orders 25, 49, and 64, and we do not claim that these form any comprehensive list of such provenance.
  - Bi-regulus switching - a listing of all bi-regulus transformations (i.e., spreads of PG(3,q) with a witness of every projective equivalence of bi-reguli under the automorphism group of the spread), tied to the source and destination translation planes. This listing is limited to spreads of PG(3,q) for q=5,7,8, but given that all spreads of these spaces are known, our list is complete.
  - Bi-quadric fibrations - a listing of bi-quadric fibrations found using our search code and other ad hoc techniques. For diagonal fibrations, our listing is complete (up to projective equivalence) for all odd prime powers 5 <= q <= 41. We also include a non-coaxial fibration in PG(3,9), but make no claim about completeness in PG(3,9) or existence in any other space.
  - Planes spawned from bi-quadric fibrations - from the complete list of diagonal fibrations, we provide an instantiation of a spawned spread of PG(3,q) for each translation plane that can be obtained from each fibration for q = 5,7,9,11. This list is comprehensive, and represents all translation planes of the associated orders that can be obtained from diagonal fibrations. In addition, we provide an instantiation of all translation planes that can be obtained from the noncoaxial fibration of PG(3,9).

## Repository Structure

- `fibrations.jsonl`
  Each fibration is given in the format used by the associated implementation method. Diagonal fibrations have a dedicated implementation that allows a much more concise representation, while a generic bi-quadric fibration is substantially longer.
  
  A fibration record contains:
    - An internal identifier
	- The order of the ambient projective space
	- A field indicating whether or not the fibration is diagonal
	- The instantiation data needed to use the fibration with the implementations given in the dataset

- `planes.jsonl`
  A plane is (in this dataset) a record of the existence of the translation planes which are used in this dataset, namely those that contain bi-reguli. There is no attempt to be comprehensive; however, for consistency we have kept the existing descriptions from existing spread catalogs where possible. Each plane record contains:
    - An internal identifier
    - The order of the plane
    - A pointer to the data file containing the reference model
    - A list of invariants of the plane

- `sources.jsonl`
  A source is a method or reference which provides a model of a plane. Generically, there are three types of sources:
    - Constructions: mathematical methods that describe how to construct a plane from a set of basic parameters
    - Transforms: methods by which a source plane can be transformed into another plane
    - Catalogs: external enumerations of planes, such as those discovered by computer search
	
	Specific to this dataset, bi-regulus switching is a transform, while planes spawned from bi-quadric fibrations are considered a construction.

  A source record contains:
    - An internal identifier
	- A type field as discussed above
	- A link to the documentation for the source
	- A link to the implementation code for the source
	
- `models.jsonl`
  A model record ties planes to sources. Each record contains:
    - A plane identifier, indicating which plane is modeled
	- A source identifier, indicating what source technique is being used
	- Source-dependent instance data, which provides the parameters for the source needed to instantiate this specific plane.

- `implementations/`
  Magma implementations of sources represented in the dataset.

- `source-descriptions/`
  Human-readable descriptions of the sources, their parameters, and references.

- `reference-models/`
  Each plane comes with a reference model, which is simply a packed incidence structure giving the lines of the plane as sets of integers from 1 through $q^2+q+1$, where $q$ is the order of the plane. The reference model is important because it provides a fixed description of the plane, so that when specific subsets of points of the plane need to be described (e.g., defining derivation sets), they will be given in context of the reference model without privileging or requiring any particular construction technique.

- `library/`
  The library contains several sets of functions that are useful across multiple sources, e.g. functions for dealing with the Bruck-Bose model for translation planes. In addition, there are library functions which allow the user to load reference models directly in Magma.

- `tests/`
  Automated scripts to validate implementations against reference models.

## Constructions and Provenance

The goal of this dataset is not to be a comprehensive reference of the planes themselves, but rather to document as much provenance of the planes associated with spreads containing bi-reguli as possible, in order to best understand how bi-quadrics relate to "known" planes. We make no assertions of primacy, though we have documented all of the alternative constructions of planes that we have been able to find, and we do believe that many of the planes of order greater than 49 are new.

## Magma Implementations

Implementation code was developed and tested on Magma V2.29-10. Each source exposes a function named `<sourceName>Implementation`, which can be used to instantiate the construction of a particular model. Arguments to this function are formatted exactly as they are provided in the model record; note particularly the importance of double quotes around strings. It is possible for constructions to fail; we have attempted to create as many defensive checks to validate the mathematics as possible, and in those cases the Implementation functions will return 0; otherwise they return a Magma projective plane object.

## Validation

The repository includes an automated test harness which, for each record in `models.jsonl`:

1. loads the corresponding construction implementation;
2. constructs the plane from the stored parameters;
3. loads the claimed reference model; and
4. verifies the result using Magma's `IsIsomorphic`.

Make sure to run the validation script from the main directory to ensure relative paths resolve correctly, e.g. `python tests/test_models.py`. A successful test verifies that the stored implementation and instance data produce a plane isomorphic to the reference plane identified by the model record.

## References

Each source comes with one or more references describing the bibliographic source for the construction technique. These are documented in the source description files.

## AI Usage

Generative AI tools, and specifically ChatGPT, were used in the development of this dataset. Specifically, AI was used to:
1. Assist with literature search;
2. Design and templating of data formatting;
3. Format conversion for projective plane reference models;
4. Develop data manipulation code (plane loading) and test harness;
5. Debug mathematical code;
6. Review documentation; and
7. Validate dataset packaging.

AI was NOT used:
1. As a mathematical authority;
2. To develop any source implementation code;
3. To select source techniques; 
4. To create, verify or interpret any model record; or
5. As the final authority for any mathematical or computational verification.

Specifically, no AI-generated claims are reflected in this research without having been independently researched and verified. The contents are the responsibility of the author.

## Contributing / Corrections

Questions, corrections, and contributions are welcome through the GitHub issue tracker at https://github.com/jeremydover/bi-quadrics/issues.

## License

Except where otherwise noted, the contents of this repository are dedicated to the public domain under the Creative Commons CC0 1.0 Universal Public Domain Dedication.
