two_fer(Name, Dialogue):-
    string_concat("One for ", Name, WithName),
    string_concat(WithName, ", one for me.", Dialogue).

two_fer("One for you, one for me.").
