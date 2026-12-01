function img = normal(image)
maxvalue = double(max(max(image)));
minvalue = double(min(min(image)));

img = double((double(image)-minvalue)./(maxvalue - minvalue));