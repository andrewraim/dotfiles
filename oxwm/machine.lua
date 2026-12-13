local lpath = os.getenv("HOME") .. "/.local/bin/"

local machine = {
	-- This makes a simple popup with ifupdown status. It requires yad.
	network_widget = lpath .. "wm-popup ifupdown"
}

return machine
