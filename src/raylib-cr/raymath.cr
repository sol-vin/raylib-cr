require "./raylib"

{% unless flag?(:wasm_side_module) %}
  @[Link("raylib")]
{% end %}
# :showdoc:
lib Raymath
  struct Float3
    v : LibC::Float[3]
  end

  struct Float16
    v : LibC::Float[16]
  end

  fun clamp = Clamp(value : LibC::Float, min : LibC::Float, max : LibC::Float) : LibC::Float
  fun lerp = Lerp(start : LibC::Float, finish : LibC::Float, amount : LibC::Float) : LibC::Float
  fun normalize = Normalize(value : LibC::Float, start : LibC::Float, finish : LibC::Float) : LibC::Float
  fun remap = Remap(value : LibC::Float, input_start : LibC::Float, input_end : LibC::Float, output_start : LibC::Float, output_end : LibC::Float) : LibC::Float
  fun wrap = Wrap(value : LibC::Float, min : LibC::Float, max : LibC::Float) : LibC::Float
  fun float_equals = FloatEquals(x : LibC::Float, y : LibC::Float) : LibC::Int

  fun vector2_zero = Vector2Zero : Raylib::Vector2
  fun vector2_one = Vector2One : Raylib::Vector2
  fun vector2_add = Vector2Add(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_add_value = Vector2AddValue(v : Raylib::Vector2, add : LibC::Float) : Raylib::Vector2
  fun vector2_subtract = Vector2Subtract(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_subtract_value = Vector2SubtractValue(v : Raylib::Vector2, sub : LibC::Float) : Raylib::Vector2
  fun vector2_length = Vector2Length(v : Raylib::Vector2) : LibC::Float
  fun vector2_length_sqr = Vector2LengthSqr(v : Raylib::Vector2) : LibC::Float
  fun vector2_dot_product = Vector2DotProduct(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_cross_product = Vector2CrossProduct(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_distance = Vector2Distance(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_distance_sqr = Vector2DistanceSqr(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_angle = Vector2Angle(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_line_angle = Vector2LineAngle(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Float
  fun vector2_scale = Vector2Scale(v : Raylib::Vector2, scale : LibC::Float) : Raylib::Vector2
  fun vector2_multiply = Vector2Multiply(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_negate = Vector2Negate(v : Raylib::Vector2) : Raylib::Vector2
  fun vector2_divide = Vector2Divide(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_normalize = Vector2Normalize(v : Raylib::Vector2) : Raylib::Vector2
  fun vector2_transform = Vector2Transform(v : Raylib::Vector2, mat : Raylib::Matrix) : Raylib::Vector2
  fun vector2_lerp = Vector2Lerp(v1 : Raylib::Vector2, v2 : Raylib::Vector2, amount : LibC::Float) : Raylib::Vector2
  fun vector2_reflect = Vector2Reflect(v : Raylib::Vector2, normal : Raylib::Vector2) : Raylib::Vector2
  fun vector2_min = Vector2Min(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_max = Vector2Max(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : Raylib::Vector2
  fun vector2_rotate = Vector2Rotate(v : Raylib::Vector2, angle : LibC::Float) : Raylib::Vector2
  fun vector2_move_towards = Vector2MoveTowards(v : Raylib::Vector2, target : Raylib::Vector2, max_distance : LibC::Float) : Raylib::Vector2
  fun vector2_invert = Vector2Invert(v : Raylib::Vector2) : Raylib::Vector2
  fun vector2_clamp = Vector2Clamp(v : Raylib::Vector2, min : Raylib::Vector2, max : Raylib::Vector2) : Raylib::Vector2
  fun vector2_clamp_value = Vector2ClampValue(v : Raylib::Vector2, min : LibC::Float, max : LibC::Float) : Raylib::Vector2
  fun vector2_equals = Vector2Equals(v1 : Raylib::Vector2, v2 : Raylib::Vector2) : LibC::Int
  fun vector2_refract = Vector2Refract(v : Raylib::Vector2, n : Raylib::Vector2, r : LibC::Float) : Raylib::Vector2

  fun vector3_zero = Vector3Zero : Raylib::Vector3
  fun vector3_one = Vector3One : Raylib::Vector3
  fun vector3_add = Vector3Add(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_add_value = Vector3AddValue(v : Raylib::Vector3, add : LibC::Float) : Raylib::Vector3
  fun vector3_subtract = Vector3Subtract(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_subtract_value = Vector3SubtractValue(v : Raylib::Vector3, sub : LibC::Float) : Raylib::Vector3
  fun vector3_scale = Vector3Scale(v : Raylib::Vector3, scalar : LibC::Float) : Raylib::Vector3
  fun vector3_multiply = Vector3Multiply(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_cross_product = Vector3CrossProduct(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_perpendicular = Vector3Perpendicular(v : Raylib::Vector3) : Raylib::Vector3
  fun vector3_length = Vector3Length(v : Raylib::Vector3) : LibC::Float
  fun vector3_length_sqr = Vector3LengthSqr(v : Raylib::Vector3) : LibC::Float
  fun vector3_dot_product = Vector3DotProduct(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : LibC::Float
  fun vector3_distance = Vector3Distance(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : LibC::Float
  fun vector3_distance_sqr = Vector3DistanceSqr(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : LibC::Float
  fun vector3_angle = Vector3Angle(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : LibC::Float
  fun vector3_negate = Vector3Negate(v : Raylib::Vector3) : Raylib::Vector3
  fun vector3_divide = Vector3Divide(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_normalize = Vector3Normalize(v : Raylib::Vector3) : Raylib::Vector3
  fun vector3_project = Vector3Project(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_reject = Vector3Reject(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_ortho_normalize = Vector3OrthoNormalize(v1 : Raylib::Vector3*, v2 : Raylib::Vector3*)
  fun vector3_transform = Vector3Transform(v : Raylib::Vector3, mat : Raylib::Matrix) : Raylib::Vector3
  fun vector3_rotate_by_quaternion = Vector3RotateByQuaternion(v : Raylib::Vector3, q : Raylib::Quaternion) : Raylib::Vector3
  fun vector3_rotate_by_axis_angle = Vector3RotateByAxisAngle(v : Raylib::Vector3, axis : Raylib::Vector3, angle : LibC::Float) : Raylib::Vector3
  fun vector3_move_towards = Vector3MoveTowards(v : Raylib::Vector3, target : Raylib::Vector3, max_distance : LibC::Float) : Raylib::Vector3
  fun vector3_lerp = Vector3Lerp(v1 : Raylib::Vector3, v2 : Raylib::Vector3, amount : LibC::Float) : Raylib::Vector3
  fun vector3_cubic_hermite = Vector3CubicHermite(v1 : Raylib::Vector3, tangent1 : Raylib::Vector3, v2 : Raylib::Vector3, tangent2 : Raylib::Vector3, amount : LibC::Float) : Raylib::Vector3
  fun vector3_reflect = Vector3Reflect(v : Raylib::Vector3, normal : Raylib::Vector3) : Raylib::Vector3
  fun vector3_min = Vector3Min(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_max = Vector3Max(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : Raylib::Vector3
  fun vector3_barycenter = Vector3Barycenter(p : Raylib::Vector3, a : Raylib::Vector3, b : Raylib::Vector3, c : Raylib::Vector3) : Raylib::Vector3
  fun vector3_unproject = Vector3Unproject(source : Raylib::Vector3, projection : Raylib::Matrix, view : Raylib::Matrix) : Raylib::Vector3
  fun vector3_to_float_v = Vector3ToFloatV(v : Raylib::Vector3) : Float3
  fun vector3_invert = Vector3Invert(v : Raylib::Vector3) : Raylib::Vector3
  fun vector3_clamp = Vector3Clamp(v : Raylib::Vector3, min : Raylib::Vector3, max : Raylib::Vector3) : Raylib::Vector3
  fun vector3_clamp_value = Vector3ClampValue(v : Raylib::Vector3, min : LibC::Float, max : LibC::Float) : Raylib::Vector3
  fun vector3_equals = Vector3Equals(v1 : Raylib::Vector3, v2 : Raylib::Vector3) : LibC::Int
  fun vector3_refract = Vector3Refract(v1 : Raylib::Vector3, v2 : Raylib::Vector3, r : LibC::Float) : Raylib::Vector3

  fun vector4_zero = Vector4Zero : Raylib::Vector4
  fun vector4_one = Vector4One : Raylib::Vector4
  fun vector4_add = Vector4Add(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_add_value = Vector4AddValue(v : Raylib::Vector4, add : LibC::Float) : Raylib::Vector4
  fun vector4_subtract = Vector4Subtract(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_subtract_value = Vector4SubtractValue(v : Raylib::Vector4, sub : LibC::Float) : Raylib::Vector4
  fun vector4_length = Vector4Length(v : Raylib::Vector4) : LibC::Float
  fun vector4_length_sqr = Vector4LengthSqr(v : Raylib::Vector4) : LibC::Float
  fun vector4_dot_product = Vector4DotProduct(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : LibC::Float
  fun vector4_distance = Vector4Distance(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : LibC::Float
  fun vector4_distance_sqr = Vector4DistanceSqr(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : LibC::Float
  fun vector4_scale = Vector4Scale(v : Raylib::Vector4, scale : LibC::Float) : Raylib::Vector4
  fun vector4_multiply = Vector4Multiply(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_negate = Vector4Negate(v : Raylib::Vector4) : Raylib::Vector4
  fun vector4_divide = Vector4Divide(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_normalize = Vector4Normalize(v : Raylib::Vector4) : Raylib::Vector4
  fun vector4_min = Vector4Min(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_max = Vector4Max(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : Raylib::Vector4
  fun vector4_lerp = Vector4Lerp(v1 : Raylib::Vector4, v2 : Raylib::Vector4, amount : LibC::Float) : Raylib::Vector4
  fun vector4_move_towards = Vector4MoveTowards(v : Raylib::Vector4, target : Raylib::Vector4, max_distance : LibC::Float) : Raylib::Vector4
  fun vector4_invert = Vector4Invert(v : Raylib::Vector4) : Raylib::Vector4
  fun vector4_equals = Vector4Equals(v1 : Raylib::Vector4, v2 : Raylib::Vector4) : LibC::Int

  fun matrix_determinant = MatrixDeterminant(mat : Raylib::Matrix) : LibC::Float
  fun matrix_trace = MatrixTrace(mat : Raylib::Matrix) : LibC::Float
  fun matrix_transpose = MatrixTranspose(mat : Raylib::Matrix) : Raylib::Matrix
  fun matrix_invert = MatrixInvert(mat : Raylib::Matrix) : Raylib::Matrix
  fun matrix_identity = MatrixIdentity : Raylib::Matrix
  fun matrix_add = MatrixAdd(left : Raylib::Matrix, right : Raylib::Matrix) : Raylib::Matrix
  fun matrix_subtract = MatrixSubtract(left : Raylib::Matrix, right : Raylib::Matrix) : Raylib::Matrix
  fun matrix_multiply = MatrixMultiply(left : Raylib::Matrix, right : Raylib::Matrix) : Raylib::Matrix
  fun matrix_multiply_value = MatrixMultiplyValue(left : Raylib::Matrix, value : LibC::Float) : Raylib::Matrix
  fun matrix_translate = MatrixTranslate(x : LibC::Float, y : LibC::Float, z : LibC::Float) : Raylib::Matrix
  fun matrix_rotate = MatrixRotate(axis : Raylib::Vector3, angle : LibC::Float) : Raylib::Matrix
  fun matrix_rotate_x = MatrixRotateX(angle : LibC::Float) : Raylib::Matrix
  fun matrix_rotate_y = MatrixRotateY(angle : LibC::Float) : Raylib::Matrix
  fun matrix_rotate_z = MatrixRotateZ(angle : LibC::Float) : Raylib::Matrix
  fun matrix_rotate_xyz = MatrixRotateXYZ(ang : Raylib::Vector3) : Raylib::Matrix
  fun matrix_rotate_zyx = MatrixRotateZYX(ang : Raylib::Vector3) : Raylib::Matrix
  fun matrix_scale = MatrixScale(x : LibC::Float, y : LibC::Float, z : LibC::Float) : Raylib::Matrix
  fun matrix_frustum = MatrixFrustum(left : LibC::Double, right : LibC::Double, bottom : LibC::Double, top : LibC::Double, near : LibC::Double, far : LibC::Double) : Raylib::Matrix
  fun matrix_perspective = MatrixPerspective(fovy : LibC::Double, aspect : LibC::Double, near : LibC::Double, far : LibC::Double) : Raylib::Matrix
  fun matrix_ortho = MatrixOrtho(left : LibC::Double, right : LibC::Double, bottom : LibC::Double, top : LibC::Double, near : LibC::Double, far : LibC::Double) : Raylib::Matrix
  fun matrix_look_at = MatrixLookAt(eye : Raylib::Vector3, target : Raylib::Vector3, up : Raylib::Vector3) : Raylib::Matrix
  fun matrix_to_float_v = MatrixToFloatV(mat : Raylib::Matrix) : Float16

  fun quaternion_add = QuaternionAdd(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_add_value = QuaternionAddValue(q : Raylib::Quaternion, add : LibC::Float) : Raylib::Quaternion
  fun quaternion_subtract = QuaternionSubtract(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_subtract_value = QuaternionSubtractValue(q : Raylib::Quaternion, sub : LibC::Float) : Raylib::Quaternion
  fun quaternion_identity = QuaternionIdentity : Raylib::Quaternion
  fun quaternion_length = QuaternionLength(q : Raylib::Quaternion) : LibC::Float
  fun quaternion_normalize = QuaternionNormalize(q : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_invert = QuaternionInvert(q : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_multiply = QuaternionMultiply(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_scale = QuaternionScale(q : Raylib::Quaternion, mul : LibC::Float) : Raylib::Quaternion
  fun quaternion_divide = QuaternionDivide(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion) : Raylib::Quaternion
  fun quaternion_lerp = QuaternionLerp(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion, amount : LibC::Float) : Raylib::Quaternion
  fun quaternion_nlerp = QuaternionNlerp(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion, amount : LibC::Float) : Raylib::Quaternion
  fun quaternion_slerp = QuaternionSlerp(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion, amount : LibC::Float) : Raylib::Quaternion
  fun quaternion_cubic_hermite_spline = QuaternionCubicHermiteSpline(q1 : Raylib::Quaternion, out_tangent1 : Raylib::Quaternion, q2 : Raylib::Quaternion, in_tangent2 : Raylib::Quaternion, t : LibC::Float) : Raylib::Quaternion
  fun quaternion_from_vector3_to_vector3 = QuaternionFromVector3ToVector3(from : Raylib::Vector3, to : Raylib::Vector3) : Raylib::Quaternion
  fun quaternion_from_matrix = QuaternionFromMatrix(mat : Raylib::Matrix) : Raylib::Quaternion
  fun quaternion_to_matrix = QuaternionToMatrix(q : Raylib::Quaternion) : Raylib::Matrix
  fun quaternion_from_axis_angle = QuaternionFromAxisAngle(axis : Raylib::Vector3, angle : LibC::Float) : Raylib::Quaternion
  fun quaternion_to_axis_angle = QuaternionToAxisAngle(q : Raylib::Quaternion, out_axis : Raylib::Vector3*, out_angle : LibC::Float*)
  fun quaternion_from_euler = QuaternionFromEuler(pitch : LibC::Float, yaw : LibC::Float, roll : LibC::Float) : Raylib::Quaternion
  fun quaternion_to_euler = QuaternionToEuler(q : Raylib::Quaternion) : Raylib::Vector3
  fun quaternion_transform = QuaternionTransform(q : Raylib::Quaternion, mat : Raylib::Matrix) : Raylib::Quaternion
  fun quaternion_equals = QuaternionEquals(q1 : Raylib::Quaternion, q2 : Raylib::Quaternion) : LibC::Int
  fun matrix_compose = MatrixCompose(translation : Raylib::Vector3, rotation : Raylib::Quaternion, scale : Raylib::Vector3) : Raylib::Matrix
  fun matrix_decompose = MatrixDecompose(mat : Raylib::Matrix, translation : Raylib::Vector3*, rotation : Raylib::Quaternion*, scale : Raylib::Vector3*)
end

struct Raylib::Vector2
  def self.zero : Raylib::Vector2
    Raymath.vector2_zero
  end

  def self.one : Raylib::Vector2
    Raymath.vector2_one
  end

  def self.unit_x : Raylib::Vector2
    Raylib::Vector2.new(x: 1, y: 0)
  end

  def self.unit_y : Raylib::Vector2
    Raylib::Vector2.new(x: 0, y: 1)
  end

  def self.zero_x : Raylib::Vector2
    Raylib::Vector2.new(x: 0, y: 1)
  end

  def self.zero_y : Raylib::Vector2
    Raylib::Vector2.new(x: 1, y: 0)
  end

  def add(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_add(self, v2)
  end

  def add_value(add : Number) : Raylib::Vector2
    Raymath.vector2_add_value(self, add.to_f32)
  end

  def subtract(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_subtract(self, v2)
  end

  def subtract_value(sub : Number) : Raylib::Vector2
    Raymath.vector2_subtract_value(self, sub.to_f32)
  end

  def length : LibC::Float
    Raymath.vector2_length(self)
  end

  def length_sqr : LibC::Float
    Raymath.vector2_length_sqr(self)
  end

  def dot_product(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_dot_product(self, v2)
  end

  def cross_product(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_cross_product(self, v2)
  end

  def distance(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_distance(self, v2)
  end

  def distance_sqr(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_distance_sqr(self, v2)
  end

  def angle(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_angle(self, v2)
  end

  def line_angle(v2 : Raylib::Vector2) : LibC::Float
    Raymath.vector2_line_angle(self, v2)
  end

  def scale(scale : Number) : Raylib::Vector2
    Raymath.vector2_scale(self, scale.to_f32)
  end

  def multiply(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_multiply(self, v2)
  end

  def negate : Raylib::Vector2
    Raymath.vector2_negate(self)
  end

  def divide(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_divide(self, v2)
  end

  def normalize : Raylib::Vector2
    Raymath.vector2_normalize(self)
  end

  def transform(mat : Raylib::Matrix) : Raylib::Vector2
    Raymath.vector2_transform(self, mat)
  end

  def lerp(v2 : Raylib::Vector2, amount : Number) : Raylib::Vector2
    Raymath.vector2_lerp(self, v2, amount.to_f32)
  end

  def reflect(normal : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_reflect(self, normal)
  end

  def min(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_min(self, v2)
  end

  def max(v2 : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_max(self, v2)
  end

  def rotate(angle : Number) : Raylib::Vector2
    Raymath.vector2_rotate(self, angle.to_f32)
  end

  def move_towards(target : Raylib::Vector2, max_distance : Number) : Raylib::Vector2
    Raymath.vector2_move_towards(self, target, max_distance.to_f32)
  end

  def invert : Raylib::Vector2
    Raymath.vector2_invert(self)
  end

  def clamp(min : Raylib::Vector2, max : Raylib::Vector2) : Raylib::Vector2
    Raymath.vector2_clamp(self, min, max)
  end

  def clamp_value(min : LibC::Float, max : LibC::Float) : Raylib::Vector2
    Raymath.vector2_clamp_value(self, min, max)
  end

  def equals?(v : Raylib::Vector2) : Bool
    Raymath.vector2_equals(self, v) != 0
  end

  def refract(normal : Raylib::Vector2, ratio : Number) : Raylib::Vector2
    Raymath.vector2_refract(self, normal, ratio.to_f32)
  end

  # Operators for convenience

  def +(other : self) : Raylib::Vector2
    self.add(other)
  end

  def +(other : Number) : Raylib::Vector2
    self.add_value(other)
  end

  def -(other : self) : Raylib::Vector2
    self.subtract(other)
  end

  def -(other : Number) : Raylib::Vector2
    self.subtract_value(other)
  end

  def *(other : self) : Raylib::Vector2
    self.multiply(other)
  end

  def *(other : Number) : Raylib::Vector2
    self.scale(other)
  end

  def /(other : self) : Raylib::Vector2
    self.divide(other)
  end

  def /(other : Number) : Raylib::Vector2
    self.scale((1/other).to_f32)
  end
end

struct Raylib::Vector3
  def self.zero : Raylib::Vector3
    Raymath.vector3_zero
  end

  def self.one : Raylib::Vector3
    Raymath.vector3_one
  end

  def self.unit_x : Raylib::Vector3
    Raylib::Vector3.new(x: 1, y: 0, z: 0)
  end

  def self.unit_y : Raylib::Vector3
    Raylib::Vector3.new(x: 0, y: 1, z: 0)
  end

  def self.unit_z : Raylib::Vector3
    Raylib::Vector3.new(x: 0, y: 0, z: 1)
  end

  def self.zero_x : Raylib::Vector3
    Raylib::Vector3.new(x: 0, y: 1, z: 1)
  end

  def self.zero_y : Raylib::Vector3
    Raylib::Vector3.new(x: 1, y: 0, z: 1)
  end

  def self.zero_z : Raylib::Vector3
    Raylib::Vector3.new(x: 1, y: 1, z: 0)
  end

  def add(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_add(self, v2)
  end

  def add_value(add : Number) : Raylib::Vector3
    Raymath.vector3_add_value(self, add.to_f32)
  end

  def subtract(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_subtract(self, v2)
  end

  def subtract_value(sub : Number) : Raylib::Vector3
    Raymath.vector3_subtract_value(self, sub.to_f32)
  end

  def scale(scalar : Number) : Raylib::Vector3
    Raymath.vector3_scale(self, scalar.to_f32)
  end

  def multiply(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_multiply(self, v2)
  end

  def cross_product(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_cross_product(self, v2)
  end

  def perpendicular : Raylib::Vector3
    Raymath.vector3_perpendicular(self)
  end

  def length : LibC::Float
    Raymath.vector3_length(self)
  end

  def length_sqr : LibC::Float
    Raymath.vector3_length_sqr(self)
  end

  def dot_product(v2 : Raylib::Vector3) : LibC::Float
    Raymath.vector3_dot_product(self, v2)
  end

  def distance(v2 : Raylib::Vector3) : LibC::Float
    Raymath.vector3_distance(self, v2)
  end

  def distance_sqr(v2 : Raylib::Vector3) : LibC::Float
    Raymath.vector3_distance_sqr(self, v2)
  end

  def angle(v2 : Raylib::Vector3) : LibC::Float
    Raymath.vector3_angle(self, v2)
  end

  def negate : Raylib::Vector3
    Raymath.vector3_negate(self)
  end

  def divide(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_divide(self, v2)
  end

  def normalize : Raylib::Vector3
    Raymath.vector3_normalize(self)
  end

  def project(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_project(self, v2)
  end

  def reject(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_reject(self, v2)
  end

  def transform(mat : Raylib::Matrix) : Raylib::Vector3
    Raymath.vector3_transform(self, mat)
  end

  def rotate_by_quaternion(q : Raylib::Quaternion) : Raylib::Vector3
    Raymath.vector3_rotate_by_quaternion(self, q)
  end

  def rotate_by_axis_angle(axis : Raylib::Vector3, angle : LibC::Float) : Raylib::Vector3
    Raymath.vector3_rotate_by_axis_angle(self, axis, angle)
  end

  def move_towards(target : Raylib::Vector3, max_distance : Number) : Raylib::Vector3
    Raymath.vector3_move_towards(self, target, max_distance.to_f32)
  end

  def lerp(v2 : Raylib::Vector3, amount : Number) : Raylib::Vector3
    Raymath.vector3_lerp(self, v2, amount.to_f32)
  end

  def cubic_hermite(tangent1 : Raylib::Vector3, v2 : Raylib::Vector3, tangent2 : Raylib::Vector3, amount : Number) : Raylib::Vector3
    Raymath.vector3_cubic_hermite(self, tangent1, v2, tangent2, amount.to_f32)
  end

  def reflect(normal : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_reflect(self, normal)
  end

  def min(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_min(self, v2)
  end

  def max(v2 : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_max(self, v2)
  end

  def barycenter(a : Raylib::Vector3, b : Raylib::Vector3, c : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_barycenter(self, a, b, c)
  end

  def unproject(projection : Raylib::Matrix, view : Raylib::Matrix) : Raylib::Vector3
    Raymath.vector3_unproject(self, projection, view)
  end

  def to_float_v : Raymath::Float3
    Raymath.vector3_to_float_v(self)
  end

  def invert : Raylib::Vector3
    Raymath.vector3_invert(self)
  end

  def clamp(min : Raylib::Vector3, max : Raylib::Vector3) : Raylib::Vector3
    Raymath.vector3_clamp(self, min, max)
  end

  def clamp_value(min : LibC::Float, max : LibC::Float) : Raylib::Vector3
    Raymath.vector3_clamp_value(self, min, max)
  end

  def equals?(v : Raylib::Vector3) : Bool
    Raymath.vector3_equals(self, v) != 0
  end

  def refract(v2 : Raylib::Vector3, r : LibC::Float) : Raylib::Vector3
    Raymath.vector3_refract(self, v2, r)
  end

  # Operators for convenience

  def +(other : self) : Raylib::Vector3
    self.add(other)
  end

  def +(other : Number) : Raylib::Vector3
    self.add_value(other)
  end

  def -(other : self) : Raylib::Vector3
    self.subtract(other)
  end

  def -(other : Number) : Raylib::Vector3
    self.subtract_value(other)
  end

  def *(other : self) : Raylib::Vector3
    self.multiply(other)
  end

  def *(other : Number) : Raylib::Vector3
    self.scale(other)
  end

  def /(other : self) : Raylib::Vector3
    self.divide(other)
  end

  def /(other : Number) : Raylib::Vector3
    self.scale((1/other).to_f32)
  end
end

struct Raylib::Matrix
  def determinant : LibC::Float
    Raymath.matrix_determinant(self)
  end

  def trace : LibC::Float
    Raymath.matrix_trace(self)
  end

  def transpose : Raylib::Matrix
    Raymath.matrix_transpose(self)
  end

  def invert : Raylib::Matrix
    Raymath.matrix_invert(self)
  end

  def self.identity : Raylib::Matrix
    Raymath.matrix_identity
  end

  def add(right : Raylib::Matrix) : Raylib::Matrix
    Raymath.matrix_add(self, right)
  end

  def subtract(right : Raylib::Matrix) : Raylib::Matrix
    Raymath.matrix_subtract(self, right)
  end

  def multiply(right : Raylib::Matrix) : Raylib::Matrix
    Raymath.matrix_multiply(self, right)
  end

  def multiply(value : Number) : Raylib::Matrix
    Raymath.matrix_multiply_value(self, value.to_f32)
  end

  def self.translate(x : Number, y : Number, z : Number) : Raylib::Matrix
    Raymath.matrix_translate(x.to_f32, y.to_f32, z.to_f32)
  end

  def self.rotate(axis : Raylib::Vector3, angle : Number) : Raylib::Matrix
    Raymath.matrix_rotate(axis, angle.to_f32)
  end

  def self.rotate_x(angle : Number) : Raylib::Matrix
    Raymath.matrix_rotate_x(angle.to_f32)
  end

  def self.rotate_y(angle : Number) : Raylib::Matrix
    Raymath.matrix_rotate_y(angle.to_f32)
  end

  def self.rotate_z(angle : Number) : Raylib::Matrix
    Raymath.matrix_rotate_z(angle.to_f32)
  end

  def self.rotate_xyz(ang : Raylib::Vector3) : Raylib::Matrix
    Raymath.matrix_rotate_xyz(ang)
  end

  def self.rotate_zyx(ang : Raylib::Vector3) : Raylib::Matrix
    Raymath.matrix_rotate_zyx(ang)
  end

  def self.scale(x : Number, y : Number, z : Number) : Raylib::Matrix
    Raymath.matrix_scale(x.to_f32, y.to_f32, z.to_f32)
  end

  def self.frustum(left : Number, right : Number, bottom : Number, top : Number, near : Number, far : Number) : Raylib::Matrix
    Raymath.matrix_frustum(left.to_f64, right.to_f64, bottom.to_f64, top.to_f64, near.to_f64, far.to_f64)
  end

  def self.perspective(fovy : Number, aspect : Number, near : Number, far : Number) : Raylib::Matrix
    Raymath.matrix_perspective(fovy.to_f64, aspect.to_f64, near.to_f64, far.to_f64)
  end

  def self.ortho(left : Number, right : Number, bottom : Number, top : Number, near : Number, far : Number) : Raylib::Matrix
    Raymath.matrix_ortho(left.to_f64, right.to_f64, bottom.to_f64, top.to_f64, near.to_f64, far.to_f64)
  end

  def self.look_at(eye : Raylib::Vector3, target : Raylib::Vector3, up : Raylib::Vector3) : Raylib::Matrix
    Raymath.matrix_look_at(eye, target, up)
  end

  def to_float_v : Raymath::Float16
    Raymath.matrix_to_float_v(self)
  end

  def self.compose(translation : Raylib::Vector3, rotation : Raylib::Quaternion, scale : Raylib::Vector3) : Raylib::Matrix
    Raymath.matrix_compose(translation, rotation, scale)
  end

  def decompose(translation : Raylib::Vector3*, rotation : Raylib::Quaternion*, scale : Raylib::Vector3*)
    Raymath.matrix_decompose(self, translation, rotation, scale)
  end

  # Operators for convenience

  def +(other : self) : Raylib::Matrix
    self.add(other)
  end

  def -(other : self) : Raylib::Matrix
    self.subtract(other)
  end

  def *(other : self) : Raylib::Matrix
    self.multiply(other)
  end

  def *(other : Number) : Raylib::Matrix
    self.multiply(other)
  end
end

struct Raylib::Quaternion
  def add(q2 : Raylib::Quaternion) : Raylib::Quaternion
    Raymath.quaternion_add(self, q2)
  end

  def add_value(add : Number) : Raylib::Quaternion
    Raymath.quaternion_add_value(self, add.to_f32)
  end

  def subtract(q2 : Raylib::Quaternion) : Raylib::Quaternion
    Raymath.quaternion_subtract(self, q2)
  end

  def subtract_value(sub : Number) : Raylib::Quaternion
    Raymath.quaternion_subtract_value(self, sub.to_f32)
  end

  def self.identity : Raylib::Quaternion
    Raymath.quaternion_identity
  end

  def length : LibC::Float
    Raymath.quaternion_length(self)
  end

  def normalize : Raylib::Quaternion
    Raymath.quaternion_normalize(self)
  end

  def invert : Raylib::Quaternion
    Raymath.quaternion_invert(self)
  end

  def multiply(q2 : Raylib::Quaternion) : Raylib::Quaternion
    Raymath.quaternion_multiply(self, q2)
  end

  def scale(mul : Number) : Raylib::Quaternion
    Raymath.quaternion_scale(self, mul.to_f32)
  end

  def divide(q2 : Raylib::Quaternion) : Raylib::Quaternion
    Raymath.quaternion_divide(self, q2)
  end

  def lerp(q2 : Raylib::Quaternion, amount : Number) : Raylib::Quaternion
    Raymath.quaternion_lerp(self, q2, amount.to_f32)
  end

  def nlerp(q2 : Raylib::Quaternion, amount : Number) : Raylib::Quaternion
    Raymath.quaternion_nlerp(self, q2, amount.to_f32)
  end

  def slerp(q2 : Raylib::Quaternion, amount : Number) : Raylib::Quaternion
    Raymath.quaternion_slerp(self, q2, amount.to_f32)
  end

  def cubic_hermite(out_tangent : Raylib::Quaternion, q2 : Raylib::Quaternion, in_tangent : Raylib::Quaternion, amount : Number) : Raylib::Quaternion
    Raymath.quaternion_cubic_hermite_spline(self, out_tangent, q2, in_tangent, amount.to_f32)
  end

  def self.from_vector3_to_vector3(from : Raylib::Vector3, to : Raylib::Vector3) : Raylib::Quaternion
    Raymath.quaternion_from_vector3_to_vector3(from, to)
  end

  def self.from_matrix(mat : Raylib::Matrix) : Raylib::Quaternion
    Raymath.quaternion_from_matrix(mat)
  end

  def to_matrix : Raylib::Matrix
    Raymath.quaternion_to_matrix(self)
  end

  def self.from_axis_angle(axis : Raylib::Vector3, angle : Number) : Raylib::Quaternion
    Raymath.quaternion_from_axis_angle(axis, angle.to_f32)
  end

  def to_axis_angle(out_axis : Raylib::Vector3*, out_angle : LibC::Float*)
    Raymath.quaternion_to_axis_angle(self, out_axis, out_angle)
  end

  def self.from_euler(pitch : Number, yaw : Number, roll : Number) : Raylib::Quaternion
    Raymath.quaternion_from_euler(pitch.to_f32, yaw.to_f32, roll.to_f32)
  end

  def to_euler : Raylib::Vector3
    Raymath.quaternion_to_euler(self)
  end

  def transform(mat : Raylib::Matrix) : Raylib::Quaternion
    Raymath.quaternion_transform(self, mat)
  end

  def equals?(q2 : Raylib::Quaternion) : Bool
    Raymath.quaternion_equals(self, q2) != 0
  end

  # Operators for convenience

  def +(other : self) : Raylib::Quaternion
    self.add(other)
  end

  def +(other : Number) : Raylib::Quaternion
    self.add_value(other)
  end

  def -(other : self) : Raylib::Quaternion
    self.subtract(other)
  end

  def -(other : Number) : Raylib::Quaternion
    self.subtract_value(other)
  end

  def *(other : self) : Raylib::Quaternion
    self.multiply(other)
  end

  def *(other : Number) : Raylib::Quaternion
    self.scale(other)
  end

  def /(other : self) : Raylib::Quaternion
    self.divide(other)
  end

  def /(other : Number) : Raylib::Quaternion
    self.scale((1/other).to_f32)
  end
end
