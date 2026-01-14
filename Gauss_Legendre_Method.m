%Gauss Quadrature using Gauss-Legendre method


%Establish a, b and the function
%Sample values and function used

a = 0;               %replace with your specific lower limit
b = 1;               %replace with your specific upper limit
f = @(x) x.^2;       %replace with your specific function

% Normalize variables for generalized integration
%Two point method using Gauss-Legendre 
x_0 = ((b+a)+(b-a)*(-1/(sqrt(3))))/2;
x_1 = ((b+a)+(b-a)*(1/(sqrt(3))))/2;

dx = (b-a)/2;

% Compute Integral for two-point Gauss
I_2Point = (f(x_0)+f(x_1))*dx;

%3 point method for Gauss Legendre
c_0 = 5/9;
c_1 = 8/9;
c_2 = 5/9;

x_0 = -sqrt(3/5);
x_1 = 0;
x_2 = sqrt(3/5);

x_0 = ((b+a)+(b-a)*x_0)/2;
x_1 = ((b+a)+(b-a)*x_1)/2;
x_2 = ((b+a)+(b-a)*x_2)/2;

I_3Point = (c_0*f(x_0)+c_1*f(x_1)+c_2*f(x_2))*dx;

%Actual integral using MATLAB built-in
Int_Actual=integral(f,a,b);          

%Find errors
error_2Point = abs(Int_Actual - I_2Point);    
error_3Point = abs(Int_Actual - I_3Point);  

%Display results
disp(I_2Point)
disp(I_3Point)
disp(Int_Actual)
disp(error_2Point)
disp(error_3Point)




