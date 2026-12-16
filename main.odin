package raytracer

import "core:fmt"
import "core:math/linalg"



Vec3 :: [3]f64
Point3 :: Vec3
Color :: Vec3



main :: proc() {
	//img width and  height
	aspect_ratio := 16.0 / 9.0
	image_width :int = 256
	image_height := int(f64(image_width) / aspect_ratio)

	// camera
	focal_length := 1.0
	viewport_height := 2.0
	viewport_width := viewport_height * (f64(image_width) / f64(image_height))
	camera_center := Vec3{0,0,0}

	// viewport vectors
	viewport_u := Vec3{viewport_width, 0, 0}
	viewport_v := Vec3{0, -viewport_height, 0}

	// pixel delta vecs
	pixel_delta_u := viewport_u / f64(image_width)
	pixel_delta_v := viewport_v / f64(image_height)

	//upper left pixel
	viewport_upper_left := camera_center - Vec3{0,0,focal_length} - viewport_u/2 - viewport_v/2
	zero_pixel_loc := viewport_upper_left + 0.5 * (pixel_delta_u + pixel_delta_v)




	fmt.printfln("P3\n%d %d\n255", image_width, image_height)

	for j := 0; j < image_height; j += 1 {
		for i := 0; i < image_width; i += 1 {
			pixel_center := zero_pixel_loc + (f64(i) * pixel_delta_u) + (f64(j) * pixel_delta_v)
			ray_direction := pixel_center - camera_center
			r := Ray{camera_center, ray_direction}

			pixel_color := ray_color(r)
			write_color(pixel_color)
		}
	}
}
