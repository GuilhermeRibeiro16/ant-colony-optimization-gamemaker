// Evento Draw GUI do obj_controller

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var info_text = "";
info_text += "=== ACO - OTIMIZAÇÃO POR COLÔNIA ===\n\n";
info_text += "Formigas ativas: " + string(instance_number(obj_ant)) + " / " + string(num_ants) + "\n";
info_text += "Total criadas: " + string(total_ants_created) + "\n";
info_text += "Encontraram saída: " + string(ants_that_found_exit) + "\n";

if (best_path_length > 0) {
    info_text += "⭐ Melhor caminho: " + string(best_path_length) + " passos\n";
}

info_text += "Feromônios: " + string(instance_number(obj_pheromone)) + "\n\n";

// === STATUS DO SISTEMA ===
if (solution_found) {
    draw_set_color(c_lime);
    info_text += "🚨 SOLUÇÃO ENCONTRADA!\n";
    info_text += "📡 Sistema de recrutamento ATIVO\n";
    
    // Conta quantas foram recrutadas
    var recruited_count = 0;
    with(obj_ant) {
        if (recruited && !found_exit) recruited_count++;
    }
    info_text += "🐜 Recrutadas: " + string(recruited_count) + "\n";
    
    draw_set_color(c_white);
} else if (reinforcement_mode) {
    info_text += "🚀 MODO REFORÇO ATIVO\n";
}

info_text += "\n[R] Resetar   [SPACE] Estatísticas";

draw_text(10, 10, info_text);

// === LEGENDA DE CORES ===
draw_set_halign(fa_right);
var legend_x = room_width - 10;
var legend_y = 10;

draw_set_color(c_red);
draw_text(legend_x, legend_y, "● Explorando");

draw_set_color(c_aqua);
draw_text(legend_x, legend_y + 20, "● Recrutada (seguindo)");

draw_set_color(c_lime);
draw_text(legend_x, legend_y + 40, "● Chegou na saída!");

draw_set_color(c_yellow);
draw_text(legend_x, legend_y + 60, "● Feromônio normal");

draw_set_color(c_orange);
draw_text(legend_x, legend_y + 80, "● Feromônio reforçado");