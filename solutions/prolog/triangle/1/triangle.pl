triangle(Side1, Side2, Side3, "equilateral"):-
    Side1 == Side2, Side1 == Side3,
    verify(Side1, Side2, Side3).

triangle(Side1, Side2, Side3, "isosceles"):-
    verify(Side1, Side2, Side3),
    (Side1 == Side2; Side2 == Side3; Side1 == Side3).

triangle(Side1, Side2, Side3, "scalene"):-
    \+ triangle(Side1, Side2, Side3, "equilateral"),
    \+ triangle(Side1, Side2, Side3, "isosceles"),
    verify(Side1, Side2, Side3).

triangle(_, _, _, _):- fail.

verify(Side1, Side2, Side3):-
    (Side1 > 0, Side2 > 0, Side3 > 0),
    S3 is Side1 + Side2,
    S2 is Side1 + Side3,
    S1 is Side2 + Side3,
    S3 >= Side3,
    S2 >= Side2,
    S1 >= Side1.
    