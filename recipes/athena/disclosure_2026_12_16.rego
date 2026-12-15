# METADATA
# title: Chainguard Athena – Wave 3 coordinated disclosure (16 Dec 2026)
# description: >
#   Flags Maven packages, and Docker/OCI images that bundle them, affected by the
#   6 Wave 3 vulnerabilities in Chainguard's Athena disclosure (16 Dec 2026).
#   Chainguard rebuilds (versions containing ".cgp." or ".cgb.") are skipped.
package cloudsmith

default match := false

# ===========================================================================
# 1. SETTINGS
# ===========================================================================

# Check SBOM components. Cloudsmith only provides an SBOM for Docker/OCI images.
check_sbom := true

# Use the hardcoded advisory data below. Once the records are public and in
# Cloudsmith's OSV data, set to false so only the OSV rule (section 6) applies.
use_deny_list := true

# IDs to switch off, e.g. {"CGP-xxxx-xxxx-xxxx"}
disabled_ids := set()

# Extra IDs to look for in OSV data once assigned, e.g. {"CVE-2026-XXXXX"}
extra_osv_ids := set()

# ===========================================================================
# 2. ADVISORY DATA (from the Wave 3 CGP OSV records)
#
# versions:  every upstream version the record lists as affected.
# open_from: when set, any version at or above it also counts as affected.
# ===========================================================================
advisories := [
	{
		"id": "CGP-32vp-xqw5-673v",
		"group": "org.springframework.data", "artifact": "spring-data-mongodb",
		"cvss": 7.5, "cwe": "CWE-943",
		"title": "Keyset Pagination Widens Pre-Existing $or Filters, Bypassing Authorization Scoping in MongoDB Scroll Queries",
		"open_from": "",
		"versions": {
			"4.1.0", "4.1.1", "4.1.2", "4.1.3", "4.1.4", "4.1.5", "4.1.6", "4.1.7", "4.1.8", "4.1.9",
			"4.1.10", "4.1.11", "4.1.12", "4.2.0", "4.2.1", "4.2.2", "4.2.3", "4.2.4", "4.2.5", "4.2.6",
			"4.2.7", "4.2.8", "4.2.9", "4.2.10", "4.2.11", "4.2.12", "4.3.0", "4.3.1", "4.3.2", "4.3.3",
			"4.3.4", "4.3.5", "4.3.6", "4.3.7", "4.3.8", "4.3.9", "4.3.10", "4.3.11", "4.3.12", "4.3.13",
			"4.4.0", "4.4.1", "4.4.2", "4.4.3", "4.4.4", "4.4.5", "4.4.6", "4.4.7", "4.4.8", "4.4.9",
			"4.4.10", "4.4.11", "4.4.12", "4.4.13", "4.5.0", "4.5.1", "4.5.2", "4.5.3", "4.5.4", "4.5.5",
			"4.5.6", "4.5.7", "4.5.8", "4.5.9", "4.5.10", "4.5.11", "4.5.12", "4.5.13", "5.0.0-M1",
			"5.0.0-M2", "5.0.0-M3", "5.0.0-M4", "5.0.0-M5", "5.0.0-M6", "5.0.0-RC1", "5.0.0-RC2", "5.0.0",
			"5.0.1", "5.0.2", "5.0.3", "5.0.4", "5.0.5", "5.0.6", "5.0.7", "5.1.0-M1", "5.1.0-M2",
			"5.1.0-RC1", "5.1.0", "5.1.1", "5.2.0-M1", "5.2.0-M2",
		},
	},
	{
		"id": "CGP-55q9-8mxf-pg9c",
		"group": "com.nimbusds", "artifact": "nimbus-jose-jwt",
		"cvss": 7.5, "cwe": "CWE-409",
		"title": "Improper Handling of Highly Compressed Data in JWEObjectJSON",
		"open_from": "",
		"versions": {
			"9.32", "9.33", "9.34", "9.35", "9.36", "9.37", "9.37.1", "9.37.2", "9.37.3", "9.37.4",
			"9.38-rc1", "9.38-rc3", "9.38-rc4", "9.38-rc5", "9.38", "9.39", "9.39.1", "9.39.2", "9.39.3",
			"9.40", "9.41", "9.41.1", "9.41.2", "9.42", "9.43", "9.44", "9.45", "9.46", "9.47", "9.48",
			"10.0", "10.0.1", "10.0.2", "10.1", "10.2", "10.3", "10.3.1", "10.4", "10.4.1", "10.4.2", "10.5",
			"10.6", "10.7", "10.8", "10.9", "10.9.1",
		},
	},
	{
		"id": "CGP-67r3-vc3q-7r6c",
		"group": "org.apache.avro", "artifact": "avro",
		"cvss": 8.1, "cwe": "CWE-470",
		"title": "RCE via unsafe class loading and static initialization in ReflectDatumReader.readBytes",
		"open_from": "",
		"versions": {
			"1.7.0", "1.7.1", "1.7.2", "1.7.3", "1.7.4", "1.7.5", "1.7.6", "1.7.7", "1.8.0", "1.8.1", "1.8.2",
			"1.9.0", "1.9.1", "1.9.2", "1.10.0", "1.10.1", "1.10.2", "1.11.0", "1.11.1", "1.11.2", "1.11.3",
			"1.11.4", "1.11.5", "1.12.0", "1.12.1",
		},
	},
	{
		"id": "CGP-8976-h454-f6cm",
		"group": "org.aspectj", "artifact": "aspectjweaver",
		"cvss": 7.8, "cwe": "CWE-345",
		"title": "aspectjweaver cache backings trust persisted woven class bytes validated only by an attacker-recomputable CRC32 in a wri",
		"open_from": "",
		"versions": {
			"1.7.0", "1.7.1", "1.7.2", "1.7.3", "1.7.4", "1.8.0", "1.8.1", "1.8.2", "1.8.3", "1.8.4", "1.8.5",
			"1.8.6", "1.8.7", "1.8.8", "1.8.9", "1.8.10", "1.8.11", "1.8.12", "1.8.13", "1.8.14", "1.9.0",
			"1.9.1", "1.9.2", "1.9.3.RC1", "1.9.3", "1.9.4", "1.9.5", "1.9.6", "1.9.7.M2", "1.9.7.M3",
			"1.9.7", "1.9.8.M1", "1.9.8.RC1", "1.9.8.RC2", "1.9.8.RC3", "1.9.8", "1.9.9", "1.9.9.1", "1.9.19",
			"1.9.20", "1.9.20.1", "1.9.21.M1", "1.9.21.RC1", "1.9.21", "1.9.21.1", "1.9.21.2", "1.9.22",
			"1.9.22.1", "1.9.23", "1.9.24", "1.9.25", "1.9.25.1", "1.9.26",
		},
	},
	{
		"id": "CGP-p9w8-78mr-494m",
		"group": "org.springframework.retry", "artifact": "spring-retry",
		"cvss": 7.5, "cwe": "CWE-400",
		"title": "StatefulRetryOperationsInterceptor derives cache keys from attacker-controlled args, enabling application-wide DoS by ex",
		"open_from": "",
		"versions": {
			"1.0.0.RELEASE", "1.0.1.RELEASE", "1.0.2.RELEASE", "1.0.3.RELEASE", "1.1.0.RELEASE",
			"1.1.1.RELEASE", "1.1.2.RELEASE", "1.1.3.RELEASE", "1.1.4.RELEASE", "1.1.5.RELEASE",
			"1.2.0.RELEASE", "1.2.1.RELEASE", "1.2.2.RELEASE", "1.2.3.RELEASE", "1.2.4.RELEASE",
			"1.2.5.RELEASE", "1.3.0", "1.3.1", "1.3.2", "1.3.3", "1.3.4", "2.0.0", "2.0.1", "2.0.2", "2.0.3",
			"2.0.4", "2.0.5", "2.0.6", "2.0.7", "2.0.8", "2.0.9", "2.0.10", "2.0.11", "2.0.12",
		},
	},
	{
		"id": "CGP-vq2h-256x-3w27",
		"group": "org.xmlunit", "artifact": "xmlunit-core",
		"cvss": 7.5, "cwe": "CWE-611",
		"title": "XXE via JAXPXPathEngine due to raw InputSource bypassing DBF hardening",
		"open_from": "",
		"versions": {
			"2.0.0-alpha-02", "2.0.0-alpha-03", "2.0.0-alpha-04", "2.0.0", "2.1.0", "2.1.1", "2.2.0", "2.2.1",
			"2.3.0", "2.4.0", "2.5.0", "2.5.1", "2.6.0", "2.6.1", "2.6.2", "2.6.3", "2.6.4", "2.7.0", "2.8.0",
			"2.8.1", "2.8.2", "2.8.3", "2.8.4", "2.9.0", "2.9.1", "2.10.0", "2.10.1", "2.10.2", "2.10.3",
			"2.10.4", "2.11.0", "2.12.0",
		},
	},
]

active_advisories contains adv if {
	some adv in advisories
	not adv.id in disabled_ids
}

# ===========================================================================
# 3. SHARED HELPERS
# ===========================================================================

# Chainguard's patched rebuilds carry a "-0.cgp.N" or "-0.cgb.N" suffix and are safe.
is_chainguard_build(version) if contains(version, ".cgp.")

is_chainguard_build(version) if contains(version, ".cgb.")

# Numeric parts of a version, e.g. "3.31.0-GA" -> [3, 31, 0]. Used only for open_from.
# Uses plain string built-ins only (no regex), so it works in Cloudsmith's policy engine.
version_key(v) := [to_number(p) |
	some p in split(replace(v, "-", "."), ".")
	p != ""
	trim(p, "0123456789") == ""
]

# Is this version affected by this advisory?
version_affected(adv, version) if version in adv.versions

version_affected(adv, version) if {
	adv.open_from != ""
	version_key(version) >= version_key(adv.open_from)
}

# Turn null/missing values into an empty list so iteration never fails.
as_list(x) := x if is_array(x)

as_list(x) := [] if not is_array(x)

# ===========================================================================
# 4. RULE A: THE PACKAGE ITSELF (Maven coordinates from "summary")
#
# For Maven, Cloudsmith's "name" is the artifactId only. The groupId is only in
# "summary", which Cloudsmith always sets as "groupId:artifactId:version".
# ===========================================================================
pkg := input.v0["package"]

summary_parts := split(object.get(pkg, "summary", ""), ":")

pkg_group := summary_parts[0] if count(summary_parts) >= 3

pkg_artifact := summary_parts[1] if count(summary_parts) >= 3

package_hits contains adv if {
	use_deny_list
	lower(pkg.format) == "maven"
	not is_chainguard_build(pkg.version)
	some adv in active_advisories
	pkg_group == adv.group
	pkg_artifact == adv.artifact
	version_affected(adv, pkg.version)
}

# ===========================================================================
# 5. RULE B: SBOM COMPONENTS (Docker/OCI images that bundle an affected library)
#
# Components carry a purl like "pkg:maven/<groupId>/<artifactId>@<version>".
# ===========================================================================
# Reference input.v0.sbom directly: Cloudsmith only sends input fields whose path
# appears literally in the Rego (object.get(input.v0, "sbom", ...) is not detected).
default sbom_components := []

sbom_components := input.v0.sbom.components if is_array(input.v0.sbom.components)

parse_maven_purl(purl) := coords if {
	startswith(purl, "pkg:maven/")
	rest := split(split(trim_prefix(purl, "pkg:maven/"), "#")[0], "?")[0]
	at := split(rest, "@")
	count(at) == 2
	path := split(at[0], "/")
	count(path) == 2
	coords := {"group": path[0], "artifact": path[1], "version": at[1]}
}

# Advisories looked up by "groupId:artifactId", so each component is one lookup.
advisory_key(adv) := concat(":", [adv.group, adv.artifact])

advisories_by_key[key] contains adv if {
	some adv in active_advisories
	key := advisory_key(adv)
}

sbom_hits contains msg if {
	use_deny_list
	check_sbom
	some c in sbom_components
	coords := parse_maven_purl(c.purl)
	some adv in advisories_by_key[concat(":", [coords.group, coords.artifact])]
	not is_chainguard_build(coords.version)
	version_affected(adv, coords.version)
	msg := sprintf(
		"Bundles %s:%s %s, affected by %s (CVSS %.1f, %s): %s",
		[adv.group, adv.artifact, coords.version, adv.id, adv.cvss, adv.cwe, adv.title],
	)
}

# ===========================================================================
# 6. RULE C: OSV DATA (after disclosure, once records are ingested)
#
# Cloudsmith only attaches OSV records whose version ranges cover this package.
# These IDs may appear as the record id, in "aliases" or in "upstream".
# ===========================================================================
tracked_ids := {adv.id | some adv in active_advisories} | extra_osv_ids

record_ids(v) := ({v.id} | {a | some a in as_list(object.get(v, "aliases", []))}) | {u | some u in as_list(object.get(v, "upstream", []))}

# Reference input.v0.osv directly so Cloudsmith includes OSV data in the input.
default osv_records := []

osv_records := input.v0.osv if is_array(input.v0.osv)

osv_hits contains msg if {
	some v in osv_records
	some id in record_ids(v)
	id in tracked_ids
	msg := sprintf("OSV record %s references Athena Wave 3 ID %s", [v.id, id])
}

# ===========================================================================
# 7. RESULT
# ===========================================================================
match if count(package_hits) > 0

match if count(sbom_hits) > 0

match if count(osv_hits) > 0

reason contains msg if {
	some adv in package_hits
	msg := sprintf(
		"%s (CVSS %.1f, %s): %s %s:%s %s is affected.",
		[adv.id, adv.cvss, adv.cwe, adv.title, adv.group, adv.artifact, pkg.version],
	)
}

reason contains msg if some msg in sbom_hits

reason contains msg if some msg in osv_hits
