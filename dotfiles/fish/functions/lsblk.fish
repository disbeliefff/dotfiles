function lsblk --description "List disks and partitions on macOS (diskutil wrapper)"
    if contains -- -h $argv; or contains -- --help $argv
        echo "Usage: lsblk [internal|external|<device>] [-plist]"
        echo ""
        echo "macOS wrapper around 'diskutil list'."
        echo "For APFS containers and volumes: diskutil apfs list"
        return 0
    end

    diskutil list $argv
end
