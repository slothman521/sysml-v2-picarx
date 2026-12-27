# Script to render sysml model on screen in a fullscreen window

import cairosvg
import pygame

# Draw new model on screen
def new(model):
    # Initialize the display and assign other pygame-related variables
    pygame.init()
    canvas = pygame.display.get_desktop_sizes()

    # Assign display flags
    display = pygame.display.set_mode(size=canvas[0], flags=pygame.FULLSCREEN, depth=0, display=0, vsync=0)
    surface = pygame.Surface(canvas[0])
    screen_width = pygame.Surface.get_width(surface)
    screen_height = pygame.Surface.get_height(surface)
    print("Screen dimensions: " + str(screen_width) + "x" + str(screen_height))



# Update existing model on screen
def update(new_model):
    # Check if the render_fresh function needs to be run first
    if pygame.display.get_init() != True:
        print("Please run the render.new() function first to intialize the display!")
        return
    

