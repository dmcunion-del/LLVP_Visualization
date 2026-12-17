function patch2obj(filename, FV)
% Saves a Face-Vertex structure (like FV, FV2) to an OBJ file
fid = fopen(filename, 'w');
if fid == -1, error('Cannot create file.'); end

% Vertices
fprintf(fid, 'v %f %f %f\n', FV.vertices');

% Faces (OBJ indices are 1-based, matching MATLAB)
fprintf(fid, 'f %d %d %d\n', FV.faces');

fclose(fid);
end