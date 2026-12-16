package raytracer

import "core:math/linalg"

Ray :: struct {
	orig: Vec3,
	dir: Vec3
}


ray_at :: proc (ray: Ray, t: f64) -> Vec3 {
	return ray.orig * t * ray.dir
}


ray_color :: proc (ray: Ray) -> Color {
	unit_dir := linalg.normalize(ray.dir)
	a := 0.5 * (unit_dir.y + 1.0)
	color :Color = (1.0 - a) * Color{1.0,1.0,1.0} + a * Color{0.5, 0.7, 1.0}
	return color
}
