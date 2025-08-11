{ pkgs, config, ... }:

{
    home.file.".config/neofetch/config.conf".text = ''
        print_info() {
            info underline
            info "$(color 2)  UP " uptime
            info "$(color 3)  CPU" cpu
            info "$(color 7)  GPU" gpu
            info "$(color 5)  MEM" memory
            prin " "
        }
        distro_shorthand="on"
        memory_unit="gib"
        cpu_temp="C"
        separator=" $(color 4)>"
        stdout="off"
    '';
}
