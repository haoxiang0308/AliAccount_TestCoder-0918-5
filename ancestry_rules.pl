% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系：如果X是Y的祖父母，则Y是X的孙子/孙女
grandchild(X, Z) :- grandparent(Z, X).

% 定义祖父关系：如果X是男性且是Y的祖父母
male(tom).
male(bob).
male(jim).
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系：如果X是女性且是Y的祖父母
female(liz).
female(ann).
female(pat).
grandmother(X, Z) :- grandparent(X, Z), female(X).