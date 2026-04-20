function selectedParent = tournamentSelection(population, fitness, tournamentSize)

popSize = size(population, 1);
contestantIndices = randperm(popSize, tournamentSize);

contestantFitness = fitness(contestantIndices);

[~, bestIdx] = min(contestantFitness);
winnerIndex = contestantIndices(bestIdx);

selectedParent = population(winnerIndex, :);
end