% База фактов Prolog о семье

% Факты о родителях (parent(Родитель, Ребенок))
parent(ivan, maria).
parent(ivan, petr).
parent(anna, maria).
parent(anna, petr).
parent(petr, olga).
parent(petr, sergey).
parent(elena, olga).
parent(elena, sergey).
parent(maria, alexey).
parent(dmitry, alexey).

% Факты о поле (male(Человек), female(Человек))
male(ivan).
male(petr).
male(sergey).
male(dmitry).
male(alexey).

female(anna).
female(maria).
female(elena).
female(olga).

% Правила для определения отношений

% Отец: мужчина, у которого есть ребенок
father(X, Y) :- parent(X, Y), male(X).

% Мать: женщина, у которой есть ребенок
mother(X, Y) :- parent(X, Y), female(X).

% Сын: мужчина, чей родитель - X
son(X, Y) :- parent(Y, X), male(X).

% Дочь: женщина, чей родитель - X
daughter(X, Y) :- parent(Y, X), female(X).

% Брат: мужчина, у которого общие родители с Y
brother(X, Y) :- 
    parent(P, X), 
    parent(P, Y), 
    male(X), 
    X \= Y.

% Сестра: женщина, у которой общие родители с Y
sister(X, Y) :- 
    parent(P, X), 
    parent(P, Y), 
    female(X), 
    X \= Y.

% Дедушка: отец одного из родителей
grandfather(X, Y) :- 
    parent(X, P), 
    parent(P, Y), 
    male(X).

% Бабушка: мать одного из родителей
grandmother(X, Y) :- 
    parent(X, P), 
    parent(P, Y), 
    female(X).

% Внук/внучка
grandchild(X, Y) :- grandfather(Y, X).
grandchild(X, Y) :- grandmother(Y, X).

% Супруги (пример факта)
spouse(ivan, anna).
spouse(petr, elena).
spouse(maria, dmitry).

% Муж
husband(X, Y) :- spouse(X, Y), male(X).
husband(X, Y) :- spouse(Y, X), male(X).

% Жена
wife(X, Y) :- spouse(X, Y), female(X).
wife(X, Y) :- spouse(Y, X), female(X).
