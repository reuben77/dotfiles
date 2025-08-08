function clean_path --description 'Remove duplicate entries from PATH'
    # Get unique PATH entries while preserving order
    set -l new_path
    for path in $PATH
        if not contains $path $new_path
            set -a new_path $path
        end
    end
    
    # Set the cleaned PATH
    set -gx PATH $new_path
    
    echo "PATH cleaned. Removed "(math (count $PATH) - (count $new_path))" duplicate entries."
    echo "New PATH has "(count $new_path)" entries."
end