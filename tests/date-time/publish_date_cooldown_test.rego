package cloudsmith_test

# 2026-12-18T00:00:00Z
_now := 1797552000000000000

_package(format, name, published_at) := {
	"format": format,
	"name": name,
	"version": "1.0.0",
	"is_local": false,
	"repository": {"slug": "main"},
	"upstream": {"published_at": published_at},
}

_input(pkg) := {"v1": {"package": pkg}}

test_match_published_inside_cooldown if {
	data.cloudsmith.match with input as _input(_package("npm", "left-pad", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
}

test_no_match_published_before_cooldown if {
	not data.cloudsmith.match with input as _input(_package("npm", "left-pad", "2026-12-01T00:00:00Z"))
		with time.now_ns as _now
}

test_no_match_unsupported_format if {
	not data.cloudsmith.match with input as _input(_package("ruby", "rails", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
}

test_no_match_missing_upstream if {
	not data.cloudsmith.match with input as _input(object.remove(_package("npm", "left-pad", ""), ["upstream"]))
		with time.now_ns as _now
}

test_no_match_local_package_when_excluded if {
	pkg := object.union(_package("npm", "left-pad", "2026-12-16T00:00:00Z"), {"is_local": true})
	not data.cloudsmith.match with input as _input(pkg)
		with time.now_ns as _now
		with data.cloudsmith.include_local_packages as false
}

test_no_match_excluded_repository if {
	not data.cloudsmith.match with input as _input(_package("npm", "left-pad", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
		with data.cloudsmith.excluded_repositories as {"main"}
}

test_no_match_repository_not_included if {
	not data.cloudsmith.match with input as _input(_package("npm", "left-pad", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
		with data.cloudsmith.included_repositories as {"other"}
}

test_no_match_exempt_prefix if {
	not data.cloudsmith.match with input as _input(_package("npm", "@acme/ui", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
		with data.cloudsmith.exempt_package_prefixes as {"npm": {"@acme/"}}
}

test_no_match_exempt_version if {
	not data.cloudsmith.match with input as _input(_package("npm", "left-pad", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
		with data.cloudsmith.exempt_package_versions as {"npm": {"left-pad": {"1.0.0"}}}
}

test_no_match_exempt_maven_group_and_name if {
	pkg := object.union(_package("maven", "commons-lang3", "2026-12-16T00:00:00Z"), {"maven": {"group": "com.acme"}})
	not data.cloudsmith.match with input as _input(pkg)
		with time.now_ns as _now
		with data.cloudsmith.exempt_package_names as {"maven": {"com.acme:commons-lang3"}}
}

test_match_maven_name_without_group_not_exempt if {
	pkg := object.union(_package("maven", "commons-lang3", "2026-12-16T00:00:00Z"), {"maven": {"group": "com.acme"}})
	data.cloudsmith.match with input as _input(pkg)
		with time.now_ns as _now
		with data.cloudsmith.exempt_package_names as {"maven": {"commons-lang3"}}
}

test_reason_message if {
	r := data.cloudsmith.reason with input as _input(_package("npm", "left-pad", "2026-12-16T00:00:00Z"))
		with time.now_ns as _now
	r == {"Published 2026-12-16T00:00:00Z, within the 3-day cooldown period"}
}
