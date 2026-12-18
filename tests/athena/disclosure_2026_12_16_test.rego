package cloudsmith_test

_maven(group, artifact, version) := {"v1": {"package": {
	"format": "maven",
	"name": artifact,
	"version": version,
	"maven": {"group": group},
}}}

_sbom(purls) := {"v1": {"package": {
	"format": "docker",
	"version": "1.0.0",
	"sboms": [{"document": {"components": [{"purl": purl} | some purl in purls]}}],
}}}

# Records are keyed by their ID.
_osv(records) := {"v1": {"package": {
	"format": "maven",
	"version": "1.0.0",
	"vulnerabilities": {"osv": {"records": {r.id: object.remove(r, ["id"]) | some r in records}}},
}}}

_mentions(reasons, id) if {
	some msg in reasons
	contains(msg, id)
}

# Fixed advisories for the rule tests, so they don't depend on the Wave 3 data.
_fixture := [
	{
		"id": "CGP-test-aaaa-0001",
		"group": "org.example", "artifact": "example-lib",
		"cvss": 7.5, "cwe": "CWE-22",
		"title": "Path traversal in example-lib",
		"open_from": "",
		"versions": {"1.0.0", "1.1.0", "1.2.0-GA"},
	},
	{
		"id": "CGP-test-aaaa-0002",
		"group": "org.example", "artifact": "example-lib",
		"cvss": 5.3, "cwe": "CWE-400",
		"title": "Resource exhaustion in example-lib",
		"open_from": "",
		"versions": {"1.2.0-GA"},
	},
	{
		"id": "CGP-test-aaaa-0003",
		"group": "org.example", "artifact": "open-lib",
		"cvss": 6.2, "cwe": "CWE-611",
		"title": "XXE in open-lib",
		"open_from": "3.0.6",
		"versions": {"2.0.0"},
	},
]

# Advisory data (fails until the Wave 3 records are generated into the policy)

test_every_advisory_reported_for_its_listed_versions if {
	count(data.cloudsmith.advisories) == 6
	every adv in data.cloudsmith.advisories {
		every version in adv.versions {
			package_reasons := data.cloudsmith.reason with input as _maven(adv.group, adv.artifact, version)
			_mentions(package_reasons, adv.id)
			purl := sprintf("pkg:maven/%s/%s@%s", [adv.group, adv.artifact, version])
			sbom_reasons := data.cloudsmith.reason with input as _sbom([purl])
			_mentions(sbom_reasons, adv.id)
		}
	}
}

# Package itself

test_match_maven_package if {
	data.cloudsmith.match with input as _maven("org.example", "example-lib", "1.0.0")
		with data.cloudsmith.advisories as _fixture
}

test_reason_maven_package if {
	msg := concat("", [
		"CGP-test-aaaa-0001 (CVSS 7.5, CWE-22): Path traversal in example-lib ",
		"org.example:example-lib 1.0.0 is affected.",
	])
	data.cloudsmith.reason == {msg} with input as _maven("org.example", "example-lib", "1.0.0")
		with data.cloudsmith.advisories as _fixture
}

test_match_open_ended_range if {
	data.cloudsmith.match with input as _maven("org.example", "open-lib", "3.0.10")
		with data.cloudsmith.advisories as _fixture
}

test_no_match_chainguard_build if {
	not data.cloudsmith.match with input as _maven("org.example", "example-lib", "1.0.0-0.cgp.1")
		with data.cloudsmith.advisories as _fixture
	not data.cloudsmith.match with input as _maven("org.example", "example-lib", "1.0.0-0.cgb.1")
		with data.cloudsmith.advisories as _fixture
}

test_no_match_safe_version if {
	not data.cloudsmith.match with input as _maven("org.example", "example-lib", "2.0.0")
		with data.cloudsmith.advisories as _fixture
}

test_no_match_unlisted_version_below_open_range if {
	not data.cloudsmith.match with input as _maven("org.example", "open-lib", "2.5.0")
		with data.cloudsmith.advisories as _fixture
}

test_no_match_other_format if {
	not data.cloudsmith.match with input as {"v1": {"package": {
		"format": "npm",
		"version": "1.0.0",
		"name": "example-lib",
		"maven": {"group": "org.example"},
	}}}
		with data.cloudsmith.advisories as _fixture
}

test_no_match_missing_maven_group if {
	not data.cloudsmith.match with input as {"v1": {"package": {
		"format": "maven",
		"name": "example-lib",
		"version": "1.0.0",
	}}}
		with data.cloudsmith.advisories as _fixture
}

# SBOM components

test_match_sbom_component_with_qualifiers if {
	data.cloudsmith.match with input as _sbom(["pkg:maven/org.example/example-lib@1.0.0?type=jar"])
		with data.cloudsmith.advisories as _fixture
}

test_reasons_for_each_advisory_on_one_library if {
	count(data.cloudsmith.reason) == 2 with input as _sbom(["pkg:maven/org.example/example-lib@1.2.0-GA"])
		with data.cloudsmith.advisories as _fixture
}

test_no_match_sbom_chainguard_build if {
	not data.cloudsmith.match with input as _sbom(["pkg:maven/org.example/example-lib@1.2.0-GA-0.cgp.1"])
		with data.cloudsmith.advisories as _fixture
}

test_no_match_sbom_non_maven if {
	not data.cloudsmith.match with input as _sbom(["pkg:deb/debian/openssl@3.0.11", "pkg:npm/example-lib@1.0.0"])
		with data.cloudsmith.advisories as _fixture
}

test_no_match_sbom_component_without_purl if {
	not data.cloudsmith.match with input as {"v1": {"package": {
		"format": "docker",
		"version": "1.0.0",
		"sboms": [{"document": {"components": [{"group": "org.example", "name": "example-lib", "version": "1.0.0"}]}}],
	}}}
		with data.cloudsmith.advisories as _fixture
}

# An SBOM document is passed through as uploaded, so it can hold nulls.
test_no_match_null_sbom_components if {
	not data.cloudsmith.match with input as {"v1": {"package": {
		"format": "docker",
		"version": "1.0.0",
		"sboms": [{"document": {"components": null}}],
	}}}
		with data.cloudsmith.advisories as _fixture
}

# OSV records

test_match_osv_id if {
	data.cloudsmith.match with input as _osv([{"id": "CGP-test-aaaa-0001"}])
		with data.cloudsmith.advisories as _fixture
}

test_match_osv_alias if {
	data.cloudsmith.match with input as _osv([{"id": "GHSA-xxxx", "aliases": ["CGP-test-aaaa-0001"]}])
		with data.cloudsmith.advisories as _fixture
}

test_match_osv_upstream if {
	data.cloudsmith.match with input as _osv([{"id": "GHSA-xxxx", "upstream": ["CGP-test-aaaa-0001"]}])
		with data.cloudsmith.advisories as _fixture
}

test_no_match_osv_related_only if {
	not data.cloudsmith.match with input as _osv([{"id": "GHSA-xxxx", "related": ["CGP-test-aaaa-0001"]}])
		with data.cloudsmith.advisories as _fixture
}

test_no_match_empty_input if {
	not data.cloudsmith.match with input as {"v1": {}}
		with data.cloudsmith.advisories as _fixture
}

# Settings

test_no_match_disabled_id if {
	not data.cloudsmith.match with input as _maven("org.example", "example-lib", "1.0.0")
		with data.cloudsmith.advisories as _fixture
		with data.cloudsmith.disabled_ids as {"CGP-test-aaaa-0001"}
}

test_no_match_deny_list_off if {
	not data.cloudsmith.match with input as _maven("org.example", "example-lib", "1.0.0")
		with data.cloudsmith.advisories as _fixture
		with data.cloudsmith.use_deny_list as false
}

test_match_osv_with_deny_list_off if {
	data.cloudsmith.match with input as _osv([{"id": "CGP-test-aaaa-0001"}])
		with data.cloudsmith.advisories as _fixture
		with data.cloudsmith.use_deny_list as false
}

test_no_match_sbom_check_off if {
	not data.cloudsmith.match with input as _sbom(["pkg:maven/org.example/example-lib@1.0.0"])
		with data.cloudsmith.advisories as _fixture
		with data.cloudsmith.check_sbom as false
}

test_match_extra_osv_id if {
	data.cloudsmith.match with input as _osv([{"id": "CVE-2026-0001"}])
		with data.cloudsmith.extra_osv_ids as {"CVE-2026-0001"}
}
