function [dataset_names] = parse_dataset_names(m_path)
% This function is used to parse movie information without loading the movie.
% INPUT
%   [m_path] : A string or char array containing the file path to the movie.
%
% OUTPUT
%   [dataset_names] : A list of datasets or variables in the movie file.
%

    % Initialize empty string array for dataset names
    dataset_names = strings(0);

    [~, ~, ext] = fileparts(char(m_path));
    switch lower(ext)
        case {'.h5', '.hdf5'}
            % Obtain information about the H5 file
            dataInfo = h5info(m_path);

            % Extract dataset names
            for i = 1:length(dataInfo.Datasets)
                dataset_names(end+1) = sprintf('/%s', dataInfo.Datasets(i).Name);
            end

        case '.mat'
            variableInfo = whos('-file', m_path);
            for i = 1:length(variableInfo)
                if is_supported_movie_variable(variableInfo(i))
                    dataset_names(end+1) = string(variableInfo(i).name);
                end
            end

        otherwise
            error("Unsupported movie file format: %s", ext);
    end
end

function tf = is_supported_movie_variable(variableInfo)
    supportedClasses = {'double', 'single', 'uint8', 'uint16', 'uint32', ...
        'int8', 'int16', 'int32', 'logical'};
    tf = numel(variableInfo.size) >= 3 && any(strcmp(variableInfo.class, supportedClasses));
end
