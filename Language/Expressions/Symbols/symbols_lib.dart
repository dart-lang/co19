// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @description Library for symbol literal tests.
/// @author sgrekhov22@gmail.com

library symbols_lib;

const libFoo = #foo;
const libFooBar = #foo.bar;
const libPlus = #+;
const libVoid = #void;
const libSymbolFoo = const Symbol('foo');
const libSymbolUnderscoreFoo = const Symbol('_foo');

const libPrivateFoo = #_foo;
Symbol getLibPrivateFoo() => #_foo;

const libLibraryName1 = #foo._bar;
const libLibraryName2 = #_foo.bar;
const libLibraryName3 = #_._bar;

class LibMemberNameGetter {
  dynamic noSuchMethod(Invocation i) => i.memberName;
}

/// Invokes a member named `_foo` of [o] dynamically.
Object? invokePrivateFoo(dynamic o) => o._foo();
