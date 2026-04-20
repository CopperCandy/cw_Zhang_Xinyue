clear; clc; close all;
load('xy.mat');
numCities = size(xy,1);
popSize = 100; maxGenerations = 10000; tournamentSize = 3; mutationRate = 0.2; crossoverRate = 0.8;
tenRunsFitness = zeros(1,10); % 存储10次运行的末代最优适应度
for run = 1:10
    population = createPopulation(popSize, numCities);
    bestFitnessHistory = zeros(maxGenerations, 1);
    for gen = 1:maxGenerations
    fitness = zeros(popSize, 1);
    for i = 1:popSize
        fitness(i) = calcDistance(population(1,:), xy);
    end

    [bestFitness, bestIdx] = min(fitness);
    bestFitnessHistory(gen) = bestFitness;
    bestRoute = population(bestIdx, :);

    


    newPopulation = zeros(popSize, numCities);
    newIdx = 1;

    while newIdx <= popSize
        parent1 = tournamentSelection(population, fitness, tournamentSize);
        parent2 = tournamentSelection(population, fitness, tournamentSize);

        if rand < crossoverRate
            [child1, child2] = orderedCrossover(parent1, parent2);
        else
            child1 = parent1;
            child2 = parent2;
        end

        if rand < mutationRate
            child1 = swapMutation(child1);
            child1 = flipMutation(child1);
            child1 = slideMutation(child1);
            
            child2 = swapMutation(child2);
            child2 = flipMutation(child2);
            child2 = slideMutation(child2);
        end

        newPopulation(newIdx, :) = child1;
        if newIdx+1 <= popSize
            newPopulation(newIdx+1, :) = child2;
        end
        newIdx = newIdx + 2;
    end

    population = newPopulation;
    end
    % 复制原GA主循环（for gen = 1:maxGenerations ... end），粘贴到此处
    tenRunsFitness(run) = bestFitnessHistory(end);
    fprintf('The %dth run, final optimal fitness = %.4f\n', run, bestFitnessHistory(end));
end