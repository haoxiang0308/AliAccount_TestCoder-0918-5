% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖孙关系规则
% 如果X是Y的父(母)，Y是Z的父(母)，那么X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系规则（更通用的情况）
% X是Y的直接父(母)，则X是Y的祖先
ancestor(X, Y) :- parent(X, Y).

% 如果X是Z的父(母)，且Z是Y的祖先，则X是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).