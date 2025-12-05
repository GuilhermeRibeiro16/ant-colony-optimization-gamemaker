// Evento Step do obj_pheromone
// O feromônio evapora com o tempo
intensity -= evaporation_rate;

// Ajusta a transparência baseado na intensidade
image_alpha = intensity / 100;

// Se evaporou completamente, destroi o objeto
if (intensity <= 0) {
    instance_destroy();
}