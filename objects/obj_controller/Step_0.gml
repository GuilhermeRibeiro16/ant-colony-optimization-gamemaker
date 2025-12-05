// Evento Step do obj_controller

var current_ants = instance_number(obj_ant);

// === AJUSTA PARÂMETROS BASEADO EM SUCESSO ===
if (ants_that_found_exit > 0 && !reinforcement_mode) {
    reinforcement_mode = true;
    show_debug_message("🚀 MODO REFORÇO ATIVADO - Aumentando população!");
    
    // Aumenta população
    num_ants = min(base_num_ants + (ants_that_found_exit * 2), max_num_ants);
    
    // Acelera spawn
    spawn_interval = boosted_spawn_interval;
}

// === CRIA NOVAS FORMIGAS ===
spawn_timer++;
if (current_ants < num_ants && spawn_timer >= spawn_interval) {
    var new_ant = instance_create_layer(spawn_x, spawn_y, "Instances", obj_ant);
    
    // === NOVA PARTE: Informa a formiga onde é a meta ===
    new_ant.target_x = exit_x;
    new_ant.target_y = exit_y;
    
    total_ants_created++;
    spawn_timer = 0;
}

// === ESTATÍSTICAS EM TEMPO REAL ===
if (keyboard_check_pressed(vk_space)) {
    show_debug_message("=== ESTATÍSTICAS ===");
    show_debug_message("Formigas ativas: " + string(current_ants));
    show_debug_message("Total criadas: " + string(total_ants_created));
    show_debug_message("Encontraram saída: " + string(ants_that_found_exit));
    show_debug_message("Melhor caminho: " + string(best_path_length) + " passos");
    show_debug_message("Feromônios ativos: " + string(instance_number(obj_pheromone)));
}