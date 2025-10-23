% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Grandparent rule: X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% Grandfather rule: X is a grandfather of Z if X is a male parent of Y and Y is a parent of Z
% Uncomment and define if needed:
% male(tom).
% grandfather(X, Z) :-
%     grandparent(X, Z),
%     male(X).

% Grandmother rule: X is a grandmother of Z if X is a female parent of Y and Y is a parent of Z
% Uncomment and define if needed:
% female(liz).
% grandmother(X, Z) :-
%     grandparent(X, Z),
%     female(X).

% Query examples:
% ?- grandparent(tom, ann).  % Should return true
% ?- grandparent(tom, jim).  % Should return true
% ?- grandparent(bob, jim).  % Should return true
% ?- grandparent(X, jim).    % Should return X = tom (grandparent of jim)
% ?- grandparent(tom, X).    % Should return X = ann, X = pat, X = liz (tom's grandchildren)