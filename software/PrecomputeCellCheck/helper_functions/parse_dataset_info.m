function m_size = parse_dataset_info(m_path, idx)
    [~, ~, ext] = fileparts(char(m_path));
    switch lower(ext)
        case {'.h5', '.hdf5'}
            % Obtain information about the H5 file
            dataInfo = h5info(m_path);
            m_size = dataInfo.Datasets(idx).Dataspace.Size;

        case '.mat'
            dataset_names = parse_dataset_names(m_path);
            variableInfo = whos('-file', m_path, char(dataset_names(idx)));
            if isempty(variableInfo)
                error("Selected MAT variable could not be read.");
            end
            m_size = variableInfo.size;

        otherwise
            error("Unsupported movie file format: %s", ext);
    end
end
