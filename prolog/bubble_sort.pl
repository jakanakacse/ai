bubblesort(InputList, SortList) :-
    swap(InputList, List),
    !,
    printlist(List),
    bubblesort(List, SortList).

bubblesort(SortList, SortList).

swap([X, Y | Rest], [Y, X | Rest]) :-
    X > Y.
    
swap([Z | Rest], [Z | Rest1]) :-
    swap(Rest, Rest1).


printlist([]) :-
    nl.

printlist([Head | Tail]) :-
    write(Head),
    write(' '),
    printlist(Tail).
