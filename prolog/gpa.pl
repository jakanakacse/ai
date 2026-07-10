grade_point(a, 4.0).
grade_point(b, 3.0).
grade_point(c, 2.0).
grade_point(d, 1.0).
grade_point(f, 0.0).

gpa(Grades, GPA) :-
    sum_gp(Grades, Sum),
    length(Grades, Len),
    Len > 0,
    GPA is Sum / Len.

sum_gp([], 0).
sum_gp([H|T], Sum) :-
    grade_point(H, GP),
    sum_gp(T, SubSum),
    Sum is GP + SubSum.
