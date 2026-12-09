local lpath = os.getenv("HOME") .. "/.local/bin/"

local settings = {
	-- This makes a simple popup with ifupdown status. It requires yad.
	network_widget = lpath .. "ifupdown-details"
}

return settings
