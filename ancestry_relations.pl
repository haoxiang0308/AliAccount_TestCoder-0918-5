% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖先关系
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义祖孙关系（祖父或祖母与孙子或孙女）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).