# Unreal Estate
## Rishi Aitha

### Milestone 3

#### What I've Finished
- I have made very little progress since milestone 2. I worked on some bug fixes, added some new backgrounds and sprites, and made things slightly better.
- Some things which were in-progress I've temporarily reverted just so I have something functional to submit.
- I ended up getting really sick since around Wednesday, and since then haven't been able to do much more, so I delayed submitting.
- Since it has already been quite a while though I realized I should submit what I have. I apologize for the late submission.
- I plan on continuing work very heavily throughout this week however, since I have very little other work for finals, so hopefully I can meet all the requirements and get a solid version of the game (even if that means having multiple levels just be recolorings and slight redesigns, and scrapping some intermediate features like dialogue menus which were already nice-to-haves).

### Milestone 2

#### What I've Finished
- I've finished randomization and added screen scrolling to make room for more houses
- Randomization avoids duplicates and picks a random correct house
- The player can find the correct house to bring up their score, and after increasing it enough, they win!
- This means the theoretical game loop is functional.
    - However, I have much to do in terms of improving the score system and adding a timer.
- I created a sidebar to display the in-game UI.
    - And modified the edge detection and screen shifting to account for that.
- I also set up a sprite-based text system to show the score, since I can't use tilemap editing for it or the houses will cover it up.
- I made a timer that ticks down so you can try and find as many as possible within the limit and a high score gets saved at the end.
- I fixed a lot of display bugs, did some sprite management, and cleaned up some code.
- I adjusted player movement slightly as well.

- I've found that identifying the houses is actually relatively challenging (of course the sprites are bad now) and it is interesting to try and keep track of all the different designs throughout the level! So hopefully I'm off to a good start here.

- Next, I plan on making a more comprehensive score system I've designed, setting up the three level state machine, and creating menus and dialogue display.
    - I'd also like to add enemies to the gameplay since it can be a little boring to just drive around.

### Milestone 1

#### Controls
- Navigating the menus is possible mostly with START and SELECT
- From main menu: START to play, SELECT for instructions
- From instructions: START to play, SELECT for main menu
- From game: SELECT for pause
- From pause: SELECT for game
- From win: START for main menu
- To win: press A while the top middle of the player is intersecting with any of the green tiles (they are a bit obscured, I will adjust the drawing accordingly)
    - Essentially you are selecting the house, once more logic is done this would be your "guess" for counting score

#### What I've Finished
- I have set up a basic state machine (accounting only for one level and no "story" menus for now, as suggested)
- The player can move around
    - Attacks were mentioned in my document but I haven't planned on any attacks just yet
    - I chose not to do anything of that sort for now since honestly I'd rather have (for now) just hazards and no attacks
    - The player already has to focus on the different house designs and their score and stuff
- The collision map keeps the player in bounds
    - With some issues: I am aware that the player can overlap on the sides of houses since only corners are checked, I'll add some more collision checks
- Basic house randomization
    - I have tried a few different approaches to this, and this is my main pending question:
    - I am currently just having a set number of houses (this will change to include different sized ones)
    - And they are each 4 sprites each representing the different components of the buildings
    - There is still a lot of work to do here
    - If I want a scrolling background, 
        - I'd probably need to either create all the houses in the spritesheet or create them with background tile modification
        - I do quite like these ideas as they bring interesting technical complexity but I don't want to start and rely on that yet
    - There are also some bugs here (mentioned later)

#### Bugs
- Player collision needs more points handled since the player size is larger than a tile so it goes through some colliision map sections.
- Some components of the houses aren't appearing (to be honest, this should be minor but I can't be bothered right now)
- The houses can have duplicates

#### To-do
- Bug fixes, of course
- Handle having a "correct" house
- Create scoring and timer system, and win condition (maybe high score?)
- Set up multi-size randomization
- Start on some slightly better sprites and backgrounds

#### Questions
- The primary question I have right now is: is it required that I have an oversized/scrolling background?
    - In that case, I'll need to re-consider the randomization system
    - This would add cool complexity technically that I think I can probably manage
    - but could make gameplay a little slower since you'd have to drive around looking for offscreen houses :/
