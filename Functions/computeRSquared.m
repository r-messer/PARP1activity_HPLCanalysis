%% Function to Compute Coefficient of Determination (R^2)
function Coeff_of_det = computeRSquared(ydata, res)
    ydata = ydata(:);
    res = res(:);
    M_all = mean(ydata);         % Mean of observed values
    sstot = sum((M_all - ydata).^2);  % Total sum of squares
    ssresid = sum(res.^2);   % Residual sum of squares
    Coeff_of_det = 1 - (ssresid / sstot);
end