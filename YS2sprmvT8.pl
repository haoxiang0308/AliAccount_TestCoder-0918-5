% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义男性和女性的事实（可选，用于更精确的关系）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 祖父关系规则：如果X是Y的父/母，且Y是Z的父/母，并且X是男性，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系规则：如果X是Y的父/母，且Y是Z的父/母，并且X是女性，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖父母关系规则（不区分性别）：如果X是Y的父/母，且Y是Z的父/母，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 兄弟姐妹关系（辅助关系）
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 叔叔/舅舅关系：如果X是Y的父/母的兄弟，则X是Y的叔叔
uncle(X, Z) :-
    parent(Y, Z),
    sibling(X, Y),
    male(X).

% 阿姨/姑姑关系：如果X是Y的父/母的姐妹，则X是Y的阿姨
aunt(X, Z) :-
    parent(Y, Z),
    sibling(X, Y),
    female(X).