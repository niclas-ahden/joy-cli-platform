## Print a minimal greeting to standard output.
app [main!] { pf: platform "https://github.com/niclas-ahden/joy-cli-platform/releases/download/0.2.0/3pkYUi1YDYkRBL4T5FayF5BfvNaDHQzArdvHMiww2xR6.tar.zst" }

import pf.OsStr
import pf.Stdout

main! = |_args| {
	Stdout.line!("Hello, World!")?
	Ok({})
}
