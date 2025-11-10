### Assignment ###

There are two familial relations you will be computing in this assignment: nth child and nth cousin, k times removed.

For now, you're going to write about your family. If necessary, make up some more family members so you can properly test these predicates. Include at least 4 generations, and at least 15 family members.  (Or you can use some other family, but that might be less fun to show off at Thanksgiving.)

Remember that nth cousins share a common great^n-grandparent, where n is the same for both cousins. If the common ancestor is n steps from cousin1 and k steps from cousin2, and n > k, then cousin1 and cousin2 are kth cousins, n - k times removed. Now define predicates for the following familial relations:

parent
sibling
nth cousin
nth cousin k-times-removed (called nthcousinkremoved)
nthchild
grandparent.
Note:  use the child predicate in your knowledge base, but don't make a rule for it.
You will also need  a way of discussing age (e.g., age(Mary,X)).  Be careful not to set up an infinite loop by, say, defining child in terms of parent and parent in terms of child.  You want to define one, and use the other in your geneology.

In your knowledge base, include as facts only the child relation, and age of each of at least 15 people in your family. Do not state as facts any other relations. For the sake of simplicity, do not use twins, triplets, etc., or find a way of specifying age that will distinguish everyone's age.

Now (in script mode, meaning you capture the responses) query the program to find all pairs of nth cousins k times removed. Note that k and n are effectively bounded by the number of generations in your geneology database. Your query should have 4 variables: N, K, and X and Y (the nth cousins k times removed). Your query should look like
|-? nthcousinkremoved(X,Y,N,K).

Next, still in script mode, find all kth children of each parent, where K is a variable, as is the variable for the kth child. Your query should look like
|-? kthchild(C,P,K).

### Project Roadmap ### Generated using ChatGPT
Phase 0 - Setup & Skeleton
    - Install & Launch SWI-Prolog
    - Create repo/folder with files
        - family.pl
        - run_queries.pl

Phase 1 - Build the Knowledge Base
    - Create >= 15 people over 4 >= generations
    - Only child/2 and age/2 facts
    - Names unique, no twins
    - Acyclic parentage (no loops)
    - At least a few cousins across branches
    - child/2 facts covering the tree
    - age/2 for every person, all distinct

Phase 2 - Core Relations
    - Implement base relations safely (no inifinite recursion)
    - Working parent/2, sibling/2, grandparent/2

Phase 3 - Utilities for Generational Distance
    - Write helps for "k-th child" and ancestor distance
    - ancestor_at_distance/3
    - kthchild/3

Phase 4 - Cousins Logic (N, and N with k-times removed)
    - Define "nth cousin" (Same N  levels up to a common ancestor; not siblings)
    - Extend to "k-times-removed when levels differ

Phase 5 - Scripted Queries & Output
    - Produce the two required query outputs in script mode
    - nthcousinkremoved(X, Y, N, K) (all 4 variables)
    - kthchild(C, P, K) (K and child variable)
    - results.txt containing
        - List of all [X,Y,N,K] pairs
        - List of all [C,P,K] triples

Phase 6 - Who did what and Reflection

Phase 7 - Final QA
- No facts other than child/2 and age/2
- >= 4 generations, >= 15 people
- Both required queries return non-empty results
- No duplicate cousin pairs
- results.txt is produced without errors





