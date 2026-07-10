professor(john, ai).
professor(mary, db).

student(bob, ai).
student(alice, db).
student(charlie, ai).

teaches(Prof, Student) :-
    professor(Prof, Course),
    student(Student, Course).
