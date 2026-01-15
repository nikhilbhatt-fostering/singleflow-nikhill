*** Settings ***
Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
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
CAF FILLING: Personal Profile
    [Arguments]    ${nationalityFromCSV}
    Sleep    1s
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='nationality']//div[@role='combobox']
    ####Sleep    1s
    
    # IF    $nationalityFromCSV == "Nepali/Bhutanese/Tibetan/PIO"
    #     ${options}=    Create List    Nepali    Bhutanese    Tibetan    PIO
    #     ${nationalityFromCSV}=    Evaluate    random.choice(${options})    random
    #     Set Global Variable    ${nationalityFromCSV}
    #     Log To Console    Nationality randomized to: ${nationalityFromCSV}
    # END

    IF    $nationalityFromCSV == "Indian"
        Candidate Is Indian
    ELSE IF    $nationalityFromCSV == "Nepal"
        Candidate Is Foreign    Nepal
    ELSE IF    $nationalityFromCSV == "Bhutan"
        Candidate Is Foreign     Bhutan
    ELSE IF    $nationalityFromCSV == "Refugee"
        Candidate Is Foreign     Refugee
    ELSE IF    $nationalityFromCSV == "PIO"
        Candidate Is Foreign     PIO
    END

CAF FILLING: Parents' Profile
    Sleep    1s
    Parents Profile Helper Function

CAF FILLING: Social Category Profile
    [Arguments]    ${socialCategoryFromCSV}
    Sleep    1s
    
    IF    $socialCategoryFromCSV == "Unreserved"
        UNRESERVED Section Selection
    ELSE IF    $socialCategoryFromCSV == "EWS"
        Reserved Sections Selection    ${socialCategoryFromCSV}
    ELSE IF    $socialCategoryFromCSV == "SC"
        Reserved Sections Selection    ${socialCategoryFromCSV}
    ELSE IF    $socialCategoryFromCSV == "ST"
        Reserved Sections Selection    ${socialCategoryFromCSV}
    ELSE IF    $socialCategoryFromCSV == "OBC(CL)"
        Reserved Sections Selection    ${socialCategoryFromCSV}
    ELSE IF    $socialCategoryFromCSV == "OBC(NCL)"
        Reserved Sections Selection    ${socialCategoryFromCSV}
    END

*** Keywords ***
CAF FILLING: Disability Profile
    [Arguments]    ${pwdFromCSV}
    Sleep    1s

    IF    $pwdFromCSV == "No"
        Candidate Is NOT a PwBD
    ELSE IF    $pwdFromCSV == "Yes (≥40%)"
        Candidate Is PwBD
    END

CAF FILLING: Educational Profile
    ####################### engineering exam does not require filling post graduate - any bachelor degree is allowed!
    # [Arguments]    ${degreeFromCSV}
    Sleep    1s

    Filling High School Details
    Filling Graduate Details

    ####################### engineering exam does not require filling post graduate - it can be hardcoded for nwo
    # Filling Post Graduate Details    ${degreeFromCSV}

CAF FILLING: Employment field
    Sleep    1s
    Employment Helper Function

CAF FILLING: Achievements
    Sleep    1s
    Achievements Helper Function

CAF FILLING: Opening The Previous Exams
    Sleep    1s
    Previous UPSC Exams Helper Function

CAF FILLING: Filling the form for Uploading Photo
    Sleep    1s
    Photo Upload Helper Function

CAF FILLING: Filling the form for Live Photo
    Sleep    2s
    Live Photo Upload Helper Function

CAF FILLING: Filling the form for Uploading Signature
    Sleep    1s
    Sign Upload Helper Function

CAF FILLING: Submitting the form
    Wait Until Element Is Visible    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Scroll Element Into View    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Scroll And Click    //button[@type='submit' and contains(@class, 'btn-primary') and normalize-space()='Save and Submit']
    Wait Until Element Is Visible    //button[text()='Proceed for next step']
    Scroll And Click    //button[text()='Proceed for next step']