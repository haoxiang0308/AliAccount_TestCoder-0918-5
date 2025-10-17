% 定义父子女关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 定义祖母关系规则：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 定义祖父母关系规则（不区分性别）：X是Y的祖父母，如果X是Z的父母，且Z是Y的父母
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 辅助谓词定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 祖孙关系（通用）- 同grandparent
ancestor_grand(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 更深层的祖先关系（可以扩展到更多代）
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).