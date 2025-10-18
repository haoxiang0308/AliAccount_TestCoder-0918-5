% База фактов о семье (Family facts in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).
male(frank).

% Женщины
female(anna).
female(beth).
female(catherine).
female(diana).
female(eva).
female(fiona).

% Родители (parent/2: parent(родитель, ребенок))
parent(alex, bob).
parent(alex, catherine).
parent(anna, bob).
parent(anna, catherine).

parent(bob, david).
parent(bob, eva).
parent(beth, david).
parent(beth, eva).

parent(charlie, frank).
parent(diana, frank).
parent(charlie, fiona).
parent(diana, fiona).

% Браки (married/2: married(супруг1, супруг2))
married(alex, anna).
married(bob, beth).
married(charlie, diana).
married(edward, fiona).

% Правила (Rules)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).

grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- male(GF), grandparent(GF, GC).
grandmother(GM, GC) :- female(GM), grandparent(GM, GC).

sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Sib, Person) :- male(Sib), sibling(Sib, Person).
sister(Sib, Person) :- female(Sib), sibling(Sib, Person).

% Дедушки и бабушки
grandchild(GC, GP) :- grandparent(GP, GC).

% Семейные отношения
spouse(X, Y) :- married(X, Y).
spouse(X, Y) :- married(Y, X).

husband(H, W) :- male(H), married(H, W).
wife(W, H) :- female(W), married(H, W).