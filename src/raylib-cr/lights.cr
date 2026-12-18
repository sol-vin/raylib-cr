require "./raylib"

struct Raylib::Light
  property type : Lights::Type = Lights::Type::Directional
  property position : Vector3 = Vector3.new
  property target : Vector3 = Vector3.new
  property color : Color = WHITE
  property enabled : Bool = true

  property enabled_loc : LibC::Int = 0
  property type_loc : LibC::Int = 0
  property pos_loc : LibC::Int = 0
  property target_loc : LibC::Int = 0
  property color_loc : LibC::Int = 0
end

module Raylib::Lights
  MAX = 4

  class_getter count = 0

  enum Type
    Directional
    Point
  end

  def self.reset! : Nil
    @@count = 0
  end

  def self.create(type : Type, position : Vector3, target : Vector3, color : Color, shader : Shader) : Light
    light = Light.new

    if @@count < MAX
      light.enabled = true
      light.type = type
      light.position = position
      light.target = target
      light.color = color

      light.enabled_loc = Raylib.get_shader_location(shader, "lights[#{@@count}].enabled")
      light.type_loc = Raylib.get_shader_location(shader, "lights[#{@@count}].type")
      light.pos_loc = Raylib.get_shader_location(shader, "lights[#{@@count}].position")
      light.target_loc = Raylib.get_shader_location(shader, "lights[#{@@count}].target")
      light.color_loc = Raylib.get_shader_location(shader, "lights[#{@@count}].color")

      update(shader, light)
      @@count += 1
    else
      raise "Too many lights!"
    end

    light
  end

  def self.update(shader : Shader, light : Light) : Nil
    enabled_val = light.enabled ? 1 : 0
    type_val = light.type.value
    pos = StaticArray[light.position.x, light.position.y, light.position.z]
    tgt = StaticArray[light.target.x, light.target.y, light.target.z]
    col = StaticArray[
      light.color.r / 255.0_f32,
      light.color.g / 255.0_f32,
      light.color.b / 255.0_f32,
      light.color.a / 255.0_f32,
    ]

    Raylib.set_shader_value(shader, light.enabled_loc, pointerof(enabled_val).as(Void*), Raylib::ShaderUniformDataType::Int)
    Raylib.set_shader_value(shader, light.type_loc, pointerof(type_val).as(Void*), Raylib::ShaderUniformDataType::Int)
    Raylib.set_shader_value(shader, light.pos_loc, pos.to_unsafe.as(Void*), Raylib::ShaderUniformDataType::Vec3)
    Raylib.set_shader_value(shader, light.target_loc, tgt.to_unsafe.as(Void*), Raylib::ShaderUniformDataType::Vec3)
    Raylib.set_shader_value(shader, light.color_loc, col.to_unsafe.as(Void*), Raylib::ShaderUniformDataType::Vec4)
  end
end
