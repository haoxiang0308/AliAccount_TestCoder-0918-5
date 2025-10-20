% 定义父母关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义男性和女性的基本事实
male(tom).
male(bob).
male(pat).
male(jim).

female(liz).
female(ann).

% 定义祖孙关系规则
% 如果X是Y的父母，且Y是Z的父母，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 如果X是Y的父母，且Y是Z的父母，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 通用的祖父母关系（祖父或祖母）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 兄弟姐妹关系（额外功能）
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 叔伯关系（额外功能）
uncle(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    male(X).

% 姑妈关系（额外功能）
aunt(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    female(X).