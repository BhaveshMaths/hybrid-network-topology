clc;
clear;
clf();

// ==================================================
// HYBRID NETWORK TOPOLOGY
// STAR + RING + TREE (25 NODES)
// ==================================================

N = 25;

// -------------------- EDGE DEFINITIONS --------------------

// STAR TOPOLOGY (Nodes 1–8, center = 1)
star = [
    1 2; 1 3; 1 4; 1 5;
    1 6; 1 7; 1 8
];

// RING TOPOLOGY (Nodes 9–16)
ring = [
    9 10; 10 11; 11 12; 12 13;
    13 14; 14 15; 15 16; 16 9
];

// TREE TOPOLOGY (Nodes 17–25)
tree = [
    17 18; 17 19;
    18 20; 18 21;
    19 22; 19 23;
    21 24; 21 25
];

// HYBRID LINKS
hybrid = [
    8 9;
    16 17
];

// COMBINE ALL EDGES
edges = [star; ring; tree; hybrid];

// -------------------- NODE COORDINATES --------------------

// STAR (Left)
coords = zeros(2, N);
coords(:,1) = [0.2; 0.5];
theta = linspace(0, 2*%pi, 8);
for i = 2:8
    coords(:,i) = [0.2 + 0.1*cos(theta(i));
                    0.5 + 0.1*sin(theta(i))];
end

// RING (Center)
theta = linspace(0, 2*%pi, 9);
for i = 9:16
    coords(:,i) = [0.5 + 0.12*cos(theta(i-8));
                    0.5 + 0.12*sin(theta(i-8))];
end

// TREE (Right)
coords(:,17) = [0.8; 0.6];
coords(:,18) = [0.75; 0.5];
coords(:,19) = [0.85; 0.5];
coords(:,20) = [0.72; 0.4];
coords(:,21) = [0.78; 0.4];
coords(:,22) = [0.82; 0.4];
coords(:,23) = [0.88; 0.4];
coords(:,24) = [0.76; 0.3];
coords(:,25) = [0.80; 0.3];

// -------------------- GRAPH WINDOW --------------------

scf(1);
a = gca();
a.data_bounds = [0 0; 1 1];
a.box = "on";
a.title.text = "Hybrid Network Topology (Star + Ring + Tree)";

// -------------------- DRAW EDGES --------------------

for k = 1:size(edges,1)

    i = edges(k,1);
    j = edges(k,2);

    xpoly([coords(1,i) coords(1,j)], ...
          [coords(2,i) coords(2,j)]);
    e = gce();

    if (i <= 8 & j <= 8) then
        e.foreground = 2;          // Star
    elseif (i >= 9 & i <= 16 & j >= 9 & j <= 16) then
        e.foreground = 3;          // Ring
    elseif (i >= 17 & j >= 17) then
        e.foreground = 4;          // Tree
    else
        e.foreground = 5;          // Hybrid
    end
end

// -------------------- DRAW NODES --------------------

for i = 1:N

    xfarc(coords(1,i)-0.015, coords(2,i)-0.015, ...
          0.03, 0.03, 0, 360*64);
    c = gce();

    if i <= 8 then
        c.foreground = 2;
    elseif i <= 16 then
        c.foreground = 3;
    else
        c.foreground = 4;
    end

    xstring(coords(1,i)+0.02, coords(2,i)+0.02, string(i));
end

// -------------------- DEGREE CALCULATION --------------------

deg = zeros(1, N);
for k = 1:size(edges,1)
    deg(edges(k,1)) = deg(edges(k,1)) + 1;
    deg(edges(k,2)) = deg(edges(k,2)) + 1;
end

disp("NODE    DEGREE");
for i = 1:N
    disp([i deg(i)]);
end

// -------------------- MAX DEGREE --------------------

[maxDeg, maxNode] = max(deg);
disp("Node with maximum degree:");
disp(maxNode);
disp("Maximum degree:");
disp(maxDeg);

// -------------------- TOTAL COUNT --------------------

disp("Total Nodes:");
disp(N);
disp("Total Edges:");
disp(size(edges,1));
