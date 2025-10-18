% Prolog predicate to check if a number is even
% is_even(Number) succeeds if Number is even

is_even(Number) :-
    Number mod 2 =:= 0.

% Example usage:
% ?- is_even(4).  % succeeds
% ?- is_even(5).  % fails
% ?- is_even(X).  % X will be instantiated to even numbers