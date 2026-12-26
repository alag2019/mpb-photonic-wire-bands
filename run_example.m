% Bands of a photonic wire computed with MPB in 2021 (stored output, no MPB needed).
clear; close all; [w,~,k] = read_mpb('stored_strip_holes_2021.dat'); neff = guided_modes(w,k,1,0.3); figure('Color','w'); plot(k,w,'b','LineWidth',1.2); hold on; fill([0 0.5 0.5 0],[0 0.5 0.6 0.6],[0.8 0.8 0.8],'FaceAlpha',0.6,'EdgeColor','none');
g = w; g(isnan(neff)) = NaN; plot(k,g,'ro','MarkerSize',4); ylim([0 0.35]); xlim([0 0.5]); grid on; xlabel('k a / 2\pi'); ylabel('a / \lambda'); title('photonic wire; grey: light cone; circles: guided'); saveas(gcf,'example.png');
g = [max(w(1,:)) min(w(3,:))]; fprintf('%d k points, %d bands; band 1 ends at a/lambda = %.4f\n',numel(k),size(w,1),g(1));
