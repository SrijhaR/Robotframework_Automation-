*** Settings ***
Documentation    A resource file with reusable keywords and variables
...              The keywords used here are imported by the SeleniumLibrary
Library        SeleniumLibrary


*** Variables ***
${user_name}               rahulshettyacademy
${invalid_password}        12345
${valid_password}          Learning@830$3mK2
${url}                     https://rahulshettyacademy.com/loginpagePractise/
*** Keywords ***
open the browser with the Mortgage payment url
    Create Webdriver    Chrome
    Go To      ${url}

#Close Browser Session
  #  Close Browser