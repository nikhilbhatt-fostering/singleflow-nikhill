# curl -X 'POST' \
#   'https://ngrpstaging.nic.in/ngrp_api/testingteam/GeoDeleteExamData251865919253' \
#   -H 'accept: application/json' \
#   -d ''

*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Process
Resource    ../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    subHelperFunctions/00_allVariables.resource
Resource    subHelperFunctions/02_basicHelperFunctions.resource
Resource    subHelperFunctions/03_urnFilling.resource
Resource    subHelperFunctions/04_CafBasicFilling.resource
Resource    subHelperFunctions/04.01_personalParentsProfileHelpersFunctions.resource
Resource    subHelperFunctions/04.02_socialCategoryHelpersFunctions.resource
Resource    subHelperFunctions/04.03_disabilityHelpersFunctions.resource
Resource    subHelperFunctions/04.04_eduHelpersFunctions.resource
Resource    subHelperFunctions/04.05_lastRemainingSections.resource
Resource    subHelperFunctions/05.02_examFillingEngineering.robot

*** Keywords ***
Examination select

    Wait Until Element Is Visible        //a[normalize-space(text())='Examinations']    10s
    Scroll And Click    //a[normalize-space(text())='Examinations']
    Sleep    1s

    Wait Until Element Is Visible    //a[normalize-space(text())='Apply Exam']    10s
    Scroll And Click    //a[normalize-space(text())='Apply Exam']
    Sleep    1s

    Wait Until Element Is Visible    //tr[td[contains(normalize-space(), 'COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION')]]//button[normalize-space(text())='Apply']    10s
    Scroll And Click    //tr[td[contains(normalize-space(), 'COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION')]]//button[normalize-space(text())='Apply']
    Sleep    1s

    # Scroll And Click    //button[normalize-space(text())='Ok']
    # Sleep    3s

##### commnted out by yash anand on aug 30 4:07 am
View/Edit Window

    Wait Until Element Is Visible    ${view}    10s
    Scroll And Click view    ${view}

    Scroll And Click view    ${view} 


    Scroll And Click view    ${view} 


    Scroll And Click view    ${view}

    Scroll And Click view    ${view}

    Scroll And Click view    ${view} 


    Scroll And Click view    ${view}

    Scroll And Click view    ${view} 


    Scroll And Click view    ${view}

    Scroll And Click view    ${view}

    Scroll And Click view    ${view} 
     
    Scroll And Click view    ${view}
    
    Scroll Element Into View    ${view}
    Wait Until Element Is Visible    ${view}    10s
    Scroll And Click    ${view}
    Sleep    2s    
    Scroll And Click   //button[text()='X']

    Scroll Element Into View    ${view}
    Wait Until Element Is Visible    ${view}    10s
    Scroll And Click    ${view}
    Sleep    2s
    Scroll And Click   //button[text()='X']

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

    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    20s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    1s
    
    # Wait Until Element Is Visible    //ng-select[@formcontrolname='epfo_position_id']    20s
    # Scroll and Click    //ng-select[@formcontrolname='epfo_position_id']
    # Sleep    1s

#-------------------------COMBINED GEO-SCIENTIST (Preliminary) EXAMINATION/ Enforcement Officer / Accounts Officer, 2025--------------------------------------------

Exam Details
    # Run Keyword And Continue On Failure    Scroll Element Into View    //ng-select[@formcontrolname='edu_degree']    
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //ng-select[@formcontrolname='epfo_position_id']    10s    
    # Run Keyword And Continue On Failure    Scroll And Click    //ng-select[@formcontrolname='epfo_position_id']    
    # Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[1]   degree in Geology
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[2]    Geologist (Group'A')
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Select Dropdown    xpath=(//div//div//div//input[@aria-autocomplete='list'])[3]    Geologist (Group'A')
    Run Keyword And Continue On Failure    Sleep    0.5s
    # Run Keyword And Continue On Failure    Scroll And Click    //ng-select[@formcontrolname='edu_degree']
    # Run Keyword And Continue On Failure    Sleep    1s
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //div[@role='option']//span[text()='Already Passed the Bachelor Degree']    10s
    # Run Keyword And Continue On Failure    Scroll And Click    //div[@role='option']//span[text()='Already Passed the Bachelor Degree']
    # Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Scroll Element Into View    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='rollNumber']    123456
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Press Keys    //input[@formcontrolname='dateofissue']    20/02/2024
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='issue_authority']    Keenable
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Input Text    //input[@formcontrolname='issue_address']    Keenable
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Scroll Element Into View    //div[@class='single-cta' and .//h4[text()='Help Desk']]
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Choose File    (//input[@type='file'])[1]    ${graduationcertificate}
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Scroll And Click    //button[contains(text(), ' Upload Certificate ')]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space()='OK']    10s
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space()='OK']
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space()='Next & Review']
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible       //button[normalize-space()='Next & Review']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space(text())='Next & Submit']
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='OK']    20s
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Sleep    2s
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='OK']

Center Selection

    # Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Next']
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //ng-select[@formcontrolname='center_id']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //ng-select[@formcontrolname='center_id']
    Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //div[@role='option']//span[text()=' Bhopal ']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //div[@role='option']//span[text()=' Bhopal ']
    Run Keyword And Continue On Failure    Sleep    0.5s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space(text())='Submit']
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Sleep    3s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']    10s
    Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    Run Keyword And Continue On Failure    Sleep    3s
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space(text())='✅ I have read the Declaration & Agree [FINALLY SUBMIT]']    10s
    # Run Keyword And Continue On Failure    Scroll And Click    //button[normalize-space(text())='✅ I have read the Declaration & Agree [FINALLY SUBMIT]']
    # Run Keyword And Continue On Failure    Sleep    1s
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Run Keyword And Continue On Failure    Sleep    10s

    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[text()='Yes']    10s
    # Run Keyword And Continue On Failure    Scroll And Click    //button[text()='Yes']
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    # Run Keyword And Continue On Failure    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']

Center Selection Preliminary

    # Scroll And Click    //button[text()='Next']
    # Sleep    3s
    
    Wait Until Element Is Visible    //ng-select[@formcontrolname='center_id']    10s
    Scroll And Click    //ng-select[@formcontrolname='center_id']
    Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[text()=' Bhopal ']    10s
    Scroll And Click    //div[@role='option']//span[text()=' Bhopal ']
    Sleep    0.5s


    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Sleep    3s

    
    Scroll And Click    //button[normalize-space(text())='Submit']
    Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='✅ I have read the Declaration & Agree [FINALLY SUBMIT]']    10s
    Scroll And Click    //button[normalize-space(text())='✅ I have read the Declaration & Agree [FINALLY SUBMIT]']
    Sleep    1s
    
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Ok']    10s
    Scroll And Click    //button[normalize-space(text())='Ok']
    Sleep    10s


