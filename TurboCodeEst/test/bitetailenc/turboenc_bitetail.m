%%%%%%%%%%%%%%%%%%%%%% turboenc_zerotail.m %%%%%%%%%%%%%%%%%%%%%
%
% This program realized turrbo encoding.
% The encoder starts and ends in the same state.
% 
% date:2025.5.20  Gurx
%
% y = turboenc_zerotail(g, ib, termin)
%
% ***********************************************************
% ib     : input information bits
% g      : generator matrix of convolutional code
% state  : initial state of register
% y      : output Turbo codewords
% ***********************************************************

function y = turboenc_bitetail(g, ib, state)

[n,K]  = size(g);
m      = K - 1;
L      = length(ib);
states = zeros(L, m);    % recording states
states(1, :) = state;

% generate the codeword
for i = 1:L
    xk               = ib(1,i);
    xak              = rem(g(1,:)*[xk state]', 2);   % feedback
    [op, state]      = convencode(g, xak, state);
    states(i+1, :)   = state;
    op(1, 1)         = xk;
    y(n*(i-1)+1:n*i) = op;
end 

end

%**************************** end of file ***************************%