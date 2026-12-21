// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// SharedOptions=--enable-experiment=static-extensions

import 'dart:developer';
import '../../../../pkg/vm_service/test/common/test_helper.dart';

class C<X> {
  final X v;
  const C._(this.v);
}

extension type const ET._(int v) {}

extension ExtC<T> on C<T> {
  const factory(T v) = C._;
  const factory named(T v) = C._;
  const factory redirecting(T v) = C.named;
}

extension ExtET on ET {
  const factory(int v) = ET._;
  const factory named(int v) = ET.new;
}

const c1 = C.named(1);
const c2 = C<String>("2");
const et3 = ET.named(3);

void testeeMain() {
  debugger();
}

Future<void> main([args = const <String>[]]) =>
    startServiceTest(testeeConcurrent: testeeMain);
