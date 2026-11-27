function DrawGeometryOutline(type, params)
% DrawGeometryOutline 
%
%   type   : 'plate' | 'rect' | 'circle' | 'fiber'
%   params : struct with the geometric parameters needed for each type
%              plate  -> params.a                (plate separation)
%              rect   -> params.a, params.b       (waveguide width/height)
%              circle -> params.a                (radius)
%              fiber  -> params.a  (core radius), params.b (cladding radius)

hold on
switch lower(type)
    case 'plate'
        a = params.a;
        yl = ylim;
        plot(xlim, [0 0], 'k-', 'LineWidth', 3);
        plot(xlim, [a a], 'k-', 'LineWidth', 3);

    case 'rect'
        a = params.a; b = params.b;
        rectangle('Position', [0 0 a b], 'EdgeColor', 'k', 'LineWidth', 2.5);

    case 'circle'
        a = params.a;
        th = linspace(0, 2*pi, 200);
        plot(a*cos(th), a*sin(th), 'k-', 'LineWidth', 2.5);

    case 'fiber'
        a = params.a; b = params.b;
        th = linspace(0, 2*pi, 200);
        plot(a*cos(th), a*sin(th), 'k-', 'LineWidth', 2.2); % core
        plot(b*cos(th), b*sin(th), 'k--', 'LineWidth', 1.5); % cladding
end
hold off
end
