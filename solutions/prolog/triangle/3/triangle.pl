triangle(A, B, C, Type):-
    A+B>C,
    A+C>B,
    B+C>A,
    triangle_helper(A, B, C, Type).

triangle_helper(A, A, A, "equilateral").
triangle_helper(A, B, C, "isosceles"):-
    A=:=B;A=:=C;B=:=C, !.
triangle_helper(A, B, C, "scalene"):-
    A\=B, A\=C, B\=C.
    