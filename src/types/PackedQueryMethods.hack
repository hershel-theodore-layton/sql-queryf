/** sql-queryf is MIT licensed, see /LICENSE. */
namespace HTL\SqlQueryf;

/**
 * Provides storage and accessors for query packs with their own factories.
 * Factories can call the protected constructor directly.
 */
trait PackedQueryMethods {
  private string $format;
  private vec<mixed> $args;

  protected function __construct(string $format, vec<mixed> $args)[] {
    $this->format = $format;
    $this->args = $args;
  }

  public function getArguments()[]: vec<mixed> {
    return $this->args;
  }

  public function getFormat()[]: string {
    return $this->format;
  }
}
