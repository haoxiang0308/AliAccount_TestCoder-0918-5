% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
% X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖孙关系（包括祖父和祖母）
% X是Z的祖辈，Z是X的孙辈
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 祖父关系（男性祖辈）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 祖母关系（女性祖辈）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 性别定义（示例）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).