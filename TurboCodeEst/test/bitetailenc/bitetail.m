%%%%%%%%%%%%%%%%%%%% bitetail.m %%%%%%%%%%%%%%%%%%%%%%
%
% Obtained initial state of tail-biting encode of
% 1/2 RSC(Feedback) and convolutional encoders
% The state-space equations is as follows:
% S_{j+1} = AS_j + Bx_j^T
% recursive formula:
% [A^N+I_m]S_0 = S_N
% S_0 = [A^N+I_m]^{-1} * S_N
%
% data:2025.5.19  Gurx
% 
% ***************************************************
% in    : information bits
% g     : 1/2 generator matrix
% rsc   : recursive systematic convolutional code flag
% state : initial state of register
% ***************************************************

function [state] = bitetail(in, g, rsc)

[~, K] = size(g);
m      = K - 1;
Linf   = length(in);

if rsc == 0
    state = in(end-m+1, end);
end

if rsc == 1
    state = zeros(1, m)';
    temp  = eye(m);
    A     = [g(1,2:end); temp(1:end-1,:)];
    B     = [1 zeros(1,m-1)]';
    for i = 1:Linf
        state = mod(A*state + B*in(i), 2);
    end
    % temp = mod(A^Linf+temp, 2);
    A_gf = gf(A, 1);
    temp = A_gf^Linf + gf(eye(size(A)), 1);
    temp = double(temp.x);

    if mod(det(temp), 2) == 0
        error('Unable to compute the initial state');
    else
        state = mod(mod(inv(temp), 2)*state, 2)';
    end
end

end

%************************ end of file ******************************