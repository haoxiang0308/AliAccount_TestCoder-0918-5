% Facts: parent(Parent, Child) - defines parent-child relationships
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Rule: grandparent(Grandparent, Grandchild)
% A person is a grandparent of another if they are the parent of the other's parent
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% Additional rule: ancestor(X, Y) - X is an ancestor of Y
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).