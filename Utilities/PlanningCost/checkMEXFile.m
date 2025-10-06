function checkMEXFile(nameValArg)
% Build the MEX file for specifed network congiguration if file is
% outdated

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.ConfigFile string
end

MEXFileName = strcat(nameValArg.ConfigFile,"_msf.mexw64");
projRootPath = matlab.project.rootProject;
cd(projRootPath.RootFolder);

if ~exist('cache', 'dir')
    % If the cache folder does not exist, create it
    mkdir('cache');
end

if isfile(MEXFileName)
    % MEX file exists - check for changes in dependency

    slbuild(nameValArg.ConfigFile,'ModelReferenceSimTarget',UpdateThisModelReferenceTarget='IfOutOfDate');
else

    slbuild(nameValArg.ConfigFile,'ModelReferenceSimTarget');
end

end