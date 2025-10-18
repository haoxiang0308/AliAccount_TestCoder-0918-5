% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(михаил).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).

% Иван и Мария - родители Андрея
parent(иван, андрей).
parent(мария, андрей).

% Петр и Анна - родители Сергея
parent(пётр, сергей).
parent(анна, сергей).

% Петр и Анна - родители Екатерины
parent(пётр, екатерина).
parent(анна, екатерина).

% Андрей и Ольга - родители Татьяны
parent(андрей, татьяна).
parent(ольга, татьяна).

% Браки
married(иван, мария).
married(пётр, анна).
married(андрей, ольга).

% Правила
% X - отец Y, если X - родитель Y и X - мужчина
father(X, Y) :- parent(X, Y), male(X).

% X - мать Y, если X - родитель Y и X - женщина
mother(X, Y) :- parent(X, Y), female(X).

% X - сын Y, если Y - родитель X и X - мужчина
son(X, Y) :- parent(Y, X), male(X).

% X - дочь Y, если Y - родитель X и X - женщина
daughter(X, Y) :- parent(Y, X), female(X).

% X - брат Y, если у X и Y одинаковые родители и X - мужчина и X ≠ Y
brother(X, Y) :- parent(Z, X), parent(Z, Y), male(X), X \= Y.

% X - сестра Y, если у X и Y одинаковые родители и X - женщина и X ≠ Y
sister(X, Y) :- parent(Z, X), parent(Z, Y), female(X), X \= Y.

% X - дедушка Y, если Z - родитель Y и X - родитель Z и X - мужчина
grandfather(X, Y) :- parent(Z, Y), parent(X, Z), male(X).

% X - бабушка Y, если Z - родитель Y и X - родитель Z и X - женщина
grandmother(X, Y) :- parent(Z, Y), parent(X, Z), female(X).