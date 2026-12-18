# METADATA
# title: Minimum version
# description: Match packages older than the minimum permitted version, or whose version cannot be compared.
package cloudsmith

import input.v1.package as pkg

default match := false

minimum_versions := {
	"python:h11": "0.16.0",
	"npm:example-ui": "4.5.0",
}

format_name := sprintf("%s:%s", [pkg.format, pkg.name])

minimum_version := minimum_versions[format_name]

below_minimum if semver.compare(pkg.version, minimum_version) < 0

valid_version if semver.is_valid(pkg.version)

unparseable_version if {
	minimum_version
	not valid_version
}

match if below_minimum
match if unparseable_version

reason contains msg if {
	below_minimum
	msg := sprintf("Version %s is older than the minimum permitted %s", [pkg.version, minimum_version])
}

reason contains msg if {
	unparseable_version
	msg := sprintf("Version cannot be checked against the minimum permitted %s", [minimum_version])
}
