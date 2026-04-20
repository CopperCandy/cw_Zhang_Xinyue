function mutant = slideMutation(route)

n = length(route);
mutant = route;

i = randi(n-1);

temp = mutant(i);
mutant(i) = mutant(i+1);
mutant(i+1) = temp;
end