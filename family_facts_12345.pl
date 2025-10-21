% База фактов о семье (Family facts database in Prolog)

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

% Родители
parent(alex, bob).      % alex - родитель bob
parent(alex, clara).    % alex - родитель clara
parent(anna, bob).      % anna - родитель bob
parent(anna, clara).    % anna - родитель clara
parent(bob, david).     % bob - родитель david
parent(beth, david).    % beth - родитель david
parent(bob, elena).     % bob - родитель elena
parent(beth, elena).    % beth - родитель elena

% Предикаты для определения отца и матери
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% Предикаты для определения братьев и сестер
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(Person, Sibling) :-
    male(Person),
    sibling(Person, Sibling).

sister(Person, Sibling) :-
    female(Person),
    sibling(Person, Sibling).

% Предикаты для определения дедушек и бабушек
grandfather(Grandpa, Grandchild) :-
    male(Grandpa),
    parent(Grandpa, Parent),
    parent(Parent, Grandchild).

grandmother(Grandma, Grandchild) :-
    female(Grandma),
    parent(Grandma, Parent),
    parent(Parent, Grandchild).

% Предикат для определения детей
child(Child, Parent) :-
    parent(Parent, Child).

% Предикат для определения мужа и жены
husband(Husband, Wife) :-
    male(Husband),
    female(Wife),
    parent(Husband, Child),
    parent(Wife, Child).