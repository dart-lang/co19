// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal `#_id` where `_id` is an identifier evaluates
/// to an instance of `Symbol` representing the private identifier `_id` of the
/// enclosing library. All occurrences of `#_id` in the same library evaluate to
/// the same object, and no other symbol literal or `Symbol` constructor
/// invocation evaluates to the same object, nor to a `Symbol` instance that is
/// equal to that object according to the `==` operator.
///
/// @description Part file for private_t01.dart.
/// @author sgrekhov22@gmail.com

part of 'private_t01.dart';

const partPrivateFoo = #_foo;
Symbol getPartPrivateFoo() => #_foo;
