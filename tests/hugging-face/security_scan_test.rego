package cloudsmith_test

_upstream_hf := {"v1": {"package": {"format": "huggingface", "uploader": {"slug": "cloudsmith-o6v"}}}}

_input(security) := object.union(_upstream_hf, {"preview": {"package": {"huggingface": {"security": security}}}})

test_match_partial_scan if {
	data.cloudsmith.match with input as _input({"availability": "PARTIAL", "scan_summary": "SAFE"})
}

test_match_unsafe_scan if {
	data.cloudsmith.match with input as _input({"availability": "COMPLETE", "scan_summary": "UNSAFE"})
}

test_match_partial_and_unsafe if {
	data.cloudsmith.match with input as _input({"availability": "PARTIAL", "scan_summary": "UNSAFE"})
}

test_no_match_complete_and_safe if {
	not data.cloudsmith.match with input as _input({"availability": "COMPLETE", "scan_summary": "SAFE"})
}

test_match_missing_security if {
	data.cloudsmith.match with input as _upstream_hf
}

test_match_missing_availability if {
	data.cloudsmith.match with input as _input({"scan_summary": "SAFE"})
}

test_match_missing_scan_summary if {
	data.cloudsmith.match with input as _input({"availability": "COMPLETE"})
}

test_match_empty_security if {
	data.cloudsmith.match with input as _input({})
}

test_no_match_not_upstream if {
	not data.cloudsmith.match with input as {
		"v1": {"package": {"format": "huggingface", "uploader": {"slug": "other-user"}}},
		"preview": {"package": {"huggingface": {"security": {"availability": "PARTIAL", "scan_summary": "SAFE"}}}},
	}
}

test_no_match_missing_uploader if {
	not data.cloudsmith.match with input as {
		"v1": {"package": {"format": "huggingface"}},
		"preview": {"package": {"huggingface": {"security": {"availability": "PARTIAL", "scan_summary": "SAFE"}}}},
	}
}

test_no_match_wrong_format if {
	not data.cloudsmith.match with input as {
		"v1": {"package": {"format": "python", "uploader": {"slug": "cloudsmith-o6v"}}},
		"preview": {"package": {"huggingface": {"security": {"availability": "PARTIAL", "scan_summary": "SAFE"}}}},
	}
}

test_reason_message if {
	r := data.cloudsmith.reason with input as _upstream_hf
	count(r) == 1
	r["Model security scan is missing, incomplete or unsafe"]
}

test_no_reason_when_no_match if {
	r := data.cloudsmith.reason with input as _input({"availability": "COMPLETE", "scan_summary": "SAFE"})
	count(r) == 0
}
