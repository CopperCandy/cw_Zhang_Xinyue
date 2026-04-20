function mutant = flipMutation(route)

n = length(route);
mutant = route;

i = randi(n-1);
j = randi([i+1, n]);

mutant(i:j) = flip(mutant(i:j));
end