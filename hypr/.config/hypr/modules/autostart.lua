hl.on("hyprland.start", function()
    -- Start the unit, not the binary: D-Bus activation also starts swaync.service, and two raw
    -- instances race for org.freedesktop.Notifications. `start` is a no-op if it is already running.
    hl.exec_cmd("systemctl --user start swaync.service")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
end)
