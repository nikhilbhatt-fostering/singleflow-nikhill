

*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Process
Library    BuiltIn
Library    XML

*** Variables ***

${BASE_DIR}  /home/user/urncaf


${URL}                                  https://ngrpstaging.nic.in/     #   https://upsconline.nic.in/  
${id}      upscnic2025@upscnic.in
${pass}      UpscNic@1234$
${BROWSER}       Chrome
# ${login-email-id}      vaibhav.21scse1430024@galgotiasuniversity.edu.in  #s@nic.in  #y@nic.in              
#${register-mobile}               9887766554
${login-email-id}    test62@gmail.com            #pawan1.kumar@fosteringlinux.com      #vaibhav@testing.com   #vaibhav@testing.com
${login-password}    Upsc@123          #Pawan@1234  

${DOB}                  29/01/1990       ####yaha DOB change karke check kr sakte hai



#files
${certificateFile}                        ${BASE_DIR}/board_certificate.pdf
${idcard}                                 ${BASE_DIR}/id_card.jpg
${castecertificate}                       ${BASE_DIR}/caste_certificate.pdf
${disabilitycertificate}                  ${BASE_DIR}/disability_certificate.pdf
${photo}                                  ${BASE_DIR}/photo.jpg
${signature}                              ${BASE_DIR}/signature.jpg
${certificateFile}                        ${BASE_DIR}/board_certificate.pdf
${pwrecommendation}                       ${BASE_DIR}/pw_recommendation.pdf



${select_aadhar_status}            (//input[@type='text'])[1]
${Yes}                       //span[normalize-space(text())='Yes, I have been issued Aadhaar card and consent to proceed for verification']
${pop_up_ok}                                //button[text()='Ok']
${Aadhar_number}                   525221099211   #914690296246 #598321635045









${login_button}            //span[@class="login" and text()="Login"]
${email_pass}                //button[@id="nz-tabs-0-tab-2" and text()="Email & Password"]

${email_input}                //input[@placeholder="Enter Registered Email ID"]
${pass_input}                //input[@placeholder="Enter Password"]





${proceed_univ_reg}                //a[./li[normalize-space(text())="Proceed for Universal Registration"]]



#




######

${CAPTCHA_FIELD}          xpath=//input[@type='text' and @maxlength='5'][1]


${GENDER1}               Male                        ###Yaha gender change karke check test kar sakte h
${GENDER_DROPDOWN}          //ng-select[@formcontrolname='gender']
${CONFIRM_GENDER_DROPDOWN}  //ng-select[@formcontrolname='confirmGender']


${select_aadhar_status}            (//input[@type='text'])[1]
${i_do_not}                        //span[text()=' I do not want to proceed with Aadhaar verification ']
${next_button}                    //button[text()='Next']
${identity_card}                    //ng-select[@formcontrolname='cardTypeId']//input[@aria-autocomplete='list']
${card_no}                            //input[@formcontrolname='CardNo']
${issue_date}                        //input[@formcontrolname='sIssuedOn']

${upload_photo_id}                       //button[@type='button' and contains(text(), 'Upload Photo ID Card')]

${choose_file}                        //button[@type='button' and contains(@class, 'form-control-file') and contains(@class, 'btnCustom')]
${i_understand}                        //button[@type='button' and contains(@class, 'btn-primary') and contains(@class, 'understandbtn') and normalize-space()='Ok, I understand & accept']
${next_review}                        //button[@type='submit' and contains(text(), 'Next & Review')]

${review_button}                        //li[contains(@class, 'active')]//p[text()='Review']
${submit_aadhar}                        //button[text()='Submit']
${final_yes}                            //button[text()='Yes']

#Preview URN
${preview_urn}            //a[.//span[text()='Preview Universal Registration']]
${lock_submit}            //button[normalize-space(text())='Lock & Submit']
${yes_preview_urn}        //button[text()='Yes']
${yes_proceed}            //button[normalize-space(text())='Yes, proceed']
${success}                //h2[@id='swal2-title' and normalize-space(text())='Success']
${reg_successful}        //div[@id='swal2-html-container' and contains(text(), 'Your Universal Registration')]
${ok_preview}                    //button[text()='ok']


${id_path}                    //input[@name='email']
${pass_path}                //input[@name='mobile']
${login_button}            //span[@class="login" and text()="Login"]
${email_pass}                //button[@id="nz-tabs-0-tab-2" and text()="Email & Password"]

${email_input}                //input[@placeholder="Enter Registered Email ID"]
${pass_input}                //input[@placeholder="Enter Password"]
${captcha_warning}            //div[contains(@class, "swal2-popup") and contains(@class, "swal2-show")]





${identity_profile}                //a[.//span[contains(text(), "Identity Profile")]]

${proceed_univ_reg}                //a[./li[normalize-space(text())="Proceed for Universal Registration"]]


${first_name}                        //input[@formcontrolname="first_name" and @placeholder="Enter First Name"]
${middle_name}                        //input[@formcontrolname="middle_name" and @placeholder="Enter Middle Name"]
${last_name}                           //input[@formcontrolname="last_name" and @placeholder="Enter Last Name"]
${confirm_f_name}                        //input[@placeholder="Enter Confirm First Name"]
${confirm_m_name}                        //input[@placeholder="Enter Confirm Middle Name"]
${confirm_l_name}                        //input[@placeholder="Enter Confirm Last Name"]
${yes_radio_button}                        //input[@type="radio" and @formcontrolname="isSameAsCurrent"]
${gender}                              //input[@aria-autocomplete="list"]
${male}                                //span[text()=" Male "]

${confirm_gender}                    //ng-select[@formcontrolname="confirmGender"]
${confirm_male}                       (//div[@role="option" and contains(@class, "ng-option")])[1]


${dob_path}                                //input[@formcontrolname="dateofBirth"]
${confirm_dob}                        //input[@formcontrolname="confirmDateofBirth"]
${father_name}                        //input[@formcontrolname="fatherName" and @placeholder="Father full name"]
${confirm_father_name}                //input[@formcontrolname="confirmFatherName" and @placeholder="Father full name"]
${mother_name}                        //input[@formcontrolname="motherName" and @placeholder="Mother Name"]
${confirm_mother_name}                //input[@formcontrolname="confirmMotherName" and @placeholder="Mother full name"]
${guardian_name}                        //input[@formcontrolname="Guardian_name"]
${confirm_guardian_name}                //input[@formcontrolname="Conf_Guardian_name"]
${next_button}                            //button[@type='submit' and contains(text(), 'Next')]

${submit_button}                            //button[text()='Submit']
${pop_up_yes}                                //button[contains(@class, 'swal2-confirm') and text()='Yes']
${pop_up_ok}                                //button[contains(@class, 'swal2-confirm') and text()='OK']


${upload_certificate}                   //button[normalize-space(text())='Upload Certificate']

#matriculation
${india_radio_button}                    xpath=//input[@type='radio' and @formcontrolname='country']




${CAPTCHA_FIELD}          xpath=//input[@type='text' and @maxlength='5'][1]
${id_path}                    //input[@name='email']
${pass_path}                //input[@name='mobile']
${login_button}            //span[@class="login" and text()="Login"]
${email_pass}                //button[@id="nz-tabs-0-tab-2" and text()="Email & Password"]
${email_input}                //input[@placeholder="Enter Registered Email ID"]
${pass_input}                //input[@placeholder="Enter Password"]
${captcha_warning}            //div[contains(@class, "swal2-popup") and contains(@class, "swal2-show")]




#Personal Profile

${marritalstatus}    Unmarried
${village}    Karnal
${postoffice}    Karnal
${pincode}    132001



#Parent's Profile

${annualincome}    500000
${annualincomemother}    10000





#Social Category

${certificate}    123456
${authority}    nic
${issuedatecategory}    20/02/2025
${communityname}    abcde
${categoryaddress}    india



#Disability

${percentage}    46
${certificateno}    1234567
${disabilityissue}    20/02/2020
${issueauthority}    nic
${issueauthorityaddressdisability}    india
${writingcertificate}    1234567
${writingissueauthorityaddressdisability}    keenable
${writingissueauthority}    noida
${writingdisabilityissue}    20/03/2021


#Address

${address}    Karnal
${villagename}    karnal
${pincodekarnal}    132001
${po}    Karnal






###education
${edit}    //button[normalize-space(text())='Edit']
${option}    Delhi          #Bihar
${Board}    Indian Certificate of Secondary Education    #Central Board of Secondary Education
${School}    abcda
${branch}   wwwcoma
${roll number}   123456789
${DOP}     22/02/2020
${CGPA}           CGPA/ Scale 10
${cgpa2}      6
${medium}         Hindi

${stream}    Science      #Humanity
${state}     Delhi      
${Uni}         A.K.S. University, Satna, Madhya Pradesh.     #Agriculture University, Jodhpur - 342 304       
${Degree}     BAMS       #BSMS
${DOQ}        20/01/2024        
  
#employe
${e_name}     Vaibhava
${income}     30000
${PF}     12122021
${PT}     12122022
${org}      Keenable abca
${Address}      F-250 Sector 11 abca






#captcha
${output_file}=                         output.txt
${captcha_img_path}=                    captcha_image.png
${invalid_captcha_popup}=              //div[text()="Please enter correct CAPTCHA code"]
# ${Command}=        /home/user/Upsc/myenv/bin/python    /home/user/Upsc/solve_captcha.py
${Command}=        python    solve_captcha.py


${captcha_image}=                       //*[@id="captcahCanvas"]
${captcha_input}=                       (//input[@type="text"])[2]

${sign_in_button}            //button[@class="btn-submit" and normalize-space(text())="Sign in"]
${ok_button}=                           //button[text()="OK"]





*** Keywords ***
# Select From Dropdown
#     [Arguments]    ${dropdown_locator}    ${option_text}
#     Scroll Element Into View    ${dropdown_locator}
#     Wait Until Element Is Visible    ${dropdown_locator}    30s
#     Scroll And Click    ${dropdown_locator}
#     Wait Until Element Is Visible    xpath=//div[@role='option']//span[contains(text(),'${option_text}')]    10s
#     Scroll And Click    xpath=//div[@role='option']//span[contains(text(),'${option_text}')]

Scroll And Input Text
    [Arguments]    ${element}    ${text}
    Wait Until Page Contains Element    ${element}    30s
    Wait Until Element Is Visible       ${element}    30s
    Wait Until Element Is Enabled       ${element}    15s
    Scroll Element Into View            ${element}
    Input Text    ${element}    ${text}

 
Scroll And Click
    [Arguments]    ${element}
    Wait Until Page Contains Element    ${element}    30s
    Wait Until Element Is Visible       ${element}    30s
    Wait Until Element Is Enabled       ${element}    15s
    Scroll Element Into View            ${element}
    Scroll And Click                       ${element}
    Sleep    0.4s
Retry Captcha And Login
    Sleep    1s  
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
        
        Sleep    1.5s
        ${continue}=    Handle Captcha Popup
        Run Keyword If    '${continue}' == 'False'    Exit For Loop
    END

Handle Captcha Popup
    ${ok_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${ok_button}
    Run Keyword If    ${ok_visible}    Scroll And Click    ${ok_button}
    ${invalid}=    Run Keyword And Return Status    Element Should Be Visible    ${invalid_captcha_popup}
    Run Keyword If    ${invalid}    Return From Keyword    True
    Return From Keyword    False   

Aadhar_Otp
    Sleep    2s  
    FOR    ${i}    IN RANGE    100
        Log    Attempt ${i}
        Capture Element Screenshot    ${captcha_image}    ${captcha_img_path}
        Remove File    ${output_file}
        ${result}=    Run Process    ${Command}    shell=yes    stdout=PROCESS    stderr=PROCESS
        Wait Until Keyword Succeeds    100x    1s    File Should Exist    ${output_file}
        ${captcha_text}=    Get File    ${output_file}
        ${captcha_text}=    Evaluate    '''${captcha_text}'''.strip()
        Input Text    (//input[@type="text"])[3]    ${captcha_text}
        Scroll And Click    //span[text()="Get Aadhaar OTP"]
        
        Sleep    1.5s
        ${continue}=    Handle Captcha Popup
        Run Keyword If    '${continue}' == 'False'    Exit For Loop
    END

Verify Success Message
    [Arguments]    ${expected_message}
    Sleep  1.2s
    Wait Until Element Is Visible    //div[@id='swal2-html-container']    60s
    ${actual_message} =    Get Text    //div[@id='swal2-html-container']
    Should Contain    ${actual_message}    ${expected_message}
    Log To Console    \nSUCCESS: ${actual_message}
    Scroll And Click    //button[contains(@class, 'swal2-confirm')]




Select From Dropdown
    [Arguments]    ${dropdown_locator}    ${option_text}
    Wait Until Page Contains Element    ${dropdown_locator}    15s
    Wait Until Element Is Visible       ${dropdown_locator}    10s
    Scroll Element Into View            ${dropdown_locator}
    Scroll And Click                       ${dropdown_locator}

    # Wait until options list is open
    Wait Until Page Contains Element    //div[@role='option']    5s

    # Click on the matching option text
    Scroll And Click    //div[@role='option' and normalize-space(.)='${option_text}']












*** Test Cases ***



Login Test
    [Documentation]    ------------------------------------------------------------------------------
    ...                \n𝗚𝗜𝗩𝗘𝗡: 
    ...                \n└──User is on the login page with a registered account
    ...                ------------------------------------------------------------------------------
    ...                \n𝗪𝗛𝗘𝗡: 
    ...                \n└──User clicks the login button → enters valid email and password → solves CAPTCHA → proceeds with login
    ...                ------------------------------------------------------------------------------
    ...                \n𝗧𝗛𝗘𝗡: 
    ...                \n└──User should be successfully logged in and able to proceed with university registration
    ...                ------------------------------------------------------------------------------
    [Tags]    login    
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    
    TRY
        
        Capture Page Screenshot
        Scroll And Input Text    ${id_path}    ${id}
        Scroll And Input Text   ${pass_path}    ${pass}
        Scroll And Click                      //button[@type='submit' and text()='Submit']
       



        Scroll And Click    ${login_button}
        
        
        Scroll And Click    ${email_pass}
        
        Scroll And Input Text    ${email_input}    ${login-email-id}
        Scroll And Input Text    ${pass_input}    ${login-password}
        
        # Retry Captcha And Login
        
        
        Scroll And Click    ${proceed_univ_reg}
        
        
        Set Test Message    Login successful
    EXCEPT    AS    ${error}
      
        Capture Page Screenshot    login_failed.png
        Set Test Message    Login failed - ${error}
        Fail
    END

01 Identity Verification
    [Documentation]    ------------------------------------------------------------------------------
      ...                \n𝗚𝗜𝗩𝗘𝗡: 
      ...                \n└──User is on the identity verification page and ready to enter personal details
      ...                ------------------------------------------------------------------------------
      ...                \n𝗪𝗛𝗘𝗡: 
      ...                \n└──User fills in name, gender, date of birth, and family details, then submits the form
      ...                ------------------------------------------------------------------------------
      ...                \n𝗧𝗛𝗘𝗡: 
      ...                \n└──User’s details should be saved successfully and verification completed
      ...                ------------------------------------------------------------------------------
    [Tags]    identity    
    TRY
        
        Scroll And Click    //button[contains(text(),'Proceed for Universal Registration')]
        
        # Name fields
        Scroll And Input Text    ${first_name}      vaibhav   #Rashi    
        Scroll And Input Text    ${confirm_f_name}  vaibhav   #Rashi
        Scroll And Click   ${yes_radio_button}
        
        # Gender selection
        Select From Dropdown    ${GENDER_DROPDOWN}             Male     #Female
        Select From Dropdown    ${CONFIRM_GENDER_DROPDOWN}     Male     #Female
        
        # DOB Input
        Scroll And Click   ${dob_path}    
        Press Keys        ${dob_path}    ${DOB}
        Scroll And Click    ${confirm_dob}   
        Press Keys         ${confirm_dob}    ${DOB}
        
        # Family details
        Scroll And Input Text    ${father_name}    NE
        Scroll And Input Text    ${confirm_father_name}    NE
        Scroll And Input Text    ${mother_name}    MEE
        Scroll And Input Text    ${confirm_mother_name}    MEE
        Scroll And Input Text    ${guardian_name}    guardian
        Scroll And Input Text    ${confirm_guardian_name}    guardian
        
        # Submit
        Scroll And Click    //button[contains(text(),'Next')]
        Scroll And Click    ${submit_button}
        Scroll And Click                           ${pop_up_yes}
        Sleep    1s
        Verify Success Message    Your Identity Profile details have been submitted successfully
        
        
        Set Test Message        Identity verification completed successfully
    EXCEPT    AS    ${error}
       
        Capture Page Screenshot    identity_verification_failed.png
        Set Test Message    Identity verification failed - ${error}
        Fail
     END

02 Matriculation Details
    [Documentation]    ------------------------------------------------------------------------------
    ...                \n𝗚𝗜𝗩𝗘𝗡: 
    ...                \n└──User is on the matriculation details submission page
    ...                ------------------------------------------------------------------------------
    ...                \n𝗪𝗛𝗘𝗡: 
    ...                \n└──User selects board, enters certificate details and dates, uploads certificate, and submits the form
    ...                ------------------------------------------------------------------------------
    ...                \n𝗧𝗛𝗘𝗡: 
    ...                \n└──User’s details should be submitted successfully with confirmation messages
    ...                ------------------------------------------------------------------------------
    [Tags]    education    
    TRY
        Scroll And Click    ${india_radio_button}    
        
        
        # Board details
        Select From Dropdown    (//input[@type="text"])[1]    Delhi
        Select From Dropdown    (//input[@type="text"])[2]    Delhi
        Select From Dropdown    (//input[@type="text"])[3]    Central Board of Secondary Education
        Select From Dropdown    (//input[@type="text"])[4]    Central Board of Secondary Education
        Scroll And Input Text    (//input[@type="text"])[5]    2018
        Scroll And Input Text    (//input[@type="text"])[6]    2018
        
        # Certificate details
        Scroll And Input Text    (//input[@type="text"])[7]    950099
        Scroll And Input Text    (//input[@type="text"])[8]    950099
        Scroll And Input Text    (//input[@type="text"])[9]    932122
        Scroll And Input Text    (//input[@type="text"])[10]    932122
        
        # Dates
        Press Keys    (//input[@type="text"])[11]    07072018
        Press Keys   (//input[@type="text"])[12]    07072018
        
        # Grades
        Select From Dropdown    (//input[@type="text"])[13]     CGPA/ Scale 10
        Scroll And Input Text    (//input[@type="text"])[14]    8
        
        # File upload
        Choose File    xpath=//input[@type="file"]    ${certificateFile}

        Scroll And Click    ${upload_certificate}
        Scroll And Click   //button[text()="Yes"]
        
        # Final submission
        Sleep    1s
        Verify Success Message    Your board certificate has been uploaded successfully
        Scroll And Click    //input[@type="checkbox"]
        Scroll And Click    //button[contains(text(),"Next & Review")]
        Scroll And Click    //button[contains(text(),"Submit")]
        Scroll And Click     //button[contains(text(),"Yes")]
        Sleep    0.5s

        Verify Success Message    Your 10th Class/ Matriculation/ Equivalent Board Profile submitted successfully
        
       
        Set Test Message    Matriculation details submitted successfully
    EXCEPT    AS    ${error}
        
        Capture Page Screenshot    matriculation_failed.png
        Set Test Message    Matriculation details submission failed - ${error}
        Fail
    END

03. Aadhar / Photo id
   [Documentation]    ------------------------------------------------------------------------------
...                \n𝗚𝗜𝗩𝗘𝗡: 
...                \n└──User, after filling the Matriculation form, reaches the 'Aadhaar / Photo ID' section
...                ------------------------------------------------------------------------------
...                \n𝗪𝗛𝗘𝗡: 
...                \n└──User selects 'Aadhaar as Identity Proof', chooses 'I do not' option, enters Photo ID details, uploads the file, and confirms submission
...                ------------------------------------------------------------------------------
...                \n𝗧𝗛𝗘𝗡: 
...                \n└──System should show a success popup 'Your Aadhaar / Photo ID card details have been submitted successfully' and redirect to the Preview Universal Registration panel with a lock symbol
...                ------------------------------------------------------------------------------

   [Tags]      PhotoID    

   
   Wait Until Page Contains Element    //button[normalize-space(text())='Aadhaar as an Identity Proof']  30s  
   

   Scroll And Click   ${select_aadhar_status}
   

   Scroll And Click                ${i_do_not}                        #selecting I do not option
   
   Scroll And Click           //button[text()="OK"]
                        
   

   Scroll And Click             ${next_button}

   Wait Until Page Contains Element    ${identity_card}   15s
   Input Text                            ${identity_card}        Photo ID
   Press Keys                    ${identity_card}            ENTER
   

   Scroll And Input Text          ${card_no}        AB1234567890

   Wait Until Element Is Enabled        ${issue_date}     15s
   Press Keys                            ${issue_date}    0 7 / 0 7 / 2 0 1 8
   

# Step 1: Click "Choose File" button (which makes the file input appear)
      
   Scroll And Click       //button[text()='Choose File']

  

   Scroll And Click        ${i_understand}

    # Step 2: Wait for input to appear in DOM
   Wait Until Page Contains Element    xpath=//input[@id='upload']    timeout=10s

   # Step 3: Upload the file
   Choose File    xpath=//input[@id='upload']    ${idcard}
   Wait Until Element Is Enabled    ${upload_photo_id}
   Scroll And Click                    ${upload_photo_id}


   #submitting details
    Scroll And Click   //button[text()="Yes"]
        

   

   Wait Until Page Contains Element    //button[text()="OK"]        30s
   Scroll And Click                        //button[text()="OK"]
   

   Capture Page Screenshot

   #final submit
   Wait Until Page Contains Element        ${next_review}     30s
   Scroll Element Into View                ${next_review}
   Scroll And Click                            ${next_review}
   


   Wait Until Page Contains Element        ${review_button}    15s

   Scroll And Click            ${submit_aadhar}
   
   ##### pop up "do you want to submit your aadhar / photo id details" comes afer suvmitting aadhar
   Scroll And Click        ${final_yes}        # we click yes

    
   ######### pop up "Your Aadhar / photo id card details have been submitted successfully" comes after this   
  
   Scroll And Click       //button[text()="OK"]
   
   Set Test Message                       Photo ID details successfully submitted
   ###### RIGHT AFTER THIS OK HAS BEEN SUBMITTED WE WILL BE MOVED TO "PREVIEW UNIVERSAL REGISTRATION" PANEL (jisme lock symbol dikhta hai)
   Capture Page Screenshot

04. Preview URN
   [Documentation]    ------------------------------------------------------------------------------
...                \n𝗚𝗜𝗩𝗘𝗡: 
...                \n└──User is on the 'Preview URN' section after filling all required details
...                ------------------------------------------------------------------------------
...                \n𝗪𝗛𝗘𝗡: 
...                \n└──User clicks the 'Lock & Submit' button, confirms the first popup 
...                \n└──Acknowledges the warning popup ('DO YOU WANT TO LOCK AND GENERATE URN - DATA FILLED SO FAR CANNOT BE UPDATED LATER') 
...                \n└──Finally clicks 'OK' on the success popup displaying 'Congratulations!' with the generated URN
...                ------------------------------------------------------------------------------
...                \n𝗧𝗛𝗘𝗡:
...                \n└──System should lock the Universal Registration details, generate the URN, 
...                \n└──and display a success popup 'Congratulations!' with the URN visible on screen
...                ------------------------------------------------------------------------------
   [Tags]      PreviewURN    

   Scroll And Click    ${preview_urn}        # yahan par left panel ke prn preview ko click kia ja rha hai

   
   #final locking of URN

   # Sabse neeche rhe lock button par click karaya jaa rha hai 
   Scroll Element Into View            ${lock_submit}
   Mouse Over                            ${lock_submit}
   Capture Element Screenshot            ${lock_submit}
   Scroll And Click                        ${lock_submit}

    # POP UP 1
   #  Is popup ko yes karanae kaa kaam yahan kia jaa rha hai "once locked details filled so far cannot be updated later"
   Scroll And Click                          ${yes_preview_urn}
   Capture Page Screenshot

    # POP UP 2
   # Is popoup ko bhi yes, proceed kraya "DO YOU WANT TO LOCK AND GENERATE URN - DATA FILLED SO FAR CANNOT BE UPDATED LATER"
   Wait Until Page Contains Element        ${yes_proceed}    timeout=20s
   Capture Page Screenshot
   Scroll And Click                            ${yes_proceed}
          
   #  YAHAN PAR THODA WAIT KARNE KE BAAD EK AUR POP-UP AATA HAI: "CONGRATULATIONS" JISME URN DISPLAYED HOGA 
   # Run Keyword And Return Status    Wait Until Element Is Visible               //h2[text()="Congratulations!"]    50s
   
   Scroll And Click         //button[text()="OK"]
   Capture Page Screenshot

   


   Capture Page Screenshot
   Set Test Message                    URN is generated
   
    
Proceed for CAF

    Scroll And Click    //button[contains(@class,'intra_btn') and normalize-space(.)='Proceed for Common Application Form']


Personal Profile

#Clicking the personal profile
    Wait Until Element Is Visible    (//span[@class="ant-menu-title-content"])[2]    30s
    Scroll And Click    (//span[@class="ant-menu-title-content"])[2]
    Sleep    0.5s



#Scrolling and selecting the citizenship
    Scroll And Click    //ng-select[@formcontrolname='nationality']//div[@role='combobox']
    Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Citizen of India']]    10s
    Scroll And Click    //div[@role='option' and .//span[text()=' Citizen of India']]


#Minority Status
    Wait Until Element Is Visible    //div[contains(@class,'row box-unique')]    30s
    Scroll And Click    //label[.//span[normalize-space(text())='No']]/input[@formcontrolname='isMinority']


#Mother Tongue
    Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']    30s
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Hindi']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Hindi']


#Select State of Domicile

    Wait Until Element Is Visible     //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']    30s
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']


#Marital Status
    Wait Until Element Is Visible    //ng-select[@formcontrolname='maritalStatusId']    30s
    Scroll And Click    //ng-select[@formcontrolname='maritalStatusId']
    Input Text       //ng-select[@formcontrolname='maritalStatusId']//input    ${marritalstatus}
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Unmarried']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Unmarried']


#Place of birth
    Scroll And Click    //label[.//span[normalize-space(text())='India']]


#State
    Scroll And Click    //ng-select[@formcontrolname='bState']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']


#District
    Scroll And Click    //ng-select[@formcontrolname='DistrictId']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']


#Village/Town/City
    Scroll And Click    //input[@formcontrolname='Village']    
    Input Text    //input[@formcontrolname='Village']    ${village}
 

#Post Office
    Scroll And Click    //input[@formcontrolname='PostOffice']    
    Input Text    //input[@formcontrolname='PostOffice']    ${postoffice}


#Pin COde
    Scroll And Click    //input[@formcontrolname='pincode']
    Input Text    //input[@formcontrolname='pincode']    ${pincode}


#Next & Review button
    Scroll And Click    //button[contains(normalize-space(.), 'Next & Review')]


#Submit button
    Scroll And Click    //button[normalize-space(text())='Submit']


#Yes button
    Wait Until Element Is Visible    //button[normalize-space(text())="Yes"]    30s
    Scroll And Click    //button[normalize-space(text())="Yes"]


#Ok button
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    0.5s





# ------------------------------------------------------------------------------------------------------------------------------------------------------
# ------------------------------------------------------------------------------------------------------------------------------------------------------




Parent's Profile



    
#Status
    Scroll And Click    //ng-select[@formcontrolname='cParFStatus']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Alive']    10s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Alive']


#Occupation
    Scroll And Click    //ng-select[@formcontrolname='cParFOccupation']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Business']    10s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Business']


#Annual Income
    Scroll And Click    //input[@formcontrolname='cParFAnnualIncome']    
    Input Text    //input[@formcontrolname='cParFAnnualIncome']    ${annualincome}
    

#Nationality
    Scroll And Click    //ng-select[@formcontrolname='cParFNationality']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Citizen of India']    10s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Citizen of India']
    

#State
    Scroll And Click    //ng-select[@formcontrolname='cParFBelongingStateUT']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    

#District
    Scroll And Click    //ng-select[@formcontrolname='cParFBelongingDistrict']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']




# ==============
#Mother Details
# ==============



#Status
    Scroll And Click    //ng-select[@formcontrolname='cParMStatus']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Alive']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Alive']
    

#Occupation
    Scroll And Click    //ng-select[@formcontrolname='cParMOccupation']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Homemaker']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Homemaker']
    

#Annual Income
    Scroll And Click    //input[@formcontrolname='cParMAnnualIncome']
    Input Text    //input[@formcontrolname='cParMAnnualIncome']    ${annualincomemother}
    

#Nationality
    Scroll And Click    //ng-select[@formcontrolname='cParMNationality']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Citizen of India']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Citizen of India']
    

#State
    Scroll And Click    //ng-select[@formcontrolname='cParMBelongingStateUT']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']

#District
    
    Scroll And Click    //ng-select[@formcontrolname='cParMBelongingDistrict']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']




#Next & Review button
    Scroll And Click    //button[contains(normalize-space(.), 'Next & Review')]


#Submit button
    Scroll And Click    //button[normalize-space(text())='Submit']


#Yes button
    Wait Until Element Is Visible    //button[normalize-space(text())="Yes"]    30s
    Scroll And Click    //button[normalize-space(text())="Yes"]


#Ok button
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    0.5s







# -------------------------------------------------------------------------------------------------------------------------------------------------------
# -------------------------------------------------------------------------------------------------------------------------------------------------------




Social Category Profile


#Select Community
    # Scroll Element Into View    //h2
    Scroll And Click    //ng-select[@formcontrolname='caste']
    Wait Until Element Is Visible    //div[@role='option' and .//span[text()='SC']]    30s
    Scroll And Click    //div[@role='option' and .//span[text()='SC']]
    

#Certificate number
    Scroll And Click    //input[@formcontrolname='SCcertificateNumber']
    Input Text    //input[@formcontrolname='SCcertificateNumber']    ${certificate}
    

#State
    Scroll And Click    //ng-select[@formcontrolname='SCstateIssuingAuthority']
    Wait Until Element Is Visible    //div[@role='option']//span[text()='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[text()='Haryana']
    

#Office og issuing authority
    Scroll And Click    //input[@formcontrolname='SCofficeOfIssuingAuthority']
    Input Text    //input[@formcontrolname='SCofficeOfIssuingAuthority']    ${authority}
    

#Designation
    Scroll And Click    //ng-select[@formcontrolname='SCdesignationIssuingAuthority']
    Wait Until Element Is Visible    //div[@role='option']//span[text()='Collector']    30s
    Scroll And Click    //div[@role='option']//span[text()='Collector']



#Date of issue
    Scroll Element Into View    //input[@formcontrolname='SCdateOfIssue']
    Press Keys    //input[@formcontrolname='SCdateOfIssue']    ${issuedatecategory}
    

#Name of caste
    Scroll And Click    //input[@formcontrolname='SCnameCasteTribeCommunity']
    Input Text    //input[@formcontrolname='SCnameCasteTribeCommunity']    ${communityname}
    


#Central list with tribal
    Scroll And Click    //input[@formcontrolname='SCcentralListSiNo']
    Input Text    //input[@formcontrolname='SCcentralListSiNo']    ${communityname}
    


#Address
    Scroll And Click    //input[@formcontrolname='SCAddress']
    Input Text    //input[@formcontrolname='SCAddress']    ${categoryaddress}
    



#Caste certificate document
    Scroll Element Into View    xpath=//button[text()='Choose File']
    Choose File    //input[@type='file']    ${castecertificate}
    

#Upload certificate
    Scroll And Click    //button[contains(text(), 'Upload Category Certificate')]


#Yes button
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    

#Ok button
    Wait Until Element Is Visible    //button[normalize-space()='OK']    30s
    Scroll And Click    //button[normalize-space()='OK']
    

#Declaration
    Scroll And Click    //input[@formcontrolname='declaration']
    

#Next & Review
    Scroll And Click    //button[contains(text(), 'Next & Review')]
    

#Submit button
    Scroll And Click    //button[normalize-space(text())='Submit']
    
    Wait Until Element Is Visible    //button[normalize-space(text())="Yes"]    30s
    Scroll And Click    //button[normalize-space(text())="Yes"]
    
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    0.5s








# -------------------------------------------------------------------------------------------------------------------------------------------------------
# --------------------------------------------------------------------------------------------------------------------------------------------------------



Disability





#Whether you are a pwd/pwBD candidate
    Scroll And Click    //ng-select[@formcontrolname='disabilityStatus']
    Wait Until Element Is Visible    //div[contains(@class, 'ng-option') and normalize-space(.//span)='Yes']    30s
    Scroll And Click    //div[contains(@class, 'ng-option') and normalize-space(.//span)='Yes']
    Sleep    0.2s


#Disability Percent more than 45 or not
    Scroll And Click    //ng-select[@formcontrolname='disabilitypercent']
    Wait Until Element Is Visible    //div[contains(@class,'ng-option') and normalize-space(.//span)='Yes']    30s
    Scroll And Click    //div[contains(@class,'ng-option') and normalize-space(.//span)='Yes']
    Sleep    0.2s
    
    
#Percentage of disability
    Scroll Element Into View    //input[@formcontrolname='pwbddisabilityPercentage']
    Input Text    //input[@formcontrolname='pwbddisabilityPercentage']      ${percentage}

#Certificate number
    Scroll Element Into View    //input[@formcontrolname='pwbdudidNumber']
    Input Text    //input[@formcontrolname='pwbdudidNumber']    ${certificateno}    
    

#Issue date
    Scroll Element Into View    //input[@formcontrolname='pwbdissuedOn']
    Press Keys    //input[@formcontrolname='pwbdissuedOn']    ${disabilityissue}
    

#Desination of issuing authority
    Scroll Element Into View    //input[@formcontrolname='officeOfIssuingAuthority']
    Input Text    //input[@formcontrolname='officeOfIssuingAuthority']    ${issueauthority}
    

#State of issuing authority
    Scroll And Click    //ng-select[@formcontrolname='stateIssuingAuthority']
    Wait Until Element Is Visible    //div[@role='option']//span[text()='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[text()='Haryana']
    

#Address of issuing authority
    Scroll Element Into View     //input[@formcontrolname='Address']
    Input Text    //input[@formcontrolname='Address']    ${issueauthorityaddressdisability}
    

#Disability type
    Scroll And Click    //ng-select[@formcontrolname='disabilityType']
    Wait Until Element Is Visible    //div[@role='option' and contains(@class, 'ng-option') and .//span[text()=' Orthopedically Challenged (OC)/ Locomotor Disability ']]    30s
    Scroll And Click    //div[@role='option' and contains(@class, 'ng-option') and .//span[text()=' Orthopedically Challenged (OC)/ Locomotor Disability ']]
    
#Disability detail

    Scroll And Click    //ng-select[@formcontrolname="disability_name"]
    Wait Until Element Is Visible    //div[@role="option"]    10s
    Scroll And Click    //div[@role="option"]


#Upload disability certificate
    Scroll Element Into View    //label[input[@type='radio' and @formcontrolname='isUDID']]//span[text()='Yes']
    Choose File    xpath=//input[@type='file']    ${disabilitycertificate}
    

#Upload certificate button
    Scroll And Click    //button[contains(text(), 'Upload Certificate')]
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    Wait Until Element Is Visible    //button[normalize-space()='OK']    30s
    Scroll And Click    //button[normalize-space()='OK']
    


#Are you a PwBD candidate having a physical limitation to write
    Scroll and Click    //input[@formcontrolname="isphysicallimitation"]
    Sleep    0.5s


#Writing Extremity
    Scroll And Click    //div[@class="tooltip1"]//ng-select[@formcontrolname="extremity_cef"]
    Wait Until Element Is Visible    //div[@role='option' and .//span[text()='Locomotor Disability and Cerebral Palsy (LDCP) ']]    10s
    Scroll And Click    //div[@role='option' and .//span[text()='Locomotor Disability and Cerebral Palsy (LDCP) ']]


#Certificate Number
    Scroll Element Into View    //input[@formcontrolname="certificateNumber"]
    Input Text    //input[@formcontrolname="certificateNumber"]    ${writingcertificate}



#Issue date
    Scroll Element Into View   //input[@formcontrolname="issuedate"]
    Press Keys    //input[@formcontrolname="issuedate"]    ${writingdisabilityissue}
 

#Desination of issuing authority
    Scroll Element Into View    //input[@formcontrolname="designationIssuingAuthority"]
    Input Text    //input[@formcontrolname="designationIssuingAuthority"]    ${writingissueauthority}
    

#State of issuing authority
    Scroll And Click    //ng-select[@formcontrolname="pwbdstateIssuingAuthority"]
    Wait Until Element Is Visible    //div[@role='option']//span[text()='Haryana']    30s
    Scroll And Click    //div[@role='option']//span[text()='Haryana']
    

#Address of issuing authority
    Scroll Element Into View     //input[@formcontrolname="pwbdAddress"]
    Input Text    //input[@formcontrolname="pwbdAddress"]    ${writingissueauthorityaddressdisability}


#Compulsory Time
    Scroll And Click    (//input[@type="radio"])[3]


#Scribe Eligible
    Scroll And Click    (//input[@type="radio"])[5]
    Sleep    0.5s


#Use Scribe
    Scroll And Click    (//input[@type="radio"])[7]


#Upload document
    Scroll Element Into View    //input[@formcontrolname="isUDID"]
    Capture Page Screenshot
    Choose File    (//input[@type='file'])[2]    ${pwrecommendation}
    


#Upload certificate button
    Scroll And Click        (//button[normalize-space(text())= 'Upload Certificate'])[2]
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    Wait Until Element Is Visible    //button[normalize-space()='OK']    30s
    Scroll And Click    //button[normalize-space()='OK']


#Declaration
    
    Scroll And Click    //input[@formcontrolname='isDeclaration' and @type='checkbox']
    Sleep    0.5s


#Next & Review
    Scroll And Click    //button[contains(text(), 'Next & Review')]
    Sleep    0.5s

#Submit button
    Scroll And Click    //button[normalize-space(text())='Submit']
    Wait Until Element Is Visible    //button[normalize-space(text())="Yes"]    30s
    Scroll And Click    //button[normalize-space(text())="Yes"]
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    0.5s



Address 





#House no./apartment/building/street
    Scroll And Click    //input[@formcontrolname='cAddress']    
    Input Text    //input[@formcontrolname='cAddress']    ${address}
    

#Select State
    Scroll And Click    //ng-select[@formcontrolname='cState']
    Wait Until Element Is Visible    //span[@class='ng-option-label ng-star-inserted' and normalize-space(text())='Haryana']    30s
    Scroll And Click    //span[@class='ng-option-label ng-star-inserted' and normalize-space(text())='Haryana']
    

#Select district
    Scroll And Click    //ng-select[@formcontrolname='cDistrict']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']    30s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']
    

#Enter village/town/city
    Scroll And Click    //input[@formcontrolname='cVillage']    
    Input Text    //input[@formcontrolname='cVillage']    ${villagename}
    

#pincode
    Scroll And Click    //input[@formcontrolname='cPincode']    
    Input Text    //input[@formcontrolname='cPincode']    ${pincodekarnal}
    

#Post office
    Scroll And Click    //input[@formcontrolname='cPostOffice']    
    Input Text    //input[@formcontrolname='cPostOffice']    ${po}
    

#Is your permanent address same as correspondence address ? (Button of yes)
    Scroll And Click    //input[@type='radio' and @formcontrolname='isSameAsCurrent']
    Sleep    0.5s
    

#Next button
    Scroll And Click    //button[normalize-space(text())='Next']
    

#Yes button for your corresspondence address to father

    Scroll And Click    //input[@formcontrolname="isCSameAsCurrent"]
    

#Next button
    Scroll And Click    (//button[contains(@class, 'submit-button') and normalize-space()='Next'])[2]
    Sleep    0.5s
    

#Yes button for your corresspondence address to Mother


    Scroll And Click    (//input[@type='radio' and @formcontrolname='isMothersameasFather'])
    

#Next & Review
    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Sleep    0.5s
    

#Submit button
    Scroll And Click    //button[normalize-space(text())='Submit']
    
    Wait Until Element Is Visible    //button[normalize-space(text())="Yes"]    30s
    Scroll And Click    //button[normalize-space(text())="Yes"]
    
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    



# -------------------------------------------------------------------------------------------------------------------------------------------------------
# -------------------------------------------------------------------------------------------------------------------------------------------------------







Educational Profile



# ==============================================================10+2================================================================================





 #Country (India)
    Scroll And Click   //input[@type='radio' and @formcontrolname='countryType']
    
#     Scroll And Click    //li[normalize-space(text())='Edit/Preview your Common Application Form']

    # Scroll And Click    ${edit}

#Yes button for your corresspondence address to father    (India)
    # Scroll And Click    //img[@src='assets/images/pen.png']

# Select qualification level
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevel']
    Sleep    1s
    Scroll And Click    //div[@role='option']//span[normalize-space()='Higher Secondary (10+2)']
    Sleep    0.5s

# #Qualification level status
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevelstatus']
    Sleep    1s
    Scroll And Click    //div[@role='option']//span[normalize-space()='Completed']
    Sleep    0.5s

#Select qualification passing State/UT from the list
    Select From Dropdown    //ng-select[@formcontrolname='qualificationState']        ${option}
    
#Select board/university
    Select From Dropdown    //ng-select[@formcontrolname='examBoard']    ${Board}
  

#School/institute/college name
    Scroll And Input Text    //input[@formcontrolname='instituteCollegeSchool']    ${School}
    

#Subjects/Branch
    Scroll And Input Text   //input[@formcontrolname='Subject']    ${branch}  

#Roll number
    Scroll And Input Text    //input[@formcontrolname='roll_no']    ${roll number}  
   

#Date of passing
    Scroll And Click    //input[@formcontrolname='passingOutYear'] 
    Press Keys    //input[@formcontrolname='passingOutYear']    ${DOP}  
    Sleep    1s

#Grading system
    Select From Dropdown   //ng-select[@formcontrolname='gradingSystem']      ${CGPA}    
    

#Write the marks
    # Select From Dropdown   locator //input[@formcontrolname='marks']       ${cgpa}     
    Input Text    //input[@formcontrolname='marks']    9
    # # Sleep    0.5s

#Medium of stream/course
    Select From Dropdown   //ng-select[@formcontrolname='mediumofInstruction']       ${medium}         
    

#Add button
    Scroll And Click  //button[normalize-space()='Add']


 
# -------------------------------------------------Adding Graduate in Education Details---------------------------------------------------------------------------

    
    # Scroll And Click    //img[@src='assets/images/pen.png']
# #Country (India)
    Scroll And Click    //input[@type='radio' and @formcontrolname='countryType']
    Sleep    0.5s

# #Qualification level
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevel']
    Sleep    0.5s
    Scroll And Click    //span[normalize-space(text())="Graduate"]
    Sleep    0.5s

# #Qualification status
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevelstatus']
    Sleep    0.5s
    Scroll And Click    //div[@role='option']//span[normalize-space()='Completed']
    Sleep    0.5s

#Stream of graduation
    Select From Dropdown     //ng-select[@formcontrolname='graduateStreamlavel']     ${stream}   

#Qualification state
    Select From Dropdown    //ng-select[@formcontrolname='qualificationState']        ${state}
   

#Select board/university
    Select From Dropdown    //ng-select[@formcontrolname='enrollmentNumber']        ${Uni}
   

#School/college/Institute name
    Scroll And Input Text    //input[@formcontrolname='instituteCollegeSchool']        ${School}
    

#Graduate degree
    Select From Dropdown    //ng-select[@formcontrolname='stream']            ${Degree}
    

#Subjects
    Scroll And Input Text    //input[@formcontrolname='Subject']    ${branch}
    

#Roll number
    Scroll And Input Text    //input[@formcontrolname='roll_no']    ${roll number}
    

#Date of passing
    Scroll And Click    //input[@formcontrolname='passingOutYear'] 
    Press Keys    //input[@formcontrolname='passingOutYear']    ${DOQ}
    Sleep    0.5s
    
#Grading system
    Select From Dropdown   //ng-select[@formcontrolname='gradingSystem']     ${CGPA}
   

#Marks scored
    Scroll And Input Text   //input[@formcontrolname='marks']    ${cgpa2}
    

#Medium of studying
    Select From Dropdown      //ng-select[@formcontrolname='mediumofInstruction']   ${medium}
   

#Add button
    Scroll And Click    //button[normalize-space()='Add']    
    

#Preview & Next
    Scroll And Click    //button[normalize-space()='Preview & Next']
    Scroll And Click    //button[normalize-space(.)='Submit']
    Scroll And Click    //button[normalize-space(.)="Yes"]
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    1s
# # #Submit button
# #     Scroll And Click    //button[normalize-space(text())='Submit']
# #     Sleep    2s
# #     Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    # Scroll And Click    //button[normalize-space(text())='Yes']
# #     Sleep    2s
# #     Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    # Scroll And Click    //button[normalize-space(text())='Ok']
# #     Sleep    2s







   



Employment field.
    # Scroll And Click    ${edit}
    # Sleep    1s
    # Scroll And Click    //img[@src='assets/images/pen.png']
#self Employe 
    
    
    Scroll And Click    //input[@id='debarredYes']


#fill the data in the self emlopment ... 
    #name of the employee
    
    Scroll And Input Text    //input[@formcontrolname='empType']    ${e_name}    

    #income 
    
    Scroll And Input Text   //input[@formcontrolname='incone_monthly']    ${income}     

    #date 
    Scroll And Click    //input[@formcontrolname='periodFrom']
    Press Keys    //input[@formcontrolname='periodFrom']    ${PF}     

    #still working yes/no
    Scroll And Click        //input[@formcontrolname='self_ser_status']

    # Scroll And Click    (//input[@formcontrolname='self_ser_status'])[2]  #no
    #     #perid to 

    # Scroll And Click    //input[@formcontrolname='periodTo']
    # Press Keys    //input[@formcontrolname='periodTo']    ${PT}     

    #organization name
    Scroll And Click    //input[@formcontrolname='Org_name']
    Press Keys    //input[@formcontrolname='Org_name']     ${org}     

    #organization Address.
    Scroll And Click       //input[@formcontrolname='Place_emp']  
    Press Keys    //input[@formcontrolname='Place_emp']      ${Address}


#add button
    Scroll And Click    //button[normalize-space(text())='Add']


    #edit 
    Scroll And Click    //button[normalize-space(text())='Next']    


    # Scroll And Click    //img[@src='assets/images/pen.png']

# #still working yes
#     Scroll And Click     (//input[@formcontrolname='self_ser_status'])[1]


     #organization name 
   
#     Scroll And Input Text   //input[@formcontrolname='Org_name']    ${org}



#     Scroll And Click    //input[@formcontrolname='Place_emp']  
#     Press Keys    //input[@formcontrolname='Place_emp']    ${Address}


# #add button
#     Scroll And Click    //button[normalize-space(text())='Add']

# #next button

#     Scroll And Click    //button[normalize-space(text())='Next']



#Employe Details
    # Mouse Over    (//input[@id='debarredNo'])[2]
    # Scroll And Click    (//input[@id='debarredNo'])[2]
    

    Mouse Over        (//input[@id='debarredYes'])[2]
    Scroll And Click    (//input[@id='debarredYes'])[2]

#employee details 
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[1]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[1]   other
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[1]   RETURN
#designation
    Scroll And Click    //input[@formcontrolname='designation2']

    Press Keys    //input[@formcontrolname='designation2']    Manager

#monthly income
    Scroll And Click    //input[@formcontrolname='incone_monthly2']

    Press Keys    //input[@formcontrolname='incone_monthly2']    1500


#employement type
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[2]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    per
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    RETURN


#organisition name 
    Scroll And Click    //input[@formcontrolname='empNature']
    Press Keys    //input[@formcontrolname='empNature']    keenable

#period form 

    Scroll And Click    //input[@formcontrolname='periodFrom2']
    Press Keys    //input[@formcontrolname='periodFrom2']    20092022


#still working no

    Scroll And Click    (//input[@formcontrolname='ser_status'])[2]

#period to
    Scroll And Click    //input[@formcontrolname='periodTo2']
    Press Keys    //input[@formcontrolname='periodTo2']    20092023


#type of experience

    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[3]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[3]    Teach
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[3]    RETURN


#address
    
    Scroll And Input Text    //input[@formcontrolname='Place_emp2']    Sector 11


#select working 
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[4]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    Ma
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    RETURN


#nature 
   
    Scroll And Input Text   //input[@formcontrolname='nature_ofDuty']    khdedigeu dgjhd

   

#Add button 
    Scroll And Click   (//button[normalize-space(text())='Add'])[2]
    

#preview and next 
    
    Scroll And Click     //button[normalize-space()='Preview & Next']
 
    
    
# submit button 
    Scroll And Click    //button[normalize-space(.)='Submit']
    Scroll And Click    //button[normalize-space(.)="Yes"]
    Scroll And Click    //button[normalize-space(text())='Ok']
    # Sleep    0.5s
    # Scroll And Click    //button[normalize-space(text())='Next']
    # Sleep    1s
    
    # Wait Until Element Is Visible    //button[normalize-space(text())='Submit']
    # Scroll And Click    //button[normalize-space(text())='Submit']

    # Sleep    10s

    # Sleep    1.5s
    # Wait Until Element Is Visible    //button[normalize-space(text())='Yes']
    # Scroll And Click    //button[normalize-space(text())='Yes']


    # Sleep    10s


    # Sleep    1.5s
    # Wait Until Element Is Visible    //button[normalize-space(text())='Ok']
    # Scroll And Click    //button[normalize-space(text())='Ok']

 #Completed ,, 

#for the next section 
#    Scroll And Click    //button[normalize-space(text())='Next']      # this ia a correct path of the next button .. 
    
#####################################   
Achievements
    # Scroll And Click    ${edit}
    # Sleep    1s
    Scroll And Click   //input[@formcontrolname="is_achive"]
   
    # Capture Page Screenshot
    

   

    Scroll And Input Text    //textarea[@formcontrolname="prizes"]        KARATE CHAMPIONSHI
    Scroll And Input Text    //textarea[@formcontrolname="sports"]        FOOTBALL CHAMPIONSHI
    Scroll And Input Text    //textarea[@formcontrolname="position"]      PREFACT, STUDENT COUNCIL VICE 
    Scroll And Input Text    //textarea[@formcontrolname="ext_corr"]      DATABASE MANAGEMET AND OPTIMISATION
    
    
# Click preview button
    Scroll And Click    //button[text()="Next & Preview"]
     
    Scroll And Click    //button[normalize-space(.)='Submit']
    Scroll And Click    //button[normalize-space(.)="Yes"]
    Scroll And Click    //button[normalize-space(text())='Ok']
   

Opening The Previous Exams
  
    Scroll And Click    //button[normalize-space(text())='Next']
    Scroll And Click    //button[text()="Next & Preview"]
    Scroll And Click    //button[normalize-space(.)='Submit']
    Scroll And Click    //button[normalize-space(.)="Yes"]
    Scroll And Click    //button[normalize-space(text())='Ok']
    Scroll And Click    //button[normalize-space(text())='Next']
    Sleep    1s

Filling the form for Uploading Photo
    
#    Wait Until Element Is Visible    //h6[normalize-space(text())='Upload Passport Size Photo']

    Scroll And Click    //button[@type='button' and normalize-space(text())='Choose File']
    
    Scroll And Click    //button[@type='button' and normalize-space(text())='Ok, I understand & accept']
    

# Step 3: Upload the file
    Choose File        //input[@type='file' and @id='upload']    ${photo}
    
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']

    # Wait Until Element Is Visible    //button[@type='button' and contains(normalize-space(text()), 'Upload Photo')]    10s
    Scroll And Click    //button[text()[normalize-space()='Upload Photo']]


    Wait Until Element Is Visible    //button[@type='button' and normalize-space(text())='Yes']    30s
    Scroll And Click    //button[@type='button' and normalize-space(text())='Yes']

    # Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    # Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    2s



Filling the form for Uploading Signature
    #Wait Until Element Is Visible    //h6[normalize-space(text())='Update Passport Size Photo']

    #Wait Until Element Is Visible    (//button[normalize-space(text())='Choose File'])[2]
   
    Scroll And Click   (//button[normalize-space(text())='Choose File'])[2]

    Scroll And Click    //button[@type='button' and normalize-space(text())='Ok, I understand & accept']
    

# Step 3: Upload the file
    Choose File        //input[@type='file' and @id='upload']    ${signature}

    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']

    # Wait Until Element Is Visible    //button[@type='button' and contains(normalize-space(text()), 'Upload Signature')]
    Scroll And Click    //button[text()[normalize-space()='Upload Signature']]

    Wait Until Element Is Visible    //button[@type='button' and normalize-space(text())='Yes']    30s
    Scroll And Click    //button[@type='button' and normalize-space(text())='Yes']

    # Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    # Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    2s

Submitting the form
    Wait Until Element Is Visible    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Scroll Element Into View    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Scroll And Click    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Sleep    1s
    Scroll And Click    //button[text()='Proceed for next step']
    


