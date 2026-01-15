*** Settings ***
Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource
Resource    03_urnFilling.resource
Resource    04_CafBasicFilling.resource
Resource    04.01_personalParentsProfileHelpersFunctions.resource
Resource    04.02_socialCategoryHelpersFunctions.resource
Resource    04.03_disabilityHelpersFunctions.resource
Resource    04.04_eduHelpersFunctions.resource
Resource    04.05_lastRemainingSections.resource

*** Keywords ***
EXAMS: Examination select
    [Arguments]    ${ageRelaxationCriteria}     ${jobPositionFromCSV}    ${socialCategoryFromCSV}
    Wait Until Element Is Visible        //a[normalize-space(text())='Examinations']    10s
    Scroll And Click    //a[normalize-space(text())='Examinations']
    Sleep    10s

    Wait Until Element Is Visible    //a[normalize-space(text())='Apply Exam / Recruitment']    10s
    Scroll And Click    //a[normalize-space(text())='Apply Exam / Recruitment']
    Sleep    20s

    Wait Until Element Is Visible    //tr[.//td[contains(normalize-space(), 'Civil Services (Preliminary) Examination: 2026')]]//button[normalize-space()='Apply']    10s
    Sleep    1s
    Scroll And Click    //tr[.//td[contains(normalize-space(), 'Civil Services (Preliminary) Examination: 2026')]] //button[normalize-space()='Apply']
    
    IF    ${ageRelaxationCriteria} != "None" or ${socialCategoryFromCSV} == "SC" or ${socialCategoryFromCSV} == "ST" 
        Wait Until Element Is Visible    //div//div[text()='You are not eligible for ENGG exam. Can Apply after applying for age Relaxation']    10s
        Wait Until Element Is Visible    //div//button[text()='OK']    10s
        Scroll And Click    //div//button[text()='OK']
        Sleep    2s
    END

EXAMS: Viewing CAF Details
    Wait Until Element Is Visible    ${view}    10s

    FOR    ${counter}    IN RANGE    0    12
        Sleep    1s
        Scroll And Click view    ${view}
    END

    FOR    ${counter}    IN RANGE    0    3
        Sleep    1s
        Scroll Element Into View    ${view}
        Wait Until Element Is Visible    ${view}    10s
        Scroll And Click    ${view}
        Sleep    2s    
        Scroll And Click   //button[text()='X']
    END
    
    Scroll And Click   //input[@formcontrolname='isDeclaration' and @type='checkbox']
    Sleep    2.5s

    
    Scroll And Click    //button[contains(normalize-space(.), 'Lock Common Application Form profile & proceed')]
    Sleep    2s
    
    Wait Until Element Is Visible    //button[normalize-space()='Agree & Proceed']    20s 
    Scroll And Click    //button[normalize-space()='Agree & Proceed']
    Sleep    2s
    
    Wait Until Element Is Visible    //button[contains(@class, 'swal2-confirm') and normalize-space(text())='Yes']    20s
    Scroll And Click    //button[contains(@class, 'swal2-confirm') and normalize-space(text())='Yes']
    Sleep    2s

    # Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s 
    # Scroll And Click   //button[normalize-space(text())='Yes']
    # Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s
    
EXAMS: Exam Details Filling
    [Arguments]    ${degreeFromCSV}    ${jobPositionFromCSV}        ${socialCategoryFromCSV}    ${ageRelaxationCriteria}
    # ${degreeFromCSV}=    Set Variable        Master’s degree in Applied Geology
    # ${jobPositionFromCSV}=     Set Variable    Geologist (Group'A')

#select the passed or apeyaring 
    # Scroll And Click    //input[@aria-autocomplete='list']
    # Press Keys    //input[@aria-autocomplete='list']    passed
    # Press Keys    //input[@aria-autocomplete='list']    RETURN
       Sleep    20s
      ${ok_present}=    Run Keyword And Return Status
...    Wait Until Element Is Visible    xpath=//button[normalize-space()='OK']    20s

      IF    ${ok_present}
         Scroll And Click    xpath=//button[normalize-space()='OK']
      END

# Verify Select Your Educational Qualification Level: dropdown with Already passed the degree or equivalent examination option
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[1]    20s
    Click Element    (//input[@aria-autocomplete='list'])[1]
    Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Already passed the degree or equivalent examination']    20s 
    Click Element    //div[@role='option']//span[normalize-space()='Already passed the degree or equivalent examination']

# Verify Select Your Degree Subject in Graduation: dropdown it get open
     Sleep    3s
     Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[2]    20s 
     Click Element    (//input[@aria-autocomplete='list'])[2]
     Sleep     2s 
    @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    Sleep    2s
        @{degree_list}=    Create List

        FOR    ${degree_elem}    IN    @{options}
            ${degrees}=    Get Text    ${degree_elem}
            Append To List    ${degree_list}    ${degrees}
            Log To Console    ---> Degrees subjects: ${degrees}
            
        END
# close that dropdown Select Your Degree Subject in Graduation:
        Sleep    2s 
        Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[2]    timeout=20s 
        Click Element                    (//input[@aria-autocomplete='list'])[2]

        FOR    ${item}    IN    @{degree_list}
    
            
            Sleep    3s
            Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[2]    timeout=20s
            Click Element                    (//input[@aria-autocomplete='list'])[2]
            Sleep    2s
            Wait Until Element Is Visible    xpath=//span[normalize-space()='${item}']    timeout=20s
            Click Element                    xpath=//span[normalize-space()='${item}']
             # # ---------- Select for which examination would you like to be considered?: dropdown opens ----------
            Sleep    3s
               ${is_present}=    Run Keyword And Return Status    Page Should Contain Element    //ng-select[.//div[@class='ng-placeholder' and normalize-space()='Please select your literature subject']]

                 IF   ${is_present}
                   # Run or graduate in litrature subject option.
                     Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    timeout=20s 
                     Click Element        (//input[@aria-autocomplete='list'])[3]   
                     Sleep     2s 

                    @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]

                    @{litrature_list}=    Create List

                    FOR    ${lt_elem}    IN    @{options}
                         ${lt}=    Get Text    ${lt_elem}
                         Append To List    ${litrature_list}    ${lt}
                        Log To Console    ---> Litrature subject: ${lt}
            
                    END
                  # close that dropdown now
                    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    timeout=20s 
                    Click Element                    (//input[@aria-autocomplete='list'])[3]
                    ${civil_selected}=    Set Variable    False

                    FOR    ${item}    IN    @{litrature_list}


                      Sleep    3s
               
                     ###### Please select your literature subject: dropdown
                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[3]
                       Sleep    2s
                      Wait Until Element Is Visible    xpath=//span[normalize-space()='${item}']    10s
                      Click Element                    xpath=//span[normalize-space()='${item}']
                      Sleep    2s 
                      ############ Select for which examination would you like to be considered? dropdown currently only civil services
                        IF    not ${civil_selected}

                               Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[4]    20s
                               Click Element                    (//input[@aria-autocomplete='list'])[4]

                               Wait Until Element Is Visible    //span[normalize-space()='Civil Services']    20s
                               Click Element                    //span[normalize-space()='Civil Services']

                               Set Suite Variable    ${civil_selected}    True
                        END

                      Sleep    2s 
                      ############  Do you meet the prescribed educational qualification as per the Rules of the Civil Services Examination 2026 ? option yes or no
                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[5]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[5]

                      Wait Until Element Is Visible    (//span[normalize-space()='No'])[1]    10s
                      Click Element                    (//span[normalize-space()='No'])[1]

                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[5]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[5]

                      Wait Until Element Is Visible    (//span[normalize-space()='Yes'])[1]    10s
                      Click Element                    (//span[normalize-space()='Yes'])[1]
                      

                
                    END  
                    

                ELSE
                    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    timeout=20s 
                    Click Element        (//input[@aria-autocomplete='list'])[3]   
                    Sleep     2s 

                    @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]

                    @{exam_list}=    Create List

                    FOR    ${exam_elem}    IN    @{options}
                         ${exam}=    Get Text    ${exam_elem}
                         Append To List    ${exam_list}    ${exam}
                        Log To Console    ---> Organization: ${exam}
            
                    END
# close that dropdown now
                    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    timeout=20s 
                    Click Element                    (//input[@aria-autocomplete='list'])[3]
                    FOR    ${item}    IN    @{exam_list}


                      Sleep    3s
               

                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[3]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[3]

                      Wait Until Element Is Visible    xpath=//span[normalize-space()='${item}']    10s
                      Click Element                    xpath=//span[normalize-space()='${item}']

                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[4]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[4]

                      Wait Until Element Is Visible    (//span[normalize-space()='No'])[1]    10s
                      Click Element                    (//span[normalize-space()='No'])[1]

                      Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[4]    10s
                      Click Element                    (//input[@aria-autocomplete='list'])[4]

                      Wait Until Element Is Visible    (//span[normalize-space()='Yes'])[1]    10s
                      Click Element                    (//span[normalize-space()='Yes'])[1]
                        Sleep    5s
                        IF    '${item}' == 'Civil Services & Indian Forest Services (Both)'

                            Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[5]    10s
                            Click Element                    (//input[@aria-autocomplete='list'])[5]
                             Sleep    2s
                            Wait Until Element Is Visible    (//span[normalize-space()='No'])[1]    10s
                            Click Element                    (//span[normalize-space()='No'])[1]
                             Sleep    2s
                            Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[5]    10s
                            Click Element                    (//input[@aria-autocomplete='list'])[5]
                            Sleep    2s 
                            Scroll Element Into View    //input[@placeholder="Enter Date of issue"]
                            Wait Until Element Is Visible    (//span[normalize-space()='Yes'])[2]    10s
                            Click Element                    (//span[normalize-space()='Yes'])[2]

                         END

                
                    END   
            

            
            END
               
            
            
        END

    ##############Degree Certificate No. / Enrollment No. / Roll No.: fill input field.############

    Wait Until Element Is Visible    //input[@placeholder="Enter Degree Certificate No. / Enrollment No. / Roll No."]    20s
    Input Text    //input[@placeholder="Enter Degree Certificate No. / Enrollment No. / Roll No."]    8636869

    ###############Date of Issue of Degree / Certificate: input field #########################

    Wait Until Element Is Visible    //input[@placeholder="Enter Date of issue"]    20s
    Execute JavaScript    var el=document.querySelector('input[placeholder="Enter Date of issue"]');el.value='2016-12-12';el.dispatchEvent(new Event('input', {bubbles:true}));el.dispatchEvent(new Event('change', {bubbles:true}));el.dispatchEvent(new Event('blur', {bubbles:true}));
    Scroll Element Into View    //input[@id='scribePhoto']

    ###################Select % of Marks / CGPA/ Grade Obtained: dropdown selections ###################

    FOR    ${grade}    IN    @{GRADE}
        Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[5]    20s 
        Click Element    (//input[@aria-autocomplete='list'])[5]
        Sleep    2s
        Wait Until Element Is Visible    //span[normalize-space()='${grade}']    20s
        Click Element    //span[normalize-space()='${grade}']
        Sleep    2s 
        IF    '${grade}' == 'CGPA/ Scale 10'
        Wait Until Element Is Visible    //input[@placeholder="Enter CGPA"]    20s
        Input Text    //input[@placeholder="Enter CGPA"]    8.8
        ELSE IF    '${grade}' == 'GPA (Grade Point Average)/ Scale 4'
             Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
             Click Element    (//input[@aria-autocomplete='list'])[6]
             @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]

                    @{gpa_list}=    Create List

                    FOR    ${gpa_elem}    IN    @{options}
                         ${gpa}=    Get Text    ${gpa_elem}
                         Append To List    ${gpa_list}    ${gpa}
                        Log To Console    ---> GPA: ${gpa}
            
                    END
                    ############close gpa dropdown
                    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
                    Click Element    (//input[@aria-autocomplete='list'])[6]
                    ############lOOP the GPA Dropown #############
                    FOR    ${item}    IN    @{gpa_list}
                        Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
                        Click Element    (//input[@aria-autocomplete='list'])[6] 
                        Sleep    2s
                        Wait Until Element Is Visible    xpath=//span[normalize-space()='${item}']    20s
                        Click Element                    xpath=//span[normalize-space()='${item}']
            
                    END

                               

        ELSE
            Wait Until Element Is Visible    //input[@placeholder="Enter Percentage of Marks (XX.XX)"]    20s
            Input Text    //input[@placeholder="Enter Percentage of Marks (XX.XX)"]    98.08
        END   
    END


    ###############  Enter Division    ##########################


    Sleep    4s 
    Wait Until Element Is Visible    //input[@placeholder="Enter your Class/Division/Grade"]    20s 
    Input Text    //input[@placeholder="Enter your Class/Division/Grade"]    First

    Sleep    3s 


    ################# Enter collage name ######################


    Wait Until Element Is Visible    //input[@placeholder="Enter your College Name"]    20s 
    Input Password    //input[@placeholder="Enter your College Name"]    qwertyuio


    #########################    Select University  ###########################


    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
    Input Text    (//input[@aria-autocomplete='list'])[6]    Others
    Sleep    2s
    Wait Until Element Is Visible     (//span[normalize-space()='Others'])[2]    20s
    Click Element                    (//span[normalize-space()='Others'])[2]

    @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]

    @{unv_list}=    Create List

        FOR    ${unv_elem}    IN    @{options}
                 ${unv}=    Get Text    ${unv_elem}
                Append To List    ${unv_list}    ${unv}
                Log To Console    ---> University: ${unv}
            
        END
                    ############close university dropdown
                    Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
                    Click Element    (//input[@aria-autocomplete='list'])[6]
                    ############lOOP the GPA Dropown #############
                    FOR    ${item}    IN    @{unv_list}
                        Wait Until Element Is Visible    (//input[@aria-autocomplete='list'])[6]    20s 
                        Click Element    (//input[@aria-autocomplete='list'])[6] 
                        Sleep    2s
                        Wait Until Element Is Visible    xpath=//span[normalize-space()='${item}']    20s
                        Click Element                    xpath=//span[normalize-space()='${item}']
                        Sleep    2s
            
                    END

    ###################### When option is other enter University name ########################

    Wait Until Element Is Visible    //input[@placeholder="Enter University Name"]    20s 
    Input Text    //input[@placeholder="Enter University Name"]     qwertyuiofdz

    #################################### Enter designation of issuing authority input field ###################

    Wait Until Element Is Visible    //input[@placeholder="Enter Designation of issuing Authority"]    20s 
    Input Text    //input[@placeholder="Enter Designation of issuing Authority"]    qweuiouyfd
    
    ##################################### Enter address of issuing authority    #################################

    Scroll Element Into View    //h6[normalize-space()='Foreign Degree Institution Education Details']
    Sleep    4s
    Wait Until Element Is Visible    //input[@placeholder="Enter Full Address of Issuing Authority"]    20s 
    Input Text    //input[@placeholder="Enter Full Address of Issuing Authority"]    qwtuiofdx

    #####################################   Upload Bacholer degree or certificate  ##############################

    # Wait Until Element Is Visible     //input[@type='file' and @accept='application/pdf']     20s 
    #chose file 
    # Choose File    //input[@id='scribePhoto']    ${graduationcertificate} 



















     
    # Press Keys    NONE    TAB
    # Press Keys    NONE    B. Tech.
    # Press Keys    NONE    TAB
    # Press Keys    NONE    20092023        #passed year
    # Press Keys    NONE    TAB
    # Press Keys    NONE    Ccsu Meerut    #address of degree authority.
    # Press Keys    NONE    TAB
    # Press Keys    NONE    7687387
    # Press Keys    NONE    TAB
    # Press Keys    NONE    ihhukk

    #chose file 
    Choose File    //input[@type='file' and @accept='application/pdf']    ${bachelor_certificate}            #file name should be this .
    #click on the upload button 
    Scroll And Click    //button[normalize-space(text())='Upload Bachelor Degree / Certificate']
    Scroll And Click    //button[normalize-space(text())='Yes']
    Sleep    5s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK']  

    ######################## Age relexcation        ###############################  
    Scroll Element Into View    //button[normalize-space()='Unlock CAF']
    Wait Until Element Is Visible    //ng-select[@placeholder='Do you want to claim age relaxation?']    20s 
    Click Element    //ng-select[@placeholder='Do you want to claim age relaxation?']
    Sleep    3s 
    Wait Until Element Is Visible    //div[contains(@class,'ng-option')]//span[normalize-space()='No']    20s 
    Click Element    //div[contains(@class,'ng-option')]//span[normalize-space()='No']
    Sleep    3s 
    Wait Until Element Is Visible    //ng-select[@placeholder='Do you want to claim age relaxation?']    20s 
    Click Element    //ng-select[@placeholder='Do you want to claim age relaxation?']
    Sleep    3s 
    Wait Until Element Is Visible    //div[contains(@class,'ng-option')]//span[normalize-space()='Yes']    20s 
    Click Element    //div[contains(@class,'ng-option')]//span[normalize-space()='Yes']
    Sleep    2s
    Wait Until Element Is Visible    (//input[@type='radio' and @name='ageRelaxtion'])[1]    20s 
    Click Element    (//input[@type='radio' and @name='ageRelaxtion'])[1]
    Sleep    2s
    Wait Until Element Is Visible    //button[normalize-space()='OK']    20s 
    Click Button    //button[normalize-space()='OK']
    Sleep    3s 
    Choose File    (//input[@type='file' and @accept='application/pdf'])[2]    ${ageRelaxationCertificate}            #file name should be this .
    #click on the upload button 
    Scroll And Click    //button[normalize-space(text())='Upload Certificate']
    Scroll And Click    //button[normalize-space(text())='Yes']
    # Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    20s
    # Scroll And Click    //button[normalize-space(text())='Yes']
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK']  

    Sleep    2s 
    Scroll Element Into View    //button[normalize-space()='Next & Review']
    Sleep    2s
    Wait Until Element Is Visible    //button[normalize-space()='Next & Review']    20s 
    Click Button    //button[normalize-space()='Next & Review']
    
    Sleep    10s
    Scroll Element Into View    //button[contains(normalize-space(.), 'Next & Submit')]
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next & Submit')]    20s
    Click Button    //button[contains(normalize-space(.), 'Next & Submit')]
    Sleep    5s
    Wait Until Element Is Visible    //div[contains(@class,'ng-option')]//span[normalize-space()='Yes']    20s 
    Click Element    //div[contains(@class,'ng-option')]//span[normalize-space()='Yes']
    Sleep    4s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK'] 

EXAMS: Preliminary Exam Filling
     Sleep    10s 
    ${is_present}=    Run Keyword And Return Status    Page Should Contain Element    //div[normalize-space()='Preliminary Examination Details']
     Sleep    5s 

     IF    ${is_present}
    Scroll Element Into View    //button[contains(normalize-space(.), 'Next')]
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next')]    20s
    Click Button    //button[contains(normalize-space(.), 'Next')]
    Sleep    4s 
    ELSE
    ######### Preliminary Exam Filling Starts here ###########
    Scroll Element Into View     //button[contains(normalize-space(.), 'Next & Review')] 
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next & Review')]    20s
    Click Button    //button[contains(normalize-space(.), 'Next & Review')]
    Sleep    4s 
    Scroll Element Into View     //button[contains(normalize-space(.), 'Next & Submit')] 
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next & Submit')]    20s
    Click Button    //button[contains(normalize-space(.), 'Next & Submit')]
    Sleep    2s
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Yes')]    20s
    Click Button    //button[contains(normalize-space(.), 'Yes')]
    Sleep    2s
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'OK')]    20s
    Click Button    //button[contains(normalize-space(.), 'OK')]
    END
EXAMS: Civil Main Exam Filling Engineering
     ${exists}=    Run Keyword And Return Status    Page Should Contain Element    //div[normalize-space()='Civil Services (Main) Examination Details']

       IF    ${exists}
        Scroll Element Into View    (//button[contains(normalize-space(.), 'Next')])[2]
        Sleep    20s 
        Wait Until Element Is Visible    (//button[contains(normalize-space(.), 'Next')])[2]    20s 
        Click Element    (//button[contains(normalize-space(.), 'Next')])[2]  
        Sleep    20s 
    # your actions here
       ELSE

   ####################       RUN THIS CODE WHEN YOU WANTED TO ITERATED THROUGH EACH OPTION IN THE DROPDOWN ###############################
    # ######################### Language Medium #########################
    # Sleep    10s 
    # Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium']    20s
    # Click Element    //ng-select[@placeholder='Select Language Medium']

    # @{lang_options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    # @{lang_list}=    Create List

    # FOR    ${lang_elem}    IN    @{lang_options}
    #     ${lang}=    Get Text    ${lang_elem}
    #     Append To List    ${lang_list}    ${lang}
    #     Log To Console    ---> Language: ${lang}
    # END
    # Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium']    10s
    # Click Element    //ng-select[@placeholder='Select Language Medium']

    # FOR    ${language}    IN    @{lang_list}

    #     # Select Language
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium']    20s
    #     Click Element    //ng-select[@placeholder='Select Language Medium']
    #     Sleep    0.5s
    #     Wait Until Element Is Visible    xpath=//span[normalize-space()='${language}']    20s
    #     Click Element    xpath=//span[normalize-space()='${language}']
    #     Sleep    0.5s

    #     ######################### Optional Subject #########################
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    10s
    #     Click Element    //ng-select[@placeholder='Select Optional Subject']

    #     @{sub_options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    #     @{sub_list}=    Create List

    #     FOR    ${sub_elem}    IN    @{sub_options}
    #         ${subject}=    Get Text    ${sub_elem}
    #         Append To List    ${sub_list}    ${subject}
    #         Log To Console    ---- Subject: ${subject}
    #     END
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    10s
    #     Click Element    //ng-select[@placeholder='Select Optional Subject']

    #     FOR    ${subject}    IN    @{sub_list}

    #         # Select Subject
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    20s
    #         Click Element    //ng-select[@placeholder='Select Optional Subject']
    #         Sleep    0.5s
    #         Wait Until Element Is Visible    xpath=//span[normalize-space()='${subject}']    20s
    #         Click Element    xpath=//span[normalize-space()='${subject}']
    #         Sleep    0.5s

    #         ######################### Medium for Optional Subject #########################
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Language medium']    10s
    #         Click Element    //ng-select[@placeholder='Select Language medium']

    #         @{med_options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    #         @{medium_list}=    Create List

    #         FOR    ${med_elem}    IN    @{med_options}
    #             ${medium}=    Get Text    ${med_elem}
    #             Append To List    ${medium_list}    ${medium}
    #             Log To Console    ------ Medium: ${medium}
    #         END
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Language medium']    10s
    #         Click Element    //ng-select[@placeholder='Select Language medium']

    #         FOR    ${medium}    IN    @{medium_list}
    #             # Select Medium
    #             IF    '${language}' == '${medium}'
    #             Wait Until Element Is Visible    //ng-select[@placeholder='Select Language medium']    20s
    #             Click Element    //ng-select[@placeholder='Select Language medium']
    #             Sleep    0.5s
    #             Wait Until Element Is Visible    xpath=(//span[normalize-space()='${medium}'])[2]    20s
    #             Click Element    xpath=(//span[normalize-space()='${medium}'])[2]
    #             Sleep    0.5s
                
    #             ELSE
    #             Wait Until Element Is Visible    //ng-select[@placeholder='Select Language medium']    20s
    #             Click Element    //ng-select[@placeholder='Select Language medium']
    #             Sleep    0.5s
    #             Wait Until Element Is Visible    xpath=//span[normalize-space()='${medium}']    20s
    #             Click Element    xpath=//span[normalize-space()='${medium}']
    #             Sleep    0.5s
    #             END
    #         END

    #     END
    # END


    ########################## Language Medium #########################
    
    Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium']    20s
    Click Element    //ng-select[@placeholder='Select Language Medium']
    Sleep     2s
    Wait Until Element Is Visible    xpath=//span[normalize-space()='ASSAMESE']    20s
    Click Element    xpath=//span[normalize-space()='ASSAMESE']
    Sleep    2s
    Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    20s
    Click Element    //ng-select[@placeholder='Select Optional Subject']
    Sleep    0.5s
    Wait Until Element Is Visible    xpath=//span[normalize-space()='AGRICULTURE']    20s
    Click Element    xpath=//span[normalize-space()='AGRICULTURE']
    Sleep    1s
    Wait Until Element Is Visible    //ng-select[@placeholder='Select Language medium']    20s
    Click Element    //ng-select[@placeholder='Select Language medium']
    Sleep    0.5s
    Wait Until Element Is Visible    xpath=//span[normalize-space()='ENGLISH']    20s
    Click Element    xpath=//span[normalize-space()='ENGLISH']


    Sleep    10s










    ################ Do you hail from Arunachal Pradesh/Manipur/Meghalaya/Mizoram/Nagaland/Sikkim ? ##########################
       Scroll Element Into View    (//ng-select[@placeholder='Select Yes/No'])[1]
       Wait Until Element Is Visible    (//ng-select[@placeholder='Select Yes/No'])[1]    10s
        Click Element    (//ng-select[@placeholder='Select Yes/No'])[1]
        Wait Until Element Is Visible    //span[normalize-space()='No']    20s
        Click Element    //span[normalize-space()='No']
        Sleep    2s

    ###############   Do you claim for exemption from appearing Indian language Paper A ?     ##############################
        Scroll Element Into View    (//h5[normalize-space()='Instructions'])[2]
        Sleep    2s
        # Wait Until Element Is Visible    (//ng-select[@placeholder='Select Yes/No'])[2]    10s
        # Click Element    (//ng-select[@placeholder='Select Yes/No'])[2]

        # Wait Until Element Is Visible    (//span[normalize-space()='No'])[2]    20s
        # Click Element    (//span[normalize-space()='No'])[2]
        Sleep    2s
    #############################                 Select the Language for Paper A:             #####################################
    Wait Until Element Is Visible    //ng-select[@placeholder='Select Language for paper A']    10s
    Click Element    //ng-select[@placeholder='Select Language for paper A']
    Wait Until Element Is Visible    xpath=(//span[normalize-space()='ASSAMESE'])[2]    20s
    Click Element    xpath=(//span[normalize-space()='ASSAMESE'])[2]
    
    # Scroll Element Into View    (//h5[normalize-space()='Instructions'])[2]
    # Wait Until Element Is Visible    //ng-select[@placeholder='Select Language for paper A']    10s
    #     Click Element    //ng-select[@placeholder='Select Language for paper A']
    # @{options}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    #     @{lang_list}=    Create List

    #     FOR    ${lang_elem}    IN    @{options}
    #         ${lang}=    Get Text    ${lang_elem}
    #         Append To List    ${lang_list}    ${lang}
    #         Log To Console    ---- Language: ${lang}
    #     END
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Select Language for paper A']    10s
    #     Click Element    //ng-select[@placeholder='Select Language for paper A']

    #     FOR    ${lang}    IN    @{lang_list}

    #         # Select Subject
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    20s
    #         Click Element    //ng-select[@placeholder='Select Optional Subject']
    #         Sleep    1s
    #         Wait Until Element Is Visible    xpath=//span[normalize-space()='${lang}']    20s
    #         Click Element    xpath=//span[normalize-space()='${lang}']
    #         Sleep    2s

    #     END
    #######################       Language Medium for Interview Test:            ##############################
        Scroll Element Into View    (//h5[normalize-space()='Instructions'])[3]
    Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium for Interview Test']    10s
        Click Element    //ng-select[@placeholder='Select Language Medium for Interview Test']
    # @{options2}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    #     @{lang_list2}=    Create List

    #     FOR    ${lang_elem}    IN    @{options2}
    #         ${lang}=    Get Text    ${lang_elem}
    #         Append To List    ${lang_list2}    ${lang}
    #         Log To Console    ---- Language: ${lang}
    #     END
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Select Language Medium for Interview Test']    10s
    #     Click Element    //ng-select[@placeholder='Select Language Medium for Interview Test']

    #     FOR    ${lang}    IN    @{lang_list2}

    #         # Select Subject
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    20s
    #         Click Element    //ng-select[@placeholder='Select Optional Subject']
    #         Sleep    1s
    #         Wait Until Element Is Visible    xpath=//span[normalize-space()='${lang}']    20s
    #         Click Element    xpath=//span[normalize-space()='${lang}']
    #         Sleep    2s

    #     END
    Wait Until Element Is Visible    xpath=//span[normalize-space()='HINDI']    20s
    Click Element    xpath=//span[normalize-space()='HINDI']
    ####################################          Centre for Civil Services (Main) Examination:             ####################################
          Scroll Element Into View    //ng-select[@placeholder='Choose Centre for Civil Services (Main) Examination']
    Wait Until Element Is Visible    //ng-select[@placeholder='Choose Centre for Civil Services (Main) Examination']    10s
        Click Element    //ng-select[@placeholder='Choose Centre for Civil Services (Main) Examination']
        Wait Until Element Is Visible    xpath=//span[normalize-space()='Bhopal']    20s
        Click Element    xpath=//span[normalize-space()='Bhopal']
        Scroll Element Into View    //td[normalize-space()='15']

    # @{options3}=    Get WebElements    //div[@role='option']//span[contains(@class,'ng-option-label')]
    #     @{center_list2}=    Create List

    #     FOR    ${center_elem}    IN    @{options3}
    #         ${center}=    Get Text    ${center_elem}
    #         Append To List    ${center_list2}    ${center}
    #         Log To Console    ---- Center: ${center}
    #     END
    #     Wait Until Element Is Visible    //ng-select[@placeholder='Choose Centre for Civil Services (Main) Examination']    10s
    #     Click Element    //ng-select[@placeholder='Choose Centre for Civil Services (Main) Examination']

    #     FOR    ${center}    IN    @{center_list2}

    #         # Select Subject
    #         Wait Until Element Is Visible    //ng-select[@placeholder='Select Optional Subject']    20s
    #         Click Element    //ng-select[@placeholder='Select Optional Subject']
    #         Sleep    1s
    #         Wait Until Element Is Visible    xpath=//span[normalize-space()='${center}']    20s
    #         Click Element    xpath=//span[normalize-space()='${center}']
    #         Sleep    2s

    #     END
    #############################              Service Preference                  ###############################
                FOR    ${i}    IN RANGE    1    24
                    #    Scroll Element Into View    (//select[option[normalize-space()='Select Preference']])[${i}]
                       Wait Until Element Is Visible    (//select[option[normalize-space()='Select Preference']])[${i}]    20s
                       Click Element    (//select[option[normalize-space()='Select Preference']])[${i}]
                       Sleep    2s
                        IF    ${i} == 1
                            Wait Until Element Is Visible    (//option[normalize-space()='Preference 1'])[${i}]    20s
                        Click Element          (//option[normalize-space()='Preference 1'])[${i}]
                        ELSE
                           Wait Until Element Is Visible    (//option[normalize-space()='NOT OPTED'])[${i}]    20s
                        Click Element          (//option[normalize-space()='NOT OPTED'])[${i}]
                        END
                        
                        Sleep    2s
                        IF    ${i} == 11
                            Scroll Element Into View    //button[contains(normalize-space(.), 'Next & Review')] 
                        END
                        
                END


    ######################### Next & Review #########################
        Scroll Element Into View     //button[contains(normalize-space(.), 'Next & Review')] 
        Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next & Review')]    20s
        Click Button    //button[contains(normalize-space(.), 'Next & Review')]
        Sleep    4s 
    ######################### Lock & Submit #########################
        Scroll Element Into View     //button[contains(normalize-space(.), 'Lock & Submit')] 
        Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Lock & Submit')]    20s
        Click Button    //button[contains(normalize-space(.), 'Lock & Submit')]
        Sleep    4s
        Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Yes')]    20s
        Click Button    //button[contains(normalize-space(.), 'Yes')]
        Sleep    4s
        Wait Until Element Is Visible    //button[contains(normalize-space(.), 'OK')]    20s
        Click Button    //button[contains(normalize-space(.), 'OK')]
        END

EXAMS: Sociol-Economic Questionnaire Filling
       ${exists}=    Run Keyword And Return Status    Page Should Contain Element    (//div[normalize-space()='Socio-Economic Preference'])[2]

       IF    ${exists}
        Scroll Element Into View    (//button[contains(normalize-space(.), 'Next')])[2]
        Sleep    10s 
        Wait Until Element Is Visible    (//button[contains(normalize-space(.), 'Next')])[2]    20s 
        Click Element    (//button[contains(normalize-space(.), 'Next')])[2]  
        Sleep    10s 
    # your actions here
       ELSE
    
       

#Place of Birth
        Sleep    10s 
       Scroll Element Into View    //ng-select[@placeholder='Select place of Birth']
       Wait Until Element Is Visible    //ng-select[@placeholder='Select place of Birth']    20s
       Click Element    //ng-select[@placeholder='Select place of Birth']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Village']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Village']
       Sleep    0.5s
       Scroll Element Into View    //div[normalize-space()='Education Particulars']
       #Place where you had most of your school education
       Wait Until Element Is Visible    //ng-select[@placeholder='Select place of education']    20s
       Click Element    //ng-select[@placeholder='Select place of education']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Village']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Village']
       
       Sleep    0.5s
       #Place of residence (most of the time) after completing Higher Secondary Education (i.e. 10+2)
       Wait Until Element Is Visible    //ng-select[@placeholder='Select place of high education']    20s
       Click Element    //ng-select[@placeholder='Select place of high education']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Village']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Village']
       Sleep    0.5s
       #Place of stay of father/guardian (most of the time) during the last 15years
       Wait Until Element Is Visible    //ng-select[@placeholder='Select father stay place']    20s
       Click Element    //ng-select[@placeholder='Select father stay place']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Village']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Village']
       
       Sleep    0.5s
       #After taking into account of your place of birth, place schooling, place of college education and employment, your father's/guardian's place of stay; do you consider your background as Rural or Urban, as per the definition
       Wait Until Element Is Visible    //ng-select[@placeholder='Select society']    20s
       Click Element    //ng-select[@placeholder='Select society']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Rural']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Rural']
       Sleep    0.5s

       Scroll Element Into View    //div[normalize-space()='Particulars of the competitive examinations(s) for employment finally qualified by you']
       Sleep    20s 
       #Medium of instruction at School level 
       Wait Until Element Is Visible    //ng-select[@placeholder='Select level of school']    20s
       Click Element    //ng-select[@placeholder='Select level of school']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='English']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='English']
       Sleep    0.5s

       #Medium of instruction at College level 
       Wait Until Element Is Visible    //ng-select[@placeholder='Select level of college']    20s
       Click Element    //ng-select[@placeholder='Select level of college']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='English']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='English']
       Sleep    0.5s

       #Type of institution attended at school level 
       Wait Until Element Is Visible    //ng-select[@placeholder='Select type of school level']    20s
       Click Element    //ng-select[@placeholder='Select type of school level']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Pvt./Public School']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Pvt./Public School']
       Sleep    0.5s

       #Type of institution attended at college level 
       Wait Until Element Is Visible    //ng-select[@placeholder='Select type of college level']    20s
       Click Element    //ng-select[@placeholder='Select type of college level']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Private College / Institution']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Private College / Institution']
       Sleep    0.5s

       #Graduate degree
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Graduate degree']    20s
       Click Element    //ng-select[@placeholder='Select Graduate degree']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering / Technology']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Engineering / Technology']
       Sleep    0.5s

       #Post Graduate degree
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Post Graduate degree']    20s
       Click Element    //ng-select[@placeholder='Select Post Graduate degree']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering / Technology']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Engineering / Technology']
       Sleep    0.5s

       #M.Phil
       Wait Until Element Is Visible    //ng-select[@placeholder='Select M.Phill degree']    20s
       Click Element    //ng-select[@placeholder='Select M.Phill degree']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering / Technology']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Engineering / Technology']
       Sleep    0.5s

       #Ph.D
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Ph.D degree']    20s
       Click Element    //ng-select[@placeholder='Select Ph.D degree']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering / Technology']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Engineering / Technology']
       Sleep    0.5s

        # Graduate level examination passed
        Wait Until Element Is Visible    (//input[@placeholder='Enter main subject'])[1]    20s 
        Input Text    (//input[@placeholder='Enter main subject'])[1]    kjehwiuriuh
        Wait Until Element Is Visible    (//input[@placeholder='0-100'])[1]    20s 
        Input Text    (//input[@placeholder='0-100'])[1]    98

        # Post Graduate level examination passed
         Wait Until Element Is Visible    (//input[@placeholder='Enter main subject'])[2]    20s 
        Input Text    (//input[@placeholder='Enter main subject'])[2]    kjeh
        Wait Until Element Is Visible    (//input[@placeholder='0-100'])[2]    20s 
        Input Text    (//input[@placeholder='0-100'])[1]    86
        # M.Phil 
         Wait Until Element Is Visible    (//input[@placeholder='Enter main subject'])[3]    20s 
        Input Text    (//input[@placeholder='Enter main subject'])[3]    kjehwiu
        Wait Until Element Is Visible    (//input[@placeholder='0-100'])[1]    20s 
        Input Text    (//input[@placeholder='0-100'])[1]    89
        # Ph.D 
         Wait Until Element Is Visible    (//input[@placeholder='Enter main subject'])[4]    20s 
        Input Text    (//input[@placeholder='Enter main subject'])[4]    kjehwiur
        
       
       Scroll Element Into View    //div[normalize-space()='Background of Parents/Guardian']

       # Present Employment Status of the candidate
       Wait Until Element Is Visible    //ng-select[@placeholder='Select employment status']    20s
       Click Element    //ng-select[@placeholder='Select employment status']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Unemployed']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Unemployed']
       Sleep    0.5s

    

       #Select the competitive examinations and enter number of times finally qualified by you: dropdown 1
       
       Wait Until Element Is Visible    //ng-select[@placeholder='Select from dropdown']    20s
       Click Element    //ng-select[@placeholder='Select from dropdown']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Civil Services Examination']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Civil Services Examination']
       Sleep    0.5s

       Wait Until Element Is Visible    (//input[@placeholder='Please enter number of times qualified by you'])[1]    20s 
       Input Text    (//input[@placeholder='Please enter number of times qualified by you'])[1]    1
       Sleep    0.5s
       #Select the competitive examinations and enter number of times finally qualified by you: dropdown 2
       Wait Until Element Is Visible    (//ng-select[@placeholder='Select from dropdown '])[1]    20s
       Click Element    (//ng-select[@placeholder='Select from dropdown '])[1]
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering Services Examination']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Engineering Services Examination']
       Sleep    0.5s
       Wait Until Element Is Visible    (//input[@placeholder='Please enter number of times qualified by you'])[2]    20s 
       Input Text    (//input[@placeholder='Please enter number of times qualified by you'])[2]    0
       Sleep    0.5s
       Scroll Element Into View    //div[normalize-space()='Source of information about the Civil Services Examination']
       #Select the competitive examinations and enter number of times finally qualified by you: dropdown 3
       Wait Until Element Is Visible    (//ng-select[@placeholder='Select from dropdown '])[2]    20s
       Click Element    (//ng-select[@placeholder='Select from dropdown '])[2]
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Indian Forest Service Examination']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Indian Forest Service Examination']
       Sleep    0.5s
       Wait Until Element Is Visible    (//input[@placeholder='Please enter number of times qualified by you'])[3]    20s 
       Input Text    (//input[@placeholder='Please enter number of times qualified by you'])[3]    0
       Sleep    0.5s

       

       #First Priority
       Wait Until Element Is Visible    (//ng-select[@placeholder='Please select from below options'])[1]    20s
       Click Element    (//ng-select[@placeholder='Please select from below options'])[1]
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Better Pay']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Better Pay']
       Sleep    0.5s

       #Second Priority
       Wait Until Element Is Visible    (//ng-select[@placeholder='Please select from below options'])[2]    20s
       Click Element    (//ng-select[@placeholder='Please select from below options'])[2]
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Job Security']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Job Security']
       Sleep    0.5s

       #Education qualifications of Father
       Scroll Element Into View    //div[normalize-space()='Coaching Attended']
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Education qualifications of Father']    20s
       Click Element    //ng-select[@placeholder='Select Education qualifications of Father']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='No Schooling']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='No Schooling']
       Sleep    0.5s

       #Education qualifications of Mother 
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Education qualifications of Mother']    20s
       Click Element    //ng-select[@placeholder='Select Education qualifications of Mother']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='No Schooling']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='No Schooling']
       Sleep    0.5s

       #Profession of Father
        Wait Until Element Is Visible    //ng-select[@placeholder='Select Profession of Father']    20s
       Click Element    //ng-select[@placeholder='Select Profession of Father']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Agriculture']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Agriculture']
       Sleep    0.5s
       #Profession of Mother
       Scroll Element Into View    //div[normalize-space()='Number of Attempts']
        Wait Until Element Is Visible    //ng-select[@placeholder='Select Profession of Mother']    20s
       Click Element    //ng-select[@placeholder='Select Profession of Mother']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Agriculture']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Agriculture']
       Sleep    0.5s
       #Father's Total annual income from all sources(Rs)
        Wait Until Element Is Visible    (//input[@placeholder='Rs'])[1]    20s 
       Input Text    (//input[@placeholder='Rs'])[1]    100000
       Sleep    0.5s
       #Mother's Total annual income from all sources(Rs)
        Wait Until Element Is Visible    (//input[@placeholder='Rs'])[2]    20s 
       Input Text    (//input[@placeholder='Rs'])[2]    100000
       Sleep    0.5s
       #Source of information about the Civil Services Examination
       Scroll Element Into View    //div[normalize-space()='Number of Attempts']
       Wait Until Element Is Visible    //ng-select[@placeholder='Select source of information']    20s
       Click Element    //ng-select[@placeholder='Select source of information']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='UPSC Website']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='UPSC Website']
       Sleep    0.5s
       Scroll Element Into View    //div[normalize-space()='Optional Subject']
       # Coaching institute attended for Civil Services (Prelim.) Exam 

       Wait Until Element Is Visible    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Prelim.) Exam']    20s
       Click Element    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Prelim.) Exam']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='University']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='University']
       Sleep    0.5s

       # Coaching institute attended for Civil Services (Mains) Exam

       Wait Until Element Is Visible    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Mains) Exam']    20s
       Click Element    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Mains) Exam']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='University']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='University']
       Sleep    0.5s
       # Coaching institute attended for Civil Services (Personality Test) 

       Wait Until Element Is Visible    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Personality Test)']    20s
       Click Element    //ng-select[@placeholder='Select Coaching institute attended for Civil Services (Personality Test)']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='University']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='University']
       Sleep    0.5s
       # Number of times qualified in Civil services (Preliminary) Examination
        Wait Until Element Is Visible    (//input[@placeholder='Please enter number of attempts'])[2]    20s 
       Input Text    (//input[@placeholder='Please enter number of attempts'])[2]    0
       Scroll Element Into View    //button[normalize-space()='Next & Review']
       # Number of times qualified, so far in Civil services (main) Examination
       Scroll Element Into View    //button[normalize-space()='Next & Review']
       Wait Until Element Is Visible    //input[@placeholder='Please enter number of times qualified, so far in Civil services (main)']    20s 
       Input Text    //input[@placeholder='Please enter number of times qualified, so far in Civil services (main)']    0

       # Optional Subject in previous CS (Main) Examination, if applicable

       
        Wait Until Element Is Visible    //ng-select[@placeholder='Select Subject in previous CS (Main) Examination']    20s
       Click Element    //ng-select[@placeholder='Select Subject in previous CS (Main) Examination']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='AGRICULTURE']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='AGRICULTURE']
       Sleep    0.5s
       #Whether optional subject opted by you in the present CS (M) Examination, is same/different from what you had studied in college/university
        Wait Until Element Is Visible    //ng-select[@placeholder='Same subject']    20s
       Click Element    //ng-select[@placeholder='Same subject']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='SAME SUBJECT']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='SAME SUBJECT']
       Sleep    0.5s
       # Please give specific suggestion(s), if any, in brief to improve the Civil Services Examination with regard to Syllabus, Examination System, Personality Test etc:
         Wait Until Element Is Visible    //textarea[@placeholder="Enter suggestion(s) here..."]
         Input Text    //textarea[@placeholder="Enter suggestion(s) here..."]    iuqeihfqhiufehiuheiuwgufygGWYSUYGUYYUwdtrdytdtdytdtrdtrdtd       
        Sleep    2s
        Wait Until Element Is Visible    //button[normalize-space()='Next & Review']    20s 
        Click Button    //button[normalize-space()='Next & Review']
        Sleep    2s
        Scroll Element Into View    (//button[normalize-space()='Next & Review'])[2]
        Wait Until Element Is Visible    (//button[normalize-space()='Next & Review'])[2]    20s 
        Click Button    (//button[normalize-space()='Next & Review'])[2]
        Sleep    2s
        Wait Until Element Is Visible    //button[normalize-space()='Yes']    20s 
        Click Button    //button[normalize-space()='Yes']
        Sleep    2s
        Wait Until Element Is Visible    //button[normalize-space()='OK']    20s 
        Click Button    //button[normalize-space()='OK']

    END

EXAMS: Exam Center Selection
        ${exists}=    Run Keyword And Return Status    Page Should Contain Element    (//div[normalize-space()='Preliminary Examination Centre Selection'])[2]

       IF    ${exists}
        Scroll Element Into View    (//button[contains(normalize-space(.), 'Next')])[2]
        Sleep    10s 
        Wait Until Element Is Visible    (//button[contains(normalize-space(.), 'Next')])[2]    20s 
        Click Element    (//button[contains(normalize-space(.), 'Next')])[2]  
        Sleep    10s 
    # your actions here
       ELSE
        Scroll Element Into View    //ng-select[@placeholder=' Select Preliminary Examination Centre']
         #Select Preliminary Examination Centre:
       Wait Until Element Is Visible    //ng-select[@placeholder=' Select Preliminary Examination Centre']    20s
       Click Element    //ng-select[@placeholder=' Select Preliminary Examination Centre']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Agra']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Agra']
       Sleep    0.5s
       Scroll Element Into View    //button[normalize-space()='Next & Review']
        # Do you want to make available your Personal Information for accessing job opportunities in terms of DoP&T’s O.M. No. 39020/1/2016-Estt. (B) dated 21.06.2016 & 19.07.2017?:
       Wait Until Element Is Visible    //ng-select[@placeholder='Select Yes/No']    20s
       Click Element    //ng-select[@placeholder='Select Yes/No']
       Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Yes']    20s 
       Click Element    //div[@role='option']//span[normalize-space()='Yes']
       Sleep    0.5s


       Wait Until Element Is Visible    //button[normalize-space()='Next & Review']    20s 
       Click Button    //button[normalize-space()='Next & Review']
       Sleep    2s
       Scroll Element Into View    //button[normalize-space()='Next & Submit']
       Wait Until Element Is Visible    //button[normalize-space()='Next & Submit']    20s 
       Click Button    //button[normalize-space()='Next & Submit']
       Sleep    2s
    #    Scroll Element Into View    //button[normalize-space()='Next & Submit']
       Wait Until Element Is Visible    //button[normalize-space()='✅ I have read the Declaration']    20s 
       Click Button    //button[normalize-space()='✅ I have read the Declaration']
       Sleep    2s 
       Wait Until Element Is Visible    //button[normalize-space()='Ok']    20s 
       Click Button    //button[normalize-space()='Ok']
       Sleep    2s
    END



EXAMS: Survey
      Wait Until Element Is Visible    //h5[text()='Survey']    20s 
      Wait Until Element Is Visible    //button[@class='btn btn-close']    20s
       Click Element    //button[@class='btn btn-close']

       
EXAMS: Examination Payment
      Wait Until Element Is Visible    //input[@id='all_bank']    20s 
      Click Element    //input[@id='all_bank']
      Sleep    2s
      Wait Until Element Is Visible    //button[normalize-space()='Pay Fee']    20s 
      Click Element    //button[normalize-space()='Pay Fee']
      

       Sleep    20s


       
        
       
       
































    ########################## age relxation dropdown! ##########################
    IF    $ageRelaxationCriteria != "None" or $socialCategoryFromCSV == "SC" or $socialCategoryFromCSV == "ST"
        AgeRelaxationHandler    ${socialCategoryFromCSV}      ${ageRelaxationCriteria}      
    ELSE IF    $ageRelaxationCriteria == "None"
        ${relaxationStatus}=    Set Variable    PASSED    
        Set Global Variable    ${relaxationStatus}
        Scroll And Click    (//input[@aria-autocomplete='list'])[2]
        Press Keys    (//input[@aria-autocomplete='list'])[2]    no
        Press Keys   (//input[@aria-autocomplete='list'])[2]
    END

    Choose File    //input[@formcontrolname='age_relaxation_file']    ${ageRelaxationCertificate}            #file name should be this .
    #click on the upload button 
    Scroll And Click    (//button[normalize-space(text())='Upload Certificate'])[2]
    Scroll And Click    //button[normalize-space(text())='Yes']
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    15s
    Scroll And Click    //button[normalize-space(text())='OK']    

    ######## engineering category selection dropdown
    Scroll And Click    (//input[@aria-autocomplete='list'])[3]
    Press Keys    (//input[@aria-autocomplete='list'])[3]    ${degreeFromCSV}
    Press Keys   (//input[@aria-autocomplete='list'])[3]    RETURN

    IF    $degreeFromCSV == "Civil Engineering"
    # #fill the prefrance according to you 
        Scroll And Click    (//input[@formcontrolname='preference'])[1]
        Press Keys    (//input[@formcontrolname='preference'])[1]    0 
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0        

    ELSE IF    $degreeFromCSV == "Mechanical Engineering"

        Scroll And Click    (//input[@formcontrolname='preference'])[1]
        Press Keys    (//input[@formcontrolname='preference'])[1]    0 
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0   
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0   
    ELSE IF    $degreeFromCSV == "Electrical Engineering"

        Scroll And Click    (//input[@formcontrolname='preference'])[1]
        Press Keys    (//input[@formcontrolname='preference'])[1]    0 
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0   
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
    ELSE IF    $degreeFromCSV == "Electronics And Telecommunication Engineering"
        Scroll And Click    (//input[@formcontrolname='preference'])[1]
        Press Keys    (//input[@formcontrolname='preference'])[1]    0 
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0   
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0
        Press Keys    NONE    TAB
        Press Keys    NONE    0   
    END
    
    ####### once everything is entered as zero, remove everything
    Wait Until Element Is Visible    //tr//td//p[normalize-space(text())='${jobPositionFromCSV}']
    Sleep    1s
    Scroll And Click    //tr[.//p[normalize-space(.)='${jobPositionFromCSV}']]//input
    Press Keys    //tr[.//p[normalize-space(.)='${jobPositionFromCSV}']]//input    1

    Wait Until Element Is Visible    //button[normalize-space(text())='Confirm']
    Scroll And Click    //button[normalize-space(text())='Confirm']

    Wait Until Element Is Visible    //button[normalize-space(text())='Confirm & Submit']
    Scroll And Click    //button[normalize-space(text())='Confirm & Submit']
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    
    Scroll And Click    //button[normalize-space(text())='OK']
    Wait Until Element Is Visible    //button[normalize-space(text())='Next & Review']
    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Sleep    2s
    Wait Until Element Is Visible    //button[contains(normalize-space(.), 'Next & Submit')]
    Scroll And Click    //button[contains(normalize-space(.), 'Next & Submit')]    
    Sleep    2s
    Scroll And Click    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='Yes']
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    
    Scroll And Click    //button[normalize-space(text())='OK']

#     #yhe pr ews ke ann=exure agiga . or obc[ncl] ke liya bi annexure ayega or simple ke liya normal exam ki tara cHALE GA BKUL .
#     #

EXAMS: OBC Annexure Filling

    Scroll And Click    //input[@id='confirm']    
    # Father DOB
    Wait Until Element Is Visible    //input[@formcontrolname='father_dob']
    Scroll And Click    //input[@formcontrolname='father_dob']
    Sleep    1s
    Press Keys    //input[@formcontrolname='father_dob']    20/09/1940
    Sleep    1s

    # Mother DOB
    Wait Until Element Is Visible    //input[@formcontrolname='mother_dob']
    Scroll And Click    //input[@formcontrolname='mother_dob']
    Sleep    1s
    Press Keys    //input[@formcontrolname='mother_dob']    20/09/1950
    Sleep    1s

    # Father & Mother PAN Account
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[1]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[2]    No

    # Father Profession
    Wait Until Element Is Visible    //input[@formcontrolname='father_prof']
    Scroll And Click    //input[@formcontrolname='father_prof']
    Sleep    1s
    Press Keys    //input[@formcontrolname='father_prof']    Agriculture
    Sleep    1s
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[3]    No

    # More Father Section Dropdowns
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[8]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[9]    No

    # Mother Profession
    Wait Until Element Is Visible    //input[@formcontrolname='mother_profession']
    Scroll And Click    //input[@formcontrolname='mother_profession']
    Sleep    1s
    Press Keys    //input[@formcontrolname='mother_profession']    Housewife
    Sleep    1s

    # More Mother Section Dropdowns
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[10]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[15]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[16]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[17]    No

    # Father Annual Income
    Enter Annual Income    //input[@formcontrolname='father_itr_3last_sal']

    # Father Section No Options
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[18]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[19]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[20]    No

    # Mother Annual Income
    Enter Annual Income    //input[@formcontrolname='mother_itr_3last_sal']

    # Mother Section No Options
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[24]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[25]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[26]    No

    # Upload ITR File
    Upload File    //input[@formcontrolname='merged_itr_file']    ${FILE_PATH}

    # Parental Wealth Description
    Wait Until Element Is Visible    //textarea[@formcontrolname='parental_wealth_description']
    Scroll And Click    //textarea[@formcontrolname='parental_wealth_description']
    Sleep    1s
    Press Keys    //textarea[@formcontrolname='parental_wealth_description']    HGEoid eo ieruyfudqwf
    Sleep    1s

    # Wealth Section No Options
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[30]    No
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[31]    No

    # State & District
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[32]    Uttar Pradesh
    Select From Autocomplete    (//input[@aria-autocomplete='list' and @type='text'])[33]    Muzaf

    # Village
    Wait Until Element Is Visible    //input[@formcontrolname='villageTown']
    Scroll And Click    //input[@formcontrolname='villageTown']
    Sleep    1s
    Press Keys    //input[@formcontrolname='villageTown']    Kasampurkhola
    Sleep    1s

    # Declaration Checkbox
    Wait Until Element Is Visible    //input[@formcontrolname='declrationAnnexure']
    Scroll And Click    //input[@formcontrolname='declrationAnnexure']
    Sleep    1s

    Scroll And Click    //button[@type='submit' and contains(@class, 'submit-button') and normalize-space()='Next & Review']
    Sleep    1s

    Scroll And Click    (//button[@type='submit' and contains(@class, 'submit-button') and normalize-space()='Next & Review'])[2]
    Scroll And Click    //button[text()='Yes']
    Scroll And Click    //button[text()='OK']

EXAMS: EWS Anexure Filling
    ${annexureFileUpload}=    Set Variable    ${basePath}/files4Upload/ews_status_docs.pdf

    Wait Until Element Is Visible    //ng-select[@formcontrolname='rel']//input[@aria-autocomplete='list']    #click on the dwon arrow button
    Scroll Element Into View    //ng-select[@formcontrolname='rel']//input[@aria-autocomplete='list']    #click on the dwon arrow button
    Sleep   0.5s
    Scroll And Click    //ng-select[@formcontrolname='rel']//input[@aria-autocomplete='list']    #click on the dwon arrow button
    Sleep    0.5s
    Sleep    0.5s    
    Press keys    //ng-select[@formcontrolname='rel']//input[@aria-autocomplete='list']    Self
    Sleep    0.5s    
    Sleep    0.5s    
    Press keys    //ng-select[@formcontrolname='rel']//input[@aria-autocomplete='list']    RETURN

    #click on pan code button
    Wait Until Element Is Visible    //input[@formcontrolname='pan']
    Scroll Element Into View    //input[@formcontrolname='pan']
    Sleep   0.5s
    Scroll And Click    //input[@formcontrolname='pan']
    Sleep    0.5s    
    press keys    //input[@formcontrolname='pan']    ETBPA7711A        #pancord nomber
    Sleep    0.5s    
    press keys    //input[@formcontrolname='pan']    RETURN

    # Write Profession 1
    Wait Until Element Is Visible    (//input[@placeholder='Profession'])[1]
    Scroll Element Into View    (//input[@placeholder='Profession'])[1]
    Sleep   0.5s
    Scroll And Click    (//input[@placeholder='Profession'])[1]
    Sleep    0.5s    
    press keys    (//input[@placeholder='Profession'])[1]     i am a engenner. 
    Sleep    0.5s    
    press keys    (//input[@placeholder='Profession'])[1]    RETURN

    # Write Employer
    Wait Until Element Is Visible    //input[@placeholder='Employer']
    Scroll Element Into View    //input[@placeholder='Employer']
    Sleep   0.5s
    Scroll And Click    //input[@placeholder='Employer']
    Sleep    0.5s    
    press keys    //input[@placeholder='Employer']    name     #name of the person.
    Sleep    0.5s    
    press keys    //input[@placeholder='Employer']    RETURN

    # Write Salary
    Wait Until Element Is Visible    //input[@placeholder='Salary']
    Scroll Element Into View    //input[@placeholder='Salary']
    Sleep   0.5s
    Scroll And Click    //input[@placeholder='Salary']
    Sleep    0.5s    
    press keys    //input[@placeholder='Salary']    9980
    Sleep    0.5s    
    Press keys    //input[@placeholder='Salary']    RETURN

    #Write agriculture
    Wait Until Element Is Visible    //input[@formcontrolname='agriculture']
    Scroll Element Into View    //input[@formcontrolname='agriculture']
    Sleep   0.5s
    Scroll And Click    //input[@formcontrolname='agriculture']
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='agriculture']    0000
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='agriculture']    RETURN

    # Write business
    Wait Until Element Is Visible    //input[@formcontrolname='business']
    Scroll Element Into View    //input[@formcontrolname='business']
    Sleep   0.5s
    Scroll And Click    //input[@formcontrolname='business']
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='business']    0000
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='business']    RETURN


    # Write Profession 2 Money.
    Wait Until Element Is Visible    (//input[@placeholder='Profession'])[2]
    Scroll Element Into View    (//input[@placeholder='Profession'])[2]
    Sleep   0.5s
    Scroll And Click    (//input[@placeholder='Profession'])[2]
    Sleep    0.5s    
    press keys    (//input[@placeholder='Profession'])[2]     000
    Sleep    0.5s    
    press keys    (//input[@placeholder='Profession'])[2]    RETURN

    # Write Other Sources
    Wait Until Element Is Visible    //input[@placeholder='Other Sources']
    Scroll Element Into View    //input[@placeholder='Other Sources']
    Sleep   0.5s
    Scroll And Click    //input[@placeholder='Other Sources']
    Sleep    0.5s    
    Press Keys    //input[@placeholder='Other Sources']    0000
    Sleep    0.5s    
    Press Keys    //input[@placeholder='Other Sources']    RETURN


    # Select Yes Or No 
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[2]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[2]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[2]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    No
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    RETURN

    Sleep    0.5s    
    # save Button
    # Scroll And Click    //button[contains(@class, 'btn-save') and normalize-space()='SAVE']        ## when we select No in the dropdwon . 


# ## If we select the yes in the dropdwon . 

    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[2]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    Yes
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[2]    RETURN
    #Chosse File or Document.
    Choose File    //input[@formcontrolname='pdf' and @type='file']    ${basePath}/files4Upload/self.pdf    #file name should be this .

    Scroll And Click    //button[contains(@class, 'btn-save') and normalize-space()='SAVE']        ## when we select No in the dropdwon . 


#     save Button
#     Scroll And Click    //button[contains(@class, 'btn-save') and normalize-space()='SAVE']        ## when we select No in the dropdwon . 

#Whether the family # of the candidate owns or possesses agricultural land

    Press Keys    NONE    PAGE_DOWN
    # Press Keys    NONE    PAGE_DOWN
    # Press Keys    NONE    PAGE_DOWN

    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[3]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[3]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[3]    No
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[3]    RETURN

## if we select the above section yes then it is open . 
# #Whether the agricultural land held by the family of the candidate is equal to or more than 5 acres
#     Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[4]
#     Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    No
#     Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    RETURN

#Whether the family of the candidate own residential flat(s) of 1000 Sq. ft. and above : *
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[5]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[5]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[5]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[5]    No
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[5]    RETURN

#Whether the family# of the candidate own residential plot(s) of 100 Sq. yards and above in notified municipalities. *
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[6]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[6]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[6]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[6]    No
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[6]    RETURN

#Whether the family# of the candidate own residential plot(s) of 200 Sq. yards and above in areas other than notified municipalities. : *
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[7]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[7]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[7]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[7]    No
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[7]    RETURN

    # Press Keys    NONE    PAGE_DOWN

#Choose FIle 
    Wait Until Element Is Visible    //input[@formcontrolname='pdf2' and @type='file']
    Scroll Element Into View    //input[@formcontrolname='pdf2' and @type='file']
    Choose File    //input[@formcontrolname='pdf2' and @type='file']    ${annexureFileUpload}    # file name should be this 
    Wait Until Element Is Visible    //button[contains(@class, 'btn-primary') and contains(text(), 'Upload')]    # click on the ok button
    Scroll Element Into View    //button[contains(@class, 'btn-primary') and contains(text(), 'Upload')]    #upload button
    Scroll And Click    //button[contains(@class, 'btn-primary') and contains(text(), 'Upload')]    #upload button
    Wait Until Element Is Visible    //button[contains(@class, 'swal2-confirm') and normalize-space()='OK']         15s   # click on the ok button
    Scroll Element Into View    //button[contains(@class, 'swal2-confirm') and normalize-space()='OK']    # click on the ok button
    Scroll And Click    //button[contains(@class, 'swal2-confirm') and normalize-space()='OK']    # click on the ok button

#Resident of village
    Wait Until Element Is Visible    //input[@formcontrolname='village']
    Scroll Element Into View    //input[@formcontrolname='village']
    Sleep   0.5s
    Scroll And Click    //input[@formcontrolname='village']
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='village']    jkewu diged   #name of the village.
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='village']    RETURN

#Select the State 
    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[8]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[8]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[8]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[8]    Uttar Pradesh
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[8]    RETURN

#Select the District

    Wait Until Element Is Visible    (//input[@aria-autocomplete='list' and @type='text'])[9]
    Scroll Element Into View    (//input[@aria-autocomplete='list' and @type='text'])[9]
    Sleep   0.5s
    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[9]
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[9]    Aligarh
    Sleep    0.5s    
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[9]    RETURN


#write the pin code.
    Wait Until Element Is Visible    //input[@formcontrolname='pincode']
    Scroll Element Into View    //input[@formcontrolname='pincode']
    Sleep   0.5s
    Scroll And Click    //input[@formcontrolname='pincode']
    Sleep    0.5s    
    Press Keys    //input[@formcontrolname='pincode']    251315
    Press Keys    //input[@formcontrolname='pincode']    RETURN
    Scroll Element Into View    //input[@formcontrolname='pincode']
    Sleep   0.5s
    Press Keys    //input[@formcontrolname='pincode']    RETURN

#click on the confrim Button 

    Wait Until Element Is Visible    //input[@type='checkbox' and @id='confirm']
    Scroll Element Into View    //input[@type='checkbox' and @id='confirm']
    Sleep   0.5s
    Scroll And Click    //input[@type='checkbox' and @id='confirm']

#next to review button

    Wait Until Element Is Visible    //button[@type='submit' and contains(@class, 'submit-button') and normalize-space()='Next & Review']
    Scroll Element Into View    //button[@type='submit' and contains(@class, 'submit-button') and normalize-space()='Next & Review']
    Sleep   0.5s
    Scroll And Click    //button[@type='submit' and contains(@class, 'submit-button') and normalize-space()='Next & Review']

    # Sleep    60s

    Scroll And Click    //button[contains(normalize-space(.), 'Lock & Review')]
    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Scroll And Click    //button[text()='Yes']
    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Scroll And Click    //button[text()='Yes']
    Wait Until Element Is Visible    //button[text()='OK']
    Scroll And Click    //button[text()='OK']

EXAMS: Mains Center Selection
    # Scroll And Click    //button[text()='Next']
    Scroll And Click    //ng-select[@formcontrolname='center_id']
    Scroll And Click    //div[@role='option']//span[text()=' Bhopal ']
    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Scroll And Click    //button[normalize-space(text())='Submit']
    Scroll And Click    //button[text()='Yes']
    Scroll And Click    //button[text()='Yes']
    Scroll And Click    //button[normalize-space(text())='Ok']

EXAMS: Preliminary Center Selection
    # Scroll And Click    //button[text()='Next']
    Scroll And Click    //ng-select[@formcontrolname='center_id']
    Scroll And Click    //div[@role='option']//span[text()=' Jorhat ']
    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Sleep    0.5s
    Scroll And Click    //button[normalize-space(text())='Submit']
    # Scroll And Click    //button[text()='Yes']
    # Scroll And Click    //button[text()='Yes']
    # Scroll And Click    //button[normalize-space(text())='Ok']
    Scroll And Click    //button[normalize-space(text())='✅ I have read the Declaration & Agree [FINALLY SUBMIT]']
    Scroll And Click    //button[normalize-space(text())='Ok']

    # Sleep    500s

EXAMS: Payment With Complete Fee Submission
    [Documentation]		This will not get run completely because payment handling is not being automated right now
    [Arguments]    ${feesFromCSV}

    Sleep    5s
    Scroll And Click   //div//input
    ${paymentSecShownOrNot}    Run Keyword And Return Status    Wait Until Page Contains	Proceed to pay the examination fee?

    IF    $paymentSecShownOrNot == False
        ${eligibilityTestStatus}=     Set Variable    FAILED
        Set Global Variable        ${eligibilityTestStatus}
        ${remarks}=    Set Variable     Payment section was not shown to candidate who needs to pay fee.
        Set Global Variable        ${remarks}
        ${feesBeingAsked}    Set Variable     0
        Set Global Variable        ${feesBeingAsked}

    ELSE IF    $paymentSecShownOrNot == True
        Wait Until Element Is Visible    //tbody//tr//td[3]    30s
        ${feesBeingAsked}		Get Text	//tbody//tr//td[3]
        ${feesMatchingChecker}    Run Keyword And Return Status    Should contain		${feesBeingAsked}	${feesFromCSV}
        Set Global Variable        ${feesBeingAsked}

        IF    $feesMatchingChecker == "True"
            ${eligibilityTestStatus}=     Set Variable    PASSED
            Set Global Variable        ${eligibilityTestStatus}
            ${remarks}=    Set Variable     Correct fee amount requested from candidate
            Set Global Variable        ${remarks}        
            Log    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}

        ELSE
            ${eligibilityTestStatus}=     Set Variable    FAILED
            Set Global Variable        ${eligibilityTestStatus}
            ${remarks}=    Set Variable     Incorrect fee amount requested from candidate
            Set Global Variable        ${remarks}
            Log    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}
        END

    END 

    Log    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}
    Set Test Message    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}
    
    # Scroll And Click	//div//button[text()='Pay Fee']
    # Location Should contain		https://merchant.onlinesbi.sbi/merchant/

EXAMS: Fee Exemption Scenario
    [Arguments]    ${feesFromCSV}
    Sleep    1s    

    ${pageOpenedStatus}=    Run Keyword And Return Status    Page Should Not Contain    Complete your fee payment using any of the following options
    
    IF    $pageOpenedStatus == False
        Scroll And Click   //div//input
        Wait Until Page Contains	Proceed to pay the examination fee?
        Wait Until Element Is Visible    //tbody//tr//td[3]
        ${feesBeingAsked}		Get Text	//tbody//tr//td[3]
        ${feesMatchingChecker}    Run Keyword And Return Status    Should contain		${feesBeingAsked}	${feesFromCSV}
        Set Global Variable        ${feesBeingAsked}

        IF    $feesMatchingChecker == False
            ${eligibilityTestStatus}=     Set Variable    FAILED
            Set Global Variable        ${eligibilityTestStatus}
            ${remarks}=    Set Variable    Fee incorrectly requested from exempt candidate
            Set Global Variable        ${remarks}
        END    
    ELSE IF    $pageOpenedStatus == True        # this means that the payment section didnt come in the flow at all
        Sleep    1s
        EXAMS: Preliminary Center Selection

        ${eligibilityTestStatus}=     Set Variable    PASSED
        ${feesBeingAsked}=    Set Variable    0
        ${remarks}=    Set Variable    Candidate rightfully exempted from fees
        
        Set Global Variable    ${eligibilityTestStatus}
        Set Global Variable    ${feesBeingAsked}
        Set Global Variable    ${remarks}
    END
    
    Log    Successfully verified that the fees being asked is ${feesBeingAsked} when fees in csv was ${feesFromCSV}
    Set Test Message    Successfully verified that the fees being asked is ${feesBeingAsked} when fees in csv was ${feesFromCSV}

*** Keywords ***
AgeRelaxationHandler
    [Arguments]    ${socialCategoryFromCSV}    ${ageRelaxationCriteria}
    
    # Wait Until Element Is Visible    //p[text()='You may become eligible for the post of COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION by claiming age relaxation as per the applicable eligibility criteria. ']
    # Scroll And Click        //button[normalize-space()='OK']
    # Page Should Contain    Do you want to claim Age Relaxation:
    Select Degree    xpath=(//div//div//div//input[@aria-autocomplete='list'])[2]      Yes
    # Sleep    10s

    Log    Trying to choose '${ageRelaxationCriteria}' as the 'ageRelaxationCriteria'.

    IF    $ageRelaxationCriteria == "Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']

    ELSE IF    $ageRelaxationCriteria == "Ex-Servicemen"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Ex-Servicemen including Commissioned Officers and ECOs/ SSCOs who have rendered at least five years Military Service as on 1st January, 2025 and have been released (i) on completion of assignment (including those whose assignment is due to be completed within one year from 1st January, 2025) otherwise than by way of dismissal or discharge on account of misconduct or inefficiency or (ii) on account of physical disability attributable to Military Service or (iii) on invalidment"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']

    ELSE IF    $ageRelaxationCriteria == "Ex-Servicemen + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Ex-Servicemen including Commissioned Officers and ECOs/ SSCOs who have rendered at least five years Military Service as on 1st January, 2025 and have been released (i) on completion of assignment (including those whose assignment is due to be completed within one year from 1st January, 2025) otherwise than by way of dismissal or discharge on account of misconduct or inefficiency or (ii) on account of physical disability attributable to Military Service or (iii) on invalidment + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']


    ELSE IF    $ageRelaxationCriteria == "ECO/SSCO"
        Sleep    1s
        #### different rows are being shown to different candidate? had to change xpath for running obc(ncl)
        Scroll And Click    //td[2]//label[normalize-space(.)="ECOs/SSCOs who have completed an initial period of assignment of five years of Military Service as on 1st January, 2025 and whose assignment has been extended beyond five years and in whose case the Ministry of Defence issues a certificate that they can apply for civil employment and that they will be released on three months notice on selection from the date of receipt of offer of appointment"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        # Scroll And Click    //td[2]//label[normalize-space(.)="ECOs/SSCOs who have completed an initial period of assignment of five years of Military Service as on 1st January, 2025 and whose assignment has been extended beyond five years and in whose case the Ministry of Defence issues a certificate that they can apply for civil employment and that they will be released on three months notice on selection from the date of receipt of offer of appointment."]
        Scroll And Click        //button[normalize-space()='OK']


    ELSE IF    $ageRelaxationCriteria == "ECO/SSCO + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="ECOs/SSCOs who have completed an initial period of assignment of five years of Military Service as on 1st January, 2025 and whose assignment has been extended beyond five years and in whose case the Ministry of Defence issues a certificate that they can apply for civil employment and that they will be released on three months notice on selection from the date of receipt of offer of appointment + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    Not allowed to opt for age-relaxation
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']


    ELSE IF    $ageRelaxationCriteria == "Defence Services Personnel (Disabled)"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Defence Services Personnel disabled in operations during hostilities with any foreign country or in a disturbed area and released as a consequence thereof"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']
        Sleep    10s


    ELSE IF    $ageRelaxationCriteria == "Defence Services Personnel (Disabled) + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Defence Services Personnel disabled in operations during hostilities with any foreign country or in a disturbed area and released as a consequence thereof + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']


    ELSE IF    '${socialCategoryFromCSV}' == 'SC' and '${ageRelaxationCriteria}' == 'None'   # ya fir ST ya fir OBC (NCL)
    # ELSE IF    $socialCategoryFromCSV == "SC" and $ageRelaxationCriteria == "None"   # ya fir ST ya fir OBC (NCL)
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="SC"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']

    ELSE IF    '${socialCategoryFromCSV}' == 'ST' and '${ageRelaxationCriteria}' == 'None'  # ya fir ST ya fir OBC (NCL)
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="ST"]
        Sleep    5s
        Capture Page Screenshot
        ${relaxationAllowedOrNot}    Run Keyword And Return Status    Wait Until Page Does Not Contain    You are not eligible based on the selected relaxation(s).    30s
        IF    ${relaxationAllowedOrNot} == False
            ${relaxationStatus}=    Set Variable    FAILED    
            Set Global Variable    ${relaxationStatus}
            # ${remarks}=    Set Variable    "Not eligible for relaxation" pop-up shown
            # ${feesBeingAsked}=    Set Variable    ?
            # Append To File    ${basePath}/testingReport.csv    \n${relaxationStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}\n
        ELSE
            ${relaxationStatus}=    Set Variable    PASSED    
            Set Global Variable    ${relaxationStatus}
        END
        Scroll And Click        //button[normalize-space()='OK']
    ELSE IF    $ageRelaxationCriteria == "None"
        Sleep    1s
    END



    # ELSE IF    $ageRelaxationCriteria == "PwBD"
    #     Sleep    1s
    # ELSE IF    $ageRelaxationCriteria == "PwBD + Departmental Candidate"
    #     Sleep    1s

    # ELSE IF    $socialCategoryFromCSV == "OBC(NCL)"    # ya fir ST ya fir OBC (NCL)
    #     Sleep    1s
    #     Scroll And Click    //td[2]//label[normalize-space(.)="OBC (NCL)"]
    #     Scroll And Click        //button[normalize-space()='OK']

########## Sarthak's stuff
Select From Autocomplete
    [Arguments]    ${locator}    ${value}
    Wait Until Element Is Visible    ${locator}
    Scroll And Click    ${locator}
    Sleep    0.5s
    Press Keys    ${locator}    ${value}
    Sleep    0.5s
    Press Keys    ${locator}    RETURN
    Sleep    0.5s

Enter Annual Income
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Scroll And Click    ${locator}
    Sleep    1s
    FOR    ${i}    IN RANGE    10
        Press Keys    NONE    0
        Sleep    0.5s
        Press Keys    NONE    TAB
        Sleep    0.5s
    END

Upload File
    [Arguments]    ${locator}    ${file}
    Wait Until Element Is Visible    ${locator}
    Choose File    ${locator}    ${file}
    Sleep    1s
    Wait Until Element Is Visible    //button[@class='upload-btn']
    Scroll And Click    //button[@class='upload-btn']
    Sleep    1s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    30s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    
    
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s
