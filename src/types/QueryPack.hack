/** sql-queryf is MIT licensed, see /LICENSE. */
namespace HTL\SqlQueryf;

use namespace HH;
use namespace HTL\HH4Shim;

/**
 * Basic PackedQuery that does not need to be customized.
 */
final class QueryPack implements PackedQuery {
  use PackedQueryMethods;

  public static function create<<<__Explicit>> T>(
    HH\FormatString<T> $format,
    mixed ...$args
  )[]: this {
    return new self(HH4Shim\to_mixed($format) as string, vec($args));
  }

  public static function createWithoutTypechecking_UNSAFE(
    string $format,
    vec<mixed> $args,
  )[]: this {
    return new self($format, $args);
  }
}
