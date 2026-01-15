*** Settings ***
Library     SeleniumLibrary
Library     Dialogs
Library     OperatingSystem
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
Login UPSC
    [Arguments]    ${login-email-id}    ${login-password}            

    Open Browser        ${url}    ${browser}  
    Set Window Size    1920    1080
    Access Blocker Handler
    Performing Login    ${login-email-id}    ${login-password} 
    Wait Until Location Is Not   ${url}/login

    Set Global Variable    ${login-email-id}    
    Set Global Variable    ${login-password}

    Log To Console    SUCCESSULLY LOGGED INTO UPSC WITH '${login-email-id}' ID & '${login-password}' PASSWORD

Fill URN Form
    [Documentation]     Working
    [Arguments]    ${genderFromCSV}    ${maxAgeFromCSV}

    Extracting DOB From Max Relaxed Age    ${maxAgeFromCSV}

    Run Keyword And Continue On Failure    URN FORM: Identity Profile Section    ${genderFromCSV}    ${DOB}
    Run Keyword And Continue On Failure    URN FORM: Aadhar / Photo ID
    Run Keyword And Continue On Failure    URN FORM: Matriculation
    
    Run Keyword And Continue On Failure    URN FORM: Preview URN

    Log To Console    SUCCESSULLY FILLED THE URN
    Set Global Variable    ${genderFromCSV}
    Set Global Variable    ${DOB}
    Set Global Variable    ${maxAgeFromCSV}

Fill CA Form   ### need to change this to fill caf, suggested by sarthak
    [Arguments]    ${nationalityFromCSV}    ${socialCategoryFromCSV}    ${pwdFromCSV}
    
    Run Keyword And Continue On Failure    Opening CAF Section From Navigation Bar
    Run Keyword And Continue On Failure    CAF FILLING: Personal Profile                  ${nationalityFromCSV}
    Run Keyword And Continue On Failure    CAF FILLING: Parents' Profile
    Run Keyword And Continue On Failure    CAF FILLING: Social Category Profile           ${socialCategoryFromCSV}    
    Run Keyword And Continue On Failure    CAF FILLING: Disability Profile                ${pwdFromCSV}
    Run Keyword And Continue On Failure    CAF FILLING: Address Helper Function
    Run Keyword And Continue On Failure    CAF FILLING: Educational Profile
    Run Keyword And Continue On Failure    CAF FILLING: Employment field
    Run Keyword And Continue On Failure    CAF FILLING: Achievements
    Run Keyword And Continue On Failure    CAF FILLING: Opening The Previous Exams
    Run Keyword And Continue On Failure    CAF FILLING: Filling the form for Uploading Photo
    Run Keyword And Continue On Failure    CAF FILLING: Filling the form for Live Photo
    Run Keyword And Continue On Failure    CAF FILLING: Filling the form for Uploading Signature
    Run Keyword And Continue On Failure    CAF FILLING: Submitting the form

    Log To Console    SUCCESSULLY FILLED THE CAF
    Set Global Variable    ${nationalityFromCSV}
    Set Global Variable    ${pwdFromCSV}

Apply Exam
    [Arguments]    ${degreeFromCSV}    ${jobPositionFromCSV}    ${feesFromCSV}    ${socialCategoryFromCSV}    ${ageRelaxationCriteria}

    Set Global Variable    ${socialCategoryFromCSV}
    Set Global Variable    ${ageRelaxationCriteria}
    Set Global Variable    ${jobPositionFromCSV}
    Set Global Variable    ${feesFromCSV}
    Set Global Variable    ${degreeFromCSV}

    Run Keyword And Continue On Failure    EXAMS: Examination select      ${ageRelaxationCriteria}    ${jobPositionFromCSV}            ${socialCategoryFromCSV}
    Run Keyword And Continue On Failure    EXAMS: Viewing CAF Details
    Run Keyword And Continue On Failure    EXAMS: Exam Details Filling    ${degreeFromCSV}            ${jobPositionFromCSV}            ${socialCategoryFromCSV}            ${ageRelaxationCriteria}
    Run Keyword And Continue On Failure    EXAMS: Preliminary Exam Filling
    Run Keyword And Continue On Failure    EXAMS: Civil Main Exam Filling Engineering
    Run Keyword And Continue On Failure    EXAMS: Sociol-Economic Questionnaire Filling
    Run Keyword And Continue On Failure    EXAMS: Exam Center Selection
    Run Keyword And Continue On Failure    EXAMS: Survey
    Run Keyword And Continue On Failure    EXAMS: Examination Payment

    IF    $socialCategoryFromCSV == "EWS"
        EXAMS: EWS Anexure Filling
    ELSE IF    $socialCategoryFromCSV == "OBC(NCL)"
        EXAMS: OBC Annexure Filling
    END
    
    Run Keyword And Continue On Failure    EXAMS: Mains Center Selection
    
    IF    $feesFromCSV == "1"    # lhs = payment
        Run Keyword And Continue On Failure    EXAMS: Payment With Complete Fee Submission    ${feesFromCSV}
        Capture Page Screenshot
    ELSE IF    $feesFromCSV == "0"
        Run Keyword And Continue On Failure    EXAMS: Fee Exemption Scenario    ${feesFromCSV}
        Capture Page Screenshot
    END

Generate Report    
    IF    $relaxationStatus == "FAILED"
        Append To File    testingReport.csv    \n${relaxationStatus},"Not eligible for relaxation" pop-up shown but still successfully applied for the exam.,${genderFromCSV},${maxAgeFromCSV},${DOB},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}
    ELSE
        Append To File    testingReport.csv    \n${eligibilityTestStatus},${remarks},${genderFromCSV},${maxAgeFromCSV},${DOB},${socialCategoryFromCSV},${ageRelaxationCriteria},${pwdFromCSV},${nationalityFromCSV},${degreeFromCSV},${jobPositionFromCSV},${feesFromCSV},${feesBeingAsked},${login-email-id},${login-password}
    END

    #CategoryPreviousEmploymentCombination,Disability,Gender,MaxRelaxedAge,Nationality,EligibilityCertificate,DegreeName,Position,Fee