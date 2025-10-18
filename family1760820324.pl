% База фактов Prolog о семье
% Родители
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, elena).
parent(ivana, dmitriy).
parent(ivana, elena).
parent(dmitriy, oleg).
parent(dmitriy, svetlana).
parent(ekaterina, oleg).
parent(ekaterina, svetlana).

% Муж/жена
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, ivana).
spouse(ivana, maria).
spouse(dmitriy, ekaterina).
spouse(ekaterina, dmitriy).

% Пол
male(petr).
male(ivana).
male(dmitriy).
male(oleg).
female(anna).
female(maria).
female(elena).
female(ekaterina).
female(svetlana).

% Возраст
age(anna, 65).
age(petr, 68).
age(maria, 42).
age(ivana, 40).
age(dmitriy, 38).
age(elena, 35).
age(ekaterina, 36).
age(oleg, 12).
age(svetlana, 8).

% Родственные отношения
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