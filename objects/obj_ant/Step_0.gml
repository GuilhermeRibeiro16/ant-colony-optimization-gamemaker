// Evento Step do obj_ant

if (!found_exit) {
    
    // === COMPORTAMENTO DE FORMIGA RECRUTADA ===
    if (recruited && obj_controller.solution_found) {
        // Formiga recrutada tem FORTE tendência a ir direto para saída
        
        var direction_to_exit = point_direction(x, y, obj_controller.solution_x, obj_controller.solution_y);
        
        // 80% de chance de ajustar direção para a saída a cada frame
        if (random(100) < obj_controller.recruitment_strength) {
            // Não vira instantaneamente, mas ajusta bastante
            var angle_diff = angle_difference(direction_to_exit, dir);
            dir += angle_diff * recruitment_intensity; // Ajusta 70% na direção
        }
        
        // Muda para cor azul (visual de "seguindo")
        if (image_blend == c_red) { // Se ainda é vermelha
            image_blend = c_aqua; // Fica azul/ciano
        }
    }
    
    // === RESTO DO CÓDIGO DE MOVIMENTO ===
    // Deposita feromônio periodicamente
    // ... seu código existente continua aqui ...
    

// === PERÍODO DE GRAÇA (Dispersão Inicial) ===
if (is_dispersing) {
    grace_timer++;
    if (grace_timer >= initial_grace_period) {
        is_dispersing = false; // Terminou dispersão
    }
}

// === DEPOSITAR FEROMÔNIO (só depois da dispersão) ===
if (!is_dispersing) {
    pheromone_timer++;
    if (pheromone_timer >= pheromone_interval) {
        var new_pheromone = instance_create_layer(x, y, "Instances", obj_pheromone);
        
        // Se já encontrou a saída, deposita feromônio MAIS FORTE
        if (found_exit) {
            new_pheromone.intensity = 150;
            new_pheromone.image_blend = c_yellow;
        }
        
        pheromone_timer = 0;
    }
}

// === REGISTRAR CAMINHO ===
path_record_timer++;
if (path_record_timer >= path_record_interval) {
    ds_list_add(path_x, x);
    ds_list_add(path_y, y);
    path_record_timer = 0;
}

steps_to_exit++; // Conta passos
    
    // === MOVIMENTO COM COLISÃO ROBUSTA ===
    // Tenta mover na direção atual
    var move_x = lengthdir_x(spd, dir);
    var move_y = lengthdir_y(spd, dir);
    
    // Verifica colisão ANTES de mover
    var will_collide = place_meeting(x + move_x, y + move_y, obj_wall);
    
    if (will_collide) {
        // BATEU NA PAREDE - muda direção
        // Tenta várias direções até achar uma livre
        var tried = 0;
        var found_direction = false;
        
        while (tried < 8 && !found_direction) {
            dir = irandom(360); // Nova direção aleatória
            move_x = lengthdir_x(spd, dir);
            move_y = lengthdir_y(spd, dir);
            
            if (!place_meeting(x + move_x, y + move_y, obj_wall)) {
                found_direction = true;
            }
            tried++;
        }
    }
    
    // Agora move (se não tiver parede)
    if (!place_meeting(x + move_x, y + move_y, obj_wall)) {
        x += move_x;
        y += move_y;
    }
    
// === MUDA DIREÇÃO ALEATORIAMENTE ÀS VEZES ===
random_turn_timer++;
if (random_turn_timer > 60) {
    if (random(100) < 20) {
        dir = irandom(360);
    }
    random_turn_timer = 0;
}

// === NOVA PARTE: HEURÍSTICA DIRECIONAL ===
if (use_heuristic && random(100) < heuristic_strength) {
    // Às vezes, vira levemente na direção da meta
    var direction_to_target = point_direction(x, y, target_x, target_y);
    
    // Não vai direto, mas ajusta direção atual para PERTO da meta
    var angle_diff = angle_difference(direction_to_target, dir);
    dir += angle_diff * 0.3; // Ajusta 30% do ângulo
}
    
    // === SEGUE FEROMÔNIOS ===
    var nearest_pheromone = instance_nearest(x, y, obj_pheromone);
    if (nearest_pheromone != noone) {
        var dist = point_distance(x, y, nearest_pheromone.x, nearest_pheromone.y);
        if (dist < 40 && random(100) < 40) { // 40% de chance se estiver perto
            dir = point_direction(x, y, nearest_pheromone.x, nearest_pheromone.y);
        }
    }
    
// === VERIFICA SE ACHOU A SAÍDA ===
if (place_meeting(x, y, obj_exit) && !found_exit) {
    found_exit = true;
	// === NOTIFICA O CONTROLLER - BROADCAST! ===
with(obj_controller) {
    ants_that_found_exit++;
    
    if (!solution_found) {
        solution_found = true;
        solution_x = other.x;
        solution_y = other.y;
        
        show_debug_message("🚨🚨🚨 ALERTA GERAL - SOLUÇÃO ENCONTRADA! 🚨🚨🚨");
        
        // === CRIA SINALIZADOR VISUAL ===
        instance_create_layer(solution_x, solution_y, "Instances", obj_signal);
        
        // Avisa todas as formigas
        with(obj_ant) {
            if (!found_exit) {
                recruited = true;
            }
        }
    }
    // ... resto do código ...
}
    
    // Calcula qualidade do caminho
    quality_bonus = 1000 / max(steps_to_exit, 100);
    
    show_debug_message("🎉 FORMIGA ENCONTROU A SAÍDA em " + string(steps_to_exit) + " passos!");
    show_debug_message("   Qualidade: " + string(quality_bonus));
    
    image_blend = c_lime;
    
    // === REFORÇA TODO O CAMINHO ===
    var path_size = ds_list_size(path_x);
    
    for (var i = 0; i < path_size; i++) {
        var pos_x = ds_list_find_value(path_x, i);
        var pos_y = ds_list_find_value(path_y, i);
        
        var reinforced_pheromone = instance_create_layer(pos_x, pos_y, "Instances", obj_pheromone);
        reinforced_pheromone.intensity = 100 + (quality_bonus * 50);
        reinforced_pheromone.intensity = min(reinforced_pheromone.intensity, 300);
        reinforced_pheromone.image_blend = c_orange;
        reinforced_pheromone.evaporation_rate = 0.3;
    }
    
    show_debug_message("💪 REFORÇADO " + string(path_size) + " posições do caminho!");
    
    // === NOTIFICA O CONTROLLER - BROADCAST! ===
    with(obj_controller) {
        ants_that_found_exit++;
        
        // 🚨 PRIMEIRA VEZ QUE ALGUÉM ENCONTROU! 🚨
        if (!solution_found) {
            solution_found = true;
            solution_x = other.x; // Posição de quem encontrou
            solution_y = other.y;
            
            show_debug_message("🚨🚨🚨 ALERTA GERAL - SOLUÇÃO ENCONTRADA! 🚨🚨🚨");
            show_debug_message("📡 Recrutando todas as formigas...");
            
            // 🔊 AVISA TODAS AS FORMIGAS!
            with(obj_ant) {
                if (!found_exit) { // Só avisa quem ainda não achou
                    // Ativa modo de seguir
                    recruited = true;
                    show_debug_message("   ✅ Formiga recrutada!");
                }
            }
        }
        
        if (other.steps_to_exit < best_path_length || best_path_length == 0) {
            best_path_length = other.steps_to_exit;
            show_debug_message("⭐ NOVO MELHOR CAMINHO: " + string(best_path_length) + " passos!");
        }
    }
}
    
    // Notifica o controller
    with(obj_controller) {
        ants_that_found_exit++;
        if (other.steps_to_exit < best_path_length || best_path_length == 0) {
            best_path_length = other.steps_to_exit;
            show_debug_message("⭐ NOVO MELHOR CAMINHO: " + string(best_path_length) + " passos!");
        }
    }
}
    
    // === IMPEDE SAIR DA ROOM ===
    x = clamp(x, 8, room_width - 8);
    y = clamp(y, 8, room_height - 8);
    


