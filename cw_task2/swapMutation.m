function mutant = swapMutation(route)

n = length(route);
mutant = route;

i = randi(n);
j = randi(n);
while i == j
    j = randi(n);
end

mutant([i,j]) = mutant([j,i]);