# Unreal Estate
## Rishi Aitha

### Overview

#### Unreal Estate
- You play as an inter-planetary real estate agent! The housing market is booming, so your clients need help fast.
- After talking to your manager, you'll enter three different levels (Moon, Mars, Jupiter) and have to find houses for your clients to increase your score!
- Each client will give specifications about the home's color, front, roof, and sides, and you need to locate the matching one in the city.
- Correct guesses will increase your popularity gauge, which will increase your score accordingly.
- Incorrect guesses will decrease the gauge, along with running into any enemy "Haymos".
- Between levels, you will be offered power-ups from your manager. Choose which one you prefer and see how much it helps you out!
- You can also use the cheat to instantly know where the next house is.
- After completing all three levels, your final score is shown and you win! You can try to play the game through again to get a higher score if you want.

#### Credits
- "Music Pack for Fast Paced Games" - Magory
    - [itch.io](https://magory.itch.io/music-pack-for-fast-paced-games)
- "Retro Sci-fi Sound Effects" - Towball
    - [itch.io](https://towball.itch.io/retro-sci-fi)
- "6x6 Pixel Font" - asciimario
    - [fontstruct.com](https://fontstruct.com/fontstructions/show/821131/6x6_pixel_font)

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

#### Requirements
- There are many animated sprites
- The start screen has two parallax backgrounds that move independently
    - Additionally, the cheat uses a secondary background
- Tilemap modification is used for the dialogue display system
    - Tiles for each character are placed into appropriate spots to spell text
- Palette modification is used for effects in-game
    - The player's car turns green or red depending on their guess/if they hit something
    - This also indicates i-frames
- There are states START, INSTRUCTIONS, GAME, PAUSE, MENU, and WIN
- The WIN state is reachable by finishing all three levels, then you can return to start and play again
- There are four looping music tracks (from the internet) for the menu/levels and two single-play sound effects (also from online) for success and failure
- There is a cheat (toggled with LSHOULDER) which adds an indicator on screen to show which is the correct house
- The instructions menu and dialogue system allows the player to know how to play without help
- There are very few bugs (if any)

#### Extra Credit Considerations
- I'll just write anything relatively complicated here, as the suggestions are relatively open:
    - I use several 512x512 backgrounds for the levels
    - I save the high score to the gamepak and load it again so it can be compared between sessions
    - I use mosaic screen transitions between every scene to make things visually nicer
        - This was the last thing i've added, so the code is quite repetitive and sloppy, but it works
    - I use EVERY single available sprite to generate a full city of houses and other elements
        - This randomization is relatively complicated and took quite a decent bit of effort (again, not sure what exactly is needed)
    - Sprites for reference:
        - Player - 0
        - Character - 1
        - Timer - 2 to 4
        - Guess Feedback (Effect) - 5
        - Score - 6 to 10
        - Score Label - 11
        - Popularity Gauge (Multiplier) - 12 to 14
        - Correct House Components - 15 to 19
        - Sidebar Panels - 20 to 22
        - Enemies - 23 to 26
        - Houses - 27 to 128

#### Bugs
- There aren't any as far as I'm aware!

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
