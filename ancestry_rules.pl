% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, pat).
parent(pat, ann).
parent(pat, jim).
parent(bob, ben).

% 定义祖先关系的递归规则
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% 定义祖孙关系规则（祖父或祖母与孙子或孙女）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先与后代关系（可以是任意代数的祖孙关系）
great_grandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).

% 更通用的祖孙关系判断（任意代数的祖先-后代关系）
% depth参数表示代数距离
ancestor_n(X, Y, 1) :-
    parent(X, Y).

ancestor_n(X, Y, N) :-
    N > 1,
    parent(X, Z),
    N1 is N - 1,
    ancestor_n(Z, Y, N1).

% 检查是否为祖先关系（任意代数）
is_ancestor(X, Y) :-
    ancestor(X, Y).

% 检查是否为直接祖孙关系（仅隔一代，即祖父母与孙辈）
is_grandparent(X, Z) :-
    grandparent(X, Z).