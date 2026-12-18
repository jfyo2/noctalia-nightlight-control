# Night Light Control for Noctalia 

This is a [Noctalia](noctalia.dev) plugin which adds a minimal widget for controlling the functionality of the night light on Noctalia. 
It consists of a button to toggle the night light between "Disabled", "Running", and "Always On" (like the main menu toggle) and a slider to adjust the temperature of the night light. 

![screenshot](screenshot.png)

Note that this plugin requires Noctalia version v5.7.0 or above to work. This is because controlling the nightlight requires Noctalia plugin API version 58.

Tested on Umbriel 1.0.0.

## Installation

First ensure that your Noctalia installation is updated to at least v5.7.0. This can be checked by running `noctalia --version`, then using your distro's package manager to update Noctalia if necessary. 
Then install and enable the plugin as follows:

```
cd ~/
git clone https://github.com/jfyo2/noctalia-nightlight-control
noctalia msg plugins source add nightlight-control ~/noctalia-nightlight-control
noctalia msg plugins enable jfyo2/nightlight-control
```

## Usage

Add the widget to the bar in your desired location (Noctalia settings/Bar: default/Widget List). Left click the widget to open/close it. 
- The toggle button works the same as the one in the Noctalia home: left click to toggle between "Disabled" and "Running"; right click to toggle between "Always On" and the previous setting. Left-clicking once on "Always On" will switch to "Running", then left-clicking again will switch to "Disabled".
- Adjusting the slider activates the night light if disabled and sets the temperature: valid range 1500K to 8000K. 
- Clicking the reset button resets the temperature to 6500K. 


## Potential Issues

There is a bug where the temperature slider position does not update when the reset button is clicked after multiple adjustments. When this occurs, closing and reopening the widget will fix the slider position. 

# License 

Licensed under the MIT License.
