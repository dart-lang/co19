// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The static type of a symbol literal is `Symbol`.
///
/// @description Checks that the static type of a symbol literal of any form is
/// `Symbol`.
/// @author sgrekhov22@gmail.com

import '../../../Utils/static_type_helper.dart';

main() {
  (#foo).expectStaticType<Exactly<Symbol>>();
  (#foo.bar.baz).expectStaticType<Exactly<Symbol>>();
  (#_foo).expectStaticType<Exactly<Symbol>>();
  (#_foo.bar).expectStaticType<Exactly<Symbol>>();
  (#void).expectStaticType<Exactly<Symbol>>();
  (#+).expectStaticType<Exactly<Symbol>>();
  (#[]=).expectStaticType<Exactly<Symbol>>();

  final s1 = #foo;
  s1.expectStaticType<Exactly<Symbol>>();
  final s2 = #void;
  s2.expectStaticType<Exactly<Symbol>>();
  final s3 = #==;
  s3.expectStaticType<Exactly<Symbol>>();
  const s4 = #_foo;
  s4.expectStaticType<Exactly<Symbol>>();

  final list = [#foo, #_bar, #void, #~];
  list.expectStaticType<Exactly<List<Symbol>>>();
}
