clear, clc, close all;

load('xy.mat');
numCities = size(xy,1);

popSize = 100;
maxGenerations = 10000;
tournamentSize = 3;
mutationRate = 0.2;
crossoverRate = 0;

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

    if mod(gen, 500) == 0
        fprintf('%d generation | shortest distance = %.4f\n', gen, bestFitness);
    end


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

fprintf('\n===== Final Results =====\n');
fprintf('Best Fitness in First Generation = %.4f\n', bestFitnessHistory(1));
fprintf('Best Fitness in Last Generation = %.4f\n', bestFitnessHistory(end));
fprintf('Optimal Route Sequence:\n');
disp(bestRoute);

figure('Name','TSP_GA | Results','Numbertitle','off');

subplot(2,2,1);
pclr = ~get(0,'DefaultAxesColor');
plot(xy(:,1),xy(:,2),'.','Color',pclr,'MarkerSize',15);
title('City Locations');

subplot(2,2,2);
rte = [bestRoute bestRoute(1)];
plot(xy(rte,1),xy(rte,2),'r.-','LineWidth',1);
title(sprintf('Total Distance = %1.4f', bestFitnessHistory(end)));
grid on;

subplot(2,2,[3,4]);
plot(1:maxGenerations, bestFitnessHistory, 'b-','LineWidth',1.5);
xlabel('Generation');
ylabel('Shortest Distance');
title('Best Fitness Convergence');
grid on;