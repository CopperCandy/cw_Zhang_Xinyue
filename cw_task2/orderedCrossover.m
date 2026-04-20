function [child1, child2] = orderedCrossover(parent1, parent2)

n = length(parent1);

start = randi([1, n-2]);
stop = randi([start+1, n]);

child1 = zeros(1, n);
child2 = zeros(1, n);

child1(start:stop) = parent1(start:stop);
child2(start:stop) = parent2(start:stop);

ptr = 1;
for i = 1:n
    if ~any(parent2(i) == child1)

        while ptr >= start && ptr <= stop
            ptr = ptr + 1;
        end
        child1(ptr) = parent2(i);
        ptr = ptr + 1;
    end
end

ptr = 1;
for i = 1:n
    if ~any(parent1(i) == child2)

        while ptr >= start && ptr <= stop
            ptr = ptr + 1;
        end
        child2(ptr) = parent1(i);
        ptr = ptr + 1;
    end
end