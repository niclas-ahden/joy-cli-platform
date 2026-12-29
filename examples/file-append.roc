## Append lines to a log file without replacing its existing contents.
app [main!] { pf: platform "https://github.com/niclas-ahden/joy-cli-platform/releases/download/0.2.0/3pkYUi1YDYkRBL4T5FayF5BfvNaDHQzArdvHMiww2xR6.tar.zst" }

import pf.OsStr
import pf.Stdout
import pf.Path

main! : List(OsStr) => Try({}, _)
main! = |_args| {
	log : Path
	log = "events.log"

	# The first append creates the file; later ones add to the end.
	log.append_utf8!("started\n")?
	log.append_utf8!("working\n")?
	log.append_bytes!(Str.to_utf8("finished\n"))?

	contents = log.read_utf8!()?

	# Cleanup
	log.delete!()?

	Stdout.write!("The log contains:\n${contents}")?

	Ok({})
}
