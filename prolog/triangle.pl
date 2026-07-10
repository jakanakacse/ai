area :-
    write('Enter side A: '),
    read(A),
    write('Enter side B: '),
    read(B),
    write('Enter side C: '),
    read(C),

    S is (A + B + C) / 2,
    Area is sqrt(S * (S - A) * (S - B) * (S - C)),

    write('Area of the triangle is: '),
    write(Area),
    nl.
.

