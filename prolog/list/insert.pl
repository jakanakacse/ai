list_delete(X, [X|L], L).
list_delete(X, [Y|L], [Y|R]) :-
    list_delete(X, L, R).

list_insert(X, L, R) :-
    list_delete(X, R, L).
