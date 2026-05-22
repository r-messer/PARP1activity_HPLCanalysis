function [outputStruc] = integrateNicotinamidePeak(dataStruc)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
outputStruc = dataStruc;
for data_in=1:length(dataStruc)
        outputStruc(data_in).NicpeakAUC = 0.0;
    for peak_in=1:size(dataStruc(data_in).peaks,1)

        index_ = dataStruc(data_in).peaks(peak_in,2);

        if (5.1< dataStruc(data_in).RetentionTime(index_))&& (dataStruc(data_in).RetentionTime(index_)< 5.35)
            % fprintf('Sample %i has an NAD peak at %f mins\n',data_in,data(data_in).RetentionTime(index_))
            sigma = dataStruc(data_in).peaks(peak_in,3)/2;
            xmin = round(index_ - sigma,'TieBreaker','even');
            xmax = round(index_ + sigma,'TieBreaker','even');
            
            peak_AUC_to_0 = trapz(dataStruc(data_in).Signal(xmin:1:xmax));
            baseline_AUC = trapz(dataStruc(data_in).Baseline(xmin:1:xmax));
            Nic_peak_AUC_Au = peak_AUC_to_0 - baseline_AUC;
            % Nic_peak_AUC_M = Nic_peak_AUC_Au/((dataStruc(data_in).RetentionTime(xmax)-dataStruc(data_in).RetentionTime(xmin))*17400*1000);

            % outputStruc(data_in).NADMinMaxTime = [dataStruc(data_in).RetentionTime(xmin) dataStruc(data_in).RetentionTime(xmax)];
            outputStruc(data_in).NicpeakAUC = Nic_peak_AUC_Au;

        % elseif peak_in == length(dataStruc(data_in).peaks) && isempty(outputStruc(data_in).NicpeakAUC)
        %     outputStruc(data_in).NicpeakAUC = 0.0;

        end
    end

end


end