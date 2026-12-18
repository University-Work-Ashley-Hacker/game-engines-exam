# Final Project Check In

## [Presentation](https://docs.google.com/presentation/d/1wJySNxxwHRNrD9u5XxsOslaOUAUXDfgxWIykb0W2pcE/edit?usp=sharing)

In order to connect a controller to a character, you have to press the button labelled Start below.

# Controls
### Keyboard
Left - A
Right - D
Bubble - S
Jump - W
Start - LShift
### Controller
Movement - Left Stick
Bubble - West Button
Jump - South Button
Start - Start Button

# Improvements
The BubbleFactory from before now takes advantage of an ObjectPool.
There is a new SignalBus autoload Singleton.

I added sprites and behaviour to the enemies using State Machines, and generally improved the gameplay experience (although it is still quite barebones).


# Explanation
## Optimization Design Patterns

I used an ObjectPool for the creation of bubbles. It's likely doesn't improve performance but it's there. I already discussed why that is on Lab Activity 9 (i believe). It ended up being more annoying that it needed to be since Godot does not have a global enable/disable the same way Unity does. This means when you remove something from the pool you need to show() it, enable all collisions, reset all timers, etc. Specifically re-enabling timers was giving me some trouble since I was connecting the before_retrieved_from_pool signal to start the timer in _ready(). But it would call the signal before it was connected because of the ordering in the code. I ended up adding all pooled objects to the tree and then instantly removing them, so it calls the _ready() function first and connects the signal before it's emitted. I will not testify that after doing object pooling twice in Godot it just does not seem worth it. Mayhaps I should have done dirty_flag instead but thats so boring...
<img width="777" height="355" alt="2026_12_04-21:33:52" src="https://github.com/user-attachments/assets/239536bf-d329-4fec-aaeb-0a0acdb59124" />



## Observer
You saw my big long rant about the observer pattern in [my presentation](https://docs.google.com/presentation/d/1wJySNxxwHRNrD9u5XxsOslaOUAUXDfgxWIykb0W2pcE/edit?usp=sharing) (unless you are KC cuz you weren't there). My observer stuff in this project is the general use of Signals but especially as SignalBus autoload singleton that is used to essentially mimic static delegates. Instead of calling a signal locally it can be called through the SignalBus so that ANYTHING throughout the project can listen in on that signal. This was used for tracking the score when pickups were collected 
<img width="1024" height="548" alt="BikeController_Signal" src="https://github.com/user-attachments/assets/cb6ff396-20ee-4ed4-99ce-3652caeb1b62" />

## State
Data the describes an object’s current condition. I used state machines to handle object level state.
<img width="1012" height="890" alt="playerstatemachine" src="https://github.com/user-attachments/assets/0b228a63-c397-41e0-8165-509455698cf0" />

I made some changes to the enemy state machine because I realized it didn't make sense to split up the moving and falling logic when they could easily be handled in a 'Default' state.

<img width="2338" height="890" alt="StateMachineChanges" src="https://github.com/user-attachments/assets/94e0ec53-d5c9-4118-b183-a57b5d2209e6" />


## Performance Profiling
### Before

You can see exactly where I started just spamming bubbles quite easily on this screen
<img width="1000" height="867" alt="2026_12_04-21:38:41" src="https://github.com/user-attachments/assets/440f4a86-4ac6-49f2-8af0-1ddf6aec309d" />


### After 

Smaller graph indicating that performance was overall Improved by object pooling... Maybe
<img width="1025" height="871" alt="2026_12_04-21:40:38" src="https://github.com/user-attachments/assets/f73e6da7-3e6d-46d2-b7d8-efe5cd40e453" />


Do with this information what you will
There's a lot of different variables that can affect this so I don't know how totally accurate it is. I could sit here and lie and say LOOK HOW MUCH SMALLER THE SECOND GRAPH IS THAT MEANS IT IS BETTER!! But I'm pretty sure most of the performance hit comes from the physics_process AKA handling the physics between bubbles. I probably just talked myself out of some points but Idc I'd rather be honest.


# Third party assets & AI Acknowledgement
## Third party assets 
I used sprites directly from bubble bobble downloaded from the Spriters Resource
https://www.spriters-resource.com/playstation/bubblebobblealsofeaturingrainbowislands/asset/615215/
https://www.spriters-resource.com/custom_edited/bubblebobblecustoms/asset/178750/

## AI Acknowledgement
I used AI a little to help debug code that wasn't working. For example with the Object Pooling for the bubbles I was having an issue where the bubble wouldn't fully reset when being pulled from the pool. It gave me a few solutions I could try but all code I implemented was written by myself taking suggestions and advice where applicable. No Generated Images, Audio, or Code were used in this project.

## Time is money
I probably could've done a better job on this project. The lack of time I had this week plus the quickly written midterm code made it kinda annoying to extend. It wasn't impossible by any means but like when I was interfacing with the bubbles that already existed in the project I thought about how much better the whole bubbling system could be if I had written it in more than 10 minutes.
