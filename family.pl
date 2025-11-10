
/*
Family Tree:

Dad's Mom's side:
Burt Hoard + Mabel Hoard
    - Bob Hoard + Ruth Hoard
    - Ruth Ritchie + Joe Richie
        - Ricky Richie
    - William Hoard + Mary Katherine Hoard
        - Barbara Gallagher + Jim Gallagher
            - Tom Gallagher + Jolee Gallagher
                - Rian Gallagher
                - Raelee Gallagher
            - Mike Gallagher + Angie Gallagher
                - Kenna Gallagher
            - Jimmy Gallagher + Peggy Gallagher
                - Sam Gallagher
        - Billy Hoard + Meg Hoard
        - Bob Hoard + Jannett Hoard
            - Brian Hoard
            - Brent Hoard

Dad's Dad's Side
James Gallagher + Rena Gallagher
    - Jim Gallagher + Barbara Gallagher
        - Tom Gallagher + Jolee Gallagher
            - Rian Gallagher
            - Raelee Gallagher
        - Mike Gallagher + Angie Gallagher
            - Kenna Gallagher
        - Jimmy Gallagher + Peggy Gallagher
            - Sam Gallagher + Shelby Gallagher
    - Dick Gallagher + Tracy Gallagher
        - Debbie Gallagher
        - Ricky Gallagher
    - Dale Gallagher + Susie Gallagher
    - Maryann Davenport + Bill Davenport
        - Mike Davenport
        - Darcie Davenport

Mom's Mom's Side:
Meryl Smith + Alice Smith
    - Doug Smith + Dianne Smith
        - Chelsea Smith
        - Sierra Smith
            - Zach Smith
    - Deryl Smith + Chris Smith
        - Eric Smith + Michelle Smith
            - Landon Smith
            - Autumn Smith
        - Erin Walker + Robbie Walker
    - Marilyn Christman + Marc Christman
        - Jolee Gallagher + Tom Gallagher
            - Rian Gallagher
            - Raelee Gallagher
        - Jill Christman
            - Tieler Black

Mom's Dad's Side:
Lenor Christman + David Christman
    - Marc Christman + Marilyn Christman
        - Jolee Gallagher + Tom Gallagher
            - Rian Gallagher
            - Raelee Gallagher
        - Jill Christman
            - Tieler Black
    - Denny Christman + Marilyn Fadenholz
        - Melissa Neuhauser + Bryan Neuhauser
            - Brycen Neuhauser
            - Brielle Neuhauser
*/

% Dad Mom Side 5th Generation to 4th Generation
child(robert_hoard, burt_hoard).
child(ruth_ritchie, burt_hoard).
child(william_hoard, burt_hoard).
child(robert_hoard, mabel_hoard).
child(ruth_ritchie, mabel_hoard).
child(william_hoard, mabel_hoard).

% Dad's Mom's Side 4th Generation to 3rd Generation
child(ricky_ritchie, ruth_ritchie).
child(ricky_ritchie, joe_ritchie).
child(barbara_gallagher, william_hoard).
child(billy_gallagher, william_hoard).
child(bob_hoard, william_hoard).
child(barbara_gallagher, mary_katherine_hoard).
child(billy_gallagher, mary_katherine_hoard).
child(bob_hoard, mary_katherine_hoard).

% Dad's Mom's Side 3rd Generation to 2nd Generation
child(tom_gallagher, barbara_gallagher).
child(mike_gallagher, barbara_gallagher).
child(jimmy_gallagher, barbara_gallagher).
child(brian_hoard, bob_hoard).
child(brent_hoard, bob_hoard).
child(brian_hoard, jannett_hoard).
child(brent_hoard, jannett_hoard).

% Dad's Dad's Side 4th Generation to 3th Generation
child(jim_gallagher, james_gallagher).
child(dick_gallagher, james_gallagher).
child(dale_gallagher, james_gallagher).
child(maryann_davenport, james_gallagher).
child(jim_gallagher, rena_gallagher).
child(dick_gallagher, rena_gallagher).
child(dale_gallagher, rena_gallagher).
child(maryann_davenport, rena_gallagher).

% Dad's Dad's Side 3rd Generation to 2nd Generation
child(tom_gallagher, jim_gallagher).
child(mike_gallagher, jim_gallagher).
child(jimmy_gallagher, jim_gallagher).
child(debbie_gallagher, dick_gallagher).
child(ricky_gallagher, dick_gallagher).
child(debbie_gallagher, tracy_gallagher).
child(ricky_gallagher, tracy_gallagher).
child(mike_davenport, maryann_davenport).
child(darcie_davenport, maryann_davenport).
child(mike_davenport, bill_davenport).
child(darcie_davenport, bill_davenport).

% Mom's Mom's Side 4th Generation to 3rd Generation
child(doug_smith, merle_smith).
child(deryl_smith, merle_smith).
child(marilyn_christman, merle_smith).
child(doug_smith, alice_smith).
child(deryl_smith, alice_smith).
child(marilyn_christman, alice_smith).

% Mom's Mom's Side 3rd Generation to 2nd Generation
child(chelsea_smith, doug_smith).
child(chelsea_smith, dianne_smith).
child(sierra_smith, doug_smith).
child(sierra_smith, dianne_smith).
child(eric_smith, deryl_smith).
child(eric_smith, chris_smith).
child(erin_walker, deryl_smith).
child(erin_walker, chris_smith).
child(jolee_gallagher, marilyn_christman).
child(jill_christman, marilyn_christman).

% Mom's Dad's Side 4th Generation to 3rd Generation
child(marc_christman, lenor_christman).
child(denny_christman, lenor_christman).
child(marc_christman, david_christman).
child(denny_christman, david_christman).

% Mom's Dad's Side 3rd Generation to 2nd Generation
child(jolee_gallagher, marc_christman).
child(jill_christman, marc_christman).
child(melissa_neuhauser, denny_christman).
child(melissa_neuhauser, marilyn_fadenholz).

% First Generation Children
child(rian_gallagher, tom_gallagher).
child(raelee_gallagher, tom_gallagher).
child(rian_gallagher, jolee_gallagher).
child(raelee_gallagher, jolee_gallagher).
child(kenna_gallagher, mike_gallagher).
child(kenna_gallagher, angie_gallagher).
child(sam_gallagher, jimmy_gallagher).
child(sam_gallagher, peggy_gallagher).
child(zach_smith, sierra_smith).
child(landon_smith, eric_smith).
child(autumn_smith, eric_smith).
child(landon_smith, michelle_smith).
child(autumn_smith, michelle_smith).
child(tieler_black, jill_christman).
child(brycen_neuhauser, melissa_neuhauser).
child(brielle_neuhauser, melissa_neuhauser).
child(brycen_neuhauser, bryan_neuhauser).
child(brielle_neuhauser, bryan_neuhauser).

% Ages
% 5th Generation
age(burt_hoard, 150).
age(mabel_hoard, 148).

% 4th Generation
age(robert_hoard, 120).
age(ruth_hoard, 119).
age(ruth_ritchie, 118).
age(joe_ritchie, 122).
age(william_hoard, 115).
age(mary_katherine_hoard, 113).
age(james_gallagher, 117).
age(rena_gallagher, 116).
age(meryl_smith, 105).
age(alice_smith, 103).
age(lenor_christman, 100).
age(david_christman, 102).

% 3rd Generation
age(ricky_ritchie, 80).
age(barbara_gallagher, 81).
age(billy_hoard, 70).
age(meg_hoard, 68).
age(bob_hoard, 78).
age(jannett_hoard, 75).
age(jim_gallagher, 87).
age(dick_gallagher, 85).
age(tracy_gallagher, 83).
age(dale_gallagher, 83).
age(susie_gallagher, 82).
age(maryann_davenport, 82).
age(bill_davenport, 84).
age(marilyn_christman, 74).
age(doug_smith, 70).
age(dianne_smith, 70).
age(deryl_smith, 71).
age(chris_smith, 69).
age(marc_christman, 74).
age(denny_christman, 79).
age(marilyn_fadenholz, 75).

% 2nd Generation
age(tom_gallagher, 56).
age(mike_gallagher, 54).
age(angie_gallagher, 52).
age(jimmy_gallagher, 60).
age(peggy_gallagher, 58).
age(jolee_gallagher, 54).
age(jill_christman, 51).
age(eric_smith, 47).
age(michelle_smith, 45).
age(erin_walker, 44).
age(robbie_walker, 48).
age(sierra_smith, 46).
age(chelsea_smith, 44).
age(darcie_davenport, 56).
age(mike_davenport, 59).
age(ricky_gallagher, 52).
age(debbie_gallagher, 54).
age(brian_hoard, 50).
age(brent_hoard, 48).
age(melissa_neuhauser, 50).
age(bryan_neuhauser, 51).

% 1st Generation
age(rian_gallagher, 21).
age(raelee_gallagher, 17).
age(kenna_gallagher, 11).
age(brycen_neuhauser, 21).
age(brielle_neuhauser, 18).
age(sam_gallagher, 32).
age(shelby_gallagher, 30).
age(tieler_black, 30).
age(landon_smith, 15).
age(autumn_smith, 12).
age(zach_smith, 14).

% Core Relations
parent(Parent, Child) :- child(Child, Parent).

sibling(Sibling1, Sibling2) :- 
    parent(Parent, Sibling1), 
    parent(Parent, Sibling2), 
    Sibling1 \= Sibling2.

grandparent(GrandParent, GrandChild) :- 
    parent(GrandParent, Parent), 
    parent(Parent, GrandChild).

% Uncle/Aunt relationship
uncle_or_aunt(UncleAunt, NieceNephew) :-
    parent(Parent, NieceNephew),
    sibling(Parent, UncleAunt).

% Helper for calculating ancestor at a given distance
ancestor_at_distance(Ancestor, Descendant, 1) :-
    parent(Ancestor, Descendant).

ancestor_at_distance(Ancestor, Descendant, Distance) :-
    integer(Distance),
    Distance > 1,
    parent(Parent, Descendant),
    Distance1 is Distance - 1,
    ancestor_at_distance(Ancestor, Parent, Distance1).

% Helper for when distance is unbound
ancestor_at_distance(Ancestor, Descendant, Distance) :-
    var(Distance),
    between(1, 10, Distance),
    ancestor_at_distance_check(Ancestor, Descendant, Distance).

% Helper to check if ancestor relationship exists at specific distance
ancestor_at_distance_check(Ancestor, Descendant, 1) :-
    parent(Ancestor, Descendant).

ancestor_at_distance_check(Ancestor, Descendant, Distance) :-
    Distance > 1,
    parent(Parent, Descendant),
    Distance1 is Distance - 1,
    ancestor_at_distance_check(Ancestor, Parent, Distance1).

% Helper to get child with age
child_with_age(Parent, Child, Age) :-
    parent(Parent, Child),
    age(Child, Age).

nthchild(Child, Parent, N) :-
    parent(Parent, _),
    findall(Age-ChildName, child_with_age(Parent, ChildName, Age), ChildAgeList),
    ChildAgeList \= [],
    sort(ChildAgeList, SortedList),  
    reverse(SortedList, ReversedList),
    nth1(N, ReversedList, _-Child).

% Cousin Relationships

% Helper to find common ancestor and the distances to each person
common_ancestor_with_distances(Person1, Person2, Ancestor, Dist1, Dist2) :-
    ancestor_at_distance(Ancestor, Person1, Dist1),
    ancestor_at_distance(Ancestor, Person2, Dist2),
    Person1 \= Person2,
    \+ sibling(Person1, Person2),
    \+ ancestor_at_distance(Person1, Person2, _), 
    \+ ancestor_at_distance(Person2, Person1, _),  
    \+ uncle_or_aunt(Person1, Person2),  
    \+ uncle_or_aunt(Person2, Person1). 

% nth cousins share a common ancestor at the same distance
nthcousin(Cousin1, Cousin2, N) :-
    common_ancestor_with_distances(Cousin1, Cousin2, _Ancestor, Distance, Distance),
    Distance >= 2, 
    N is Distance - 1.

% nth cousin k-times remove
nthcousinkremoved(Cousin1, Cousin2, N, K) :-
    common_ancestor_with_distances(Cousin1, Cousin2, _Ancestor, Dist1, Dist2),
    min_list([Dist1, Dist2], MinDist),
    max_list([Dist1, Dist2], MaxDist),
    MinDist >= 2, 
    N is MinDist - 1, 
    K is MaxDist - MinDist, 
    findall([D1, D2], common_ancestor_with_distances(Cousin1, Cousin2, _, D1, D2), AllDistances),
    maplist(sum_distances, AllDistances, Sums),
    min_list(Sums, MinSum),
    Dist1 + Dist2 =< MinSum + 1,
    N =< 3.

% Helper to sum distance pairs
sum_distances([D1, D2], Total) :-
    Total is D1 + D2.  