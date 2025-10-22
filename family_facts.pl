% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(виталий).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родительские отношения
% parent(X, Y) означает, что X - родитель Y
parent(иван, пётр).
parent(иван, анна).
parent(мария, пётр).
parent(мария, анна).
parent(пётр, сергей).
parent(пётр, екатерина).
parent(ольга, сергей).
parent(ольга, екатерина).
parent(сергей, виталий).
parent(анна, виталий).
parent(андрей, татьяна).
parent(екатерина, татьяна).

% Супружеские отношения
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, ольга).
spouse(ольга, пётр).
spouse(сергей, анна).
spouse(анна, сергей).
spouse(андрей, екатерина).
spouse(екатерина, андрей).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).