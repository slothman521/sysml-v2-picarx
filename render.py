# Script to render sysml model on screen in a fullscreen window

import cairosvg
import pygame
import time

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

    # Convert SVG file to PNG
    cairosvg.svg2png(url="./temp/model.svg", write_to="./temp/model.png")

    # Load new image from file
    image = pygame.image.load("./temp/model.png")
    
    # Get the scaling ratio for the image
    screen_size = display.get_size()
    image_size = image.get_size()
    scale = min(
        screen_size[0] / image_size[0],
        screen_size[1] / image_size[1],
    )
    scaled_size = (
        round(image_size[0] * scale),
        round(image_size[1] * scale),
    )

    # Update image surface with new scaled size
    scaled_image = pygame.transform.smoothscale(image, scaled_size)
    position = (
        (screen_size[0] - scaled_size[0]) // 2,
        (screen_size[1] - scaled_size[1]) // 2,
    )


    # Draw that image onto the screen, then update it
    display.blit(scaled_image, position)
    pygame.display.flip()



# Update existing model on screen
def update(new_model):
    # Check if the render_fresh function needs to be run first
    if pygame.display.get_init() != True:
        print("Please run the render.new() function first to intialize the display!")
        return
    

