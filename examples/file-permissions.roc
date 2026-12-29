## Inspect whether a file is executable, readable, and writable.
app [main!] { pf: platform "https://github.com/niclas-ahden/joy-cli-platform/releases/download/0.2.0/3pkYUi1YDYkRBL4T5FayF5BfvNaDHQzArdvHMiww2xR6.tar.zst" }

import pf.OsStr
import pf.Stdout
import pf.Path

main! : List(OsStr) => Try({}, _)
main! = |args| {
	file : Path
	file = path_argument(args)?

	is_executable = file.is_executable!()?
	is_readable = file.is_readable!()?
	is_writable = file.is_writable!()?

	Stdout.line!(
		\\${file.display()} file permissions:
		\\    Executable: ${Str.inspect(is_executable)}
		\\    Readable: ${Str.inspect(is_readable)}
		\\    Writable: ${Str.inspect(is_writable)}
	)?

	Ok({})
}

## Parse the first argument into a Path
path_argument : List(OsStr) -> Try(Path, _)
path_argument = |args|
	match args {
		[first, ..] => Ok(Path.from_os_str(first))
		[] => Err(MissingPathArgument)
	}
