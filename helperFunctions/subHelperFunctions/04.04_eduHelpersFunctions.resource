*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
Filling Post Graduate Details
    [Arguments]    ${degreeFromCSV}
    # Sleep    1s
    Wait Until Element Is Visible    //label[span[contains(text(),'India')]]
    Scroll And Click    //label[span[contains(text(),'India')]]
    ####Sleep    2s
    Extracting Type Name From Degree    ${degreeFromCSV}

Extracting Type Name From Degree
    [Arguments]    ${degreeFromCSV}
    [Documentation]    ${degreeFromCSV} = "$qualificationLevelFromCSV + $extractedDegreeFromCSV"
    ...    So if, ${degreeFromCSV} = Integrated M.Sc. in Applied Chemistry
    ...    Since the word "Integrated" was included in it, 'Qualificiation Type' will become 'Integrated Master's Degree'.

    ${qualificationLevelFromCSV}=    Run Keyword And Return Status    Should Contain    ${degreeFromCSV}    Integrated
    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevel']
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevel']
    ####Sleep    2s

    IF    $qualificationLevelFromCSV == True
        Wait Until Element Is Visible    //div[@role='option']//span[contains(normalize-space(), "Integrated Master's Degree")]
        Scroll Element Into View    //div[@role='option']//span[contains(normalize-space(), "Integrated Master's Degree")]            
        Scroll And Click    //div[@role='option']//span[contains(normalize-space(), "Integrated Master's Degree")]
        Basic Edu Input    ${degreeFromCsv}
    ELSE
        Wait Until Element Is Visible    //div[@role='option']//span[contains(normalize-space(), "Post-Graduate / Master's Degree")]
        Scroll Element Into View            //div[@role='option']//span[contains(normalize-space(), "Post-Graduate / Master's Degree")]
        Scroll And Click    //div[@role='option']//span[contains(normalize-space(), "Post-Graduate / Master's Degree")]
        Basic Edu Input    ${degreeFromCsv}
    END

Basic Edu Input
    [Arguments]    ${degreeFromCsv}
        ####Sleep    2s
            Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevelstatus']
        Scroll And Click    //ng-select[@formcontrolname='qualificationLevelstatus']
        ####Sleep    2s
            Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Completed']
        Scroll And Click    //div[@role='option']//span[normalize-space()='Completed']
        ####Sleep    2s

            Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationState']
        Scroll And Click    //ng-select[@formcontrolname='qualificationState']
        ####Sleep    2s
            Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Haryana']
        Scroll And Click    //div[@role='option']//span[normalize-space()='Haryana']
        ####Sleep    2s
        
            Wait Until Element Is Visible    //ng-select[@formcontrolname='enrollmentNumber']
        Scroll And Click    //ng-select[@formcontrolname='enrollmentNumber']
        ####Sleep    2s
            Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Kurukshetra University, Kurukshetra- 136 119, Haryana.']
        Scroll And Click    //div[@role='option']//span[normalize-space()='Kurukshetra University, Kurukshetra- 136 119, Haryana.']
        ####Sleep    2s

        Input Text    //input[@formcontrolname='instituteCollegeSchool']    Keenable
        ####Sleep    2s

        Wait Until Element Is Visible    //ng-select[@formcontrolname='stream']
        Scroll And Click    //ng-select[@formcontrolname='stream']
        Sleep    1s
        Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='${degreeFromCSV}']
        Sleep    1s
        Scroll And Click    //div[@role='option']//span[normalize-space()='${degreeFromCSV}']
        ####Sleep    2s

        Input Text    //input[@formcontrolname='Subject']    a,b,c,d,e
        ####Sleep    2s

        Press Keys    //input[@formcontrolname='passingOutYear']    22/02/2025
        ####Sleep    2s

        Random Number Generator
        Input Text    //input[@formcontrolname='roll_no']    ${NumRandom}21
        ####Sleep    2s
        
            Wait Until Element Is Visible    //ng-select[@formcontrolname='gradingSystem']
        Scroll And Click    //ng-select[@formcontrolname='gradingSystem']
        ####Sleep    2s
            Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
        Scroll And Click    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
        ####Sleep    2s

        Input Text    //input[@formcontrolname='marks']    9
        ####Sleep    2s

            Wait Until Element Is Visible    //ng-select[@formcontrolname='mediumofInstruction']
        Scroll And Click    //ng-select[@formcontrolname='mediumofInstruction']
        ####Sleep    2s
            Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='English']
        Scroll And Click    //div[@role='option']//span[normalize-space()='English']
        ####Sleep    2s

            Wait Until Element Is Visible    //button[normalize-space()='Add']
        Scroll And Click    //button[normalize-space()='Add']
        ####Sleep    2s

        Scroll And Click    //button[normalize-space()='Preview & Next']
        ####Sleep    2s

        Scroll And Click    //button[normalize-space(text())='Submit']
        ####Sleep    2s

        Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='Yes']
        ####Sleep    3s

        Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']
    Scroll And Click    //button[normalize-space(text())='OK']
        ####Sleep    3s

### absolutely disgraceful code block... I just hope I get the time to get back to this resource file just to update this stuff
Filling High School Details
    Wait Until Element Is Visible    //label[span[contains(text(),'India')]]
    Scroll And Click    //label[span[contains(text(),'India')]]
    ####Sleep    2s
    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevel']
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevel']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Higher Secondary (10+2)']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Higher Secondary (10+2)']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevelstatus']
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevelstatus']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Completed']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Completed']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationState']
    Scroll And Click    //ng-select[@formcontrolname='qualificationState']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Haryana']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Haryana']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='examBoard']//div[@class='ng-select-container']
    Scroll And Click    //ng-select[@formcontrolname='examBoard']//div[@class='ng-select-container']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Central Board of Secondary Education']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Central Board of Secondary Education']
    ####Sleep    2s
    Input Text    //input[@formcontrolname='instituteCollegeSchool']    Keenable
    ####Sleep    2s

    Input Text    //input[@formcontrolname='Subject']    a,b,c,d,e
    ####Sleep    2s
    Input Text    //input[@formcontrolname='roll_no']    123456
    ####Sleep    2s
    Press Keys    //input[@formcontrolname='passingOutYear']    22/02/2019
    ####Sleep    2s
    
    Wait Until Element Is Visible    //ng-select[@formcontrolname='gradingSystem']
    Scroll And Click    //ng-select[@formcontrolname='gradingSystem']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
    Scroll And Click    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
    ####Sleep    2s
    Input Text    //input[@formcontrolname='marks']    9
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='mediumofInstruction']
    Scroll And Click    //ng-select[@formcontrolname='mediumofInstruction']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='English']
    Scroll And Click    //div[@role='option']//span[normalize-space()='English']
    ####Sleep    2s

    Wait Until Element Is Visible    //button[normalize-space()='Add']
    Scroll And Click    //button[normalize-space()='Add']
    ####Sleep    2s
    Wait Until Element Is Visible    //input[@type='radio' and @formcontrolname='countryType']
    Scroll And Click    //input[@type='radio' and @formcontrolname='countryType']
    ####Sleep    2s
### didn't need to go on for 150 lines really, RESPECT THE DRY PRINCIPLE.

Filling Graduate Details
# -------------------------------------------------Adding Graduate in Education Details---------------------------------------------------------------------------
    Wait Until Element Is Visible    //label[span[contains(text(),'India')]]
    Scroll And Click    //label[span[contains(text(),'India')]]
    ####Sleep    2s
    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevel']
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevel']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Graduate']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Graduate']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationLevelstatus']
    Scroll And Click    //ng-select[@formcontrolname='qualificationLevelstatus']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Completed']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Completed']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='graduateStreamlavel']
    Scroll And Click    //ng-select[@formcontrolname='graduateStreamlavel']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Engineering']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Engineering']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='qualificationState']
    Scroll And Click    //ng-select[@formcontrolname='qualificationState']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Haryana']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Haryana']
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='enrollmentNumber']
    Scroll And Click    //ng-select[@formcontrolname='enrollmentNumber']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='Kurukshetra University, Kurukshetra- 136 119, Haryana.']
    Scroll And Click    //div[@role='option']//span[normalize-space()='Kurukshetra University, Kurukshetra- 136 119, Haryana.']
    ####Sleep    2s

    Input Text    //input[@formcontrolname='instituteCollegeSchool']    Keenable
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='stream']
    Scroll And Click    //ng-select[@formcontrolname='stream']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='B. TECH.']
    Scroll And Click    //div[@role='option']//span[normalize-space()='B. TECH.']
    ####Sleep    2s

    Input Text    //input[@formcontrolname='Subject']    a,b,c,d,e
    ####Sleep    2s

    Input Text    //input[@formcontrolname='roll_no']    123456
    ####Sleep    2s

    Press Keys    //input[@formcontrolname='passingOutYear']    22/02/2022
    ####Sleep    2s
    
    Wait Until Element Is Visible    //ng-select[@formcontrolname='gradingSystem']
    Scroll And Click    //ng-select[@formcontrolname='gradingSystem']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
    Scroll And Click    //div[@role='option']//span[normalize-space()='CGPA/ Scale 10']
    ####Sleep    2s

    Input Text    //input[@formcontrolname='marks']    9
    ####Sleep    2s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='mediumofInstruction']
    Scroll And Click    //ng-select[@formcontrolname='mediumofInstruction']
    ####Sleep    2s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space()='English']
    Scroll And Click    //div[@role='option']//span[normalize-space()='English']
    ####Sleep    2s

    Wait Until Element Is Visible    //button[normalize-space()='Add']
    Scroll And Click    //button[normalize-space()='Add']
    ####Sleep    2s


    #######################
    ###### added here because post graduate degree is going to be selected.... the block below is copied from  the 'Filling Post Graduate Details' custom keyword's ending
    Scroll And Click    //button[normalize-space()='Preview & Next']
    ####Sleep    2s

    Scroll And Click    //button[normalize-space(text())='Submit']
    ####Sleep    2s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='Yes']
        ####Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']
    Scroll And Click    //button[normalize-space(text())='OK']
    ###### added here because post graduate degree is going to be selected.... the block below is copied from  the 'Filling Post Graduate Details' custom keyword's ending
