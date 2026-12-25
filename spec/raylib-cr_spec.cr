require "./spec_helper"
require "../src/raylib-cr/audio"
require "../src/raylib-cr/lights"

describe "Raylib" do
  it "matches the core ABI on 64-bit and 32-bit (WASM) platforms" do
    {% if flag?(:bits64) %}
      sizeof(Raylib::Mesh).should eq(120)
      sizeof(Raylib::Model).should eq(136)
      sizeof(Raylib::ModelAnimation).should eq(48)
    {% else %}
      sizeof(Raylib::Mesh).should eq(64)
      sizeof(Raylib::Model).should eq(104)
      sizeof(Raylib::ModelAnimation).should eq(44)
    {% end %}

    mesh = Raylib::Mesh.new
    typeof(mesh.bone_indices).should eq(Pointer(LibC::UChar))
    typeof(mesh.vboId).should eq(Pointer(LibC::UInt))
    typeof(Raylib::BoneInfo.new.name).should eq(StaticArray(LibC::Char, 32))
  end

  it "accepts the core callback types" do
    trace_callback = ->(_level : LibC::Int, _text : LibC::Char*, _args : LibC::VaList) { }
    load_data_callback = ->(_name : LibC::Char*, _size : LibC::Int*) { Pointer(LibC::UChar).null }
    save_data_callback = ->(_name : LibC::Char*, _data : Void*, _size : LibC::Int) { true }
    load_text_callback = ->(_name : LibC::Char*) { Pointer(LibC::Char).null }
    save_text_callback = ->(_name : LibC::Char*, _text : LibC::Char*) { true }

    typeof(Raylib.set_trace_log_callback(trace_callback)).should eq(Nil)
    typeof(Raylib.set_load_file_data_callback(load_data_callback)).should eq(Nil)
    typeof(Raylib.set_save_file_data_callback(save_data_callback)).should eq(Nil)
    typeof(Raylib.set_load_file_text_callback(load_text_callback)).should eq(Nil)
    typeof(Raylib.set_save_file_text_callback(save_text_callback)).should eq(Nil)
  end

  it "exposes corrected core signatures, gamepad helpers, audio, and lights" do
    null_char = Pointer(LibC::Char).null
    null_int = Pointer(LibC::Int).null
    white = Raylib::WHITE

    typeof(Raylib.load_file_data(null_char, null_int)).should eq(Pointer(LibC::UChar))
    typeof(Raylib.draw_line_dashed(Raylib::Vector2.new, Raylib::Vector2.new, 1, 1, white)).should eq(Nil)
    typeof(Raylib.export_image_to_memory(Raylib::Image.new, null_char, null_int)).should eq(Pointer(LibC::UChar))
    typeof(Raylib.load_model_animations(null_char, null_int)).should eq(Pointer(Raylib::ModelAnimation))
    typeof(Raylib.get_mouse_ray(Raylib::Vector2.new, Raylib::Camera3D.new)).should eq(Raylib::Ray)
    typeof(Raylib.update_model_animation_ex(
      Raylib::Model.new,
      Raylib::ModelAnimation.new, 0_f32,
      Raylib::ModelAnimation.new, 0_f32,
      0.5_f32
    )).should eq(Nil)

    typeof(Raylib::GamepadButton::LeftFaceUp.down?(Raylib::GamepadPlayer::One)).should eq(Bool)
    typeof(Raylib::GamepadAxis::LeftX.get(Raylib::Player::One)).should eq(Float32)

    sys = RAudio::AudioDataSystem.new
    typeof(sys.pcm_buffer_size).should eq(LibC::SizeT)
    sizeof(LibC::SizeT).should eq(sizeof(Pointer(Void)))

    light = Raylib::Light.new
    light.enabled = false
    light.enabled.should be_false
    typeof(Raylib::Lights.update(Raylib::Shader.new, light)).should eq(Nil)
  end
end
