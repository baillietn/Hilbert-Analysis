function [scalar] = poly_kernel(x,y,d)
    scalar = (1 + x' * y)^d;
end