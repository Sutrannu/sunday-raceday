---
title: Handoball
hero: handoball-hero.webp
featured_image: /images/handoball-hero.webp
---

In a magical land called Event Lab Island --- a land of boring
nothingness in Forza Horizon 5 --- Handoball was spawned. Much
time has passed. The dragons have long since abandoned the human
realm, and Handoball is played on estates designed for the purpose.

> Hando Ball: a combination of football, rugby and Olympic diving
or is it football? or either?

~ Belaraphon

> I'm the ball. People try to kick me into the ocean on Event Island while I'm doing my impression of 1990s American sports radio. Almost forgot. Last car to touch me is the winner.

~ Hando, the A/V Guy (the ball)

## How to play

Learn how to reset your car.
Usually, **Pause Menu** => **X** => **A**

Fast travel to the Estate at the right nipple of the map.
Find the entrance to the stadium. Hando will drive to the
starting spot, and call the ball in play.
Push him off the platform.

You need to be behind the first row of bumps before the ball
is in play. If you're not, you're a bad person.

When things get heated, FH will start ghosting cars, even
the ball. Just remember the **RULES**,
- None of this is fair
- None of it makes any sense
- None of it matters
- Winners don't complain

## Making a Stadium in FH6

December 6th, 2016. Based on "Handoball Ribbed" ShareCode `114.790.994` CR:2,590,100

To play Handoball in FH6, you need a stadium with the following.

- A platform to push Hando off
- A moat around the platform that can contain all the cars that get pushed off. Preferably without getting in the way of all the would-be sharks racing off at high speed
- The bottom of the moat has to be non-spawnable (not NavMesh, unwalkable), forcing the player to reset or rewind back to the platform
- A shed
- A starting marker in the center of the platform for Hando to park on
- (optional) A boundary marker around the starting marker for the player to stay behind

Stadiums need a ramp to enter from above.
It's unlikely to completly prevent glitches in the moat, ever. Cars will ghost, and players will need to fast-travel back to the estate. So it's recommended to place the stadium near the Estate entrance, with enough room for the entrance ramp.

### Design

Build Prefabs. Make a section of moat, a huge section of platform,
and build from there. E.g. Search prefabs for "Handoball".

The bottom of the moat could be rocks, walls, fences, etc. Anything unbreakable that will not set the spawn point. The car must remain unstable so resetting will return the player to the platform.

The CarPark: Middle Cladding prop covers the most lateral space, plenty for the width of a moat, and can be placed repeatedly while strafing. The spacing needs to be close enough to prevent smaller cars from sliding between the slats, upright.

![Online](../images/middle-cladding.png)

Based on testing; the various platform props are the best, easiest, and fastest for the platform, and the inner & outer walls of moat.

![Online](../images/platforms.png)
![Online](../images/too-narrow.png)

Motes made with slopes, channels, and props to keep the car from righting itself get complicated quickly, but may also work with enough effort.

{{< video src="video/handoball.mp4" width="600" >}}