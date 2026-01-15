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
    Wait Until Element Is Visible        //a[normalize-space(text())='Examinations']    10s
    Scroll And Click    //a[normalize-space(text())='Examinations']
    Sleep    2s

    Wait Until Element Is Visible    //a[normalize-space(text())='Apply Exam']    10s
    Scroll And Click    //a[normalize-space(text())='Apply Exam']
    Sleep    2s

    Wait Until Element Is Visible    //tr[td[contains(normalize-space(), 'COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION')]]//button[normalize-space(text())='Apply']    10s
    Sleep    1s
    Scroll And Click    //tr[td[contains(normalize-space(), 'COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION')]]//button[normalize-space(text())='Apply']
    Sleep    1s

EXAMS: Viewing CAF Details
    Wait Until Element Is Visible    ${view}    10s

    FOR    ${counter}    IN RANGE    0    12
        Sleep    1s
        Scroll And Click view    ${view}
    END

    FOR    ${counter}    IN RANGE    0    2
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
    
    Wait Until Element Is Visible    //button[contains(@class, 'swal2-confirm') and normalize-space(text())='Yes']    10s
    Scroll And Click    //button[contains(@class, 'swal2-confirm') and normalize-space(text())='Yes']
    Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s 
    Scroll And Click   //button[normalize-space(text())='Yes']
    Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    20s
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s
    
EXAMS: Exam Details Filling
    [Arguments]    ${degreeFromCSV}    ${jobPositionFromCSV}    ${ageRelaxationCriteria}    ${socialCategoryFromCSV}
    # ${degreeFromCSV}=    Set Variable        Master’s degree in Applied Geology
    # ${jobPositionFromCSV}=     Set Variable    Geologist (Group'A')

    IF    $ageRelaxationCriteria != "None"
        AgeRelaxationHandler    ${ageRelaxationCriteria}      ${socialCategoryFromCSV}  
    END

    Run Keyword And Continue On Failure    Wait Until Element Is Visible    xpath=(//div//div//div//input[@aria-autocomplete='list'])[1]
    Run Keyword And Continue On Failure    Select Degree    xpath=(//div//div//div//input[@aria-autocomplete='list'])[1]   ${degreeFromCSV}
    # Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[1]   ${degreeFromCSV}

    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    xpath=(//div//div//div//input[@aria-autocomplete='list'])[2]
    Run Keyword And Continue On Failure    Select Degree    xpath=(//div//div//div//input[@aria-autocomplete='list'])[2]    ${jobPositionFromCSV}
    # Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[2]    ${jobPositionFromCSV}

    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    xpath=(//div//div//div//input[@aria-autocomplete='list'])[3]
    Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[3]    ${jobPositionFromCSV}
    Run Keyword And Continue On Failure    Sleep    0.5s

    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Scroll Element Into View    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='rollNumber']    123456
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Press Keys    //input[@formcontrolname='dateofissue']    20/02/2024
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='issue_authority']    Keenable
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='issue_address']    Keenable
    Run Keyword And Continue On Failure    Sleep    0.5s

    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Scroll Element Into View    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Choose File    (//input[@type='file'])[1]    ${graduationcertificate}
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Scroll And Click    //button[contains(text(), ' Upload Certificate ')]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space()='OK']    10s
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space()='OK']
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space()='OK']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space()='Next & Review']
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space()='Next & Review']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible       //button[normalize-space()='Next & Review']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space(text())='Next & Submit']

    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='OK']    20s
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='OK']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='OK']

EXAMS: OBC Annexure Filling

    # Father DOB
    Wait Until Element Is Visible    //input[@formcontrolname='father_dob']
    Scroll And Click    //input[@formcontrolname='father_dob']
    Sleep    1s
    Press Keys    //input[@formcontrolname='father_dob']    20/09/1990
    Sleep    1s

    # Mother DOB
    Wait Until Element Is Visible    //input[@formcontrolname='mother_dob']
    Scroll And Click    //input[@formcontrolname='mother_dob']
    Sleep    1s
    Press Keys    //input[@formcontrolname='mother_dob']    20/09/1991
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
    press keys    //input[@formcontrolname='pan']    kwjeuj786K        #pancord nomber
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
    Scroll And Click    //input[@formcontrolname='pincode']    RETURN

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
    # Sleep    500s

EXAMS: Payment With Complete Fee Submission
    [Documentation]		This will not get run completely because payment handling is not being automated right now
    [Arguments]    ${feesFromCSV}

    Scroll And Click   //div//input
    Wait Until Page Contains	Proceed to pay the examination fee?
    Wait Until Element Is Visible    //tbody//tr//td[3]
    ${feesBeingAsked}		Get Text	//tbody//tr//td[3]
    Should contain		${feesBeingAsked}	${feesFromCSV}
    Log    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}
    Set Test Message    Successfully verified that the fees being asked is ${feesFromCSV} or ${feesBeingAsked}

    # Scroll And Click	//div//button[text()='Pay Fee']
    # Location Should contain		https://merchant.onlinesbi.sbi/merchant/

*** Keywords ***
AgeRelaxationHandler
    [Arguments]    ${socialCategoryFromCSV}    ${ageRelaxationCriteria}
    
    Wait Until Element Is Visible    //p[text()='You may become eligible for the post of COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION by claiming age relaxation as per the applicable eligibility criteria. ']
    Scroll And Click        //button[normalize-space()='OK']
    Page Should Contain    Do you want to claim Age Relaxation:
    Select Degree    xpath=(//div//div//div//input[@aria-autocomplete='list'])[1]   Yes

    IF    $ageRelaxationCriteria == "None"
        Sleep    1s

    ELSE IF    $ageRelaxationCriteria == "Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]

    ELSE IF    $ageRelaxationCriteria == "Ex-Servicemen"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Ex-Servicemen including Commissioned Officers and ECOs/ SSCOs who have rendered at least five years Military Service as on 1st January, 2026 and have been released (i) on completion of assignment (including those whose assignment is due to be completed within one year from 1st January, 2026) otherwise than by way of dismissal or discharge on account of misconduct or inefficiency or (ii) on account of physical disability attributable to Military Service or (iii) on invalidment."]

    ELSE IF    $ageRelaxationCriteria == "Ex-Servicemen + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Ex-Servicemen including Commissioned Officers and ECOs/ SSCOs who have rendered at least five years Military Service as on 1st January, 2026 and have been released (i) on completion of assignment (including those whose assignment is due to be completed within one year from 1st January, 2026) otherwise than by way of dismissal or discharge on account of misconduct or inefficiency or (ii) on account of physical disability attributable to Military Service or (iii) on invalidment + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice"]

    ELSE IF    $ageRelaxationCriteria == "ECO/SSCO"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="ECOs/SSCOs who have completed an initial period of assignment of five years of Military Service as on 1st January, 2026 and whose assignment has been extended beyond five years and in whose case the Ministry of Defence issues a certificate that they can apply for civil employment and that they will be released on three months notice on selection from the date of receipt of offer of appointment."]

    ELSE IF    $ageRelaxationCriteria == "ECO/SSCO + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="ECOs/SSCOs who have completed an initial period of assignment of five years of Military Service as on 1st January, 2026 and whose assignment has been extended beyond five years and in whose case the Ministry of Defence issues a certificate that they can apply for civil employment and that they will be released on three months notice on selection from the date of receipt of offer of appointment + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice "]

    ELSE IF    $ageRelaxationCriteria == "Defence Services"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Defence Services Personnel disabled in operations during hostilities with any foreign country or in a disturbed area and released as a consequence thereof."]

    ELSE IF    $ageRelaxationCriteria == "Defence Services + Departmental Candidate"
        Sleep    1s
        Scroll And Click    //td[2]//label[normalize-space(.)="Defence Services Personnel disabled in operations during hostilities with any foreign country or in a disturbed area and released as a consequence thereof + Certain categories of Departmental Government servants who are covered under Para3 (ii) of Commission’s Notice "]

    ELSE IF    $socialCategoryFromCSV == "SC"    # ya fir ST ya fir OBC (NCL)
        Sleep    1s
                Scroll And Click    //td[2]//label[normalize-space(.)="SC"]

    ELSE IF    $socialCategoryFromCSV == "ST"    # ya fir ST ya fir OBC (NCL)
        Sleep    1s
                Scroll And Click    //td[2]//label[normalize-space(.)="ST"]

    # ELSE IF    $socialCategoryFromCSV == "OBC(NCL)"    # ya fir ST ya fir OBC (NCL)
    #     Sleep    1s
    #             Scroll And Click    //td[2]//label[normalize-space(.)="SC"]
    END

    
    # ELSE IF    $ageRelaxationCriteria == "PwBD"
    #     Sleep    1s
    # ELSE IF    $ageRelaxationCriteria == "PwBD + Departmental Candidate"
    #     Sleep    1s

    # Scroll And Click    /////////////////////
    # Scroll And Click    ///////////////////// 

########## Sarthak's stuff
Select From Autocomplete
    [Arguments]    ${locator}    ${value}
    Wait Until Element Is Visible    ${locator}
    Scroll And Click    ${locator}
    Sleep    1s
    Press Keys    ${locator}    ${value}
    Sleep    1s
    Press Keys    ${locator}    RETURN
    Sleep    1s

Enter Annual Income
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Scroll And Click    ${locator}
    Sleep    1s
    FOR    ${i}    IN RANGE    10
        Press Keys    NONE    0
        Sleep    1s
        Press Keys    NONE    TAB
        Sleep    1s
    END

Upload File
    [Arguments]    ${locator}    ${file}
    Wait Until Element Is Visible    ${locator}
    Choose File    ${locator}    ${file}
    Sleep    1s
    Wait Until Element Is Visible    //button[@class='upload-btn']
    Scroll And Click    //button[@class='upload-btn']
    Sleep    1s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    1s
