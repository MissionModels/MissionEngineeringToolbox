classdef CoordinateFunctions

    methods (Static)

        %%
        function [r, a, e] = CartesiansToPolars3(x, y, z)

            r = sqrt(x*x + y*y + z*z);
            a = atan2(y, x);
            e = asin(-z / r);

        end

        %%
        function [x, y, z] = PolarsToCartesians3(r, a, e)

            x =  r * cos(a) * cos(e);
            y =  r * sin(a) * cos(e);
            z = -r          * sin(e);

        end

        %%
        function polars = CartesiansToPolars(cartesians)

            [r, a, e] = CoordinateFunctions.CartesiansToPolars3(cartesians(1), cartesians(2), cartesians(3));

            polars = [r, a, e]';

        end

        %%
        function cartesians = PolarsToCartesians(polars)

            r = polars(1);
            a = polars(2);
            e = polars(3);

            [x, y, z] = CoordinateFunctions.PolarsToCartesians3(r, a, e);

            cartesians = [x, y, z]';

        end

        %%
        function polars = CartesiansToPolarsDeg(cartesians)

            [r, a, e] = CoordinateFunctions.CartesiansToPolars3(cartesians(1), cartesians(2), cartesians(3));

            a = a * 180/pi;
            e = e * 180/pi;

            polars = [r, a, e]';

        end

        %%
        function cartesians = PolarsToCartesiansDeg(polars)

            r = polars(1);
            a = polars(2);
            e = polars(3);

            a = a * pi/180;
            e = e * pi/180;

            [x, y, z] = CoordinateFunctions.PolarsToCartesians3(r, a, e);

            cartesians = [x, y, z]';

        end

    end

end