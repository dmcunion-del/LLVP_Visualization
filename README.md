# LLVP_Visualization
Mantle tomography visualization tool

NOTE: requires m_map1.4m or later in same running folder or path accessible

ISO_PLOT_FAST_SLOW requires patch2obj and surf2obj from https://github.com/ankurpawar/MATLAB/tree/master/Mesh

Votes represented as amount of models that agree a region is fast - models that agree a region is slow
Default inputs show the African LLVP overhang, but any endpoints can be chosen
Resolution is how many points along the path the interpolation will inspect, default is 1000, but values exist on a 1x1 degree lat lon spacing
Will be uploaded now with static dependencies [Vote_Fast.mat and Vote_1_per.mat] [ClusterVotes] is the same concept but models are treated with kmeans clustering averaged at sliding depths of 200km. As models are added and removed I may add the source codes to the repository

ISO_PLOT_FAST_SLOW outputs a .avi of the results and .obj files that can be read into blender. They are to scale (6371 km radius) so the viewing window will require adjustment. 
