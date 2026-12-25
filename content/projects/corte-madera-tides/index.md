---
title: "Corte Madera Creek Tides"
date: 2021-04-13
description: "Tide and flood forecasts for Corte Madera Creek in Larkspur, from a daily chart to a monthly flood outlook."
technologies: ["JavaScript", "Cloudflare Workers", "Durable Objects", "Chart.js", "NOAA API"]
timeline_badge_color: "info"
fontawesome_icon: "fa-water"
resources:
- name: featured
  src: "images/tides.png"
project_url: "https://larkspurtides.com/"
---

This started in 2021 as a simple chart of NOAA's tide predictions, with a line marking when the water is high enough
to swim. In 2026 I expanded it into a flood forecast for the creek.

It adjusts NOAA's predictions using live water levels, air pressure, wind, and NOAA's model of the bay, then checks the
results against the county's gauge at the Bon Air Road bridge. The daily chart shows when each level of flooding should
start and end, and the [monthly outlook](https://larkspurtides.com/month) estimates every high tide and its chance of flooding.

There's also a [page explaining how the forecast works](https://larkspurtides.com/methodology) and a free, read-only API.
