#!/usr/bin/env python3
# Read the saved API responses and print a short summary.

import json
from pathlib import Path

api_folder = Path(__file__).resolve().parent

with (api_folder / "github_profile.json").open(encoding="utf-8") as file:
    profile = json.load(file)

with (api_folder / "sample_posts.json").open(encoding="utf-8") as file:
    posts = json.load(file)

print("GitHub Profile Summary")
print(f"Name: {profile.get('name') or 'Not set'}")
print(f"Public repositories: {profile.get('public_repos')}")
print(f"Followers: {profile.get('followers')}")
print(f"Joined: {profile.get('created_at')}")
print(f"JSONPlaceholder posts: {len(posts)}")
