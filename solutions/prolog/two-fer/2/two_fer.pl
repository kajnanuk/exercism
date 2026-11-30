two_fer(Name, Dialogue):-
    format(string(Dialogue), "One for ~w, one for me.", [Name]).

two_fer("One for you, one for me.").
