/** sql-queryf is MIT licensed, see /LICENSE. */
namespace HTL\SqlQueryf;

use function HTL\Pragma\pragma;
use function vsprintf;

function render_hh_lib_sql_style_pack(HipHopLibSqlQueryPack $pack)[]: string {
  list($format, $args) = ToString\engine(
    $pack->getFormat(),
    $pack->getArguments(),
  );
  // The SQL formatter builds both the format string and arguments at runtime.
  pragma('PhaLinters', 'fixme:disallowed_function_type_or_constant');
  return vsprintf($format, $args) as string;
}
