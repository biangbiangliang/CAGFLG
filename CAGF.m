function q = CAGF(W_lr, R_lc, r, eps)

    I = double(normal(W_lr));   % guide
    p = double(normal(R_lc));   % input
    
    %% ===== 1. 均值 =====
    mean_I = imfilter(I, fspecial('average', [r r]), 'symmetric');
    mean_p = imfilter(p, fspecial('average', [r r]), 'symmetric');
    
    %% ===== 2. 协方差 =====
    mean_Ip = imfilter(I .* p, fspecial('average', [r r]), 'symmetric');
    cov_Ip = mean_Ip - mean_I .* mean_p;
    
    mean_II = imfilter(I .* I, fspecial('average', [r r]), 'symmetric');
    var_I = mean_II - mean_I .* mean_I;
    
    %% ===== 🔥 3. 置信度（核心创新）=====
    lambda = 1;
    C = p ./ (p + lambda * I + 1e-6);
    
    %% ===== 🔥 4. 加权线性系数 =====
    a = (C .* cov_Ip) ./ (var_I + eps);
    b = mean_p - a .* mean_I;
    
    %% ===== 平滑 =====
    mean_a = imfilter(a, fspecial('average', [r r]), 'symmetric');
    mean_b = imfilter(b, fspecial('average', [r r]), 'symmetric');
    
    %% ===== 输出 =====
    q = mean_a .* I + mean_b;
    
    q = normal(q);

end

