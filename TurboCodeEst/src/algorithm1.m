%%%%%%%%%%%%%%%%%%%%%%%% algorithm1.m %%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% This function is used for blind recognition of 
% Turbo code parameters including codeword length(n), 
% code dimension(k), and rank deficiency difference parameters.
% (Non-erroneous conditions)
%
% date: 2025.5.22  GuRX
%
% [estn, estk, estdel, delta1] = algorithm1(input)
%
% ****************************************************
% input  : received codeword with errors
% estn   : estimated length of codeword
% estk   : estimated code dimension
% estdel : rank deficiency difference parameters
% ****************************************************

function [estn, estk, estdel, delta1] = algorithm1(input)

bm = 60;              % max number of column
a  = 300;             % number of row
r  = zeros(1, bm);    % initialization of rank value
p  = zeros(1, bm);    % initialization of rank ratio

for b = 1 : bm
    rt        = input(1:a*b);
    Rl        = reshape(rt, [b, a]).';
    [~, X, ~] = gjetp(Rl);
    w         = sum(X);
    r(b)      = nnz(w);
    p(b)      = r(b)/b;
end

% figure of Rank
figure;
stem(r);
xlabel('Numbers of columns');
ylabel('Rank');

col    = find(p<1);    % column with deficient rank
defrv  = r(col);       % rank value with deficient
A      = diff(col);
B      = diff(defrv);
estn   = mode(A);
estk   = mode(B) - 1;
difrv  = diff(defrv);
idx    = find(difrv<=0) + 1;
C      = diff(col(idx));
delta1 = mode(C);
estdel = delta1 * estk / estn;

%*********************** end of file ************************