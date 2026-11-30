allergens([eggs, peanuts, shellfish, strawberries, tomatoes, chocolate, pollen, cats]).

allergic_to(Score, Allergen):-
    Score_valid is Score /\ 255,
    shift(Allergen, Shift),
    Score_shifted is Score_valid >> Shift,
    Score_mod is Score_shifted mod 2,
    Score_mod == 1.

shift(Allergen, Shift):-
    allergens(List),
    nth0(Shift, List, Allergen).

allergies(Score, Allergies):-
    Score_valid is Score /\ 255+256,
    binary_list(Score_valid, Reversed),
    reverse(Reversed, [0, 1|Binary_list]),
    process(Binary_list, Allergies).

process(Binary_list, Allergies) :-
    allergens(List),
    reverse(List, Allergens),
    foldl(collect_allergen, Binary_list, Allergens, [], Allergies).

collect_allergen(1, Allergen, Acc, [Allergen | Acc]).
collect_allergen(0, _, Acc, Acc).

binary_list(0, [0]).
binary_list(Score, [Result|Rest]):-
    (Score mod 2 =:= 0
    -> Result is 0
    ; Result is 1),
    Score_shifted is Score >> 1,
    binary_list(Score_shifted, Rest).
    