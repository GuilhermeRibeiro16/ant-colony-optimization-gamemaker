// Evento Step do obj_signal - Efeito pulsante
image_alpha += pulse_speed * pulse_direction;

if (image_alpha >= 0.8) {
    pulse_direction = -1;
} else if (image_alpha <= 0.3) {
    pulse_direction = 1;
}

// Rotaciona
image_angle += 2;
