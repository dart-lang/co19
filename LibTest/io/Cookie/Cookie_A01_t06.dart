// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie(String name, String value)
/// Creates a new cookie setting the name and value.
///
/// [name] and [value] must be composed of valid characters according to RFC
/// 6265.
///
/// By default the value of `httpOnly` will be set to `true`.
///
/// @description Checks that all characters of a `token` are allowed in the
/// cookie name.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

const validCharacters =
    r"!#$%&'*+-.0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ^_`"
    "abcdefghijklmnopqrstuvwxyz|~";

main() {
  for (var c in validCharacters.split("")) {
    Expect.equals(c, Cookie(c, "v").name);
  }
  Expect.equals(validCharacters, Cookie(validCharacters, "v").name);
}
