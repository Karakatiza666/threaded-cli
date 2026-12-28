## Greet a name supplied as a native command-line argument.
app [main!] { pf: platform "https://github.com/Karakatiza666/threaded-cli/releases/download/threaded-cli-0.1.1/F9mJ4woy6RgojKJvyvivJEET5d7McdACd9o2X9AWPEty.tar.zst" }

import pf.OsStr
import pf.Stdout

main! : List(OsStr) => Try({}, _)
main! = |args| {
	name : Str
	name = greeting_name(args)

	Stdout.line!("Hello, ${name}, from threaded-cli!")?

	Ok({})
}

greeting_name : List(OsStr) -> Str
greeting_name = |args|
	match args {
		[first, ..] => OsStr.display(first)
		[] => "friend"
	}
