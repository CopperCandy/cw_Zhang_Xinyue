function dist = calcDistance(route, xy)

n = length(route);
dist = 0;

for i = 1:n-1
    city1 = route(i);
    city2 = route(i + 1);
    dx = xy(city1,1) - xy(city2,1);
    dy = xy(city1,2) - xy(city2,2);
    dist = dist + sqrt(dx^2 + dy^2);
end

first = route(1);
last = route(end);
dx = xy(last,1) - xy(first,1);
dy = xy(last,2) - xy(first,2);
dist = dist + sqrt(dx^2 + dy^2);