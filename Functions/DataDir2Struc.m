function [DataStruc] = DataDir2Struc(path)
%   Converts directory with HPLC data to data structure
%   Input directory path containing .csv files with retention time as x
%       variable and signal as y variable.
%   Outputs Struc with fields: name, folder, date, bytes, datenum,
%       RetentionTime, Signal, Baseline, peaks
%   Note: peaks are given as a [:, 4] array containing: peak height, location,
%       full width at half height(fwhh), and prominence
%       The x for peaks are indicies
addpath('/Users/ryanmesser/Documents/MATLAB/HPLCData/')
import baseline_als.*


Files = dir(path+"/*.csv");

T = struct2table(Files);
T.name = string(T.name);
Data_tbl = sortrows(T,"name");
FileName = Data_tbl.name;

Data_struc = table2struct(Data_tbl);


for k = 1:length(Data_struc)
    mat_ = readmatrix(path+"/"+FileName(k));
    Data_struc(k).RetentionTime = mat_(:,1);
    Data_struc(k).Signal = mat_(:,2);
    Data_struc(k).Baseline = baseline_als(Data_struc(k).Signal);
    % MAKE SURE YOU CHANGE IF FUTURE DUMMY
    if 0 < max(Data_struc(k).Signal)
        prom_threshold = 0.001*max(Data_struc(k).Signal);
    
    else
        prom_threshold = 0.5;

    end

    [pks, loc, whh, prom] = findpeaks(Data_struc(k).Signal, 'MinPeakProminence',prom_threshold);
    fwhh = whh*2;
    Data_struc(k).peaks = [pks,loc,fwhh,prom];
end





DataStruc = Data_struc;
end