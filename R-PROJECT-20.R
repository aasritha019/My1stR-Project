install.packages("magick") #package installation
install.packages("tidyverse")
library(magick) #library reading
library(tidyverse)

image<-image_read("C:/Users/Aasritha/DemonSlayer.png")
image

image_info(image) #information
image_crop(image,"400x400+100") #crop
image_scale(image,"x350") #scaling
image_rotate(image, 90) #rotating, w degree
image_flip(image) #image flipping upside-down
image_flop(image) #mirror image

#effects

#charcoal effect
image_charcoal(image, radius=0.5, sigma =5)

#oilpaint effect
image_oilpaint(image, radius = 0.9)

#blur_effect
image_blur(image,radius=5, sigma=5)

#colour motion blur
image_motion_blur(image, radius=15, sigma = 5)

#negate the colour of the image
image_negate(image)

#adjust brightness, saturation, and hue
image_modulate(image, brightness = 25, saturation = 50, hue = 50)


#contrast the image
image_normalize(image) #restoring original picture
image_contrast(image) #dull effect


#adjust sharpness
#noise_types() => <lgl> is false for the image I considered
image_noise(image)
image_noise(image, noisetype = "Multiplicative")
image_noise(image, noisetype = "Random")
image_noise(image, noisetype = "Laplacian")
image_noise(image, noisetype = "Poisson")
image_noise(image, noisetype = "Impulse")
image_noise(image, noisetype = "Undefined") #undefined, as it says: no filters
image_noise(image, noisetype = "Uniform") #same as of undefined but smoothens; (observed)
image_noise(image, noisetype = "Gaussian")

image_noise(image) %>% image_enhance()

#colorize the image
image_colorize(image, opacity = 50, color = "pink") #pink effect

#background with border
image_border(image_background(image,'silver'),color ='blue',geometry = "20x20") 
#the image I considered doesn't have any background

#annotate the image=> adding text for the image
image_annotate(image,
               text="Hey thereee!",
               gravity = "Center",
               size = 25,
               color = 'magenta',
               boxcolor = 'green',
               degrees = 0) %>%
image_write("DemonSlayer_E.jpg")



#COMBINING EDITS AND SAVING THEM TO A NEW FILE 
DemonSlayer_E <- image %>% (image_background(image,"silver"),
                            color = 'green',geometry="30x30") %>%
  image_annotate(image,text = "Hey thereee!",
                 gravity= "center",
                 size = 25,
                 color = 'magenta',
                 boxcolor = 'green',
                 degrees = 0) %>%
  image_write("DemonSlayer_E.jpg")

DemonSlayer_E <- image %>%
  image_background(color = "silver") %>%
  image_border(color = 'green', geometry = "30x30") %>%
  image_annotate(text = "Hey thereee!",
                 gravity = "center",
                 size = 25,
                 color = 'magenta',
                 boxcolor = 'green',
                 degrees = 0)

# Save the image to file
image_write(DemonSlayer_E, path = "DemonSlayer_E.jpg")


image_write(DemonSlayer_E, path = "DemonSlayer_E.jpg")

print()






















#image<-image_read("https://images.squarespace-cdn.com/content/v1/54fc8146e4b02a22841f4df7/1613993182428-R5SIXOIEUZ5FP6XTU9XE/Cover.png?format=1500w")
#image<-image_read("C:\Users\Aasritha\OneDrive\Desktop\R\DemonSlayer.png")
#image<-image_read("C:\rrrr")
#imageE<-image_read("C:/Users/Aasritha/OneDrive/Desktop/Edited")

#output_path <- "~/Desktop/DemonSlayer_E.jpg" 
#image_write(image, path = output_path)