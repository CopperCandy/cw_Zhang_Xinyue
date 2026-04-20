function population = createPopulation(popSize, numCities)

population = zeros(popSize, numCities);

for i = 1:popSize
    population(i, :) = randperm(numCities);
end