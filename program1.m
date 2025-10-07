%Read the image
I=imread('C:\Users\admin\Desktop\OIP.jfif');
%Histogram equalization
J1=histeq(I);
%Contrast stretching
J2=imadjust(I,stretchlim(I),[]);
%Gaussian filtering
J3=imgaussfilt(I,2);%standard deviation=2
%Display original and enhanced images
subplot(2,2,1);
imshow(I);
title('Original Image');
subplot(2,2,2);
imshow(J1);
title('Enhanced Image-Histogram Equalization');
subplot(2,2,3);
imshow(J2);
title('Enhanced Image-contrast stretching');
subplot(2,2,4);
imshow(J3);
title('Enhanced Image-Gaussian filtering');