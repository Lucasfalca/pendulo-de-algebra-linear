clc; clear; close all;

% Parâmetros do pêndulo duplo
L1 = 5;  % Comprimento do primeiro pêndulo
L2 = 3;  % Comprimento do segundo pêndulo
theta_max1 = 30;  % Amplitude máxima do primeiro pêndulo (graus)
theta_max2 = 45;  % Amplitude máxima do segundo pêndulo (graus)
num_frames = 100;  % Número de quadros por oscilação

% Criando os ângulos de oscilação (convertidos para radianos)
thetas1 = linspace(-theta_max1, theta_max1, num_frames) * pi / 180;
thetas2 = linspace(-theta_max2, theta_max2, num_frames) * pi / 180;

% Configuração do gráfico
figure;
hold on;
axis([-9 9 -9 2]);
grid on;
xlabel('X');
ylabel('Y');

% Loop para animação do pêndulo duplo
while true
    for i = 1:num_frames
        % Ângulos atuais
        theta1 = thetas1(i);
        theta2 = thetas2(i);

        % Matriz de rotação para o primeiro pêndulo
        R1 = [cos(theta1), -sin(theta1); sin(theta1), cos(theta1)];
        pendulo1 = R1 * [0; -L1];

        % Matriz de rotação para o segundo pêndulo (relativa ao final do primeiro)
        R2 = [cos(theta2), -sin(theta2); sin(theta2), cos(theta2)];
        pendulo2 = pendulo1 + R2 * [0; -L2];

        % Limpa e plota o sistema
        clf;
        hold on;
        plot([0, pendulo1(1)], [0, pendulo1(2)], 'o-', 'LineWidth', 2, 'MarkerSize', 8);
        plot([pendulo1(1), pendulo2(1)], [pendulo1(2), pendulo2(2)], 'o-', 'LineWidth', 2, 'MarkerSize', 8);

        axis([-9 9 -9 2]);
        grid on;
        xlabel('X');
        ylabel('Y');

        % Pausa para animação
        pause(0.05);
    end

    % Inverte a direção dos ângulos para manter a oscilação contínua
    thetas1 = flip(thetas1);
    thetas2 = flip(thetas2);
end

