% 定义父子/父女关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, jim).
parent(pat, jim).

% 定义祖孙关系的规则
% 如果X是Y的祖先，那么存在一个中间人Z，使得X是Z的父母，且Z是Y的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系（反向关系）
grandchild(Z, X) :- grandparent(X, Z).