%% Waveguide Visualization Toolbox — Main Menu
% Visualization of guided-wave E/M
% fields (parallel-plate, rectangular, circular, and optical-fiber
% waveguides), each mode shown as a 3-D surface, 2-D heat-map, contour
% plot, transverse vector plot, streamline plot, and a saved space-time
% animation (GIF).
%
% Every mode's numerical parameters (dimensions, frequency, mode
% indices) are set inside the corresponding script.

clc
clear
close all
addpath(genpath(pwd))

while true
    disp(' ')
    disp('=========================================================')
    disp('        WAVEGUIDE VISUALIZATION TOOLBOX')
    disp('=========================================================')
    disp('  1  Parallel Plate Waveguide')
    disp('  2  Rectangular Waveguide')
    disp('  3  Circular Waveguide')
    disp('  4  Optical Fiber (LP modes)')
    disp('  0  Exit')
    disp('---------------------------------------------------------')
    fam = input('Select waveguide family = ');

    if isempty(fam) || fam == 0
        disp('Goodbye.'); break
    end

    switch fam
        case 1 % ---------------- Parallel Plate ----------------
            disp(' ')
            disp('  1  TE modes')
            disp('  2  TM modes')
            polChoice = input('Select mode family = ');
            if polChoice == 1, prefix = 'PP_TE_'; elseif polChoice == 2, prefix = 'PP_TM_'; else, continue; end
            plotMenuAndRun(prefix)

        case 2 % ---------------- Rectangular ----------------
            disp(' ')
            disp('  1  TE modes')
            disp('  2  TM modes')
            polChoice = input('Select mode family = ');
            if polChoice == 1, prefix = 'REC_TE_'; elseif polChoice == 2, prefix = 'REC_TM_'; else, continue; end
            plotMenuAndRun(prefix)

        case 3 % ---------------- Circular ----------------
            disp(' ')
            disp('  1  TE modes')
            disp('  2  TM modes')
            polChoice = input('Select mode family = ');
            if polChoice == 1, prefix = 'CIR_TE_'; elseif polChoice == 2, prefix = 'CIR_TM_'; else, continue; end
            plotMenuAndRun(prefix)

        case 4 % ---------------- Fiber ----------------
            disp(' ')
            disp('  1  LP modes (Surface / Heatmap / Contour / Vector / Streamline / Animation)')
           
            polChoice = input('Select option = ');
            if polChoice == 1
                plotMenuAndRun('Fiber_LP_')
            elseif polChoice == 2
                Fiber_HE11();
            end

        otherwise
            disp('Invalid selection, try again.')
    end
end

%% ---- local helper: shows the 6 plot-type choices and runs the file ----
function plotMenuAndRun(prefix)
    disp(' ')
    disp('  1  Surface (3-D)')
    disp('  2  Heatmap (2-D)')
    disp('  3  Contour (2-D)')
    disp('  4  Vector plot')
    disp('  5  Streamline plot')
    disp('  6  Animation (space-time GIF)')
    plotChoice = input('Select plot type = ');

    names = {'Surface','Heatmap','Contour','Vector','Streamline','Animation'};
    if plotChoice < 1 || plotChoice > 6
        disp('Invalid selection.'); return
    end

    fcnName = [prefix, names{plotChoice}];
    fprintf('Running %s() ...\n', fcnName);
    feval(fcnName);
end
