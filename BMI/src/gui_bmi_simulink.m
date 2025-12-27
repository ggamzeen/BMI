function gui_bmi_simulink
    fig = uifigure('Name','BMI Hesaplayıcı','Position',[100 100 400 300]);

    % Boy girişi
    uilabel(fig,'Text','Boy (cm):','Position',[50 220 100 22]);
    boyField = uieditfield(fig,'numeric','Position',[150 220 100 22]);

    % Kilo girişi
    uilabel(fig,'Text','Kilo (kg):','Position',[50 180 100 22]);
    kiloField = uieditfield(fig,'numeric','Position',[150 180 100 22]);

    % Hesapla butonu
    uibutton(fig,'Text','Hesapla','Position',[150 140 100 30],...
        'ButtonPushedFcn', @(btn,event) hesaplaBMI(boyField.Value,kiloField.Value,fig));
end

function hesaplaBMI(boy,kilo,fig)
    % Simulink modeline girişleri gönder
    inVars = Simulink.SimulationInput('simulink_bmi');
    inVars = inVars.setVariable('boy',boy);
    inVars = inVars.setVariable('kilo',kilo);

    % Simülasyonu çalıştır
    simOut = sim(inVars);
    bmiData = simOut.yout{1}.Values.Data;

    % Durumu belirle
    if bmiData < 18.5
        durum = 'Zayıf';
    elseif bmiData < 25
        durum = 'Normal';
    elseif bmiData < 30
        durum = 'Kilolu';
    else
        durum = 'Obez';
    end

    % Sonucu göster
    msg = sprintf('BMI: %.2f\nDurum: %s',bmiData,durum);
    uialert(fig,msg,'Sonuç');
end


