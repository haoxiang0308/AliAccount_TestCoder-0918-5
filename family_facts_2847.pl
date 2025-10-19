% База фактов о семье (Family facts in Prolog)

% Мужчины
male(иван).
male(павел).
male(андрей).
male(олег).
male(максим).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(дина).

% Родительские отношения
parent(иван, павел).
parent(иван, анна).
parent(мария, павел).
parent(мария, анна).
parent(павел, максим).
parent(павел, дина).
parent(ольга, максим).
parent(ольга, дина).
parent(андрей, екатерина).
parent(екатерина, олег).

% Правила для определения детей
child(X, Y) :- parent(Y, X).

% Правила для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правила для определения бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).