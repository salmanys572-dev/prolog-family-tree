% ---------------------------
% BASIC FACTS
% ---------------------------

% Gender
male(john).
male(paul).
male(mike).
male(david).
male(chris).

female(mary).
female(linda).
female(susan).
female(anna).
female(emily).

% Parent relationships
parent(john, paul).
parent(mary, paul).

parent(john, linda).
parent(mary, linda).

parent(paul, mike).
parent(susan, mike).

parent(paul, anna).
parent(susan, anna).

parent(linda, chris).
parent(david, chris).

parent(linda, emily).
parent(david, emily).

% ---------------------------
% DERIVED RELATIONSHIPS
% ---------------------------

% Child
child(X, Y) :- parent(Y, X).

% Grandparent
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% Sibling
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Cousin
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2).

% Descendant (Recursive)
descendant(X, Y) :-
    parent(Y, X).

descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).





Sample Queries

Children of a person
?- child(X, john).

Siblings of a person
?- sibling(paul, X).


Grandparent relationship
?- grandparent(john, X).

Cousins
?- cousin(mike, X).


Check cousin relationship
?- cousin(mike, chris).


Descendants (Recursive)
?- descendant(X, john).

