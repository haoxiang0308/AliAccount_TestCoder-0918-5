% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父/祖母关系（祖孙关系的一种）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（更通用的祖孙关系）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :- grandparent(X, Z).

% 定义后代关系
descendant(Z, X) :- ancestor(X, Z).