import 'package:dart_quickjs/dart_quickjs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late JsRuntime runtime;

  setUp(
    () => runtime = JsRuntime(
      memoryLimit: 4 * 1024 * 1024,
      maxStackSize: 64 * 1024,
    ),
  );
  tearDown(() => runtime.dispose());

  test('converts values and calls functions across the FFI boundary', () {
    expect(runtime.eval('21 * 2'), 42);
    expect(runtime.eval('1.25 + 0.5'), 1.75);
    expect(runtime.eval('true'), true);
    expect(runtime.eval('null'), null);
    expect(runtime.eval('({name: "主播", ids: [1, 2, 3]})'), {
      'name': '主播',
      'ids': [1, 2, 3],
    });
    final fn = runtime.evalFunction('(function(a, b) { return a + b; })');
    expect(runtime.call(fn, [20, 22]), 42);
    fn.dispose();
  });

  test('evaluates non-ASCII JavaScript using UTF-8 byte lengths', () {
    expect(runtime.eval('"中文弹幕"'), '中文弹幕');
    final fn = runtime.evalFunction('(function() { return "直播"; })');
    expect(runtime.call(fn), '直播');
    fn.dispose();
  });

  test('keeps converted arguments alive through native calls', () {
    final identity = runtime.evalFunction(
      '(function(value) { return value; })',
    );
    for (final value in <dynamic>[
      null,
      true,
      false,
      42,
      -3,
      1.25,
      '中文参数',
      [1, false, '直播'],
      {'enabled': true, 'count': 42, 'title': '主播'},
    ]) {
      expect(runtime.call(identity, [value]), value);
    }
    identity.dispose();
  });

  test('reports script errors and releases a runtime safely', () {
    expect(
      () => runtime.eval('throw new Error("signature failed")'),
      throwsA(isA<JsException>()),
    );
    expect(runtime.eval('6 * 7'), 42);
    runtime.dispose();
    runtime.dispose();
    expect(() => runtime.eval('1'), throwsA(isA<JsRuntimeDisposedException>()));
  });

  test('enforces the configured native memory and stack limits', () {
    expect(
      () => runtime.eval('new Array(4 * 1024 * 1024).fill(1)'),
      throwsA(isA<JsException>()),
    );
    expect(
      () => runtime.eval(
        '(function recurse(n) { return n ? recurse(n - 1) : 0; })(10000)',
      ),
      throwsA(isA<JsException>()),
    );
    expect(runtime.eval('6 * 7'), 42);
  });
}
