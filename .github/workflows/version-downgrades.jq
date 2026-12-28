# given "$before" and "$after" lists of version components (the output of "version-components.jq": "1.2.3" or "name 1.2.3" strings), output a description of each one whose version went backwards
# (see also "update.yml")
# a component which is new, or whose version cannot be compared (a commit hash, a word), is never a downgrade

# a sort key for version strings: keys compare with plain "<" and ">"
# "1.2.3rc4" < "1.2.3" < "1.2.3-p1", "rc2" < "rc10", and a leading "v" is ignored
# the shape is [ [ release numbers ], [ marker, suffix tokens... ] ] where the marker is 0 for a pre-release, 1 for a final release, and 2 for anything else (post-releases, "-p1", "+build", ...)
def version_key:
	ltrimstr("v")
	| capture("^(?<release>[0-9]+(?:[.][0-9]+)*)(?<rest>.*)$") // error("unparseable version: \(.)")
	| [
		(
			.release
			| split(".")
			| map(tonumber)
			# "1.2" and "1.2.0" are the same version
			| until(length < 2 or .[-1] != 0; .[:-1])
		),
		(
			.rest
			| ltrimstr("-") | ltrimstr(".") | ltrimstr("~")
			| if . == "" then
				[1]
			elif test("^(?:a|b|c|alpha|beta|rc|pre|preview|dev|m|milestone)(?:[^a-z]|$)"; "i") then
				[ 0, (scan("[0-9]+|[a-zA-Z]+") | tonumber? // ascii_downcase) ]
			else
				[ 2, (scan("[0-9]+|[a-zA-Z]+") | tonumber? // .) ]
			end
		)
	]
;

def component:
	capture("^(?:(?<key>.*) )?(?<version>[^ ]+)$")
	| .key //= ""
;

# commit hashes often start with a digit, so they would otherwise be compared like version numbers
def is_commit:
	test("^[0-9a-f]{40}$")
;

($before | map(component | { (.key): .version }) | add // {}) as $old
| $after[]
| component
| .key as $key
| .version as $new
| $old[$key] as $prev
| select(
	$prev != null
	and ([ $prev, $new ] | all(is_commit | not))
	and (try (($new | version_key) < ($prev | version_key)) catch false)
)
| "\(if $key != "" then $key + " " else "" end)\($prev) -> \($new)"
