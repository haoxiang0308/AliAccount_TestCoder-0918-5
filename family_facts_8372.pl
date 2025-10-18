% База фактов Prolog о семье
% Родственные отношения

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (родитель, ребенок)
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(ольга, андрей).
parent(ольга, екатерина).
parent(сергей, миша).
parent(татьяна, миша).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).