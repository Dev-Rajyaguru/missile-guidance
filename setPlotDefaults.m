function setPlotDefaults()

    % Set default font to Times New Roman
    set(0, 'DefaultAxesFontName', 'Times New Roman');
    set(0, 'DefaultTextFontName', 'Times New Roman');
    set(0, 'DefaultLegendFontName', 'Times New Roman');

    % Set LaTeX as interpreter
    set(0, 'defaultTextInterpreter', 'latex');
    set(0, 'defaultLegendInterpreter', 'latex');
    set(0, 'defaultAxesTickLabelInterpreter', 'latex');
    set(0, 'defaultColorbarTickLabelInterpreter', 'latex');
    
    % Set custom font sizes
    set(0, 'DefaultAxesFontSize', 18);
    set(0, 'DefaultTextFontSize', 20);
    set(0, 'DefaultLegendFontSize', 16);
    
    % Make axis ticks bold
    set(0, 'DefaultAxesFontWeight', 'bold');
    
    % Set axes appearance
    set(0, 'DefaultAxesBox', 'on');
    set(0, 'DefaultAxesXGrid', 'on');
    set(0, 'DefaultAxesYGrid', 'on');
    set(0, 'DefaultAxesGridLineStyle', ':');
    set(0, 'DefaultAxesGridAlpha', 0.5);
    
    % Enable minor grid (with explicit settings to ensure visibility)
    set(0, 'DefaultAxesXMinorGrid', 'on');
    set(0, 'DefaultAxesYMinorGrid', 'on');
    set(0, 'DefaultAxesMinorGridLineStyle', ':');
    set(0, 'DefaultAxesMinorGridAlpha', 0.3);
    set(0, 'DefaultAxesMinorGridColor', [0.1 0.1 0.1]);

    % Set default legend to northeastoutside
    set(0, 'DefaultLegendLocation', 'northeastoutside')
    set(0, 'DefaultLegendBox', 'on')
    set(0, 'DefaultLegendOrientation', 'vertical')
    set(0, 'DefaultLegendAutoUpdate', 'off')
    
    % Set line properties
    set(0, 'DefaultLineLineWidth', 2.5);
    
    % Set color-blind friendly palette
    set(0, 'DefaultAxesColorOrder', [0 0.4470 0.7410; 0.8500 0.3250 0.0980; ...
                                   0.9290 0.6940 0.1250; 0.4940 0.1840 0.5560; ...
                                   0.4660 0.6740 0.1880; 0.3010 0.7450 0.9330; ...
                                   0.6350 0.0780 0.1840]);
    
    % Set default colormap
    set(0, 'DefaultFigureColormap', parula);
    
    % High-resolution settings for LaTeX compatibility
    set(0, 'DefaultFigureRenderer', 'painters');
    set(0, 'DefaultFigurePaperPositionMode', 'auto');
    set(0, 'DefaultFigureUnits', 'inches');
    
    % Set default export resolution (adjust as needed)
    % Note: This doesn't affect screen display but will be used when printing/saving
    set(0, 'DefaultFigurePaperUnits', 'inches');
end
