*** Settings ***
Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
URN FORM: Identity Profile Section
    [Arguments]    ${genderFromCSV}    ${DOB}
    Pick Randomized Dummy Name
    Log To Console    Using Random Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    Log    Using Random Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}

    ####Sleep    5s
    Scroll And Click                            ${proceed_univ_reg}
    Wait Until Location Contains             ${url}/register-profile    50s
    Scroll And Click                            //button[contains(@class, 'intra_btn') and text()='Proceed for Universal Registration']

    Capture Page Screenshot
    Wait Until Page Contains Element         ${identity_profile}    10s
    
    ####Sleep    2s
    Wait Until Page Contains Element         ${first_name}
    Wait Until Element Is Visible                               ${first_name}
    Mouse Over                               ${first_name}
    Input Text                               ${first_name}        ${firstnameFROMCSV}

    Wait Until Element Is Visible                               ${middle_name}
    Mouse Over                               ${middle_name}
    Input Text                               ${middle_name}       ${middlenameFROMCSV}

    Wait Until Element Is Visible                               ${last_name}
    Mouse Over                               ${last_name}
    Input Text                               ${last_name}         ${lastnameFROMCSV}

    Wait Until Element Is Visible                               ${confirm_f_name}
    Mouse Over                               ${confirm_f_name}
    Input Text                               ${confirm_f_name}    ${firstnameFROMCSV}

    Wait Until Element Is Visible                               ${confirm_m_name}
    Mouse Over                               ${confirm_m_name}
    Input Text                               ${confirm_m_name}    ${middlenameFROMCSV}

    Wait Until Element Is Visible                               ${confirm_l_name}
    Mouse Over                               ${confirm_l_name}
    Input Text                               ${confirm_l_name}    ${lastnameFROMCSV}

    Wait Until Element Is Visible                               ${yes_radio_button}
    Mouse Over                               ${yes_radio_button}
    Scroll And Click                            ${yes_radio_button}

    ######################################################################
    ##### next on, if there is an exam that doesn't allow T or F, this area should be updated
    ## such that the combiantion-validation will fail right away if the forbidden F or T gender tried to apply for exam 

    IF    $genderFromCSV == "M"
        Select Dropdown Option    ${GENDER_DROPDOWN}            Male
        Select Dropdown Option    ${CONFIRM_GENDER_DROPDOWN}    Male
    ELSE IF     $genderFromCSV == "F"
        Select Dropdown Option    ${GENDER_DROPDOWN}            Female
        Select Dropdown Option    ${CONFIRM_GENDER_DROPDOWN}    Female
    ELSE
        Select Dropdown Option    ${GENDER_DROPDOWN}            Transgender
        Select Dropdown Option    ${CONFIRM_GENDER_DROPDOWN}    Transgender
    END

    ######################################################################
    ############# here we are only testing for the max age -   
    # DOB Input
    Scroll And Click                            ${dob_path}
    Press Keys                               ${dob_path}       ${DOB}

    ######################################################################

    Scroll And Click                            ${confirm_dob}
    Press Keys                               ${confirm_dob}    ${DOB}
    ######################################################################

    # Age Check
    #Check Age Eligibility Between 16.5 To 19.5    ${DOB}

    # Father's Name

    Pick Randomized Dummy Name
    Log To Console    Using Random Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}

    Wait Until Element Is Visible                 ${father_name}
    Scroll Element Into View                 ${father_name}
    Input Text                               ${father_name}            ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    Wait Until Element Is Visible                               ${confirm_father_name}
    Mouse Over                               ${confirm_father_name}
    Input Text                               ${confirm_father_name}    ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}

    Pick Randomized Dummy Name
    Log To Console    Using Random Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    # Mother's Name
    Wait Until Element Is Visible                 ${mother_name}
    Scroll Element Into View                 ${mother_name}
    Input Text                               ${mother_name}            ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    Wait Until Element Is Visible                               ${confirm_mother_name}
    Mouse Over                               ${confirm_mother_name}
    Input Text                               ${confirm_mother_name}    ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}


    # # Guardian's Name - --optional
    # Pick Randomized Dummy Name
    # Log To Console    Using Random Name: ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    # Wait Until Element Is Visible                 ${guardian_name}
    # Scroll Element Into View                 ${guardian_name}
    # Input Text                               ${guardian_name}            ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    # Wait Until Element Is Visible                               ${confirm_guardian_name}
    # Mouse Over                               ${confirm_guardian_name}
    # Input Text                               ${confirm_guardian_name}    ${firstnameFROMCSV} ${middlenameFROMCSV} ${lastnameFROMCSV}
    # ####Sleep                                    3s

    Wait Until Element Is Visible                 //button[@type='submit' and contains(text(), 'Next')]
    Scroll Element Into View                 //button[@type='submit' and contains(text(), 'Next')]
    ####Sleep                                    3s
    Capture Page Screenshot
    Scroll And Click                            //button[@type='submit' and contains(text(), 'Next')]
    ####Sleep                                    3s
    ######################################################################

    ${first_upper}    Convert To Uppercase    ${firstnameFROMCSV}
    ${middle_upper}   Convert To Uppercase    ${middlenameFROMCSV}
    ${last_upper}     Convert To Uppercase    ${lastnameFROMCSV}

    Page Should Contain                      ${first_upper}
    Page Should Contain                      ${middle_upper}
    Page Should Contain                      ${last_upper}
    ######################################################################
    Capture Page Screenshot

    Scroll And Click                            ${submit_button}
    Scroll And Click                            ${pop_up_yes}
    Scroll And Click                            ${pop_up_ok}

    ####Sleep                                    3s

URN FORM: Matriculation
   [Documentation]    matriculation details filling
   [Tags]            positive
   Scroll And Click                           //button[text()='Next']
   Scroll And Click                        ${india_radio_button}

   # Dropdown 1 - 10th passout state
   Input Text                          xpath=(//input[@type="text"])[1]    delhi
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[1]    RETURN
   Capture Page Screenshot

   # Confirm 10th passout state
   Input Text                          xpath=(//input[@type="text"])[2]    delhi
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[2]    RETURN
   Capture Page Screenshot

   # Board name
   Input Text                          xpath=(//input[@type="text"])[3]    Central Board of Secondary Education
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[3]    RETURN
   Capture Page Screenshot

   # Board name confirmation
   Input Text                          xpath=(//input[@type="text"])[4]    Central Board of Secondary Education
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[4]    RETURN
   Capture Page Screenshot

   # Passout year
   Input Text                          xpath=(//input[@type="text"])[5]    2014
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[5]    RETURN
   Capture Page Screenshot

   # Confirm passout year
   Input Text                          xpath=(//input[@type="text"])[6]    2014
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[6]    RETURN
   Capture Page Screenshot

#####################################################################################################
################ generating random roll number
    ${current_date}=    Get Current Date    result_format=%d%m
    ${current_time}=    Get Current Date    result_format=%H%M%S
    ${rollNumRandom}=    Set Variable    ${current_date}${current_time}

#####################################################################################################

   # Certificate number
   Input Text                          xpath=(//input[@type="text"])[7]    ${rollNumRandom}098
   Sleep    0.3s

   # Press Keys                          xpath=(//input[@type="text"])[7]    RETURN
   Capture Page Screenshot

   # Confirm certificate number
   Input Text                          xpath=(//input[@type="text"])[8]    ${rollNumRandom}098
   Sleep    0.3s

   # Press Keys                          xpath=(//input[@type="text"])[8]    RETURN
   Capture Page Screenshot

   # Roll number
   Input Text                          xpath=(//input[@type="text"])[9]    ${rollNumRandom}
   Sleep    0.3s
   # Press Keys                          xpath=(//input[@type="text"])[9]    RETURN
   Capture Page Screenshot

   # Confirm roll number
   Input Text                          xpath=(//input[@type="text"])[10]   ${rollNumRandom}
   Sleep    0.3s
   # Press Keys                          xpath=(//input[@type="text"])[10]   RETURN
   Capture Page Screenshot

   # Certificate issue date
   Press Keys    xpath=(//input[@type="text"])[11]    07072014
   # Press Keys    xpath=(//input[@type="text"])[11]    20

   # confirm Certificate issue date
   Press Keys    xpath=(//input[@type="text"])[12]    07072014
   # Press Keys    xpath=(//input[@type="text"])[11]    60

   # Grade system
   Input Text                          xpath=(//input[@type="text"])[13]   cgpa
   Sleep    0.3s
   Press Keys                          xpath=(//input[@type="text"])[13]   RETURN
   Capture Page Screenshot

   # Grade
   Input Text                          xpath=(//input[@type="text"])[14]   8
   Sleep    2s
   # Press Keys                          xpath=(//input[@type="text"])[13]   RETURN
   Wait Until Element Is Visible      (//div[contains(@class,'ng-select-container')]//span[contains(@class,'ng-arrow-wrapper')])[6]     timeout=20s
   Log To Console                     element visible
   Click Element                     (//div[contains(@class,'ng-select-container')]//span[contains(@class,'ng-arrow-wrapper')])[6]
   Log To Console                     element clicked.
   Sleep    2s 
   Capture Page Screenshot
   Wait Until Element Is Visible          //div[@role='option']//span[text()='Yes']       timeout=20s 
   Click Element                      //div[@role='option']//span[text()='Yes']
   Sleep    2s 
   Input Text                             //input[@formcontrolname='udise_code']    5120701802
   Sleep    2s 
   Scroll And Click                        //button[@aria-label='Search Udise']
    

   # Board Certificate Upload
   Choose File                         xpath=//input[@type="file"]         ${certificateFile}

   Wait Until Element Is Enabled       ${upload_certificate}
   Scroll And Click                       ${upload_certificate}
   Scroll And Click    //button[text()="Yes"]
   Scroll And Click    //button[text()="OK"]
   Scroll And Click    //input[@type="checkbox"]
   Scroll And Click    //button[text()="Next & Review "]
   Scroll And Click    //button[text()="Submit"]
   Scroll And Click    //button[text()="Yes"]
   Scroll And Click    //button[text()="OK"]

URN FORM: Aadhar / Photo ID
   ####Sleep    2s
   Wait Until Page Contains Element    //button[normalize-space(text())='Aadhaar as an Identity Proof']
   ####Sleep    3s
   Scroll And Click            ${select_aadhar_status}
   ####Sleep    3s
   Scroll And Click                ${i_do_not}                        #selecting I do not option
   ####Sleep    5s
#    Scroll And Click                                            //button[text()="OK"]
   ####Sleep                            30s
   Scroll And Click                ${next_button}
   ####Sleep    3s
   Wait Until Page Contains Element    ${identity_card}
   Input Text                            ${identity_card}        Photo ID
   Press Keys                    ${identity_card}            ENTER
   ####Sleep    5s
   Scroll And Click                                            //button[text()="OK"]
   ${current_date}=    Get Current Date    result_format=%d%m
   ${current_time}=    Get Current Date    result_format=%H%M%S
   ${randomNum}=    Set Variable    ${current_date}${current_time}
   Input Text            ${card_no}            ${randomNum}
   Wait Until Element Is Enabled        ${issue_date}
   Press Keys                            ${issue_date}    0 7 / 0 7 / 2 0 1 8
   ####Sleep    3s
# Step 1: Click "Choose File" button (which makes the file input appear)
    Scroll And Click    xpath=//button[text()='Choose File']    
    Scroll And Click        ${i_understand}     
    # Step 2: Wait for input to appear in DOM
   Wait Until Page Contains Element    xpath=//input[@id='upload']    timeout=50s

   # Step 3: Upload the file
   Choose File    xpath=//input[@id='upload']    ${idcard}
   Sleep    15s
   Press Keys    None    ESC 
   Sleep    5s 
   Press Keys    None    ESC
   Wait Until Element Is Enabled    ${upload_photo_id}
   Scroll And Click                    ${upload_photo_id}
   Scroll And Click                        //button[text()="Yes"]
   Scroll And Click                        //button[text()="OK"]
   #final submit
   Scroll And Click                            ${next_review}
   ####Sleep    2s

   Wait Until Page Contains Element        ${review_button}    timeout=50s

   ####Sleep                                    2s
   Scroll And Click                            ${submit_aadhar}
   ##### pop up "do you want to submit your aadhar / photo id details" comes afer suvmitting aadhar
   Scroll And Click                            ${final_yes}
   Sleep    2s 
   Scroll And Click                        //button[text()='Proceed']
   Sleep    2s 
   Scroll And Click                        //button[text()='Yes, Proceed']
    
   ######### pop up "Your Aadhar / photo id card details have been submitted successfully" comes after this   
   ####Sleep    3s
    Scroll And Click                            //button[text()="OK"]
    Sleep    3s
    Log To Console                        Aadhar details successfully submitted
    
    Log To Console                        Aadhar details successfully submitted
   Set Test Message                       Aadhar details successfully submitted
   ###### RIGHT AFTER THIS OK HAS BEEN SUBMITTED WE WILL BE MOVED TO "PREVIEW UNIVERSAL REGISTRATION" PANEL (jisme lock symbol dikhta hai)

URN FORM: Preview URN
    [Documentation]    Filling Preview URN
    [Tags]             positive
   Scroll And Click                        ${preview_urn}    # left panel mein preview rn ko click kia jaa ra hai, kuch hoga nhi click krne ke baad wese
   # Page Should Contain Multiple    SARTHAK     KUMAR    Male    SEVEN JULY TWO THOUSAND SEVEN    FATHER    MOTHER    GUARDIAN    India    Delhi    Central Board of Secondary Education    2018    AB12345678    123456789    07/07/2007    8
   #final locking of URN
   # Sabse neeche rhe lock button par click karaya jaa rha hai 
   Scroll And Click                        ${lock_submit}
   ####Sleep                                 5s
    # POP UP 1
   #  Is popup ko yes karanae kaa kaam yahan kia jaa rha hai "once locked details filled so far cannot be updated later"
   Scroll And Click                            ${yes_preview_urn}
    # POP UP 2
   # Is popoup ko bhi yes, proceed kraya "DO YOU WANT TO LOCK AND GENERATE URN - DATA FILLED SO FAR CANNOT BE UPDATED LATER"
   Scroll And Click                            ${yes_proceed}
   #  YAHAN PAR THODA WAIT KARNE KE BAAD EK AUR POP-UP AATA HAI: "CONGRATULATIONS" JISME URN DISPLAYED HOGA 
   # Run Keyword And Return Status    Wait Until Element Is Visible               //h2[text()="Congratulations!"]    50s
   Scroll And Click            //button[text()="OK"]
   Scroll And Click                       //button[text()="Proceed for Common Application Form"]
   Capture Page Screenshot
   Set Test Message                    URN is generated

