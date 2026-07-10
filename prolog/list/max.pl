max(X,Y,X):- X >= Y.
max(X,Y,Y):- Y > X.

max_list([X], X).

max_list([H|T], Mx) :-
    max_list(T, Temp),
    max(H, Temp, Mx).
