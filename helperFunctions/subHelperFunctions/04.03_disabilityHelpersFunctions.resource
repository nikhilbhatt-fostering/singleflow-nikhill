*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
Candidate Is PwBD
    # Sleep    1s
    Scroll And Click    //ng-select[@formcontrolname='disabilityStatus']
    # Sleep    1s

    Scroll And Click    //div[contains(@class, 'ng-option') and normalize-space(.//span)='Yes']
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='disabilitypercent']
    # Sleep    1s

    Scroll And Click    //div[contains(@class,'ng-option') and normalize-space(.//span)='Yes']
    Sleep    5s
    
    Input Text    //input[@formcontrolname='pwbddisabilityPercentage']    46
    # Sleep    1s

    Random Number Generator
    Input Text    //input[@formcontrolname='pwbdudidNumber']    18${NumRandom}345
    # Sleep    1s

    Press Keys    //input[@formcontrolname='pwbdissuedOn']    20/02/2020
    # Sleep    1s

    Input Text    //input[@formcontrolname='officeOfIssuingAuthority']    Keenable
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='stateIssuingAuthority']
    # Sleep    1s
    Scroll And Click    //div[@role='option']//span[text()='Haryana']
    # Sleep    1s

    Input Text    //input[@formcontrolname='Address']    Noida
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='disabilityType']
    # Sleep    1s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Blindness & Low Vision']
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='disability_name']
    # Sleep    1s
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Low Vision (LV)']
    # Sleep    1s
    
    Scroll and Click    //label[input[@type='radio' and @formcontrolname='isUDID']]//span[text()='No']
    # Sleep    1s

    Choose File    xpath=//input[@type='file']    ${disabilitycertificate}
    Sleep    3s

    Scroll And Click    //button[contains(text(), 'Upload Certificate')]
    # Sleep    1s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    Sleep    3s

    Scroll And Click    //button[normalize-space()='OK']
    Sleep    2s

    Declaration

Candidate Is NOT a PwBD
    # Sleep    1s
    Scroll And Click    //ng-select[@formcontrolname='disabilityStatus']
    # Sleep    1s

    Scroll And Click    //div[contains(@class, 'ng-option') and normalize-space(.//span)='No']
    # Sleep    1s

    Declaration

Declaration
    # Sleep    1s
    Scroll And Click    //input[@formcontrolname='isDeclaration' and @type='checkbox']
    # Sleep    1s

    Scroll And Click    //button[contains(text(), 'Next & Review')]
    Sleep    5s

    Scroll And Click    //button[normalize-space(text())='Submit']
    Sleep    2s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']
    Sleep    3s