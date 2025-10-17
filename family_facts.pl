% База фактов о семье (Family Facts Database)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (parent/2: parent(X, Y) означает X - родитель Y)
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, edward).
parent(diana, edward).

% Браки (married/2: married(X, Y) означает X женат/замужем на Y)
married(alex, anna).
married(anna, alex).
married(bob, beth).
married(beth, bob).
married(charlie, diana).
married(diana, charlie).

% Правила

% Отношение отец-ребенок
father(X, Y) :- male(X), parent(X, Y).

% Отношение мать-ребенок
mother(X, Y) :- female(X), parent(X, Y).

% Отношение брат-сестра
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Отношение брат
brother(X, Y) :- male(X), sibling(X, Y).

% Отношение сестра
sister(X, Y) :- female(X), sibling(X, Y).

% Дедушка
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя (отец сестры или мать сестры или отец брата или мать брата)
uncle(X, Z) :- male(X), parent(Y, Z), sibling(X, Y).
uncle(X, Z) :- parent(P, Y), married(X, P), parent(Y, Z), sibling(X, Y).

% Тетя (мать брата или отец сестры или жена дяди)
aunt(X, Z) :- female(X), parent(Y, Z), sibling(X, Y).
aunt(X, Z) :- parent(P, Y), married(X, P), parent(Y, Z), sibling(P, Y).