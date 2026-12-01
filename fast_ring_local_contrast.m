function out = fast_ring_local_contrast(data, radius, row, col, dim)
    out = zeros(row,col);
    data_pad = padarray(data,[radius radius 0],'symmetric');
    for i = 1:row
        for j = 1:col
            %% 中心光谱
            center = reshape(data_pad(i+radius,j+radius,:),1,dim);
            %% 环形像素
            ring = zeros(8*radius,dim);
            idx = 1;
            % 上边
            ring(idx:idx+2*radius,:) = ...
                reshape(data_pad(i,j:j+2*radius,:),2*radius+1,dim);
            idx = idx + 2*radius+1;
            % 下边
            ring(idx:idx+2*radius,:) = ...
                reshape(data_pad(i+2*radius,j:j+2*radius,:),2*radius+1,dim);
            idx = idx + 2*radius+1;
            % 左边
            ring(idx:idx+2*radius-2,:) = ...
                reshape(data_pad(i+1:i+2*radius-1,j,:),2*radius-1,dim);
            idx = idx + 2*radius-1;
            % 右边
            ring(idx:idx+2*radius-2,:) = ...
                reshape(data_pad(i+1:i+2*radius-1,j+2*radius,:),2*radius-1,dim);

            %% 光谱差异
            diff = abs(ring - center);

            %% 计算统计量
            diff = sum(diff, 2);
            min_diff = min(diff);
            diff = diff/max(diff);
            count_num = round(length(diff)/2);
            diff_l = sort(diff,'descend');
            diff_large = diff_l(1:count_num);
            diff_large_mean = mean(diff_large);
            diff_s = sort(diff,'ascend');
            diff_small = diff_s(1:count_num);
            diff_small_mean = mean(diff_small);

            out(i,j) = min_diff*((1-sqrt(diff_large_mean - diff_small_mean)));
        end
    end
end
