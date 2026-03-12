%%%%%%%%%%%%%%%%%%%%%%%% algorithm2.m %%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% This function is used for blind recognition of 
% Turbo code parameters including codeword length(n), 
% code dimension(k), and rank deficiency difference parameters.
% (erroneous conditions)
%
% date: 2025.5.26  GuRX
%
% [estn, estk, estdel, delta1] = algorithm2(input)
%
% ****************************************************
% input  : received codeword with errors
% estn   : estimated length of codeword
% estk   : estimated code dimension
% estdel : rank deficiency difference parameters
% ****************************************************

function [estn, estk, estdel, delta1] = algorithm2(input)

N  = 10;              % number of iterations
bm = 100;             % max number of column
a  = 200;             % number of row
th = 0.65;            % threshold
r  = zeros(1, bm);    % initialization of rank value
p  = zeros(1, bm);    % initialization of rank ratio

for b = 1 : bm
    W  = zeros(N, b); % initialization
    for j = 1 : N
        rj        = input(1+(j-1)*b:b*a+(j-1)*b);
        Rj        = reshape(rj, [b, a]).';
        [~, X, ~] = gjetp(Rj);
        Xl        = X(b+1:end, :);
        W(j, :)   = (a-sum(Xl)-b)/(a-b);
    end
    wm   = mean(W);
    r(b) = sum(wm<th);
    p(b) = r(b)/b;
end

% figure of Rank
figure;
stem(r);
xlabel('Numbers of columns');
ylabel('Rank');

col    = find(p<1);    % column with deficient rank
A      = diff(col);
estn   = mode(A);
defrv  = r(col);       % rank value with deficient
B      = diff(defrv);
estk   = mode(B) - 1;
difrv  = diff(defrv);
idx    = find(difrv<=0) + 1;
C      = diff(col(idx));
delta1 = mode(C);
estdel = delta1 * estk / estn;

%*********************** end of file ************************