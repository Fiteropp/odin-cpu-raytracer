package raytracer

import "core:math/linalg"

Ray :: struct {
	orig: Vec3,
	dir: Vec3
}


ray_at :: proc (ray: Ray, t: f64) -> Point3 {
	return ray.orig + t * ray.dir
}


ray_color :: proc (ray: Ray) -> Color {
	t := hit_sphere(Point3{0,0,-1}, 0.5, ray)
	if (t > 0.0) {
		normal := linalg.normalize(ray_at(ray, t) - Vec3{0,0,-1})
		return 0.5 * Color{normal.x + 1, normal.y + 1, normal.z + 1}
	}

	unit_dir := linalg.normalize(ray.dir)
	a := 0.5 * (unit_dir.y + 1.0)
	color :Color = (1.0 - a) * Color{1.0,1.0,1.0} + a * Color{0.5, 0.7, 1.0}
	return color
}
