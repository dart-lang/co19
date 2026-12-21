// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Invocations of redirecting factory constructors defined in
/// extensions (including const invocations) are evaluated by evaluating an
/// invocation of the underlying redirectee, with type arguments as provided by
/// type inference, and term arguments as taken from the declaration of the
/// enclosing constructor as usual.
///
/// @description Check that constant redirecting factory constructors declared
/// in an extension can be invoked in the expression evaluation and that the
/// resulting values are canonicalized.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import 'package:vm_service/vm_service.dart';

import '../../../../pkg/vm_service/test/common/service_test_common.dart';
import '../Utils/expect.dart';
import 'static_extensions_t09_lib.dart' as testee_lib;

Future<void> check(
  VmService service,
  IsolateRef isolateRef,
  String expected,
  String expression,
) async {
  final response = await service.evaluateInFrame(isolateRef.id!, 0, expression);
  Expect.isTrue(response is InstanceRef, '$expression: $response');
  Expect.equals(expected, (response as InstanceRef).valueAsString, expression);
}

void main([args = const <String>[]]) =>
    IsolateTestHarness('static_extensions_t09_lib.dart', args)
        .hasStoppedAtBreakpoint()
        // Invocations via the name of the on-declaration.
        .addCustomTest((VmService service, IsolateRef isolateRef) async {
          await check(service, isolateRef, '1', '(const C(1)).v');
          await check(service, isolateRef, '2', '(const C.named(2)).v');
          await check(service, isolateRef, '3', '(const C.redirecting(3)).v');
          await check(
            service,
            isolateRef,
            'true',
            'const C.named("x") is C<String>',
          );
          await check(service, isolateRef, 'true', 'identical(c1, const C(1))');
          await check(
            service,
            isolateRef,
            'true',
            'identical(c1, const C.named(1))',
          );
          await check(
            service,
            isolateRef,
            'true',
            'identical(c1, const C.redirecting(1))',
          );
          await check(
            service,
            isolateRef,
            'true',
            'identical(c2, const C<String>.named("2"))',
          );
          await check(
            service,
            isolateRef,
            'false',
            'identical(c2, const C<Object>.named("2"))',
          );
          await check(
            service,
            isolateRef,
            'false',
            'identical(C.named(1), C.named(1))',
          );
          await check(
            service,
            isolateRef,
            'true',
            'identical(c1, (const [C(1)])[0])',
          );
        })
        // Invocations via the name of the extension.
        .addCustomTest((VmService service, IsolateRef isolateRef) async {
          await check(service, isolateRef, '1', '(const ExtC(1)).v');
          await check(service, isolateRef, '2', '(const ExtC.named(2)).v');
          await check(
            service,
            isolateRef,
            'true',
            'identical(c1, const ExtC.redirecting(1))',
          );
          await check(
            service,
            isolateRef,
            'true',
            'identical(c2, const ExtC<String>("2"))',
          );
          await check(
            service,
            isolateRef,
            'false',
            'identical(c2, const ExtC<Object>("2"))',
          );
        })
        // Extension type as an on-declaration.
        .addCustomTest((VmService service, IsolateRef isolateRef) async {
          await check(service, isolateRef, '1', '(const ET(1)).v');
          await check(service, isolateRef, '2', '(const ExtET.named(2)).v');
          await check(service, isolateRef, 'true', 'et3 == const ET(3)');
          await check(service, isolateRef, 'true', 'et3 == const ExtET(3)');
          await check(service, isolateRef, 'true', 'const ET.named(3) is int');
        })
        .run(
          pauseOnExit: true,
          extraArgs: ['--enable-experiment=static-extensions'],
          testeeMain: testee_lib.main,
        );
