# Unreal Estate
## Rishi Aitha

#### Controls
- START to select/advance dialogue
- LEFT and RIGHT to choose menu option
- UP, DOWN, LEFT, and RIGHT to move car
- A (from below house) to submit guess
- LSHOULDER to activate cheat
- SELECT to pause/unpause

- State Machine: 
    - Navigating the menus is possible mostly with START and SELECT
    - From main menu: START to play, SELECT for instructions
    - From instructions: START to play, SELECT for main menu
    - From game: SELECT for pause
    - From menu: START for game
    - From pause: SELECT for game
    - From win: START for main menu
    - To win: navigate through all game and menu states till the end is reached

#### Bugs
- There is weird behavior with the enemies where they move offscreen or instantly teleport, and I can't figure out why

### Final Submission

#### What I've Finished
- Created two new levels with tilesets and spritesheets
- Updated scoring system
- Completely new in-game UI
- Updated start, instructions, pause, and win screens
- Start screen has parallax
- Tilemap modification dialogue system
- Button UI system to select power-ups between levels (obligatory roguelike elements)
- Enemy "haymos" that drive around to dodge
- Palette modification for feedback on success and failure
- Character portraits
- Small effects and additions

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

### Milestone 1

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
