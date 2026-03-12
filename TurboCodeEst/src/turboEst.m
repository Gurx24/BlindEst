%%%%%%%%%%%%%%%%%%%%%%%%%%%%% turboEst.m %%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 
% This program realized Turbo encoding,
% the register started and ended in identical state.
% 
%
% date:2025.5.19   Gurx
%

clc; clear; close all;

addpath('..\test\');
addpath('..\test\bitetailenc\');

%************************* Parameters part **************************

N     = 2048;
g     = [1 1 1 1 1; 1 0 0 0 1];   % generator matrix
rsc   = 1;                        % RSC code flag
[~,K] = size(g);                  % parameters of convolutional code
m     = K - 1;                    % number of register
Nr    = 3;                        % rows of block interleaver matrix
Nc    = 2;                        % columns of block interleaver matrix
beta  = Nr*Nc;                    % interleaver period
nd    = beta*N;                   % number of data
ber   = 0.005;                    % bit error rate

%************************* Data generation **************************

ip = randi([0,1], 1, nd);         % input bits

%************************** Turbo encoding **************************

state1 = bitetail(ip, g, rsc);    % obtail initial state of 1st register
op1    = turboenc_bitetail(g, ip, state1);
y(1,:) = op1(1:2:2*nd);           % information bits
y(2,:) = op1(2:2:2*nd);           % encoded bits

% interleaver
temp   = reshape(y(1,:), [beta, N]);
matip1 = matintrlv(temp, Nr, Nc);
ip1    = reshape(matip1, 1, nd);

state2 = bitetail(ip1, g, rsc);   % obtail initial state of 2nd register
op2    = turboenc_bitetail(g, ip1, state2);
y(3,:) = op2(2:2:2*nd);
output = reshape(y, [1, 3*nd]);

% %*************************** Puncturing *****************************
% 
% punc = input('enter 0 for unpuctured code, 1 for punctured code:');
% if punc == 0
%     x  = y(1,:); 
%     p1 = y(2,:);
%     p2 = y(3,:);
%     y  = [x; p1; p2];
%     y  = 2 * y - ones(size(y));
% end
% if punc == 1
%     x    = y(1,:);
%     p1   = y(2,1:2:end);
%     p2   = y(3,2:2:end);
%     y11  = x;
%     y12  = [p1; p2];
%     y1p  = 2*y11-ones(size(y11));
%     y23p = 2*y12-ones(size(y12));
% end

%*********************** Generate error bits ************************

lb   = length(output);            % length of coded bits
mask = rand(1, lb) < ber;         % used for generating bit errors
rcw  = xor(output, mask);         % received codeword with errors

%********************** Parameters estimation ***********************

% [estn, estk, estdel, delta1] = algorithm1(rcw);
[estn, estk, estdel, delta1] = algorithm2(rcw);
% [estn1,estn2,estNr,estNc,estphi] = algorithm3(rcw,estn,estk,estdel,delta1);


%**************************** end of file ***************************