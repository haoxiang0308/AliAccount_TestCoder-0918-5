% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(diana, eve).
parent(diana, frank).
parent(bob, grace).
parent(bob, heidi).
parent(carol, ivan).
parent(john, grace).
parent(john, heidi).
parent(karen, ivan).

% Предикаты для братьев и сестер
sibling(bob, carol).
sibling(carol, bob).
sibling(eve, frank).
sibling(frank, eve).
sibling(grace, heidi).
sibling(heidi, grace).

% Предикаты для бабушек и дедушек
grandparent(alex, grace).
grandparent(alex, heidi).
grandparent(alex, ivan).
grandparent(betty, grace).
grandparent(betty, heidi).
grandparent(betty, ivan).
grandparent(david, grace).
grandparent(david, heidi).
grandparent(david, ivan).
grandparent(diana, grace).
grandparent(diana, heidi).
grandparent(diana, ivan).

% Пол
male(alex).
male(david).
male(bob).
male(frank).
male(john).
male(ivan).

female(betty).
female(carol).
female(eve).
female(grace).
female(karen).
female(heidi).

% Браки
married(alex, betty).
married(betty, alex).
married(david, diana).
married(diana, david).
married(bob, john).
married(john, bob).
married(carol, karen).
married(karen, carol).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandfather(X, Y) :- grandparent(X, Y), male(X).
grandmother(X, Y) :- grandparent(X, Y), female(X).
brother(X, Y) :- sibling(X, Y), male(X), X \= Y.
sister(X, Y) :- sibling(X, Y), female(X), X \= Y.