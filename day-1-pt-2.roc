app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.OsStr
import pf.Path
import pf.Stdout

main! : List(OsStr) => Try({}, _)
main! = |_args| {
	counts : Dict(U32, U32)
	counts = Dict.empty()

	output = Path.read_utf8!("day-1.input")?
		.split_on("\n")
		.map(Str.trim)
		.drop_if(Str.is_empty)
		.map_try(U32.from_str)?
		.fold(counts, |dict, val| {
			dict.update(val, |maybe| match maybe {
				Ok(count) => Ok(count + 1),
				Err(Missing) => Ok(1),
			})
		})
		.to_list()
		.sort_by_reversed(|(_val, count)| count)
		.take_last(3)
		.map(|(val, _count)| val)
		.fold(1, U32.times)

	Stdout.line!("Output: ${output.to_str()}")?
	
		Ok({})
}
