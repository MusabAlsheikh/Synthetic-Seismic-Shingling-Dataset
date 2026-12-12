%% ========================================================================
% BINARY FUZZY C-MEANS CLUSTERING OF SEISMIC SHOT GATHERS
% Geological Model M1
%
% Author: Musab Alsheikh
% MATLAB R2024b
%
% Required files:
%   Shingling_Model_1.mat
%   Shingling_Labels_Eye_1.mat
%
% Required toolboxes:
%   Image Processing Toolbox
%   Fuzzy Logic Toolbox
%
% Binary labels:
%   0 = NonShingled
%   1 = Shingled
% ========================================================================

clear;
close all;
clc;

rng(42,'twister');

%% 1. Load seismic data and reference labels

M = load('Shingling_Model_1.mat');
E = load('Shingling_Labels_Eye_1.mat');

shotNames = E.shot_names(:);
yTrue = double(E.hard_labels(:));

N = numel(shotNames);

assert(N == numel(yTrue), ...
    'Shot names and reference labels must have equal lengths.');

assert(all(ismember(yTrue,[0 1])), ...
    'Reference labels must be binary (0 or 1).');

%% 2. Normalize, resize and vectorize shot gathers

targetSize = [300 300];

X = zeros(N,prod(targetSize),'single');

for i = 1:N

    D = M.(shotNames{i});

    % Replace nonfinite amplitudes
    D(~isfinite(D)) = 0;

    % Normalize amplitudes to [0,1]
    D = mat2gray(D);

    % Resize the seismic image
    D = imresize(D,targetSize);

    % Vectorize the seismic image
    X(i,:) = single(D(:)');

end

%% 3. Conventional Fuzzy C-Means clustering

% Reference labels are not used to fit the clusters.

C = 2;

% Options:
% [Fuzzification, MaxIterations, MinImprovement, Display]

options = [2.0 100 1e-5 0];

[center,U] = fcm(double(X),C,options);

% Assign each shot to its maximum-membership cluster

[~,cluster] = max(U,[],1);

cluster = cluster(:);

%% 4. Align arbitrary FCM cluster identities

% Reference labels are used only after clustering
% to resolve the arbitrary cluster numbering.

predA = double(cluster == 2);
predB = double(cluster == 1);

if mean(predA == yTrue) >= mean(predB == yTrue)

    yPred = predA;
    order = [1 2];

else

    yPred = predB;
    order = [2 1];

end

%% 5. Calculate within-model agreement

accuracy = mean(yPred == yTrue);

fprintf('\n========================================\n');
fprintf(' Binary FCM - Geological Model M1\n');
fprintf('========================================\n');
fprintf('Total shot gathers : %d\n',N);
fprintf('NonShingled        : %d\n',sum(yTrue == 0));
fprintf('Shingled           : %d\n',sum(yTrue == 1));
fprintf('Agreement          : %.2f%%\n',100*accuracy);
fprintf('========================================\n');

%% 6. Plot memberships and binary labels

figure('Name','Binary FCM - M1','Color','w');

tiledlayout(2,1, ...
    'Padding','compact', ...
    'TileSpacing','compact');

%% Subplot (a): FCM class memberships

nexttile;

plot(1:N,U(order,:)','LineWidth',1.5);

grid on;
box on;

xlim('auto');
ylim('auto');

xlabel('Shot Index');
ylabel('FCM Membership');

title('(a) FCM Class Memberships');

legend({'NonShingled','Shingled'}, ...
    'Location','best');

set(gca,'FontSize',12);

%% Subplot (b): Predicted versus reference labels

nexttile;

stem(1:N,yPred,'filled','LineWidth',1.2);

hold on;

plot(1:N,yTrue,'o','LineWidth',1.2);

grid on;
box on;

xlim('auto');
ylim('auto');

yticks([0 1]);
yticklabels({'NonShingled','Shingled'});

xlabel('Shot Index');
ylabel('Class');

title('(b) Predicted vs. Reference Labels');

legend({'FCM','Reference Labels'}, ...
    'Location','best');

set(gca,'FontSize',12);
