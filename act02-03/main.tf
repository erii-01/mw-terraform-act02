module "area_calc" {
  source = "./modules/area"
  height = 5
  width  = 8
}

output "area_result" {
  value = "El área de un ${module.area_calc.height} * ${module.area_calc.width} es ${module.area_calc.area}"
}