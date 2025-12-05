// Evento Create do obj_controller

// Configurações do algoritmo
num_ants = 30; // Número de formigas na colônia
spawn_interval = 30; // Intervalo para criar novas formigas (em frames)
spawn_timer = 10;

// Posição inicial das formigas (início do labirinto)
spawn_x = 64;
spawn_y = 64;

// Estatísticas
total_ants_created = 0;
ants_that_found_exit = 0;

// Cria as primeiras formigas
repeat(num_ants) {
    instance_create_layer(spawn_x, spawn_y, "Instances", obj_ant);
    total_ants_created++;
}

// ... código existente ...

// === SISTEMA DE REFORÇO ===
best_path_length = 0; // Melhor caminho encontrado até agora
reinforcement_mode = false; // Modo de exploração inicial

// Quando encontra saída, aumenta população
base_num_ants = 20; // População base
max_num_ants = 50; // População máxima

// Taxa de spawn aumenta quando encontra caminhos
base_spawn_interval = 60;
boosted_spawn_interval = 60; // Spawn mais rápido!

// ... código existente ...

// === DEFINE POSIÇÃO DA SAÍDA ===
exit_x = 0;
exit_y = 0;

// Encontra a posição da saída
var exit_obj = instance_find(obj_exit, 0);
if (exit_obj != noone) {
    exit_x = exit_obj.x;
    exit_y = exit_obj.y;
}


// ... código existente ...

// === SISTEMA DE RECRUTAMENTO ===
solution_found = false; // Alguém já achou?
solution_x = 0; // Coordenada X da saída
solution_y = 0; // Coordenada Y da saída
recruitment_strength = 80; // 80% das formigas vão seguir quando descobrir