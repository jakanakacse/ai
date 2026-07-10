t(0,a,0).   
t(0,a,1).
t(1,a,1).   
t(1,b,1).   
t(1,b,2).

start_state(0).
final(2).

check_word(S, []) :-
    final(S),
    write(S), nl.

check_word(S, [H|T]) :-
    write(S), write(' -> '),
    t(S, H, Q),
    check_word(Q, T).

run :-
    write('Enter list (e.g. [a,b,b]): '),
    read(W),
    start_state(S),
    check_word(S, W).
