*** Settings ***
Documentation    To validate the login form
Library    SeleniumLibrary
Library    Collections
Test Setup    open the browser with the Mortgage payment url
#Test Teardown    Close Browser Session
Resource        resource.robot


*** Variables ***
${Error_Message_Login}        css:.alert-danger  
${Shop_page_login}            css:.nav-link

*** Test Cases ***
#Validate UnSuccessful Login
 #   Fill the login form        ${user_name}          ${invalid_password}
 #   Wait Until Element Is located in the page        ${Error_Message_Login}
 #   verify error message is correct

Validate Cards Display in the Shopping Page
    Fill The Login Form        ${user_name}        ${valid_password}
    Wait Until Element Is located in the page      ${Shop_page_login}
    Verify card titles in the shop page
    Select the card    iphone X

Select the form and navigate to Child window
    Fill the login details and Login form

*** Keywords ***


Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button      signInBtn

    
Wait Until Element Is located in the page
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}
    
verify error message is correct
    ${result}=  Get Text      ${Error_Message_Login}
    Should Be Equal As Strings    ${result}     Incorrect username/password.
    Element Text Should Be    ${Error_Message_Login}        Incorrect username/password.

Verify card titles in the shop page
    @{expectedList}      Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements}          Get Webelements    css:.card-title
    @{actualList}        Create List    
    
    FOR    ${element}     IN     @{elements}
        Log    ${element.text}
        Append To List    ${actualList}    ${element.text}    
    END
    Lists Should Be Equal     ${expectedList}       ${actualList}
    
Select the card
    [Arguments]        ${cardName}  
    ${elements}          Get Webelements    css:.card-title 
    ${index}    Set Variable    1
    FOR    ${element}     IN     @{elements}
        Exit For Loop If    '${cardName}' == '${element.text}'
            ${index}=     Evaluate   ${index} +1
    END
    Click Button    xpath:(//*[@class='card-footer'])[${index}]/button
    #Sleep    20s     #not in course - i added to see how the browser works

Fill the login details and Login form
    Input Text        id:username    rahulshettyacademy
    Input Password    id:password    Learning@830$3mK2
    Click Element     css:input[value='user']
    Wait Until Element Is Visible    css:.modal-body
    Click Element     id:okayBtn
    Click Element     id:okayBtn
    Wait Until Element Is Not Visible    css:.modal-body    10s
    Select From List By Value    css:select.form-control    teach
    Select Checkbox    terms
    Checkbox Should Be Selected    terms

