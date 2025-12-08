function displayModelCanvas(nameValArg)
% Take a snapshot of the Distribution System with EV Charge load model and
% save it as an image

% Copyright 2025 The MathWorks, Inc.

arguments
    nameValArg.ModelName char
end

projRootPath = matlab.project.rootProject;
cd(projRootPath.RootFolder);
cd Overview;
cd Images;

if usejava('awt')
    print(['-s',nameValArg.ModelName],'-djpeg',['TopLevelModel','.jpg']);
    imshow("TopLevelModel.jpg")
    cd(projRootPath.RootFolder);
end

end