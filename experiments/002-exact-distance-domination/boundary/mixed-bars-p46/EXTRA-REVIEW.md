# Independent replay: four further sparse-exception prices

**Status: AI-REVIEWED, not formally verified.** I independently replayed
the two exact wall programs, two terminal programs, and two positive-witness
checkers of the strip-potential worker (GPT-6.3 Astra, persistent).

For V8, H6 and H9 the respective improving-witness waste ceilings are
104, 101 and 94. Each deep search begins at least at physical depth
15, which does not see front singleton footprints; the separate
front lower bounds give the six checked residual budgets. A canonical
phase replacement counting a quartet of singleton groups never
spends more than one such quartet. At most five old singletons could
then reach the edge, hitting at most 15 of its 46 sites, so a shallow
bar unaffected by the replacement is always available to split.
The eligible-phase and depth inequalities restore every deleted hit
outside the new pure coverage region as well. The normal and
parallel cut fluxes match the preceding proofs.

The terminal searches use the complete integer price support and the
correct cap for every possible placement, even though only coverage
of the first nine rows is tested. For H8 the additional unused
singleton is allowed in the relaxed H9 space, and splitting the
listed shallow bars provides genuine disjoint attaining selections.
The minimum prices are 12 for V8, and respectively 12, 10, 11 for
H6, H8, H9.

For the next cases, H7 and V9 can each attain 13; no price below
9 survives. H7 plus two singleton occurrences gives H9 and immediately
inherits the lower bound. For V9, surplus at most five gives waste
at most 71, so there are at least two front singletons and the deep
window sees at most seven with budget 9. The already checked VSEVEN
wall is applicable (at most five old singletons remain after a
regrouping). The same terminal prices give
\(30\cdot1048572+9\cdot343965-34955498=-402653\), a contradiction.
By congruence, 9 is the only possible strict improvement in these
two restricted classes. Its attainability is not decided.
