function [fromTo,location] = identifyOLTC
% Identify lines with OLTC transformers

% Copyright 2025 The MathWorks, Inc.

[~,~,raw] = xlsread('regulatorData.xls','Sheet1'); %#ok<*XLSRD>

% find line segments that the OLTC will be placed in

lineSegmentIdx = strcmp(raw(:,1),{'Line Segment: '});
locationIdx = strcmp(raw(:,1),{'Location:'});
regulatorIDIdx = strcmp(raw(:,1),{'Regulator ID: '});

lineSegment = raw(lineSegmentIdx,3);
location = raw(locationIdx,3); %#ok<*NASGU>
ID = raw(regulatorIDIdx,3);

location = [location{:}]';
fromTo = zeros(numel(lineSegment),2);

for lineIdx = 1:numel(lineSegment)

    [token1,~] = strsplit(lineSegment{lineIdx},'-');
    fromTo(lineIdx,:) = sort([str2double(token1{1}) str2double(token1{2})]);
end