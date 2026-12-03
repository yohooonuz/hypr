-- local config_dirs = os.getenv("HOME") .. "/.config/hypr"
-- package.path = config_dirs .. "/?.lua" .. package.path

require("configs.displays")
require("configs.progsNkeybinds")
require("configs.autostart")
require("configs.env_var")
require("configs.visuals")
require("configs.misc")
require("configs.input")
require("configs.rules")
