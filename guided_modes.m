function [neff,ng,lambda] = guided_modes(w,kmag,nclad,a)
%GUIDED_MODES  Effective index, group index and wavelength of the guided bands.
%   w bands x k (MPB units), kmag k points, nclad cladding index, a unit length (um)
%   Entries above the light line are NaN.
k = kmag(:).'; neff = k./w; neff(w <= 0 | neff <= nclad) = NaN; ng = zeros(size(w)); for b = 1:size(w,1), ng(b,:) = 1./gradient(w(b,:),k); end
ng(isnan(neff)) = NaN; lambda = a./w;
end
