% Family facts database in Prolog

% Parent relationships
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(diana, eve).
parent(diana, frank).

% Gender facts
male(alex).
male(bob).
male(david).
male(frank).
female(betty).
female(carol).
female(diana).
female(eve).

% Spouse relationships
spouse(alex, betty).
spouse(betty, alex).
spouse(david, diana).
spouse(diana, david).

% Derived relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).