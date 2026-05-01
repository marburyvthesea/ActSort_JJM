function movie_chunk = read_movie_chunk(movie_path, dataset_name, start, count)
% This function reads a chunk from either an H5 movie file or a MAT movie file.

    movie_path = char(movie_path);
    dataset_name = char(dataset_name);
    [~, ~, ext] = fileparts(movie_path);

    switch lower(ext)
        case {'.h5', '.hdf5'}
            movie_chunk = h5read(movie_path, dataset_name, start, count);

        case '.mat'
            variableInfo = whos('-file', movie_path, dataset_name);
            if isempty(variableInfo)
                error("Variable '%s' was not found in the MAT file.", dataset_name);
            end

            datasetSize = variableInfo.size;
            subs = cell(1, numel(start));
            for i = 1:numel(start)
                if isinf(count(i))
                    upperBound = datasetSize(i);
                else
                    upperBound = start(i) + count(i) - 1;
                end
                subs{i} = start(i):upperBound;
            end

            matObj = matfile(movie_path);
            movie_chunk = subsref(matObj, substruct('.', dataset_name, '()', subs));

        otherwise
            error("Unsupported movie file format: %s", ext);
    end
end
