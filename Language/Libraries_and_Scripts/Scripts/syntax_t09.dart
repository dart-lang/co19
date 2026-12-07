#! scripts tag
// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A script is a library whose exported namespace includes a
/// top-level function main().
///
/// libraryDefinition:
///   scriptTag? libraryName? importOrExport* partDirective* topLevelDefinition*
/// ;
/// @description Checks that it is a compile-time error when a top level
/// definition (function type alias) comes before an import directive.
/// @author msyabro


typedef F = dynamic Function(dynamic p1, dynamic p2);

import "library1.dart";
//^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  F func = (p1, p2) {}
//                   ^
// [analyzer] unspecified
// [cfe] unspecified
}
