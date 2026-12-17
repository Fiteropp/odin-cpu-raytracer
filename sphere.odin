package raytracer

import "core:math"
import "core:math/linalg"



hit_sphere :: proc(center: Point3, radius: f64, r: Ray) -> f64 {
	oc := center - r.orig
	a := linalg.dot(r.dir, r.dir)
	b := -2.0 * linalg.dot(r.dir, oc)
	c := linalg.dot(oc, oc) - radius*radius
	discrm := b*b - 4*a*c

	if (discrm < 0) {
		return -1.0
	} else{
		return (-b - math.sqrt_f64(discrm)) / (2.0 *a)
	}
}
