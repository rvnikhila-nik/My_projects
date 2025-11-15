*** Settings ***
Library  SeleniumLibrary


*** Test Cases ***
Login
    Open Browser        https://the-internet.herokuapp.com/login      chrome
    Input Text      id=username        tomsmith
    input Text      id=password        SuperSecretPassword!
    click button    class:radius
    Element Should Contain    id=flash    You logged into a secure area!
    Click Link    Logout

    Sleep    3s




*** Keywords ***

*** Variables ***
${URL}    https://chatgpt.com/
${BROWSER}    chrome
