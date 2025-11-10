
% Script to generate the required assignment outputs

:- consult('family.pl').

% Generate all cousin relationships
generate_cousin_results :-
    setof([X,Y,N,K], nthcousinkremoved(X,Y,N,K), Results),
    open('cousin_results.txt', write, Stream),
    write(Stream, '=== ALL COUSIN RELATIONSHIPS ==='), nl(Stream),
    length(Results, Count),
    write(Stream, 'Found '), write(Stream, Count), write(Stream, ' cousin relationships:'), nl(Stream), nl(Stream),
    forall(member([X,Y,N,K], Results), (
        write(Stream, X), write(Stream, ' and '), write(Stream, Y), 
        write(Stream, ' are '), write(Stream, N),
        (N = 1 -> write(Stream, 'st'); N = 2 -> write(Stream, 'nd'); N = 3 -> write(Stream, 'rd'); write(Stream, 'th')),
        write(Stream, ' cousins'),
        (K = 0 -> write(Stream, '') ; (write(Stream, ' '), write(Stream, K), write(Stream, ' times removed'))),
        nl(Stream)
    )),
    close(Stream).

% Generate all nth child relationships  
generate_kthchild_results :-
    findall([C,P,K], nthchild(C,P,K), AllChildren),
    sort(AllChildren, Children),
    open('nthchildresults.txt', write, Stream),
    write(Stream, '=== ALL NTH CHILD RELATIONSHIPS ==='), nl(Stream),
    length(Children, Count),
    write(Stream, 'Found '), write(Stream, Count), write(Stream, ' nth child relationships:'), nl(Stream), nl(Stream),
    forall(member([C,P,K], Children), (
        write(Stream, C), write(Stream, ' is the '), write(Stream, K),
        (K = 1 -> write(Stream, 'st'); K = 2 -> write(Stream, 'nd'); K = 3 -> write(Stream, 'rd'); write(Stream, 'th')),
        write(Stream, ' child of '), write(Stream, P), nl(Stream)
    )),
    close(Stream).

% Generate combined results file for assignment submission
generate_assignment_results :-
    open('results.txt', write, Stream),
    
    % Header
    write(Stream, '=== PROLOG GENEALOGY ASSIGNMENT RESULTS ==='), nl(Stream),
    write(Stream, 'Student: Rian Gallagher'), nl(Stream),
    write(Stream, 'Generated: '), get_time(Time), format_time(Stream, '%Y-%m-%d %H:%M:%S', Time), nl(Stream), nl(Stream),
    
    % Cousin relationships
    write(Stream, '=== QUERY 1: nthcousinkremoved(X,Y,N,K) ==='), nl(Stream),
    setof([X,Y,N,K], nthcousinkremoved(X,Y,N,K), CousinResults),
    length(CousinResults, CousinCount),
    write(Stream, 'Found '), write(Stream, CousinCount), write(Stream, ' cousin relationships:'), nl(Stream),
    forall(member([X,Y,N,K], CousinResults), (
        write(Stream, '['), write(Stream, X), write(Stream, ', '), write(Stream, Y), 
        write(Stream, ', '), write(Stream, N), write(Stream, ', '), write(Stream, K), write(Stream, ']'), nl(Stream)
    )),
    nl(Stream),
    
    % Kth child relationships  
    write(Stream, '=== QUERY 2: nthchild(C,P,K) ==='), nl(Stream),
    findall([C,P,K], nthchild(C,P,K), ChildResults),
    sort(ChildResults, Children),
    length(Children, ChildCount),
    write(Stream, 'Found '), write(Stream, ChildCount), write(Stream, ' nth child relationships:'), nl(Stream),
    forall(member([C,P,K], Children), (
        write(Stream, '['), write(Stream, C), write(Stream, ', '), write(Stream, P), 
        write(Stream, ', '), write(Stream, K), write(Stream, ']'), nl(Stream)
    )),
    
    close(Stream).

% Main execution
run_all :-
    write('Generating assignment results...'), nl,
    generate_cousin_results,
    write('✓ Generated cousin_results.txt'), nl,
    generate_kthchild_results, 
    write('✓ Generated nthchildresults.txt'), nl,
    generate_assignment_results,
    write('✓ Generated results.txt'), nl,
    write('All files generated successfully!'), nl.