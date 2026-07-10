min(X,Y,X):- X =< Y.
min(X,Y,Y):- Y < X.

min_list([X], X).

min_list([H|T], Mn) :-
    min_list(T, Temp),
    min(H, Temp, Mn).
