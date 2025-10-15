% 定义父母关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲且Y是Z的父亲，或者X是Y的父亲且Y是Z的母亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲且Y是Z的父亲或母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（即祖父母关系）的规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性和女性的基本事实（根据需要添加）
male(tom).
male(bob).
male(jim).
% 可以添加更多男性事实

female(liz).
female(ann).
female(pat).
% 可以添加更多女性事实

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系作为额外功能
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.