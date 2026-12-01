function [R, bg] = lowrank_residual(X)

    [H,W,d] = size(X);    
    X2d = reshape(X,H*W,d);
    [U,S,V] = svd(X2d,'econ');   
    L = U(:,1)*S(1,1)*V(:,1)';  
    R = X2d - L;    
    R = reshape(R,H,W,d);
    bg = reshape(L,H,W,d);
end
