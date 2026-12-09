// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The grammar for import and export directives is modified to
/// allow at most one combinator.
///
/// @description Library used by `syntax_A01_t09.dart` and
/// `syntax_A01_t10.dart`. This library is not opted in to the
/// `single-combinators` feature.
/// @author sgrekhov22@gmail.com

// @dart=3.14

export 'single_combinators_lib.dart' show a, b, D show b, c, D hide D;
//                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
