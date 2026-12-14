// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// Let `id` be an identifier that does not begin with an underscore (`_`).
/// The symbol literal `#id` evaluates to an instance of `Symbol` representing
/// the identifier `id`.
///
/// @description Checks that built-in identifiers and other identifiers which
/// are not reserved words (for example, `dynamic`, `async`, `await`) can be
/// used in symbol literals, including symbol literals of the form
/// `#id1.id2...idn`. Also checks that `async` can be used in a symbol literal
/// in a function body marked with `async`, `async*` or `sync*`.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';

Future<void> testAsync() async {
  Expect.identical(const Symbol('async'), #async);
  Expect.identical(const Symbol('foo.async'), #foo.async);
}

Future<Symbol> testAsyncArrow() async => #async;

Stream<Symbol> testAsyncStar() async* {
  yield #async;
  yield #async.foo;
}

Iterable<Symbol> testSyncStar() sync* {
  yield #async;
  yield #foo.async.bar;
}

main() async {
  // Built-in identifiers.
  Expect.identical(const Symbol('abstract'), #abstract);
  Expect.identical(const Symbol('as'), #as);
  Expect.identical(const Symbol('covariant'), #covariant);
  Expect.identical(const Symbol('deferred'), #deferred);
  Expect.identical(const Symbol('dynamic'), #dynamic);
  Expect.identical(const Symbol('export'), #export);
  Expect.identical(const Symbol('external'), #external);
  Expect.identical(const Symbol('extension'), #extension);
  Expect.identical(const Symbol('factory'), #factory);
  Expect.identical(const Symbol('Function'), #Function);
  Expect.identical(const Symbol('get'), #get);
  Expect.identical(const Symbol('implements'), #implements);
  Expect.identical(const Symbol('import'), #import);
  Expect.identical(const Symbol('interface'), #interface);
  Expect.identical(const Symbol('late'), #late);
  Expect.identical(const Symbol('library'), #library);
  Expect.identical(const Symbol('mixin'), #mixin);
  Expect.identical(const Symbol('operator'), #operator);
  Expect.identical(const Symbol('part'), #part);
  Expect.identical(const Symbol('required'), #required);
  Expect.identical(const Symbol('set'), #set);
  Expect.identical(const Symbol('static'), #static);
  Expect.identical(const Symbol('typedef'), #typedef);

  // Other identifiers.
  Expect.identical(const Symbol('async'), #async);
  Expect.identical(const Symbol('hide'), #hide);
  Expect.identical(const Symbol('of'), #of);
  Expect.identical(const Symbol('on'), #on);
  Expect.identical(const Symbol('show'), #show);
  Expect.identical(const Symbol('sync'), #sync);
  Expect.identical(const Symbol('await'), #await);
  Expect.identical(const Symbol('yield'), #yield);
  Expect.identical(const Symbol('type'), #type);

  // Words that have a special meaning in some contexts only.
  Expect.identical(const Symbol('base'), #base);
  Expect.identical(const Symbol('sealed'), #sealed);
  Expect.identical(const Symbol('when'), #when);

  // Sequences of identifiers.
  Expect.identical(const Symbol('dynamic.async'), #dynamic.async);
  Expect.identical(const Symbol('library.part.of'), #library.part.of);
  Expect.identical(const Symbol('foo.get.set'), #foo.get.set);

  // `async` in a function body marked with `async`, `async*` or `sync*`.
  await testAsync();
  Expect.identical(const Symbol('async'), await testAsyncArrow());
  Expect.listEquals([
    const Symbol('async'),
    const Symbol('async.foo'),
  ], await testAsyncStar().toList());
  Expect.listEquals([
    const Symbol('async'),
    const Symbol('foo.async.bar'),
  ], testSyncStar().toList());
}
