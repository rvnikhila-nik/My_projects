*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${URL}      https://parabank.parasoft.com/
${browser}      chrome
${User_name}        john
${Password}     demo
${V}            Variable
${h}               Variable_2



*** Test Cases ***
Logging into parabank
    Open Browser        ${URL}      ${browser}
    Loging In
    ${title}        Get title
    log to console      the title of page is: ${title}
    close Browser

*** Keywords ***
Loging In
    Input Text      name:username     ${User_name}
    Input Text      name:password     ${Password}
    click Button      Log In
Mini/maxi
    sleep       5s
    minimize browser window
    maximize browser window
    sleep       1s

