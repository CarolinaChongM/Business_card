# Code for developign a QR code-type business card
  # Dave S
    # Septemper 2025


# Attach package libraries' -----------------------------------------------

  suppressPackageStartupMessages(library(tidyverse, quietly = TRUE))
  suppressPackageStartupMessages(library(qrcode, quietly = TRUE))
  suppressPackageStartupMessages(library(assertthat, quietly = TRUE))


# QR Code -----------------------------------------------------------

  v <- qr_vcard(
    given = "Carolina",
    family = "Chong-Montenegro",
    address = c(#`street_nr` = "The Smithsonian Tropical Research Institute", 
                `city` = "Panama City", 
                #`region` = "Panama", 
                #`postal_code` = "xxxx",
                `country` = "Panama"),
    email = "chongc3@si.edu",
    telephone = "+61474343216",
    organisation = "The Smithsonian Tropical Research Institute",
    job_title = "Postdoctoral Research Fellow",
    url = "https://carolinachongm.github.io/",
    #gender = "Gender_here",
    #middle = "Initial_here",
    prefix = "Dr"
  )
  v
  plot(v)
  png("cropped-logo-stri.png")
  file.rename("cropped-logo-stri.png", "Business_card.png")


