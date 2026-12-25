---
title: "{{ replace .File.ContentBaseName "-" " " | title }}"
date: {{ .Date }}
description: "Description here"
technologies: ["javascript"]
timeline_badge_color: "primary" # primary | success | warning | danger | info
fontawesome_icon: "fa-code"
# Put a screenshot in images/ and uncomment:
# resources:
# - name: featured
#   src: "images/screenshot.png"
# project_url: "https://example.com/"
---
