% Define parent relationship (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent relationship rule
grandparent(G, C) :-
    parent(G, P),
    parent(P, C).

% Query examples:
% grandparent(tom, ann). % Should return true
% grandparent(tom, jim). % Should return true
% grandparent(bob, jim). % Should return true