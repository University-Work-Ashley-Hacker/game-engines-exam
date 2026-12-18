# Game Engines Exam

# Controls
### Keyboard
Left - A
Right - D
Shoot - Z

# Explanation
## Overview
<img width="1563" height="1370" alt="overview" src="https://github.com/user-attachments/assets/f3889d88-95ff-41c0-ac01-cbc933e7d0df" />

## Singleton
A single static class that can be references anywhere. This project has 3 different Singletons.

#### GameManager
Handles game flow, and Entity Management, has a direct connection to the BulletObjectPool

#### SignalBus
Allows for global signals since you cannot have static signals. When enemies die they emit a signal from here that the WaveManager is listening for.

#### WaveManager
Speaking of the WaveManager. This class handles spawning groups of enemies and moving them. It also keeps track of how many enemies are left and emits wave_beat when completed. The GameManager listens for this signal and starts a new round of a higher difficulty after the current one is completed.

## Factory
Centralized class that handles spawning logic so other classes don't have to.
Spawning bullets and enemies are both handled in the InvaderFactory class.

## Observer
Only performs logic when it observes a different class's signal. Decouples logic from the source. Player takes damage -> Hud updates to indicate.
The main use of Observers in this project is through signals, especially the SignalBus.

<img width="1536" height="823" alt="BikeController_Signal" src="https://github.com/user-attachments/assets/7d598342-a122-483c-8877-6731abf1023a" />


## State
State is all the information and parameters stored for an object and the logic that should be preformed based on that information. It can be global state, often used in GameManagers, or Local state used in Finite State Machines or Behavior Trees.
A state machine was used to handle the player's state.

<img width="436" height="489" alt="2026_12_18-18:20:11" src="https://github.com/user-attachments/assets/27f576c3-0872-442a-b89a-b0e62624debe" />

## Object Pooling
Save resources by reusing objects instead of creating and destroying them over and over.
In this project bullets are retrieved from an object pool that is held under the InvaderFactory Node.

<img width="777" height="355" alt="2026_12_04-21:33:52" src="https://github.com/user-attachments/assets/c5dbda3b-9a62-4a7c-91f3-50bd5c82cc9a" />

## Dirty Flag
Dirty flag was used to shrink the size of the wave formation if all the enemies on the left or right side died. This way all the enemies will move ALL THE WAY to the screen bounds instead of stopping earlier because of a column that has no enemies left. There are also 2 dirty flags used in this operation. Determining whether it should collapse the left or right side is stored in a dirty flag bool and then it will collapse them if necessary.

Check the _redraw_bounds() function in the WaveManager to see how it works, and the _move_wave() function to see the Dirty Flag

## Plugins
My game has 3 different plugins.
#### SceneBuilder
Created by me, it automatically creates nodes that follow this format.

<img width="286" height="257" alt="scenebuilder" src="https://github.com/user-attachments/assets/ac152f71-51b5-4aa4-a758-749bd12cd01b" />

I've gone over it a few times already since this was a plugin I created in a lab ages ago but I do use it every single time I work in Godot now.

#### NHB Functions on the fly
https://github.com/NickHatBoecker/nhb_functions_on_the_fly
Helpful addon that saves time

#### LimboConsole
Helpful for development
https://github.com/limbonaut/limbo_console

## References
https://github.com/NickHatBoecker/nhb_functions_on_the_fly
https://github.com/limbonaut/limbo_console

#### Old code from old projects
State Machine and State scripts
ObjectPool2D and PooledObject2D scripts
dev_block.gd

all components in the common/components/core folder come from old projects

Steamhappy from https://store.steampowered.com/

Some of my explanation graphics were also taken from older projects for this course
