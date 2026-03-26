function [scalar] = exp_kernel(x,y,sigma)
    scalar = exp(-1*norm(x-y,2)/(2*sigma^2));
end