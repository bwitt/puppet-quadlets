# frozen_string_literal: true

# Talk to the user manager directly: on Fedora 44, SELinux denies dbus-broker
# the ssh session's pipe, so systemctl --machine fails
def user_systemctl(user, args)
  command(%(runuser -u #{user} -- env XDG_RUNTIME_DIR=/run/user/$(id -u #{user}) systemctl --user #{args}))
end
