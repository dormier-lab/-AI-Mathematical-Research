# Tracing the candidate theorem through Lean's exported proof body

**Scope: supplementary diagnostics.** A kernel check and the axiom list establish different things from a source map. The purpose of this script is to identify where selected mathematical arguments enter the exported proof, without rerunning Lean or any external kernel checker. It is not a trusted validator, a separate proof checker or a statement of official acceptance.

Run after obtaining a JSON-lines export of the single theorem `wishpool_solution` from the local replay:

~~~sh
python3 trace-proof-paths.py Solution.export
~~~

`trace-proof-paths.py` reads lean4export format 3.1.0, prints the SHA-256 digest of its input, and breadth-first searches a graph on exported theorem, definition and opaque bodies. An arrow means that the value expression on the left contains an explicit constant reference to the declaration on the right, descending through application operands, lambda bodies, projected terms and let values/bodies. It does not follow declaration types, binder types or a declaration's module imports. Each line is a shortest path in **that restricted reference graph**. Ties are settled by numeric name index in the export. A failure to find a path is not by itself evidence that a proof is mathematically wrong, nor does the presence of a path prove that the argument is indispensable.

In particular, the endpoint geometry uses `not_both` and the half-open crossing lemma `meet`. An early inspection of a conditional test export looked for `meet_closed`, a related corollary, and found no such path. Reading the actual use in `PortGeometry` shows why: the doubled coordinates already give the strict inequalities needed for `meet`. The selected path checks use the invoked lemma.
