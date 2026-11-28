/* From RuyiAI-Stack/tilelang-riscv b590f78, wrapper.py. See TileLang-LICENSE. */
#include <stdint.h>

static float tilelang_riscv_pow2_i32(int exp) {
  float value = 1.0f;
  if (exp >= 0) {
    for (int i = 0; i < exp; ++i) value *= 2.0f;
  } else {
    for (int i = 0; i < -exp; ++i) value *= 0.5f;
  }
  return value;
}

static float tilelang_riscv_decode_e4m3(uint8_t raw, int bias, int fnuz) {
  if (fnuz ? raw == 0x80 : (raw & 0x7f) == 0x7f) return __builtin_nanf("");
  if ((raw & 0x7f) == 0) return (raw & 0x80) ? -0.0f : 0.0f;
  int sign = (raw & 0x80) ? -1 : 1;
  int exp = (raw >> 3) & 0x0f;
  int mant = raw & 0x07;
  float value;
  if (exp == 0) {
    value = ((float)mant / 8.0f) * tilelang_riscv_pow2_i32(1 - bias);
  } else {
    value = (1.0f + (float)mant / 8.0f) * tilelang_riscv_pow2_i32(exp - bias);
  }
  return sign < 0 ? -value : value;
}

static uint8_t tilelang_riscv_encode_e4m3(float value, int bias, int fnuz) {
  uint8_t sign = __builtin_signbit(value) ? 0x80 : 0;
  if (!(value == value)) return fnuz ? 0x80 : (sign | 0x7f);
  float magnitude = __builtin_fabsf(value);
  uint8_t max_code = fnuz ? 0x7f : 0x7e;
  float max_value = tilelang_riscv_decode_e4m3(max_code, bias, fnuz);
  if (magnitude >= max_value) return sign | max_code;
  float best_diff = magnitude;
  uint8_t best = 0;
  for (int code = 1; code <= max_code; ++code) {
    float decoded = tilelang_riscv_decode_e4m3((uint8_t)code, bias, fnuz);
    float diff = decoded - magnitude;
    if (diff < 0.0f) diff = -diff;
    if (diff < best_diff || (diff == best_diff && (code & 1) == 0 && (best & 1) != 0)) {
      best_diff = diff;
      best = (uint8_t)code;
    }
  }
  return (fnuz && best == 0) ? 0 : (sign | best);
}

float tilelang_riscv_f8e4m3fnuz_to_f32(uint8_t raw) {
  return tilelang_riscv_decode_e4m3(raw, 8, 1);
}

uint8_t tilelang_riscv_f32_to_f8e4m3fnuz(float value) {
  return tilelang_riscv_encode_e4m3(value, 8, 1);
}

float tilelang_riscv_f8e4m3fn_to_f32(uint8_t raw) {
  return tilelang_riscv_decode_e4m3(raw, 7, 0);
}

uint8_t tilelang_riscv_f32_to_f8e4m3fn(float value) {
  return tilelang_riscv_encode_e4m3(value, 7, 0);
}

#include <stdint.h>

float tilelang_riscv_f4e2m1fn_to_f32(uint8_t raw) {
  raw &= 0x0f;
  float sign = (raw & 0x08) ? -1.0f : 1.0f;
  int exp = (raw >> 1) & 0x03;
  int mant = raw & 0x01;
  float value = 0.0f;
  if (exp == 0) {
    value = 0.5f * (float)mant;
  } else {
    float pow2 = exp == 1 ? 1.0f : (exp == 2 ? 2.0f : 4.0f);
    value = (1.0f + 0.5f * (float)mant) * pow2;
  }
  return sign * value;
}

uint8_t tilelang_riscv_f32_to_f4e2m1fn(float value) {
  float best_diff = 3.4028234663852886e38f;
  uint8_t best = 0;
  for (int code = 0; code < 16; ++code) {
    float decoded = tilelang_riscv_f4e2m1fn_to_f32((uint8_t)code);
    float diff = decoded - value;
    if (diff < 0.0f) diff = -diff;
    if (diff < best_diff || (diff == best_diff && (code & 1) == 0 && (best & 1) != 0)) {
      best_diff = diff;
      best = (uint8_t)code;
    }
  }
  return best;
}

