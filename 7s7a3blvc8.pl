% Prolog predicate to check if a number is even
% even(N) succeeds if N is an even number

even(N) :-
    integer(N),          % Ensure N is an integer
    N mod 2 =:= 0.       % Check if N modulo 2 equals 0

% Alternative implementation using recursion
% even(0).
% even(N) :- N > 0, N2 is N - 2, even(N2).
% even(N) :- N < 0, N2 is N + 2, even(N2).