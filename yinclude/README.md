# Y_ system entry packages

The `.yhl` files in this directory are the source packages used by
`!#entryuse <name.yhl>`.

The build embeds these files into the Y_ executables. Their filename stem is
the entry identifier, so `yinclude/ytdio.yhl` is activated by
`!#entryuse <ytdio.yhl>`.

## Current packages

- `ytdio.yhl`: console output/input syntax and reusable console helpers.
- `ytderr.yhl`: diagnostic output syntax and reusable diagnostic helpers.

The syntax operations themselves are implemented by the Y_ runtime. The
package files provide the entry-level Y_ API and are not C header files.

## Size and implementation policy

Entry packages are intended to grow into substantial standard-library
modules. Growth must come from real functionality, tested APIs, and
documentation rather than generated filler. The planned approximately
1,400-line minimum is a package-development target, not a substitute for
runtime implementation or integration tests.
