% База фактов о семье (Family facts database in Prolog)

% Родители (Parents)
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitry).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(dmitry, svetlana).
parent(dmitry, viktor).
parent(ekaterina, natalia).
parent(alexei, andrey).
parent(olga, tatyana).

% Муж/жена (Married couples)
married(anna, petr).
married(maria, sergey).
married(ivan, elena).
married(dmitry, irina).
married(ekaterina, vladimir).
married(alexei, marina).
married(olga, andrey).

% Правила (Rules)
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
child(X, Y) :- parent(Y, X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% Пол (Gender)
male(petr).
male(ivan).
male(dmitry).
male(alexei).
male(viktor).
male(andrey).
male(vladimir).

female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).
female(natalia).
female(elena).
female(irina).
female(marina).
female(tatyana).