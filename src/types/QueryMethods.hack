/** sql-queryf is MIT licensed, see /LICENSE. */
namespace HTL\SqlQueryf;

use namespace HH;
use namespace HTL\HH4Shim;

/**
 * @deprecated Use PackedQueryMethods and implement the two factories directly
 * to avoid dynamic construction.
 */
<<__ConsistentConstruct>>
trait QueryMethods {
  private string $format;
  private vec<mixed> $args;

  private function __construct(string $format, vec<mixed> $args)[] {
    $this->format = $format;
    $this->args = $args;
  }

  public static function create<<<__Explicit>> T>(
    HH\FormatString<T> $format,
    mixed ...$args
  )[]: this {
    return self::createFromClass(
      static::class,
      HH4Shim\to_mixed($format) as string,
      vec($args),
    );
  }

  public static function createWithoutTypechecking_UNSAFE(
    string $format,
    vec<mixed> $args,
  )[]: this {
    return self::createFromClass(static::class, $format, $args);
  }

  private static function createFromClass(
    dynamic $class,
    string $format,
    vec<mixed> $args,
  )[]: this {
    return (new $class($format, $args)) as this;
  }

  public function getArguments()[]: vec<mixed> {
    return $this->args;
  }

  public function getFormat()[]: string {
    return $this->format;
  }
}
