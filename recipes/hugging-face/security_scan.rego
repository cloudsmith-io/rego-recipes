# METADATA
# title: Model security scan
# description: Match upstream Hugging Face models whose security scan is missing, incomplete or unsafe.
package cloudsmith

import input.preview.package.huggingface
import input.v1.package as pkg

default match := false

# Upstream packages are fetched by a system user.
is_upstream_pkg if pkg.uploader.slug == "cloudsmith-o6v"

scan_clean if {
	huggingface.security.availability == "COMPLETE"
	huggingface.security.scan_summary == "SAFE"
}

match if {
	pkg.format == "huggingface"
	is_upstream_pkg
	not scan_clean
}

reason contains "Model security scan is missing, incomplete or unsafe" if match
