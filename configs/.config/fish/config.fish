function fish_greeting
	echo 
	echo -e (uname -ro | awk '{print " \\\\e[1mOS: \\\\e[0;32m"$0"\\\\e[0m"}')
	echo -en (uptime -p | sed 's/^up //' | awk '{print " \\\\e[1mUptime: \\\\e[0;32m"$0"\\\\e[0m"}') # packages procps
    echo -e (timedatectl show -P NTPSynchronized \
            | awk '{if ($0=="yes") print " \\\\e[1mNtp: \\\\e[0;32mOk\\\\e[0m";else print " \\\\e[1mNtp: \\\\033[0;31mOops!\\\\e[0m"}')
	echo -e (uname -n | awk '{print " \\\\e[1mHostname: \\\\e[0;32m"$0"\\\\e[0m"}') # packages lsb-release
    if command -v lsb_release > /dev/null
            echo -e (lsb_release -d \
                    | awk -F ':' '/Description/ {gsub("\t","",$2);print " \\\\e[1mDescription: \\\\e[0;32m"$2"\\\\e[0m"; exit}')
    end
    echo -e (awk -F ':' '/model name/ {print " \\\\e[1mCPU: \\\\e[0;32m"$2"\\\\e[0m"; exit}' /proc/cpuinfo)
    if command -v lspci > /dev/null
        set vgacount (lspci | grep -E "VGA" | wc -l)
        set 3dcount (lspci | grep -E "3D controller" | wc -l)
        if test $vgacount -gt 1
                echo -e (lspci | grep -E "VGA" \
                        | awk -F ':' '/VGA/ {print " \\\\e[1mVGA:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
                echo -e (lspci | grep -E "3D controller" | tail -n 1 \
                        | awk -F ':' '/3D/ {print " \\\\e[1m3D:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
        else if test $3dcount -gt 0
                echo -e (lspci | grep -E "VGA" | tail -n 1 \
                        | awk -F ':' '/VGA/ {print " \\\\e[1mVGA:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
                echo -e (lspci | grep -E "3D controller" \
                        | awk -F ':' '/3D/ {print " \\\\e[1m3D:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
        else
                echo -e (lspci | grep -E "VGA" \
                        | awk -F ':' '/VGA/ {print " \\\\e[1mVGA:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
                # echo -e (lspci | grep -E "3D controller" \
                #         | awk -F ':' '/3D/ {print " \\\\e[1m3D:\\\\e[0;32m"$3"\\\\e[0m"; exit}') # packages pciutils
        end
    end
	echo -e (echo $XDG_SESSION_TYPE \
            | awk '{print " \\\\e[1mSession: \\\\e[0;32m"$0"\\\\e[0m"}')\
            (echo $XDG_CURRENT_DESKTOP | awk '{print " \\\\e[0;32m"$0"\\\\e[0m"}')
    echo -e (whoami | awk '{print " \\\\e[1mUser: \\\\e[0;32m"$0"\\\\e[0m"}')

    echo -en (cat /sys/kernel/sched_ext/state \
            | awk '{if ($0=="enabled") print " \\\\e[1mSched-Ext: \\\\e[0;32m"$0"\\\\e[0m";\
            else print " \\\\e[1mSched-Ext: \\\\033[0;90m"$0"\\\\e[0m"}')
    if command -v scxctl > /dev/null
            echo -e (scxctl get | awk '{if ($2!="scx") print " \\\\e[0;90m"$2"\\\\e[0m";\
                    print "";exit}')
    end

	echo -e " \\e[1mDisk usage:\\e[0m"
	echo
	echo -ne (\
		df -l -h | grep -E 'dev/(xvda|sd|mapper|vda)' | \
		awk '{printf "\\\\t%s\\\\t%4s / %4s  %s\\\\n\n", $6, $3, $2, $5}' | \
		sed -e 's/^\(.*\([8][5-9]\|[9][0-9]\)%.*\)$/\\\\e[0;31m\1\\\\e[0m/' -e 's/^\(.*\([7][5-9]\|[8][0-4]\)%.*\)$/\\\\e[0;33m\1\\\\e[0m/' | \
		paste -sd ''\
	)
	echo

	echo -e " \\e[1mNetwork:\\e[0m"
	echo
	# http://tdt.rocks/linux_network_interface_naming.html
    if command -q ip
            echo -ne (\
                    ip addr show up scope global | \
                    grep -E ': <|inet' | \
                    sed \
                    -e 's/^[[:digit:]]\+: //' \
                    -e 's/: <.*//' \
                    -e 's/.*inet[[:digit:]]* //' \
                    -e 's/\/.*//'| \
                    awk 'BEGIN {i=""} /\.|:/ {print i" "$0"\\\n"; next} // {i = $0}' | \
                    sort | \
                    column -t -R1 | \
                    # public addresses are underlined for visibility \
                    sed 's/ \([^ ]\+\)$/ \\\e[4m\1/' | \
                    # private addresses are not \
                    sed 's/m\(\(10\.\|172\.\(1[6-9]\|2[0-9]\|3[01]\)\|192\.168\.\).*\)/m\\\e[24m\1/' | \
                    # unknown interfaces are cyan \
                    sed 's/^\( *[^ ]\+\)/\\\e[36m\1/' | \
                    # ethernet interfaces are normal \
                    sed 's/\(\(en\|enp\|em\|eth\)[^ ]* .*\)/\\\e[39m\1/' | \
                    # wireless interfaces are purple \
                    sed 's/\(wl[^ ]* .*\)/\\\e[35m\1/' | \
                    # wwan interfaces are yellow \
                    sed 's/\(ww[^ ]* .*\).*/\\\e[33m\1/' | \
                    sed 's/$/\\\e[0m/' | \
                    sed 's/^/\t/' \
                    )
            echo
    end
    set_color 16AA64
    echo -e ' note!: '
    # file in $HOME/note
    # note format in file
    # info
    # ...
    # warning
    # ...
    # normal
    # ...
    set colorfont 8d8674
    if test -s $HOME/note
            while read -l content
                    switch $content
                            case normal
                                    set colorfont "8d8674"
                            case info
                                    set colorfont "C38F00"
                            case warning
                                    set colorfont "dd422f"
                            case ""
                                    printf "\t*Empty"
                            case "*"
                                    set_color $colorfont
                                    printf "\t*%s\n" "$content"
                    end
            end < $HOME/note
    else
            set_color 8d8674
            printf "\t*Empty"
    end
    echo 
end

function fish_prompt
	set_color brblack
	echo -n "["(date "+%H:%M")"] "
    # set_color 427B58
    set_color 70753d
	echo -n (hostnamectl hostname)
	if [ $PWD != $HOME ]
		set_color brblack
		echo -n ':'
		# set_color 076678
		set_color 458588
		echo -n (basename $PWD)
	end
    # set_color 98971A
    set_color 427b58
	printf '%s ' (__fish_git_prompt)
	set_color AF3A03
	echo -n '| '
	# echo -n '⟩ '
	set_color normal
end

# check ssh_auth_sock exists
if test -s $HOME/.ssh/ssh_auth_sock
        set ssh_auth_sock (cat $HOME/.ssh/ssh_auth_sock)
else 
        set ssh_auth_sock ""
end

# login via tty
# if status --is-login
#     if test (tty) = "/dev/tty1"; and test -z "$WAYLAND_DISPLAY"; and test -n "$XDG_VTNR"; and test "$XDG_VTNR" -eq 1
#             exec start-hyprland
#             # mangowm
#             # set -gx WLR_NO_HARDWARE_CURSORS 1 # for vm pointer mouse upside down
#             # exec mango -d
#     end
#
# end


if status --is-interactive
   clear
   set -x EDITOR nvim
   alias ssh="TERM=xterm-256color $(command -v ssh)"
   #alias ssh="alacritty $(which ssh)"

   export GPG_TTY=$(tty)
   # ssh agent for ssh
   # ----------------------------
   # ssh gnome/keyring
   # set SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/gcr/ssh"
   # set -x SSH_AUTH_SOCK ""
   # set -x SSH_AUTH_SOCK (cat $HOME/.ssh/ssh_auth_sock)
   set -x SSH_AUTH_SOCK $ssh_auth_sock

   # ssh agent from gnupg
   # ----------------------------
   # set SSH_AGENT_PID ""
   # set -x -U SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
   # set -x -U SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/gnupg/S.gpg-agent.ssh"

   # gopass
   set -x PASSWORD_STORE_DIR $HOME/Pgp/pinned/boxpass

   # paperpass
   set -x PAPERPASS_CONFIG $HOME/.config/paperpass/paperpass.toml
   #paperbackup
   set -x PAPERBACKUP_CONFIG $HOME/.config/paperbackup/config.toml

   #rust
   export PATH="$HOME/.cargo/bin:$PATH"
   export PATH="$HOME/project/depot_tools:$PATH"
   #Go
   export PATH="$HOME/go/bin:$PATH"

   #pipx is local PATH
   export PATH="$HOME/.local/bin:$PATH"

   # git clone error RPC failed:curl 56 GnuTLS recv error (-54):Error in the pull function .
   # ```
   # export GIT_TRACE_PACKET=1
   # export GIT_TRACE=1
   # export GIT_CURL_VERBOSE=1
   # ```

   #cosmic
   #export CARGO_HOME="$srcdir/cargo-home"
   #export RUSTUP_TOOLCHAIN=stable


   #pip python venv
   #set PIP_VENV "$HOME/.venv/bin/"
   #source "$PIP_VENV/activate.fish"

   #base16_shell -->> git clone https://github.com/chriskempson/base16-shell.git ~/.config/base16-shell
   set BASE16_SHELL "$HOME/.config/base16-shell/"
   source "$BASE16_SHELL/profile_helper.fish"

   # npm packages
   set NPM_PACKAGES "$HOME/.npm-packages"
   set PATH $PATH $NPM_PACKAGES/bin
   set MANPATH $NPM_PACKAGES/share/man $MANPATH

   #android-platform
   # export PATH="/opt/android-sdk/platform-tools/:$PATH"

   #tauri android 
   if test -d /mnt/d/android-studio
           set -x JAVA_HOME /mnt/d/android-studio/jbr/
           set -x ANDROID_HOME /mnt/d/android-project/Android-Sdk/
           set -x PATH $PATH $ANDROID_HOME/cmdline-tools
           set -x PATH $PATH $ANDROID_HOME/build-tools/35.0.1
           set NDK_dir (ls -1 $ANDROID_HOME/ndk)
           set -x NDK_HOME $ANDROID_HOME/ndk/$NDK_dir
           set -x PATH $PATH $ANDROID_HOME/ndk/$NDK_dir
           set -x PATH $PATH $ANDROID_HOME/platform-tools
           # gradle home user
           set -x GRADLE_USER_HOME /mnt/d/.gradle
           # gradle home user tauri
           # set -x GRADLE_USER_HOME /mnt/d/.gradle-tauri
   end

   # override color_command
   # set -U fish_color_command 16AA64
   # set -U fish_color_param 7A4DBD

   # MANPAGE
   # man: can't open the manpath configuration file /etc/man_db.conf
   # do this: 
   # sudo aa-enforce usr.bin.man
   # or put into complain:
   # sudo aa-complain usr.bin.man || sudo aa-complain /etc/apparmor.d/usr.bin.man
   # or something related to this:
   # ERROR: Profile for /usr/lib/@{chromium}/@{chromium} exists in /etc/apparmor.d/chromium_browser 
   # and {'f': '/etc/apparmor.d/chromium', 'p': 'chromium', 're': AARE('/usr/lib/@{chromium}/@{chromium}')}

   # Apparmor disabled manpage 
   # sudo apparmor_parser -R /etc/apparmor.d/usr.bin.man
   # Apparmor enabled manpage 
   # sudo apparmor_parser /etc/apparmor.d/usr.bin.man
   if command -v mandb > /dev/null
           set MANPATH (manpath) $MANPATH
           set -g man_blink -o red
           set -g man_bold -o green
           set -g man_standout -b black 93a1a1
           set -g man_underline -u 93a1a1
   end

end

# tor/arti command
abbr -a whereami 'curl --socks5-hostname localhost:9150 https://ipinfo.io'
abbr -a whereamme 'curl --socks5-hostname localhost:9150 https://ip.me'
abbr -a chromium_arti 'chromium --proxy-server="socks5://127.0.0.1:9150"'

#reflector mirror sync in arch
if command -v reflector > /dev/null
        abbr -a mirror_sync 'sudo reflector -c NL -p https --sort age --sort score -l 20 --save /etc/pacman.d/mirrorlist'
end

if command -v webtorrent > /dev/null
        abbr -a wt 'webtorrent download'
end

# system monitor cli
if command -v btm > /dev/null
        abbr -a monitors 'btm --theme gruvbox-light -T'
        # config `~/.config/bottom/bottom.toml`
        # now just use `btm`
end
#sudo-rs
if command -v sudo-rs > /dev/null
        abbr -a sudo 'sudo-rs'
end

#dust 
if command -v dust > /dev/null 
        abbr -a size 'dust -d 1 -c -B -o si'
end

#mail sync
if command -v mbsync > /dev/null
        abbr -a mail_sync 'mbsync -c ~/.config/mutt/.mbsyncrc -a'
end
# mail / neomutt
if command -v neomutt > /dev/null
        abbr -a mail 'neomutt'
end

#git
if command -v git > /dev/null
        abbr -a g git
        abbr -a gc 'git checkout'
        abbr -a ga 'git add -p'
        abbr -a gl 'git log --all --decorate --oneline -50 --graph'
        abbr -a gld 'git log --all --pretty=format:"%C(#655e5c)[%ad] %C(Yellow)%h %C(auto)%(decorate:tag=,separator= ) %Creset%s %C(#366146)%an" --date=short -50 --graph'
        abbr -a gs 'git status'
        abbr -a gss 'git diff --cached'
        abbr -a gsm 'git submodule update --init --recursive'
        abbr -a gr 'git rebase -i HEAD~3'
        abbr -a pcg 'git push codeberg main && git push github main'
        abbr -a pcgf 'git push codeberg main -f && git push github main -f'
end

#cargo
if command -v cargo > /dev/null
        abbr -a cbn 'cargo b && dunstify -u normal -i "/home/rigel/.local/share/icons/rustacean-flat-happy.svg"  "🦀 cargo compilling finished!"'
        abbr -a crn 'cargo b -r && dunstify -u normal -i "/home/rigel/.local/share/icons/rustacean-flat-happy.svg"  "🦀 cargo compilling finished!"'
        abbr -a crns 'cargo b --profile release-small -j2 && dunstify -u normal -i "/home/rigel/.local/share/icons/rustacean-flat-happy.svg"  "🦀 cargo compilling finished!"'
        abbr -a cb 'cargo b'
        abbr -a cr 'cargo r'
        abbr -a cc 'cargo c'
        abbr -a cw 'cargo c --workspace'
        abbr -a cn 'cargo new'
        abbr -a cnb 'cargo new --bin'
        abbr -a cnl 'cargo new --lib'
        # .
        # ├── Cargo.toml
        # ├── examples
        # │   └── example.rs
        # └── src
        # └── main.rs
        #
        # cargo r --example [name file of examples]
        abbr -a cx 'cargo r --example'
end

#mini-redis
if command -v mini-redis-server > /dev/null
        abbr -a mr 'mini-redis-server --port 7000'
end

#A cat clone with syntax highlighting https://github.com/sharkdp/bat
if command -v bat > /dev/null
        abbr -a cat 'bat'
        abbr -a bat 'cat'
end

if command -v yazi > /dev/null
        abbr -a ya 'yazi'
        abbr -a y 'yazi'
end

if command -v fd > /dev/null
        abbr -a ft 'fd -H -t f -d 1' #find type file max deep 1 
        abbr -a fd1 'fd -H -t d -d 1' #find type directory max deep 1 
end

if command -v nvim > /dev/null
        abbr -a v 'nvim'
        abbr -a vi 'nvim'
        abbr -a vim 'nvim'
        abbr -a ndiff 'nvim -d'
end

if command -v hyprctl > /dev/null
        abbr -a cursor_phinger_dark 'hyprctl setcursor "phinger-cursors-dark" 14'
        abbr -a cursor_pop 'hyprctl setcursor "Pop" 20'
        abbr -a cursor_cap 'hyprctl setcursor "Capitaine" 12'
end


#duplex ethernet speed
abbr -a .duplex1000 'sudo ethtool -s enp4s0 speed 1000 duplex full autoneg on'
abbr -a .duplex100 'sudo ethtool -s enp4s0 speed 1000 duplex full autoneg on'
abbr -a .duplexshow 'sudo ethtool enp4s0'

#activate python venv manual
#to deactive just type: deactive
abbr -a .venv 'source $HOME/.venv/bin/activate.fish'

if command -v eza > /dev/null
	abbr -a l 'eza'
	abbr -a ls 'eza'
	abbr -a ll 'eza -la'
	abbr -a lg 'eza -l -G'
	abbr -a llg 'eza -la -G'
	abbr -a lll 'eza -la'
else
	abbr -a l 'ls'
	abbr -a ll 'ls -l'
	abbr -a lll 'ls -la'
end

# df dont show tmpfs
if command -v df > /dev/null
   abbr -a drives 'df -x tmpfs -hT'
end

#clipboard wayland 
#abbr -a .bc '$HOME/utility/clear-clipboard-wayland-hyprland'
function .bc 
        if command -v wl-copy > /dev/null
                wl-copy -c
        else 
                printf "wl-copy not found"
        end
end

#paru 
if command -v paru > /dev/null
   abbr -a p 'paru'
end

#if test -f /usr/share/autojump/autojump.fish;
#	source /usr/share/autojump/autojump.fish;
#end

# Nix shell profiles
if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish;
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish;
end
# End Ni

#check ssh_auth_sock exist!
if test -e !$HOME/.ssh/ssh_auth_sock;
        if test -d !$HOME/.ssh;
                mkdir $HOME/.ssh
        end
        touch $HOME/.ssh/ssh_auth_sock
end

#ssh-agent start
abbr -a list_ssh_agent 'ps -e | grep \'ssh\' && cat $HOME/.ssh/ssh_auth_sock'
function start_ssh_agent
        eval (ssh-agent -c) 
        ssh-add ~/.ssh/brandon
        ssh-add ~/.ssh/hive_wendy_mldsa
        ssh-add ~/.ssh/id_ecdsa
        echo $SSH_AUTH_SOCK > $HOME/.ssh/ssh_auth_sock
        timeout_ssh_agent
end

#ssh-agent start lan
abbr -a list_ssh_lan 'ps -e | grep \'ssh\' && cat $HOME/.ssh/ssh_auth_sock'
function start_ssh_agent_lan
        eval (ssh-agent -c) 
        ssh-add ~/.ssh/brandon
        ssh-add ~/.ssh/hive_wendy_mldsa
        ssh-add ~/.ssh/kate_opnsense
        echo $SSH_AUTH_SOCK > $HOME/.ssh/ssh_auth_sock
        timeout_ssh_agent
end

#ssh-agent gpg Auth
function start_ssh_agent_gpg
        set -x SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
        sed -i 's:pinentry-program /usr/bin/pinentry-curses:# pinentry-program /usr/bin/pinentry-curses:g' ~/.gnupg/gpg-agent.conf
        sed -i 's:# pinentry-program /usr/bin/pinentry-gtk:pinentry-program /usr/bin/pinentry-gtk:' ~/.gnupg/gpg-agent.conf
        gpgconf --launch gpg-agent
end

function stop_ssh_agent_gpg
        set -x SSH_AUTH_SOCK ""
        sed -i 's:# pinentry-program /usr/bin/pinentry-curses:pinentry-program /usr/bin/pinentry-curses:g' ~/.gnupg/gpg-agent.conf
        sed -i 's:pinentry-program /usr/bin/pinentry-gtk:# pinentry-program /usr/bin/pinentry-gtk:' ~/.gnupg/gpg-agent.conf
        gpgconf --kill all
end

#ssh-agent github start 
function start_ssh_agent_only_git
        eval (ssh-agent -c) 
        ssh-add ~/.ssh/id_ecdsa
        echo $SSH_AUTH_SOCK > $HOME/.ssh/ssh_auth_sock
        timeout_ssh_agent
end

function stop_ssh_agent
        set get_pid (ps -e | rg -i "ssh" | awk '{print $1}')
        kill $get_pid
        cat /dev/null > $HOME/.ssh/ssh_auth_sock
        set -x SSH_AUTH_SOCK ""
end

function list_ssh_agent
        ssh-add -L
        ps -e | grep 'ssh'
        cat $HOME/.ssh/ssh_auth_sock
end

#timeout
function timeout_ssh_agent
        set delay 3600
        set realdelay (math -s0 "$delay/60")
        if command -v dunstify > /dev/null
                dunstify -u normal -i "/home/rigel/.local/share/icons/ssh.png" "SSH AGENT Timeout: $realdelay minute"
                $HOME/.config/fish/timeout-ssh-agent.fish -t $delay &
        else 
                printf "No notify Agent found!"
        end 
        # # native hyprland notify
        # if command -v hyprctl > /dev/null
        #         hyprctl notify 1 5000 "rgb(16985A)" "SSH Agent Timeout: $delay second"
        #         $HOME/.config/fish/timeout-ssh-agent.fish -t $delay &
        # else 
        #         printf "No notify Agent found!"
        # end
end

function timeout_clipboard
        $HOME/.config/fish/timeout-clipboard.fish &
end

#dunst
function stop_dunst
        set dunst_pid (cat $HOME/.config/dunst/dunst_sock)
        if test "$dunst_pid"
                kill $dunst_pid
                cat /dev/null > $HOME/.config/dunst/dunst_sock
        else 
                printf "No Pid available!"
        end
end

#fzf_key_bindings
function fish_user_key_bindings
	fzf_key_bindings
end

# bluetooth start
function start_bt
        sudo systemctl start bluetooth.service
end
# bluetooth stop
function stop_bt
        sudo systemctl stop bluetooth.service
end
# bluetooth show
function show_bt
        sudo systemctl stop bluetooth.service
end

#arti tor rust
function start_arti
        if command -v arti > /dev/null
                export all_proxy="socks5://localhost:9150"
                arti proxy -l info &
        end
end
function stop_arti
        if command -v arti > /dev/null
                export all_proxy=""
                kill arti
        end
end

#torsocks
function start_tor 
        if command -v torsocks > /dev/null
                sudo systemctl start tor
        end
end
function stop_tor
        if command -v torsocks > /dev/null
                sudo systemctl stop tor
        end
end

function list_dunst
        ps -e | grep 'dunst'
end

# Type - to move up to top parent dir which is a repository
function d
	while test $PWD != "/"
		if test -d .git
			break
		end
		cd ..
	end
end

# ssh
function rpi
        if command -v ssh > /dev/null; and test (count $argv) -eq 0
                ssh rpi
        else 
                ssh -t rpi $argv[1..]
        end
end
function hive
        if command -v ssh > /dev/null; and test (count $argv) -eq 0
                ssh hive
        else 
                ssh -t hive $argv[1..]
        end
end
function rick
        if command -v ssh > /dev/null
                ssh rick
        end
end

#battery
function battery_status
        if command -v upower > /dev/null
                set_color green;
                printf "Battery_BAT1\n"
                printf "------------\n"
                set_color normal
                upower -i /org/freedesktop/UPower/devices/battery_BAT1 
                set_color green;
                printf "line_power_ACAD\n"
                printf "---------------\n"
                set_color normal;
                upower -i /org/freedesktop/UPower/devices/line_power_ACAD
                set_color green;
                printf "DisplayDevice\n"
                printf "-------------\n"
                set_color normal;
                upower -i /org/freedesktop/UPower/devices/DisplayDevice
        else 
                printf "upower binaries not foun!"
        end
end

function loop_battery_status
        while true
                clear
                battery_status
                sleep 1
        end
end

# enter chroot hdd & mount tails persistent luks
# ---------------------------------------------------
function hdd-open
        printf "Open LUKS \n"
        sudo cryptsetup open /dev/sda4 lukscrypt
        sleep 2
        if test -b /dev/vg_arch/lv_root
                sudo mount /dev/vg_arch/lv_root /mnt/arch-chroot/
                sudo mount --mkdir /dev/vg_arch/lv_home /mnt/arch-chroot/home/
                sudo mount --mkdir /dev/sda1 /mnt/arch-chroot/boot/
                printf "Enter arch-chroot \n"
                sudo arch-chroot /mnt/arch-chroot/
        else
                return
        end
end
function hdd-closed
        if test -b /dev/vg_arch/lv_root
                printf "Umount block device \n"
                sudo umount -R /mnt/arch-chroot/
                sudo vgchange -an
                sudo cryptsetup close lukscrypt
                printf "Exit okay \n"
        else
                return
        end
end
function tails-enter
        printf "Open Tails LUKS \n"
        sudo cryptsetup open /dev/sdc2 tails
        sleep 2
        if test -b /dev/mapper/tails
                sudo mount /dev/mapper/tails /mnt/tails/
                cd /mnt/tails
        else
                return
        end
end
function tails-exit
        if test -b /dev/mapper/tails
                sudo umount /mnt/tails
                sudo cryptsetup close tails
                printf "Exit okay \n"
        else
                return
        end
end
# ---------------------------------------------------

# virtio qemu/kvm
# Libvirt is moving from a single monolithic daemon to separate modular daemon
# ---------------------------------------------------
function start_virtio --description "Start libvirt socket etc & start virtio"
        # if test (systemctl is-active virtnetworkd.socket) = "inactive"; 
        #         and test (systemctl is-active virtstoraged.socket) = "inactive"
        #         and test (systemctl is-active virtnodedevd.socket) = "inactive"
        #         and test (systemctl is-active virtqemud.socket) = "inactive"
        #
        #         sudo systemctl start --now virtnetworkd.socket virtstoraged.socket virtnodedevd.socket
        #         sudo systemctl start --now virtqemud.socket
        # end
        sudo virsh net-start default
end
function stop_virtio --description "stop network virtio"
        # if test (systemctl is-active virtnetworkd.socket) = "inactive"; 
        #         and test (systemctl is-active virtstoraged.socket) = "inactive"
        #         and test (systemctl is-active virtnodedevd.socket) = "inactive"
        #         and test (systemctl is-active virtqemud.socket) = "inactive"
        #
        #         echo "virtio already stop!!"
        #         return
        # end
        sudo virsh net-destroy default
        # sudo systemctl stop --now virtnetworkd.socket virtstoraged.socket virtnodedevd.socket
        # sudo systemctl stop --now virtqemud.socket
end
# ---------------------------------------------------


# mask tpm systemd slow down boot
# ---------------------------------------------------
function mask_tpm --description "mask tpm cause slow boot time systemd"
        sudo systemctl mask dev-tpmrm0.device
        sudo systemctl mask dev-tpm0.device
end
function unmask_tpm --description "unmask tpm"
        sudo systemctl unmask dev-tpmrm0.device
        sudo systemctl unmask dev-tpm0.device
end
# ---------------------------------------------------

# Fish git prompt
set __fish_git_prompt_showuntrackedfiles 'yes'
set __fish_git_prompt_showdirtystate 'yes'
set __fish_git_prompt_showstashstate ''
set __fish_git_prompt_showupstream 'none'
set -g fish_prompt_pwd_dir_length 3

# colored man output
# from http://linuxtidbits.wordpress.com/2009/03/23/less-colors-for-man-pages/
setenv LESS_TERMCAP_mb \e'[01;31m'       # begin blinking
setenv LESS_TERMCAP_md \e'[01;38;5;74m'  # begin bold
setenv LESS_TERMCAP_me \e'[0m'           # end mode
setenv LESS_TERMCAP_se \e'[0m'           # end standout-mode
setenv LESS_TERMCAP_so \e'[38;5;246m'    # begin standout-mode - info box
setenv LESS_TERMCAP_ue \e'[0m'           # end underline
setenv LESS_TERMCAP_us \e'[04;38;5;146m' # begin underline

set -gx FZF_DEFAULT_COMMAND 'fd --type file --follow'
set -gx FZF_CTRL_T_COMMAND 'fd --type file --follow'
set -gx FZF_DEFAULT_OPTS '--height 20% --walker-skip .git,node_modules,target'
# set -gx FZF_CTRL_R_OPTS "--with-nth 1,3.. --bind 'alt-t:change-with-nth(2..|3..|1,3..)'"

function fish_user_key_bindings
	bind \cz 'fg>/dev/null ^/dev/null'
	if functions -q fzf_key_bindings
		fzf_key_bindings
	end
end

abbr -a yr 'cal -y'
abbr -a e nvim
abbr -a m make
abbr -a o xdg-open
abbr -a vimdiff 'nvim -d'
abbr -a ct 'cargo t'

abbr -a cle 'clear'
abbr -a cl 'clear'
abbr -a .lua 'cd $HOME/.config/nvim/lua'
abbr -a .packer 'nvim $HOME/.config/nvim/lua/bigort/packer.lua'
abbr -a .after 'nvim $HOME/.config/nvim/after/plugin/bigort/init.lua'
abbr -a .bspwm 'nvim $HOME/.config/bspwm/bspwmrc'
abbr -a .sxhkd 'nvim $HOME/.config/sxhkd/sxhkdrc'
abbr -a .fish 'nvim $HOME/.config/fish/config.fish'
abbr -a .alacritty 'nvim $HOME/.config/alacritty/alacritty.toml'
abbr -a .hypr 'nvim $HOME/.config/hypr'
abbr -a .mango 'nvim $HOME/.config/mango'
abbr -a .waybar 'nvim $HOME/.config/waybar'
abbr -a .project 'cd $HOME/project'
abbr -a .dotfiles 'cd $HOME/project/dotfiles'
abbr -a .paper 'nvim $HOME/project/paperbackup/src/main.rs'
abbr -a .pinguin 'nvim $HOME/project/pinguin-graphql/src/main.rs'
abbr -a .t 'tmux new -s rigel'
abbr -a .ta 'tmux a'
abbr -a .bwarden 'gpg -d $HOME/.nextcloud/Kleopatra.box/brandon/bwarden-brandon.asc && gpgconf --kill all'
abbr -a gree 'fish_greeting'
abbr -a .config 'cd $HOME/.config/'

abbr -a .db_pinguin 'psql -h 192.168.100.144 -p 5432 db_pinguin -U stomp'
abbr -a .nix-list 'nix-env -q'
abbr -a .nix-update 'nix-env -u'
#upgrade nix 
#abbr -a .nix-env-upgrade 'nix-channel --update; nix-env --install --attr nixpkgs.nix nixpkgs.cacert; systemctl daemon-reload; systemctl restart nix-daemon'

abbr -a .ipv6_off 'sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1'
abbr -a .ipv6_on 'sudo sysctl -w net.ipv6.conf.all.disable_ipv6=0' # use for gaming

abbr -a fa 'fastfetch'
abbr -a stop_network 'sudo systemctl stop NetworkManager'
abbr -a start_network 'sudo systemctl start NetworkManager'
abbr -a start_ssh 'sudo systemctl start sshd'
abbr -a stop_ssh 'sudo systemctl stop sshd'

#printer service
abbr -a start_printer 'sudo systemctl start cups'
abbr -a stop_printer 'sudo systemctl stop cups'

#v4l2loopback
abbr -a v4l2_load 'sudo modprobe v4l2loopback video_nr=2 card_label=v4l2loopback_screen_sharing exclusive_caps=1'
abbr -a v4l2_unload 'sudo modprobe -r v4l2loopback'
abbr -a v4l2_list 'v4l2-ctl --list-devices'

#wf-recorder screen_sharing full screen
abbr -a screen_sharing 'wf-recorder --muxer=v4l2 --codec=rawvideo --file=/dev/video2 -x yuv420p'
#wf-recorder screen_sharing portion of the screen (need install slurp)
abbr -a screen_sharing_portion 'wf-recorder -g "$(slurp)" --muxer=v4l2 --codec=rawvideo --file=/dev/video2 -x yuv420p'

#v4l2loopback droid
# https://github.com/Genymobile/scrcpy/blob/v2.3.1/doc/camera.md
# https://github.com/Genymobile/scrcpy/blob/v2.3.1/doc/v4l2.md
abbr -a droid-list-camera 'scrcpy --list-cameras'
abbr -a droid-list-camera-sizes 'scrcpy --list-camera-sizes'
abbr -a droid-camera-front 'scrcpy --video-source=camera --camera-size=720x480 --camera-facing=front --camera-fps=30 \
--orientation=270 --no-audio --v4l2-sink=/dev/video2'
abbr -a droid-camera-back 'scrcpy --video-source=camera --camera-size=720x480 --camera-facing=back --camera-fps=30 \
--orientation=90 --no-audio --v4l2-sink=/dev/video2'
abbr -a droid-adb-network 'adb tcpip 12001'

#bluetooth
abbr -a bt_log 'sudo journalctl --since=today -f | rg -i "bluetooth"'
abbr -a bt_dmesg 'sudo dmesg -w'

# wifi
# Force the release of current leases to clear duplicate IPs assigned to the interface
abbr -a wifi_duplicateip 'sudo ip addr flush dev wlan0' 

#btrfs snapshot
abbr -a snap_home 'sudo btrfs subvolume snapshot /home /.snapshots/@home_(date +"%m%d%y-%I%M%P")'
abbr -a snap_root 'sudo btrfs subvolume snapshot / /.snapshots/@root_linux-(uname -a | awk \'{print $3}\')_(date +"%m%d%y-%I%M%P")'

#7z
abbr -a 7-c '7z a -mem=AES256 -tzip -p' # archive_name file_name_or_directories
abbr -a 7-t '7z t' # archive_name file_name_or_directories
abbr -a 7-x '7z x' # archive_name file_name_or_directories

# sshfs
abbr -a nixvm-open 'sshfs nixvm:/home/rigel/codes $HOME/sshfs-mount -C'
abbr -a nixvm-close 'fusermount3 -u $HOME/sshfs-mount'
