package main

import k2 "karl2d"
import math "core:math"
import fmt "core:fmt"

main :: proc() {
    init()
    for step() {}
    shutdown()
}

chara_frames: [2]k2.Texture

init :: proc() {
    k2.init(800, 600, "Greetings from Karl2D!")
    chara_frame1: k2.Texture = k2.load_texture_from_bytes(#load("assets/chara_frame1.png"))
    chara_frame2: k2.Texture = k2.load_texture_from_bytes(#load("assets/chara_frame2.png"))
    chara_frames[0] = chara_frame1
    chara_frames[1] = chara_frame2
}

animate_chara :: proc() {
    time: f64 = 5 * k2.get_time()
    index: int = int(math.floor(time - 2 * math.floor(time / 2)))
    tex := chara_frames[index]
    k2.draw_texture(tex, {256, 172})
}

step :: proc() -> bool {
    if !k2.update() {
        return false
    }

	camera := k2.Camera {
		zoom = k2.get_window_scale(),
	}

	k2.set_camera(camera)

    k2.clear(k2.LIGHT_BLUE)
    k2.draw_rect({0, 300, 800, 10}, k2.GRAY)
    animate_chara()
	k2.set_camera(nil)
    k2.present()

    return true
}

shutdown :: proc() {
    k2.shutdown()
}