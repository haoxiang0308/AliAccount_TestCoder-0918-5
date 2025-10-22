function result = calculate_mean(data)
% This function calculates the mean value of the input data
% Input: data - array or matrix of numbers
% Output: result - the mean value

    if isempty(data)
        result = 0;
    else
        result = sum(data(:)) / numel(data);
    end
end