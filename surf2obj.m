function surf2obj(filename, X, Y, Z)
    % Saves a 3D surf matrix mesh to an OBJ file matching native vertex grids
    fid = fopen(filename, 'w');
    if fid == -1, error('Cannot create file.'); end
    
    [rows, cols] = size(X);
    
    % 1. Write 3D Spatial Vertices (v)
    for i = 1:rows
        for j = 1:cols
            fprintf(fid, 'v %f %f %f\n', X(i,j), Y(i,j), Z(i,j));
        end
    end
    
    % 2. Write 2D UV Texture Coordinates (vt)
    % This forces the texture coordinate boundary to map flawlessly onto the 3D mesh matrix dimensions
    for i = 1:rows
        for j = 1:cols
            u = (j - 1) / (cols - 1);
            v = (i - 1) / (rows - 1);
            fprintf(fid, 'vt %f %f\n', u, v);
        end
    end
    
    % 3. Write Quad Face Indices pairing matching structural elements (f v/vt)
    for i = 1:(rows-1)
        for j = 1:(cols-1)
            v1 = (i-1)*cols + j;
            v2 = v1 + 1;
            v3 = i*cols + j + 1;
            v4 = v3 - 1;
            
            fprintf(fid, 'f %d/%d %d/%d %d/%d %d/%d\n', v1, v1, v2, v2, v3, v3, v4, v4);
        end
    end
    fclose(fid);
end
