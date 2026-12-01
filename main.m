clear; clc;

[file, path] = uigetfile();
load([path file])
[row,col,dim] = size(data);

tic()
%% ========= Step1 Ring LC =========
win_size = [2 3 4 5];
out_all = zeros(row,col,length(win_size));

for i = 1:length(win_size)
    out_all(:,:,i) = fast_ring_local_contrast(data, win_size(i), row, col, dim);
end

R_lc = (normal(sum(out_all,3)));

%% ===== Step1 PCA =====
d = 15;
X2d = reshape(data,row*col,dim);
[~, score] = pca(X2d);
Xpca = reshape(score(:,1:d),row,col,d);

for i = 1:d
    Xpca(:,:,i) = normal(Xpca(:,:,i));
end

%% ===== Step2 低秩残差 =====
[R, ~] = lowrank_residual(Xpca);
W_lr = improved_FT(normal(R));

R_lc = normal(R_lc);
W_lr = normal(W_lr);

r = 3;
eps = 1e-3;

result = CAGF(W_lr, R_lc, r, eps);
result = normal(result);

toc()
