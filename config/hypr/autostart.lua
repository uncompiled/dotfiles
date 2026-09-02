-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Reapply webcam tuning (resets to defaults on every USB reconnect/reboot).
o.exec_on_start("v4l2-ctl -d /dev/video0 --set-ctrl=auto_exposure=3,sharpness=4,contrast=15")
