# LFG Player Location

Ever looked at the Group Finder and wondered whether that healer is right around the corner or on the other side of the world? This addon tells you.

LFG Player Location adds a small line to every solo player in the Group Finder list showing which zone they're in right now. You'll see it on the right side of the row, on the same line as their playstyle:

<img width="618" height="655" alt="image" src="https://github.com/user-attachments/assets/7ec8cb3e-d6ee-4d1b-84fd-19d4943b5747" />

So you can pick someone who's actually nearby instead of waiting ten minutes for them to fly across Kalimdor.

## What it does

- Shows the current zone of every player who's looking for a group on their own.
- Leaves groups alone. It only adds the zone for solo players, so the list doesn't get cluttered.
- Greys out the zone for listings that have been delisted.
- Doesn't change anything else in the Group Finder. It just adds the zone text.

## How to use it

There's nothing to set up. Install it, open the Group Finder, search as usual, and the zones show up on their own.

## Good to know

- The zone is where the player was when you hit search. If they've moved since then, search again to refresh it.
- Sometimes the game doesn't share a player's zone, for example during certain chat restrictions. When that happens, the row just looks like it normally would.
- Very long zone names may get cut off with "..." if there isn't enough room.

## Installation

Copy the `LFGPlayerLocation` folder into:

```
World of Warcraft\_forever_\Interface\AddOns\
```

Then restart the game or type `/reload`, and make sure **LFG Player Location** is ticked in the AddOns list on the character select screen.

## Compatibility

Made for World of Warcraft Forever. It works alongside other addons, but if you're running another Group Finder addon that also changes the list rows, the two might get in each other's way.
