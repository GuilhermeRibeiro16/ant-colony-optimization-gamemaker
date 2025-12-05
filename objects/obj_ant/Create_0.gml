// Evento Create do obj_ant
spd = 2; // Velocidade (mudei o nome para não conflitar com 'speed' do GameMaker)
dir = random(360); // Direção
found_exit = false;

// Timer para depositar feromônio
pheromone_timer = 0;
pheromone_interval = 15; // Deposita feromônio a cada 15 frames

// Memória do caminho
path_memory = ds_list_create();

// Contador para mudar direção aleatoriamente as vezes
random_turn_timer = 0;


// === NOVAS VARIÁVEIS PARA REFORÇO ===
path_x = ds_list_create(); // Guarda coordenadas X do caminho
path_y = ds_list_create(); // Guarda coordenadas Y do caminho
path_record_interval = 5; // Registra posição a cada 5 frames
path_record_timer = 0;

steps_to_exit = 0; // Quantos passos levou para chegar
quality_bonus = 1; // Multiplicador de qualidade do caminho

// ... código existente ...

// === DISPERSÃO INICIAL ===
initial_grace_period = 90; // 90 frames (1.5 segundos) sem depositar feromônio
grace_timer = 0;
is_dispersing = true; // Flag de dispersão

// === HEURÍSTICA DE DIREÇÃO ===
target_x = 0; // Será definido pelo controller
target_y = 0;
use_heuristic = true; // Usa tendência direcional
heuristic_strength = 15; // 15% de chance de ir na direção certa


// ... código existente ...

// === SISTEMA DE RECRUTAMENTO ===
recruited = false; // Foi recrutada?
recruitment_intensity = 0.7; // 70% do movimento vai direto para meta