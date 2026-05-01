function movie = load_movie_dataset(movie_path, dataset_name)
% This function loads a movie dataset from either an H5 file or a MAT file.

    movie_path = char(movie_path);
    dataset_name = char(dataset_name);
    [~, ~, ext] = fileparts(movie_path);

    switch lower(ext)
        case {'.h5', '.hdf5'}
            movie = h5read(movie_path, dataset_name);

        case '.mat'
            movieStruct = load(movie_path, dataset_name);
            if ~isfield(movieStruct, dataset_name)
                error("Variable '%s' was not found in the MAT file.", dataset_name);
            end
            movie = movieStruct.(dataset_name);

        otherwise
            error("Unsupported movie file format: %s", ext);
    end
end
