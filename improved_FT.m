function S = improved_FT(X)
    [H,W,d] = size(X);   
    S = zeros(H,W);   
    %% ===== 多尺度高斯 =====
    sigmas = [9, 11, 13];      
    for k = 1:d        
        I = X(:,:,k);
        S1 = zeros(H, W, length(sigmas));
        for s = 1:length(sigmas)            
            sigma = sigmas(s);            
            h = fspecial('average', [sigma sigma]);
            mu = imfilter(I, h, 'symmetric');
            S1(:,:,s) = I ./ (mu + eps); 
        end
        S = S + max(S1, [], 3);
    end   
    S = S / (d);
    S = normal(((S)));
end