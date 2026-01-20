#!/bin/bash

# Script to add a new Project Euler problem

set -e  # Exit on error

# Check if problem number is provided
if [ -z "$1" ]; then
    echo "Usage: ./add-problem.sh <problem_number> [problem_title]"
    echo "Example: ./add-problem.sh 3 \"Largest prime factor\""
    exit 1
fi

PROBLEM_NUM=$1
PROBLEM_TITLE=${2:-"Problem Title"}

# Format problem number with leading zeros (e.g., 3 -> 003)
PROBLEM_DIR=$(printf "%03d" "$PROBLEM_NUM")
PROBLEM_EXEC=$(printf "problem%03d" "$PROBLEM_NUM")

echo "Adding Project Euler Problem $PROBLEM_NUM..."

# Create problem directory
mkdir -p "problems/$PROBLEM_DIR"

# Create Main.hs file
cat > "problems/$PROBLEM_DIR/Main.hs" << EOF
module Main where

-- Problem $PROBLEM_NUM: $PROBLEM_TITLE
-- TODO: Add problem description

solution :: Int
solution = 0  -- TODO: implement solution

main :: IO ()
main = do
  putStrLn "Project Euler - Problem $PROBLEM_NUM"
  putStrLn "$PROBLEM_TITLE"
  putStrLn \$ "Answer: " ++ show solution
EOF

echo "✓ Created problems/$PROBLEM_DIR/Main.hs"

# Add executable to package.yaml
cat >> package.yaml << EOF

  $PROBLEM_EXEC:
    main:                Main.hs
    source-dirs:         problems/$PROBLEM_DIR
EOF

echo "✓ Added executable to package.yaml"

# Build the project
echo ""
echo "Building project..."
stack build

echo ""
echo "✅ Problem $PROBLEM_NUM added successfully!"
echo ""
echo "Next steps:"
echo "  1. Edit problems/$PROBLEM_DIR/Main.hs to implement your solution"
echo "  2. Run with: stack exec $PROBLEM_EXEC"
