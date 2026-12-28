## Print a minimal greeting to standard output.
app [main!] { pf: platform "https://github.com/Karakatiza666/threaded-cli/releases/download/threaded-cli-0.1.1/F9mJ4woy6RgojKJvyvivJEET5d7McdACd9o2X9AWPEty.tar.zst" }

import pf.OsStr
import pf.Stdout

main! = |_args| {
	Stdout.line!("Hello, World!")?
	Ok({})
}
