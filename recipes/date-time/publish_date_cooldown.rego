# METADATA
# title: Cooldown period
# description: Hide newly published versions of packages from your repository index until they reach a minimum age
package cloudsmith

import input.v1.package as pkg

# Requires a SetPackageState action with package_state "hidden".

default match := false

# Minimum age, in days, from the upstream publish date.
# Newer packages are hidden from the index.
within_past_days := 3

# Formats this policy applies to. An empty set applies to no packages.
# Available: cargo, conda, docker, go, maven, npm, nuget, python, ruby
supported_formats := {"npm", "python", "go", "nuget", "maven"}

# Repositories this policy applies to, by slug.
# Leave empty to apply to all repositories.
included_repositories := set()

# Repositories this policy doesn't apply to, by slug.
# Takes priority over 'included_repositories'.
excluded_repositories := set()

# Package exemptions, grouped by format.
# Each entry applies only to the format it's listed under.

# Name prefixes. Example: {"npm": {"@acme/"}}
exempt_package_prefixes := {}

# Exact names, all versions. Example: {"maven": {"com.acme:commons-lang3"}}
exempt_package_names := {}

# Exact versions. Example: {"npm": {"lodash": {"4.17.21"}}}
exempt_package_versions := {}

# Only applies to packages not yet cached in this workspace, such as those
# from proxy-only upstreams. Set to 'true' to also apply to cached packages.
# Hiding cached packages is more likely to break builds.
include_local_packages := true

# Skips cached packages unless 'include_local_packages' is 'true'.
should_evaluate if not pkg.is_local

should_evaluate if include_local_packages == true

repo_allowed if {
	count(included_repositories) == 0
	not pkg.repository.slug in excluded_repositories
}

repo_allowed if {
	pkg.repository.slug in included_repositories
	not pkg.repository.slug in excluded_repositories
}

# Maven names are exempted as "group:name".
package_name := concat(":", [pkg.maven.group, pkg.name]) if pkg.format == "maven"

package_name := pkg.name if pkg.format != "maven"

# If a format or name isn't listed, these rules don't match and the
# package is not exempt.
package_exempt if {
	some prefix in exempt_package_prefixes[pkg.format]
	startswith(package_name, prefix)
}

package_exempt if package_name in exempt_package_names[pkg.format]

package_exempt if pkg.version in exempt_package_versions[pkg.format][package_name]

in_cooldown if {
	pkg.format in supported_formats
	should_evaluate
	repo_allowed
	not package_exempt
	time.parse_rfc3339_ns(pkg.upstream.published_at) >= time.add_date(time.now_ns(), 0, 0, 0 - within_past_days)
}

match if in_cooldown

reason contains msg if {
	match
	msg := sprintf("Published %v, within the %v-day cooldown period", [pkg.upstream.published_at, within_past_days])
}
