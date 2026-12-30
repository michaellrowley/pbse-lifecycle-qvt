# PBSE lifecycle QVT sources

These transformations provide the shared lifecycle contract used by
pattern-based systems engineering (PBSE) workflows. They model lifecycle
operations and traceability independently of any one consumer's target
metamodel or artifact generator.

## QVT-O

Stage-specific files under `qvt/operations/` implement lifecycle C/R/U/D
operations over the `urn:qvt:lifecycle` Ecore metamodel. Java creates one
operation transaction, routes it to the matching stage transformation, loads
it with Eclipse `TransformationExecutor`, and persists the mutated lifecycle
model. They do not prescribe how lifecycle data is rendered into SysML or
implementation-language artifacts.

Artifact generation is an optional consumer extension. The reference provider
and its SysML/C++ assumptions live under `examples/reference-generator/`;
consumers can supply a different `LifecycleArtifactGenerator` provider
without changing these QVT transformations.

## State-machine variable types

`Lifecycle.ecore` defines `Real`, `Boolean`, `Index`, and `Tensor` as the
state-machine variable types carried through lifecycle XMI. `Index` is an
integer-valued scalar for positions and counters. `Tensor` denotes an
array-valued state-machine value; its element type and shape are defined by
the consuming tool. This metamodel preserves those declarations without
prescribing a target runtime's tensor representation or expression support.

## QVT-R

Stage-specific relation files declare lifecycle trace assertions:

- `relations/StakeholderNeeds.qvtr`
- `relations/ConopsValidation.qvtr`
- `relations/SystemArchitecture.qvtr`
- `relations/Requirements.qvtr`
- `relations/DetailedDesign.qvtr`
- `relations/SoftwareImplementation.qvtr`
- `relations/VerificationRelease.qvtr`

Java invokes QVT-R explicitly through `relations --workspace <dir>`.
