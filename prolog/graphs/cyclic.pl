edge(a, b).
edge(b, c).
edge(c, a).
edge(c, d).

path(X, Y) :-
    path(X, Y, []).

path(X, Y, _) :-
    edge(X, Y).

path(X, Y, Visited) :-
    edge(X, Z),
    Z \= Y,
    \+ member(Z, Visited),
    path(Z, Y, [Z|Visited]).

has_cycle(Node) :-
    path(Node, Node).
