# METADATA
# title: Debug artifacts in release repositories
# description: Match debug build artifacts published to a release repository.
package cloudsmith

import input.v1.package as pkg

default match := false

debug_markers := {"debug", "test", "tmp"}

filename := lower(pkg.filename)

repository := pkg.repository.name

release_repository if endswith(repository, "-releases")

match if {
	release_repository
	some marker in debug_markers
	contains(filename, marker)
}

reason contains msg if {
	match
	msg := sprintf("Debug artifact published to release repository: %s in %s", [filename, repository])
}
