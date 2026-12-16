package raytracer

import "core:fmt"


write_color :: proc(pixel_color: Color) {
	rbyte := int(255.999 * pixel_color.r)
    gbyte := int(255.999 * pixel_color.g)
    bbyte := int(255.999 * pixel_color.b)

    fmt.printfln("%d %d %d", rbyte, gbyte, bbyte)
}
