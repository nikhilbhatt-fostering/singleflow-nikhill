*** Settings ***
Library    SeleniumLibrary
Library    devtool.py
Library    OperatingSystem
Library    Process
Library    DateTime
Library    String
Library    Collections
Library    random
Library    har_helper.py 

# Library    devtool.py    WITH NAME    Dev

*** Variables ***
${basePath}     ${CURDIR}/..
${basePathforfiles}    ${CURDIR}
# ${basePath}    /home/admin01/UPSC-testSuites/combinationTester/singleFlow/resourcesForDataDrivenTesting

${BROWSER}       Chrome
${URL}           https://ngrpstaging.nic.in
# ${URL}           https://ngrpstaging.nic.in/
${USERNAME}      upscnic2025@upscnic.in
${PASSWORD}      nic_2026_upsc@#$

${pass}          Upsc@123   
# Dynamic email and mobile variables (will be set in test)
${test_status}    PASS    # Default status

# File to store account details
${ACCOUNTS_FILE}    ${basePath}/emailPass.csv

#captcha
${output_file}=                         output.txt.txt
${captcha_img_path}=                    captcha_image.png
${invalid_captcha_popup}=              //div[text()="Please enter correct CAPTCHA code"]
${Command}=        python    solve_captcha.py
${captcha_image}=                       //*[@id="captcahCanvas"]
${captcha_input}=                       (//input[@type="text"])
${sign_in_button}            //button[normalize-space(text())='Get OTP']
${OK_button}=                           //button[text()="OK"]

*** Keywords ***
Generate Unique Email
    ${current_date}=    Get Current Date    result_format=%d%m
    ${current_time}=    Get Current Date    result_format=%H%M%S
    ${email}=    Set Variable    soaptest${current_date}${current_time}@knatesting.com
    Set Global Variable    ${id}    ${email}
    RETURN    ${email}

Generate Unique Mobile
    ${current_date}=    Get Current Date    result_format=%d  # Gets date in DDMM format
    ${current_time}=    Get Current Date    result_format=%H%M%S  # Gets time in HHMM format (24-hour)
    ${mobile}=    Set Variable    61${current_date}${current_time}
    Set Global Variable    ${mobile} 
    RETURN    ${mobile}

Save Account Details
    [Arguments]    ${email}    ${mobile}    ${status}
    
    # Create file if it doesn't exist
    ${file_exists}=    Run Keyword And Return Status    File Should Exist    ${ACCOUNTS_FILE}
    
    IF    not ${file_exists}
        Create File    ${ACCOUNTS_FILE}    Email,Passwd,Mobile,Timestamp\n
    END
    
    ${timestamp}=    Get Current Date    result_format=%Y-%m-%d %H:%M:%S
    ${data}=    Set Variable    ${email},${pass},${mobile},${timestamp}\n
    
    Append To File    ${ACCOUNTS_FILE}    ${data}
    Log    Account details saved: ${email}, ${mobile}, ${pass}    console=True

Scroll And Click
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}    40s
    Scroll Element Into View    ${element}
    Sleep    0.25s
    # Capture Element Screenshot    ${element}
    Click Element    ${element}

Extract OTP
    ${otp}=    Get Text    xpath=//pre[@class="microlight"]/code/span[contains(text(), '"otp"')]/following-sibling::span[2]
    Set Test Variable    ${OTP}    ${otp}

Extract mobile otp
    ${otpa}=    Get Text    xpath=//pre[@class="microlight"]/code/span[contains(text(), '"otp"')]/following-sibling::span[2]
    Set Test Variable    ${OTPa}    ${otpa}

Retry Captcha And Login
    Sleep    0.5s  
    FOR    ${i}    IN RANGE    100
        Log    Attempt ${i}
        Capture Element Screenshot    ${captcha_image}    ${captcha_img_path}
        Remove File    ${output_file}
        ${result}=    Run Process    ${Command}    shell=yes    stdout=PROCESS    stderr=PROCESS
        Wait Until Keyword Succeeds    100x    1s    File Should Exist    ${output_file}
        ${captcha_text}=    Get File    ${output_file}
        ${captcha_text}=    Evaluate    '''${captcha_text}'''.strip()
        Input Text    ${captcha_input}    ${captcha_text}
        Scroll And Click    ${sign_in_button}
        
        Sleep    0.5s
        ${continue}=    Handle Captcha Popup
        Run Keyword If    '${continue}' == 'False'    Exit For Loop
    END

Handle Captcha Popup
    ${OK_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${OK_button}
    Run Keyword If    ${OK_visible}    Scroll And Click    ${OK_button}
    ${invalid}=    Run Keyword And Return Status    Element Should Be Visible    ${invalid_captcha_popup}
    Run Keyword If    ${invalid}    Return From Keyword    True
    Return From Keyword    False

Login 
    # Generate unique email and mobile
    ${generated_email}=    Generate Unique Email
    Set Test Variable    ${id}    ${generated_email}
    
    ${generated_mobile}=    Generate Unique Mobile
    Set Test Variable    ${mobile}    ${generated_mobile}
    
    Log    Using email: ${id}    console=True
    Log    Using mobile: ${mobile}    console=True

    # Save account details with PENDING status
    Open Browser    ${URL}    ${BROWSER}
    # ${browser_id}=    Open Browser    ${URL}    ${BROWSER}
    setwindowsize    1920    1080
    # Set Suite Variable    ${MAIN_BROWSER}    ${browser_id}

    Wait Until Element Is Visible    //input[@name='email']    10s
    Input Text    xpath=//input[@name='email']    ${USERNAME}

    Wait Until Element Is Visible    //input[@name='mobile']    10s
    Input Text    xpath=//input[@name='mobile']    ${PASSWORD}

    Scroll And Click    xpath=//button[text()='Submit']
    
    Wait Until Element Is Visible    //li[normalize-space(text())='Create Account']    10s
    Scroll And Click    //li[normalize-space(text())='Create Account']

    Scroll Element Into View    //input[@type='checkbox']
    Wait Until Element Is Visible    //input[@type='checkbox']    10s
    Scroll And Click    //input[@type='checkbox']
    Sleep    1s
    
    Scroll Element Into View    //input[@type='button']
    Wait Until Element Is Visible    //input[@type='button']    10s
    Scroll And Click    //input[@type='button']
    Sleep    1s

    Wait Until Element Is Visible    //input[@formcontrolname='emailID']    10s
    Input Text    //input[@formcontrolname='emailID']    ${id}
    Sleep    0.5s
    
    Wait Until Element Is Visible    //input[@formcontrolname='confirmEmailID']    10s
    Input Text    //input[@formcontrolname='confirmEmailID']    ${id}
    #Sleep    8s
    Sleep    20s 
    Wait Until Element Is Visible    //input[@formcontrolname='declaration']    10s
    Scroll And Click    //input[@formcontrolname='declaration']

    
    #Retry Captcha And Login
    Opendevtools
    
    Scroll Element Into View    //button[normalize-space(text())='Get OTP']
    Wait Until Element Is Visible    //button[normalize-space(text())='Get OTP']    20s
    Scroll And Click    //button[normalize-space(text())='Get OTP']

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s
    Capture Page Screenshot
    
    Capture Page Screenshot

    
    Switch Window    NEW
    Sleep    5s
    Wait Until Element Is Visible    ((//div[@class='opblock-summary opblock-summary-get'])[1]//button//div)[2]    10s
    Scroll And Click    ((//div[@class='opblock-summary opblock-summary-get'])[1]//button//div)[2]
    Sleep    1s
    Wait Until Element Is Visible    //button[normalize-space(text())='Try it out']    10s
    Scroll And Click    //button[normalize-space(text())='Try it out']
    Sleep    1s
    
    Wait Until Element Is Visible    //input[@type='text']    10s
    Scroll And Click    //input[@type='text']

    # Paste
    Sleep    1s

    Scroll Element Into View    //button[normalize-space(text())='Execute']
    Scroll And Click    //button[normalize-space(text())='Execute']

    # Scroll And Click    //div[@class='highlight-code']//div[@class='copy-to-clipboard']/button
    Sleep    0.5s

Extract and Store OTP
    Extract OTP
    Close Window
    Switch Window   
    Sleep    2s
        
    Wait Until Element Is Visible    //input[@type="tel"]    10s
    Input Text    //input[@type="tel"]    ${OTP}
    Sleep    1s
    Sleep    1s

    Scroll And Click    //button[normalize-space(text())='Verify Email']

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']

Mobile Number
    Wait Until Element Is Visible    //input[@formcontrolname='mobileNo']     10s
    Input Text    //input[@formcontrolname='mobileNo']     ${mobile}
    Sleep    1s
    Sleep    0.5s

    Wait Until Element Is Visible    //input[@formcontrolname='confirmMobileNo']    10s
    Input Text    //input[@formcontrolname='confirmMobileNo']    ${mobile}
    Sleep    7s

    Wait Until Element Is Visible    //input[@formcontrolname='declaration']    10s
    Scroll And Click    //input[@formcontrolname='declaration']
    Sleep    1s

    # Open Devtools
    # Open Devtools

    Scroll And Click    //button[normalize-space(text())='Get OTP']
    Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s

    # Mobile
    # Open
   
    Capture Page Screenshot
    Switch Window    NEW
    Capture Page Screenshot
    Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='Try it out']    10s
    Scroll And Click    //button[normalize-space(text())='Try it out']
    Sleep    1s

    Wait Until Element Is Visible    //input[@type='text']
    Scroll And Click    //input[@type='text']

    # Paste
    Sleep    1s

    Scroll Element Into View    //button[normalize-space(text())='Execute']
    Scroll And Click    //button[normalize-space(text())='Execute']
    Sleep    2s

    Scroll Element Into View    //button[normalize-space(text())='Download']
    Wait Until Element Is Visible    //button[normalize-space(text())='Download']    10s
    Scroll And Click    //div[@class='highlight-code']//div[@class='copy-to-clipboard']/button
    Sleep    2s

    Extract mobile otp
    Close Window
    Switch Window    MAIN
    Sleep    2s
        
    Wait Until Element Is Visible    //input[@type="tel"]    10s
    Input Text    //input[@type="tel"]    ${OTPa}

    Scroll Element Into View    //button[normalize-space(text())='Verify Mobile Number']
    Wait Until Element Is Visible    //button[normalize-space(text())='Verify Mobile Number']    10s
    Scroll And Click    //button[normalize-space(text())='Verify Mobile Number']
    
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']

Password
    Wait Until Element Is Visible    //input[@formcontrolname='newPassword']    10s
    Input Text    //input[@formcontrolname='newPassword']    ${pass}

    Wait Until Element Is Visible    //input[@formcontrolname='confirmNewPassword']    10s
    Input Text    //input[@formcontrolname='confirmNewPassword']    ${pass}

    Sleep    0.5s

    Scroll And Click    //button[normalize-space(text())='Create Password']

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']

    Scroll And Click    //button[normalize-space(text())='Continue to Login']
    
    # Update status to SUCCESS if all steps completed
    Set Test Variable    ${test_status}    SUCCESS

    Save Account Details    ${id}    ${mobile}    ${test_status}

Test Teardown
    ${suite_status}=    Set Variable If
    ...    "${TEST_STATUS}" == "PASS"    SUCCESS
    ...    "${TEST_STATUS}" == "FAIL"    FAILED
    ...    ${test_status}

    Run Keyword If    "${suite_status}" != "SUCCESS"    Save Account Details    ${id}    ${mobile}    ${suite_status}

############ URN FILLING
Pick Randomized Dummy Name
    ${content}=    Get File    ${basePath}/dummyNames.csv
    ${lines}=      Split To Lines    ${content}
    Remove From List    ${lines}    0    # remove header row

    # Extract columns
    ${firstnamesFROMCSV}=    Create List
    ${middlenamesFROMCSV}=   Create List
    ${lastnamesFROMCSV}=     Create List
    FOR    ${line}    IN    @{lines}
        ${parts}=    Split String    ${line}    ,
        Append To List    ${firstnamesFROMCSV}    ${parts}[0]
        Append To List    ${middlenamesFROMCSV}   ${parts}[1]
        Append To List    ${lastnamesFROMCSV}     ${parts}[2]
    END

    # Pick random from each list independently
    ${firstnameFROMCSV}=    Evaluate    random.choice(${firstnamesFROMCSV})    random
    ${middlenameFROMCSV}=   Evaluate    random.choice(${middlenamesFROMCSV})   random
    ${lastnameFROMCSV}=     Evaluate    random.choice(${lastnamesFROMCSV})     random

    Set Global Variable    ${firstnameFROMCSV}
    Set Global Variable    ${middlenameFROMCSV}
    Set Global Variable    ${lastnameFROMCSV}

    Log To Console    Randomized Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}