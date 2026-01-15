*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource
Resource    ../02_Login_Fill_Urn_Caf.robot

*** Keywords ***
Scroll And Click view
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}   20s
    Scroll Element Into View    ${element}
    Scroll And Click    ${element}
    Sleep    2s
    Wait Until Element Is Visible    //button[contains(@class, 'submit-button') and text()='Close']    20s
    Scroll And Click    //button[contains(@class, 'submit-button') and text()='Close']

Select Dropdown 
    [Arguments]    ${element}    ${text}
    Scroll And Click   ${element}
    Press Keys       ${element}    ${text}
    Sleep    2s
    Press Keys       ${element}   RETURN

Select Degree
    [Arguments]    ${dropdown_locator}    ${option_text}
    Wait Until Page Contains Element    ${dropdown_locator}    15s
    Wait Until Element Is Visible       ${dropdown_locator}    10s
    Scroll Element Into View            ${dropdown_locator}
    Scroll And Click                       ${dropdown_locator}

    # Wait until options list is open
    Wait Until Page Contains Element    //div[@role='option']    15s

    # Click on the matching option text
    Scroll And Click    //span[contains(@class,'ng-option-label') and normalize-space(.)="${option_text}"]

Extracting DOB From Max Relaxed Age
    [Arguments]    ${maxAgeFromCSV}
    Set Global Variable    ${maxAgeFromCSV}            # this should be later validated
    ${year}=    Evaluate    2026 - ${maxAgeFromCSV},
    ${DOB}=     Set Variable    03/01/${year}
    Set Global Variable    ${DOB}

Opening CAF Section From Navigation Bar
    # Sleep    5s
    Wait Until Element Is Visible    //li//a[text()=' Common Application Form ']
    Scroll And Click    //li//a[text()=' Common Application Form ']
    # Sleep    5s

Random Number Generator
    ${current_date}=    Get Current Date    result_format=%d%m
    ${current_time}=    Get Current Date    result_format=%H%M%S
    ${NumRandom}=    Set Variable    ${current_date}${current_time}
    Set Global Variable    ${NumRandom}

Select Dropdown Option
    [Arguments]    ${dropdown_locator}    ${option_text}
    Scroll Element Into View    ${dropdown_locator}
    Scroll And Click    ${dropdown_locator}
    Wait Until Element Is Visible    xpath=//div[@role='option']//span[contains(text(),'${option_text}')]    5s
    Scroll And Click    xpath=//div[@role='option']//span[contains(text(),'${option_text}')]
    Sleep    1s  # Ensure selection is applied

 Scroll And Input Text
    [Arguments]    ${element}    ${text}
    Scroll Element Into View    ${element}
    Wait Until Element Is Visible    ${element}    5s
    Input Text    ${element}    ${text}

#  Handle Captcha
#     ${captcha}=    Get Value From User    Enter CAPTCHA:    hidden=yes
#     Scroll And Input Text    ${CAPTCHA_FIELD}    ${captcha}

# Handle Captcha from AI website
#     Sleep       5s
#     Wait Until Element Is Visible    //*[@id="captcahCanvas"]    60s
#     ${element}=    Get WebElement    //*[@id="captcahCanvas"]
    
#     ${current_date}=    Get Current Date    result_format=%d%m
#     ${current_time}=    Get Current Date    result_format=%H%M%S%f
#     ${milliseconds}=    Evaluate    str("${current_time}")[-6:-3]
#     ${NumRandom}=    Set Variable    ${current_date}${current_time}${milliseconds}
#     Set Global Variable    ${NumRandom}

#     Capture Element Screenshot       ${element}    /tmp/captcha_image_${NumRandom}.png

#     Execute Javascript    window.open('https://www.easemate.ai/ai-image-to-text-converter', '_blank');
#     Switch Window    NEW

#     Sleep       10s
#     Execute Javascript    document.querySelector('input[type="file"]').style.display = 'block'
#     Sleep       10s
    
#     Choose File           xpath=//input[@type="file"]    /tmp/captcha_image_${NumRandom}.png
    
#     Wait Until Page Contains Element    //input[@type="file" and contains(@value,"captcha_image")]    90s

#     Wait Until Element Is Not Visible   //button[@class="start-button" and @disabled and @type="button"]        90s

#     Wait Until Element Is Visible       //button[@class="start-button" and @type="button"]              10s
#     Wait Until Element Is Enabled    //button[contains(@class,"start-button")]    60s
#     Scroll And Click        //button[@class="start-button" and @type="button"]
#     # Wait Until Element Is Not Visible   //button[@class="start-button" and @disabled and @type="button"]        90s

#     ${captcha}=         Get Text        //div[@id="image-ocr-mark-down-preview-preview"]
#     ${captcha}=    Evaluate    '${captcha}'.replace(' ', '')
    
#     Switch Window       MAIN
#     Sleep       1s
#     Scroll Element Into View    ${CAPTCHA_FIELD}
#     Input Text    ${CAPTCHA_FIELD}    ${captcha}

Handle Captcha from AI website
    FOR    ${i}    IN RANGE    10
        ${status}=    Run Keyword And Return Status    Handle Captcha Once
        IF    ${status}
            Log    Captcha handled successfully on attempt ${i+1}
            Exit For Loop
        ELSE
            Log    Attempt ${i+1} failed, retrying...
            Sleep    3s
        END
    END

Handle Captcha Once
    [Documentation]  One full captcha upload and recognition attempt
    Execute Javascript    window.open('https://www.easemate.ai/ai-image-to-text-converter', '_blank');
    Switch Window    NEW
    Sleep       10s
    Execute Javascript    document.querySelector('input[type="file"]').style.display = 'block'
    Sleep       10s
    Choose File           xpath=//input[@type="file"]    /tmp/captcha_image_${NumRandom}.png
    Wait Until Element Is Not Visible   //button[@class="start-button" and @disabled and @type="button"]        30s
    Wait Until Element Is Visible       //button[@class="start-button" and @type="button"]              10s
    Sleep       1s
    Scroll And Click        //button[@class="start-button" and @type="button"]
    Wait Until Element Is Not Visible   //button[@class="start-button" and @disabled and @type="button"]        30s
    ${captcha}=         Get Text        //div[@id="image-ocr-mark-down-preview-preview"]
    ${captcha}=    Evaluate    '${captcha}'.replace(' ', '')
    Switch Window       MAIN
    Sleep       1s
    Scroll Element Into View    ${CAPTCHA_FIELD}
    Input Text    ${CAPTCHA_FIELD}    ${captcha}

Performing Login
    [Arguments]    ${login-email-id}    ${login-password}
    
    ${y_n}=    Run Keyword And Return Status    File Should Exist    testingReport.csv
    IF    $y_n == False
        Create File    testingReport.csv
        Append To File    testingReport.csv    \nStatus,Remarks,Gender,MaxRelaxedAge,Category,Sub-Category,Disability,Nationality,DegreeName,Position,ExpectedFee,AskedFees,Email,Passwd
    END

    FOR    ${i}    IN RANGE    15
        Log    Retry attempt: ${i+1}
        Log To Console    \nRetry attempt: ${i+1}

        Run Keyword And Continue On Failure    Wait Until Element Is Visible            ${login_button}    30s
        Run Keyword And Continue On Failure    Mouse Over                               ${login_button}
        Run Keyword And Continue On Failure    Scroll And Click                            ${login_button}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible            ${email_pass}
        Run Keyword And Continue On Failure    Scroll And Click                            ${email_pass}
        Run Keyword And Continue On Failure    Input Text             ${email_input}    ${login-email-id}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${pass_input}
        Run Keyword And Continue On Failure    Input Password                    ${pass_input}    ${login-password}
        Run Keyword And Continue On Failure    Capture Page Screenshot
        Run Keyword And Continue On Failure    Sleep       5s
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    //*[@id="captcahCanvas"]    60s

        ${element}=    Run Keyword And Continue On Failure    Get WebElement    //*[@id="captcahCanvas"]
        ${current_date}=    Get Current Date    result_format=%d%m
        ${current_time}=    Get Current Date    result_format=%H%M%S%f
        ${milliseconds}=    Evaluate    str("${current_time}")[-6:-3]
        ${NumRandom}=       Set Variable    ${current_date}${current_time}${milliseconds}
        Set Global Variable    ${NumRandom}

        Capture Element Screenshot    ${element}    /tmp/captcha_image_${NumRandom}.png
        Sleep    10s

        Run Keyword And Continue On Failure    Handle Captcha from AI website
        Run Keyword And Continue On Failure    Scroll And Click            //button[text()=' Sign in ']

        ${CurrentURLshouldNotBeLoginUrl}=    Run Keyword And Return Status    Wait Until Location Is Not   ${url}/login    timeout=30s
        IF    $CurrentURLshouldNotBeLoginUrl == False
            Reload Page
            Run Keyword And Continue On Failure    Fail     msg=Failed To Sign In Due To Wrong Captcha Input
            Continue For Loop
        ELSE IF    $CurrentURLshouldNotBeLoginUrl == True
            Exit For Loop
        END
    END

Access Blocker Handler
    Sleep    1s
    ${visibility_scope}    Run Keyword And Return Status    Wait Until Element Is Visible    ${id_path}    timeout=30s
    IF    $visibility_scope == False
        Reload Page
        ${visibility scope2}    Run Keyword And Return Status    Wait Until Element Is Visible    ${id_path}    timeout=30s
    END

    Capture Page Screenshot
    Input Text    ${id_path}    ${USERNAME}

    Mouse Over    ${pass_path}
    Input Text    ${pass_path}    ${PASSWORD}
    Wait Until Element Is Enabled        //button[@type='submit' and text()='Submit']
    Scroll And Click                        //button[@type='submit' and text()='Submit']