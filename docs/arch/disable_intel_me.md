### Intel Mei disable modules

```
# https://github.com/MangoKiwiPlumGrape/intel-me-disable

sudo tee /etc/modprobe.d/disable-intel-me.conf << 'EOF'
blacklist mei
blacklist mei_me
blacklist mei_gsc
blacklist mei_vsc
blacklist intel_vsec
blacklist intel_csme
blacklist intel_pmt
blacklist pmt_telemetry
options mei off
options mei_me off
options mei_gsc off
EOF

sudo mkinitcpio -P
sudo reboot
```
