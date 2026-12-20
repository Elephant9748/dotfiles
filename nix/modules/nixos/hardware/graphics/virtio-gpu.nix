{
  flake.modules.nixos."virtio-gpu" = {
    # opengl vm
    # setting on vm manager GUI on host machine
    # <graphics type="spice">
    #    <listen type="none"/>
    #    <image compression="off"/>
    #    <gl enable="yes" rendernode="/dev/dri/by-path/pci-0000:00:02.0-render"/> # this just pick either betweeb 2 gpu
    # </graphics>
    # <video>
    #       <model type="virtio" heads="1" primary="yes">
    #         <acceleration accel3d="yes"/>
    #       </model>
    #       <alias name="video0"/>
    #       <address type="pci" domain="0x0000" bus="0x00" slot="0x01" function="0x0"/>
    # </video>

    # hardware.opengl.enable = true;
    # hardware.graphics.enable = true;
  };
}
