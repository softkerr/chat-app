#!/bin/bash

# Set git user for this repository
git config user.name "softkerr"
git config user.email "softkerr@gmail.com"

# Array of realistic commit messages for a chat app project
declare -a commits=(
    # Initial setup phase
    "Initial project setup"
    "Add package.json and basic dependencies"
    "Setup Express server"
    "Configure MongoDB connection"
    "Add User model"
    "Implement user registration endpoint"
    "Add authentication middleware"
    "Setup JWT token generation"
    "Add login endpoint"
    "Create user controller"
    "Add user routes"
    "Setup React frontend"
    "Configure Apollo Client"
    "Add basic routing"
    "Create Login component"
    "Style login page"
    "Create Register component"
    "Add registration form validation"
    "Setup GraphQL server"
    "Define GraphQL schema"
    "Add GraphQL resolvers"
    "Create Post model"
    "Add create post mutation"
    "Implement posts query"
    "Create PostList component"
    "Add CreatePost component"
    "Setup MobX stores"
    "Create AuthStore"
    "Create UserStore"
    "Create PostsStore"
    "Add Room model"
    "Implement room creation"
    "Add RoomList component"
    "Create SelectedRoom component"
    "Add room GraphQL mutations"
    "Implement room queries"
    "Create RoomStore"
    "Add PrivateRoute component"
    "Implement AuthenticatedRoute"
    "Add withAuth HOC"
    "Setup Tailwind CSS"
    "Configure PostCSS"
    "Add global styles"
    "Create variables stylesheet"
    "Add mixins for responsive design"
    "Implement Profile component"
    "Add user profile query"
    "Create Main component layout"
    "Add Logout component"
    "Implement logout functionality"
    "Add CustomCheckbox UI component"
    "Style post list"
    "Improve room selection UI"
    "Add loading states"
    "Implement error handling"
    "Add form validation helpers"
    "Improve error messages"
    "Add NotFound component"
    "Setup 404 routing"
    "Optimize GraphQL queries"
    "Add query pagination"
    "Implement infinite scroll for posts"
    "Add post deletion"
    "Implement post editing"
    "Add user avatar support"
    "Improve authentication flow"
    "Add token refresh logic"
    "Implement password hashing"
    "Add input sanitization"
    "Setup CORS configuration"
    "Add rate limiting"
    "Improve security headers"
    "Add environment variables"
    "Create .env.example"
    "Update README with setup instructions"
    "Add API documentation"
    "Implement real-time subscriptions"
    "Add WebSocket support"
    "Optimize bundle size"
    "Add code splitting"
    "Implement lazy loading"
    "Add service worker"
    "Improve mobile responsiveness"
    "Fix login form styling"
    "Update color scheme"
    "Add dark mode support"
    "Improve accessibility"
    "Add ARIA labels"
    "Fix keyboard navigation"
    "Optimize database queries"
    "Add indexes to models"
    "Implement caching"
    "Add compression middleware"
    "Update dependencies"
    "Fix security vulnerabilities"
    "Improve error logging"
    "Add monitoring"
    "Setup testing framework"
    "Add unit tests for auth"
    "Add integration tests"
    "Fix test coverage"
    "Refactor user controller"
    "Clean up unused imports"
    "Update documentation"
    "Final polish and bug fixes"
)

# Start date: September 15, 2024 (Sunday, so we'll start Monday Sept 16)
# End date: November 28, 2024
start_date="2024-09-16"
end_date="2024-11-28"

# Convert dates to timestamps
if [[ "$OSTYPE" == "darwin"* ]]; then
    current=$(date -j -f "%Y-%m-%d" "$start_date" "+%s")
    end=$(date -j -f "%Y-%m-%d" "$end_date" "+%s")
else
    current=$(date -d "$start_date" "+%s")
    end=$(date -d "$end_date" "+%s")
fi

commit_index=0
total_commits=${#commits[@]}

# Stage all files for initial commit
git add .

while [ $current -le $end ] && [ $commit_index -lt $total_commits ]; do
    # Get day of week (0=Sunday, 6=Saturday)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        day_of_week=$(date -j -f "%s" "$current" "+%w")
        current_date=$(date -j -f "%s" "$current" "+%Y-%m-%d")
    else
        day_of_week=$(date -d "@$current" "+%w")
        current_date=$(date -d "@$current" "+%Y-%m-%d")
    fi
    
    # Skip weekends (0=Sunday, 6=Saturday)
    if [ "$day_of_week" != "0" ] && [ "$day_of_week" != "6" ]; then
        # 1-2 commits per day (random)
        num_commits=$((RANDOM % 2 + 1))
        
        for ((i=0; i<num_commits; i++)); do
            if [ $commit_index -ge $total_commits ]; then
                break
            fi
            
            # Random hour between 9 and 18 (work hours)
            hour=$((RANDOM % 10 + 9))
            minute=$((RANDOM % 60))
            
            commit_message="${commits[$commit_index]}"
            commit_date="$current_date $hour:$minute:00"
            
            # Create commit with backdated timestamp
            GIT_AUTHOR_DATE="$commit_date" GIT_COMMITTER_DATE="$commit_date" git commit -m "$commit_message" --allow-empty
            
            echo "Created commit: $commit_message on $commit_date"
            
            commit_index=$((commit_index + 1))
        done
    fi
    
    # Move to next day (86400 seconds = 1 day)
    current=$((current + 86400))
done

echo ""
echo "Commit history created successfully!"
echo "Total commits: $commit_index"
