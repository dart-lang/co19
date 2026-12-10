// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A factory declared in an extension may be redirecting, and may
/// itself be the target of redirection subject to the usual constraints.
///
/// @description Checks that a constant redirecting factory constructor declared
/// in a class, an extension type or an extension may redirect to a constant
/// redirecting factory constructor declared in an extension, and that the
/// corresponding constant invocations are identical.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {
  final Object? v;
  const C._(this.v);
  const factory C.r1(X v) = C<X>.c;
  const factory C.r2(X v) = C.c;
  const factory C.r3(X v) = ExtC1<X>.c;
  const factory C.r4(X v) = C<X>.new;
}

extension ExtC1<T> on C<T> {
  const factory c(T v) = C<T>._;
  const factory(T v) = C<T>._;
}

extension ExtC2<T> on C<T> {
  const factory r5(T v) = C<T>.c;
  const factory r6(T v) = ExtC1<T>.c;
  const factory r7(T v) = C<T>.r1;
}

extension type const ET<X>._(X v) {
  const factory ET.r1(X v) = ET<X>.c;
  const factory ET.r2(X v) = ET.c;
  const factory ET.r3(X v) = ExtET1<X>.c;
  const factory ET.r4(X v) = ET<X>.new;
}

extension ExtET1<T> on ET<T> {
  const factory c(T v) = ET<T>._;
  const factory(T v) = ET<T>._;
}

extension ExtET2<T> on ET<T> {
  const factory r5(T v) = ET<T>.c;
  const factory r6(T v) = ExtET1<T>.c;
  const factory r7(T v) = ET<T>.r1;
}

main() {
  const c = C<num>._(1);
  Expect.identical(c, const C<num>.r1(1));
  Expect.identical(c, const C<num>.r2(1));
  Expect.identical(c, const C<num>.r3(1));
  Expect.identical(c, const C<num>.r4(1));
  Expect.identical(c, const C<num>.r5(1));
  Expect.identical(c, const C<num>.r6(1));
  Expect.identical(c, const C<num>.r7(1));
  Expect.identical(c, const ExtC2<num>.r7(1));
  Expect.identical(const C<int>._(1), const C.r7(1));
  const C<num> c1 = C.r7(1);
  Expect.identical(c, c1);

  const et = ET<num>._(1);
  Expect.identical(et, const ET<num>.r1(1));
  Expect.identical(et, const ET<num>.r2(1));
  Expect.identical(et, const ET<num>.r3(1));
  Expect.identical(et, const ET<num>.r4(1));
  Expect.identical(et, const ET<num>.r5(1));
  Expect.identical(et, const ET<num>.r6(1));
  Expect.identical(et, const ET<num>.r7(1));
  Expect.identical(et, const ExtET2<num>.r7(1));
  const ET<num> et1 = ET.r7(1);
  Expect.identical(et, et1);
}
