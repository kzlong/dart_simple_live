// Copyright (c) 2024, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// Adapted from upstream generated bindings for explicit dynamic library loading.
// Generated QuickJS-ng FFI bindings.

// ignore_for_file: non_constant_identifier_names, camel_case_types

library;

import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:ffi/ffi.dart';

final ffi.DynamicLibrary _library = _openLibrary();

ffi.DynamicLibrary _openLibrary() {
  final overridePath = Platform.environment['DART_QUICKJS_LIBRARY_PATH'];
  if (overridePath != null && overridePath.isNotEmpty) {
    return ffi.DynamicLibrary.open(overridePath);
  }
  if (Platform.isAndroid || Platform.isLinux) {
    return ffi.DynamicLibrary.open('libdart_quickjs.so');
  }
  if (Platform.isWindows) {
    return ffi.DynamicLibrary.open('dart_quickjs.dll');
  }
  if (Platform.isMacOS) {
    return ffi.DynamicLibrary.open('libdart_quickjs.dylib');
  }
  throw UnsupportedError(
    'QuickJS legacy has no native library for this platform',
  );
}

// Opaque types for QuickJS structures
final class JSRuntime extends ffi.Opaque {}

final class JSContext extends ffi.Opaque {}

/// JSValue structure for non-NaN-boxing mode (64-bit systems and ARM32 with JS_NAN_BOXING=0)
/// Layout: 8 bytes union + 8 bytes tag = 16 bytes total
///
/// The union contains:
/// - int32 (4 bytes, for integers)
/// - double (8 bytes, for float64)
/// - ptr (4 or 8 bytes depending on platform)
///
/// We access it as a single 64-bit value and extract what we need.
final class JSValue extends ffi.Struct {
  /// The union value - stores int32, float64, or ptr depending on tag
  /// For int32 values: only lower 32 bits are valid
  /// For float64 values: all 64 bits represent the double
  @ffi.Int64()
  external int u;

  /// The tag indicating the type of value stored
  @ffi.Int64()
  external int tag;
}

// ============================================================
// Runtime functions
// ============================================================

final JS_NewRuntime = _library
    .lookupFunction<
      ffi.Pointer<JSRuntime> Function(),
      ffi.Pointer<JSRuntime> Function()
    >('JS_NewRuntime');

final JS_FreeRuntime = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSRuntime>),
      void Function(ffi.Pointer<JSRuntime>)
    >('JS_FreeRuntime');

final JS_SetMemoryLimit = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSRuntime>, ffi.Size),
      void Function(ffi.Pointer<JSRuntime>, int)
    >('JS_SetMemoryLimit');

final JS_SetMaxStackSize = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSRuntime>, ffi.Size),
      void Function(ffi.Pointer<JSRuntime>, int)
    >('JS_SetMaxStackSize');

final JS_RunGC = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSRuntime>),
      void Function(ffi.Pointer<JSRuntime>)
    >('JS_RunGC');

// ============================================================
// Context functions
// ============================================================

final JS_NewContext = _library
    .lookupFunction<
      ffi.Pointer<JSContext> Function(ffi.Pointer<JSRuntime>),
      ffi.Pointer<JSContext> Function(ffi.Pointer<JSRuntime>)
    >('JS_NewContext');

final JS_FreeContext = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSContext>),
      void Function(ffi.Pointer<JSContext>)
    >('JS_FreeContext');

final JS_GetRuntime = _library
    .lookupFunction<
      ffi.Pointer<JSRuntime> Function(ffi.Pointer<JSContext>),
      ffi.Pointer<JSRuntime> Function(ffi.Pointer<JSContext>)
    >('JS_GetRuntime');

final JS_GetGlobalObject = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>),
      JSValue Function(ffi.Pointer<JSContext>)
    >('JS_GetGlobalObject');

// ============================================================
// Evaluation functions
// ============================================================

final JS_Eval = _library
    .lookupFunction<
      JSValue Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<Utf8>,
        ffi.Size,
        ffi.Pointer<Utf8>,
        ffi.Int32,
      ),
      JSValue Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<Utf8>,
        int,
        ffi.Pointer<Utf8>,
        int,
      )
    >('JS_Eval');

// ============================================================
// Value functions
// ============================================================

final JS_FreeValue = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSContext>, JSValue),
      void Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_FreeValue');

final JS_DupValue = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, JSValue),
      JSValue Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_DupValue');

// ============================================================
// Type conversion functions
// ============================================================

final JS_ToCStringLen2 = _library
    .lookupFunction<
      ffi.Pointer<Utf8> Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Size>,
        JSValue,
        ffi.Bool,
      ),
      ffi.Pointer<Utf8> Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Size>,
        JSValue,
        bool,
      )
    >('JS_ToCStringLen2');

final JS_FreeCString = _library
    .lookupFunction<
      ffi.Void Function(ffi.Pointer<JSContext>, ffi.Pointer<Utf8>),
      void Function(ffi.Pointer<JSContext>, ffi.Pointer<Utf8>)
    >('JS_FreeCString');

final JS_ToBool = _library
    .lookupFunction<
      ffi.Int32 Function(ffi.Pointer<JSContext>, JSValue),
      int Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_ToBool');

final JS_ToInt32 = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Int32>,
        JSValue,
      ),
      int Function(ffi.Pointer<JSContext>, ffi.Pointer<ffi.Int32>, JSValue)
    >('JS_ToInt32');

final JS_ToInt64 = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Int64>,
        JSValue,
      ),
      int Function(ffi.Pointer<JSContext>, ffi.Pointer<ffi.Int64>, JSValue)
    >('JS_ToInt64');

final JS_ToFloat64 = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Double>,
        JSValue,
      ),
      int Function(ffi.Pointer<JSContext>, ffi.Pointer<ffi.Double>, JSValue)
    >('JS_ToFloat64');

final JS_ToBigInt64 = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<ffi.Int64>,
        JSValue,
      ),
      int Function(ffi.Pointer<JSContext>, ffi.Pointer<ffi.Int64>, JSValue)
    >('JS_ToBigInt64');

// ============================================================
// Value creation functions
// ============================================================

final JS_NewStringLen = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, ffi.Pointer<Utf8>, ffi.Size),
      JSValue Function(ffi.Pointer<JSContext>, ffi.Pointer<Utf8>, int)
    >('JS_NewStringLen');

final JS_NewBigInt64 = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, ffi.Int64),
      JSValue Function(ffi.Pointer<JSContext>, int)
    >('JS_NewBigInt64');

final JS_ToString = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, JSValue),
      JSValue Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_ToString');

// ============================================================
// Object functions
// ============================================================

final JS_NewObject = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>),
      JSValue Function(ffi.Pointer<JSContext>)
    >('JS_NewObject');

final JS_NewArray = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>),
      JSValue Function(ffi.Pointer<JSContext>)
    >('JS_NewArray');

final JS_GetPropertyStr = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, JSValue, ffi.Pointer<Utf8>),
      JSValue Function(ffi.Pointer<JSContext>, JSValue, ffi.Pointer<Utf8>)
    >('JS_GetPropertyStr');

final JS_GetPropertyUint32 = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, JSValue, ffi.Uint32),
      JSValue Function(ffi.Pointer<JSContext>, JSValue, int)
    >('JS_GetPropertyUint32');

final JS_SetPropertyStr = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        JSValue,
        ffi.Pointer<Utf8>,
        JSValue,
      ),
      int Function(ffi.Pointer<JSContext>, JSValue, ffi.Pointer<Utf8>, JSValue)
    >('JS_SetPropertyStr');

final JS_SetPropertyUint32 = _library
    .lookupFunction<
      ffi.Int32 Function(ffi.Pointer<JSContext>, JSValue, ffi.Uint32, JSValue),
      int Function(ffi.Pointer<JSContext>, JSValue, int, JSValue)
    >('JS_SetPropertyUint32');

final JS_GetLength = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSContext>,
        JSValue,
        ffi.Pointer<ffi.Int64>,
      ),
      int Function(ffi.Pointer<JSContext>, JSValue, ffi.Pointer<ffi.Int64>)
    >('JS_GetLength');

// ============================================================
// Function calling
// ============================================================

final JS_Call = _library
    .lookupFunction<
      JSValue Function(
        ffi.Pointer<JSContext>,
        JSValue,
        JSValue,
        ffi.Int32,
        ffi.Pointer<JSValue>,
      ),
      JSValue Function(
        ffi.Pointer<JSContext>,
        JSValue,
        JSValue,
        int,
        ffi.Pointer<JSValue>,
      )
    >('JS_Call');

// ============================================================
// Exception handling
// ============================================================

final JS_GetException = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>),
      JSValue Function(ffi.Pointer<JSContext>)
    >('JS_GetException');

final JS_HasException = _library
    .lookupFunction<
      ffi.Bool Function(ffi.Pointer<JSContext>),
      bool Function(ffi.Pointer<JSContext>)
    >('JS_HasException');

final JS_IsError = _library
    .lookupFunction<
      ffi.Bool Function(ffi.Pointer<JSContext>, JSValue),
      bool Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_IsError');

// ============================================================
// Type checking functions
// ============================================================

final JS_IsFunction = _library
    .lookupFunction<
      ffi.Bool Function(ffi.Pointer<JSContext>, JSValue),
      bool Function(ffi.Pointer<JSContext>, JSValue)
    >('JS_IsFunction');

final JS_IsArray = _library
    .lookupFunction<ffi.Bool Function(JSValue), bool Function(JSValue)>(
      'JS_IsArray',
    );

// ============================================================
// JSON functions
// ============================================================

final JS_ParseJSON = _library
    .lookupFunction<
      JSValue Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<Utf8>,
        ffi.Size,
        ffi.Pointer<Utf8>,
      ),
      JSValue Function(
        ffi.Pointer<JSContext>,
        ffi.Pointer<Utf8>,
        int,
        ffi.Pointer<Utf8>,
      )
    >('JS_ParseJSON');

final JS_JSONStringify = _library
    .lookupFunction<
      JSValue Function(ffi.Pointer<JSContext>, JSValue, JSValue, JSValue),
      JSValue Function(ffi.Pointer<JSContext>, JSValue, JSValue, JSValue)
    >('JS_JSONStringify');

// ============================================================
// Promise/Job functions
// ============================================================

final JS_IsJobPending = _library
    .lookupFunction<
      ffi.Bool Function(ffi.Pointer<JSRuntime>),
      bool Function(ffi.Pointer<JSRuntime>)
    >('JS_IsJobPending');

final JS_ExecutePendingJob = _library
    .lookupFunction<
      ffi.Int32 Function(
        ffi.Pointer<JSRuntime>,
        ffi.Pointer<ffi.Pointer<JSContext>>,
      ),
      int Function(ffi.Pointer<JSRuntime>, ffi.Pointer<ffi.Pointer<JSContext>>)
    >('JS_ExecutePendingJob');

// ============================================================
// JS Tag constants
// ============================================================

/// JS_TAG values for checking value types
class JsTag {
  // Tags with reference count (negative values)
  static const int bigInt = -9;
  static const int symbol = -8;
  static const int string = -7;
  static const int module = -3;
  static const int functionBytecode = -2;
  static const int object = -1;

  // Tags without reference count (non-negative values)
  static const int int_ = 0;
  static const int bool_ = 1;
  static const int null_ = 2;
  static const int undefined = 3;
  static const int uninitialized = 4;
  static const int catchOffset = 5;
  static const int exception = 6;
  static const int shortBigInt = 7;
  static const int float64 = 8;
}

/// JS_EVAL flags
class JsEvalFlags {
  static const int typeGlobal = 0;
  static const int typeModule = 1;
}

/// Extension methods for JSValue
extension JSValueExtension on JSValue {
  /// Checks if this value is an exception
  bool get isException => tag == JsTag.exception;

  /// Checks if this value is undefined
  bool get isUndefined => tag == JsTag.undefined;

  /// Checks if this value is null
  bool get isNull => tag == JsTag.null_;

  /// Checks if this value is a number
  bool get isNumber => tag == JsTag.int_ || tag == JsTag.float64;

  /// Checks if this value is a string
  bool get isString => tag == JsTag.string;

  /// Checks if this value is a boolean
  bool get isBool => tag == JsTag.bool_;

  /// Checks if this value is an object
  bool get isObject => tag == JsTag.object;

  /// Checks if this value is a BigInt
  bool get isBigInt => tag == JsTag.bigInt;

  /// Checks if this value has reference count (needs to be freed)
  bool get hasRefCount => tag < 0;

  /// Gets the integer value (for int tag)
  /// In non-NaN-boxing mode, int32 is stored in the lower 32 bits of the union
  int get intValue {
    // Extract lower 32 bits as signed int32
    return (u & 0xFFFFFFFF).toSigned(32);
  }

  /// Gets the boolean value (for bool tag)
  bool get boolValue => (u & 0xFFFFFFFF) != 0;

  /// Gets the float value (for float64 tag)
  double get floatValue {
    // The float64 value is stored as bits in u
    final bytes = u.toUnsigned(64);
    final byteData = ffi.sizeOf<ffi.Double>() == 8
        ? (calloc<ffi.Uint64>()..value = bytes)
        : null;
    if (byteData != null) {
      final result = byteData.cast<ffi.Double>().value;
      calloc.free(byteData);
      return result;
    }
    return u.toDouble();
  }
}
