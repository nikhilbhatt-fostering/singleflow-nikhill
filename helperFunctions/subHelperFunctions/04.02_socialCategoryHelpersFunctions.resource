*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
UNRESERVED Section Selection
    # Sleep    2s
    Scroll And Click    //ng-select[@formcontrolname='caste']
    # Sleep    1s
    Scroll And Click    //div[@role='option' and .//span[text()='Unreserved']]
    # Sleep    1s
    Declaration & Pop-up Handling

Reserved Sections Selection
    [Arguments]    ${reservedSocialCategory}

    # Sleep    1s
    Scroll Element Into View    //ng-select[@formcontrolname='caste']
    Scroll And Click    //ng-select[@formcontrolname='caste']
    # Sleep    1s

    IF    $reservedSocialCategory == "EWS"
        ${socialCatID}=     Set Variable    EWS 
        Set Global Variable    ${socialCatID}
        Scroll And Click    //div[@role='option' and .//span[text()='EWS']]
        # Sleep    1s
        Some Common Candidate Inputs    ${reservedSocialCategory}
        Declaration & Pop-up Handling
    ELSE IF     $reservedSocialCategory == "SC"
        ${socialCatID}=     Set Variable    SC
        Set Global Variable    ${socialCatID}
        Scroll And Click    //div[@role='option' and .//span[text()='SC']]
        # Sleep    1s
        SC ST OBC-NCL 2 Extra Inputs
        Some Common Candidate Inputs    ${reservedSocialCategory}
        Declaration & Pop-up Handling
    ELSE IF     $reservedSocialCategory == "ST"
        ${socialCatID}=     Set Variable    ST
        Set Global Variable    ${socialCatID}
        Scroll And Click    //div[@role='option' and .//span[text()='ST']]
        # Sleep    1s
        SC ST OBC-NCL 2 Extra Inputs
        Some Common Candidate Inputs    ${reservedSocialCategory}
        Declaration & Pop-up Handling
    ELSE IF     $reservedSocialCategory == "OBC(NCL)"
        ${socialCatID}=     Set Variable    OBC
        Set Global Variable    ${socialCatID}
        Scroll And Click    //div[@role='option' and .//span[text()='OBC']]
        # Sleep    1s
        Wait Until Element Is Visible    //div//label//span[text()="No"]
        Scroll And Click    //div//label//span[text()="No"]
        # Sleep    1s
        Wait Until Element Is Visible    //input[@formcontrolname='${socialCatID}lastpostbyfather']    
        Input Text    //input[@formcontrolname='${socialCatID}lastpostbyfather']    NOT APPLICABLE
        # Sleep    1s
        SC ST OBC-NCL 2 Extra Inputs
        Some Common Candidate Inputs    ${reservedSocialCategory}
        OBC(NCL) Parents Details
        Declaration & Pop-up Handling
    ELSE IF     $reservedSocialCategory == "OBC(CL)"
        ${socialCatID}=     Set Variable    OBC
        Set Global Variable    ${socialCatID}
        Scroll And Click    //div[@role='option' and .//span[text()='OBC']]
        # Sleep    1s
        Wait Until Element Is Visible    //div//label//span[text()="Yes"]
        Scroll And Click    //div//label//span[text()="Yes"]
        # Sleep    1s
        Wait Until Element Is Visible    //input[@formcontrolname='${socialCatID}lastpostbyfather']
        Input Text    //input[@formcontrolname='${socialCatID}lastpostbyfather']    NOT APPLICABLE
        # Sleep    1s
        Declaration & Pop-up Handling
    END

Some Common Candidate Inputs
    [Arguments]    ${reservedSocialCategory}
    Random Number Generator
    Input Text    //input[@formcontrolname='${socialCatID}certificateNumber']    2${NumRandom}1
    # Sleep    1s

    Input Text    //input[@formcontrolname='${socialCatID}officeOfIssuingAuthority']    Authority
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='${socialCatID}designationIssuingAuthority']
    # Sleep    1s
    Scroll And Click    //div[@role='option']//span[text()='Collector']
    # Sleep    1s

    Scroll And Click    //ng-select[@formcontrolname='${socialCatID}stateIssuingAuthority']
    # Sleep    1s
    Scroll And Click    //div[@role='option']//span[text()='Haryana']
    # Sleep    1s

    Press Keys    //input[@formcontrolname='${socialCatID}dateOfIssue']    01/04/2025
    # Sleep    1s
    
    Input Text    //input[@formcontrolname='${socialCatID}Address']    Noida
    # Sleep    1s

    Scroll Element Into View    //button[contains(@class, 'btnCustom') and text()='Choose File']
    # Sleep    1s

    Wait Until Page Contains Element    xpath=//button[text()='Choose File']
    Scroll Element Into View    xpath=//button[text()='Choose File']

    Mouse Over    xpath=//button[text()='Choose File']
    Scroll And Click    xpath=//button[text()='Choose File']
    # Sleep    3s

    Choose File    xpath=//input[@type='file']    ${castecertificate}
    Log Source
    # Sleep    3s

    Scroll And Click    //button[contains(text(), 'Upload Category Certificate')]
    # Sleep    1s

    Scroll And Click    //button[normalize-space(text())='Yes']
    # Sleep    3s

    Scroll And Click    //button[normalize-space()='OK']
    # Sleep    2s

Declaration & Pop-up Handling
    Scroll And Click    //input[@formcontrolname='declaration']
    # Sleep    1s

    Scroll And Click    //button[contains(text(), 'Next & Review')]
    # Sleep    5s

    Scroll And Click    //button[normalize-space(text())='Submit']
    # Sleep    2s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Scroll And Click    //button[normalize-space(text())='Yes']
    # Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Scroll And Click    //button[normalize-space(text())='OK']
    # Sleep    3s

SC ST OBC-NCL 2 Extra Inputs
        Wait Until Element Is Visible    //input[@formcontrolname='${socialCatID}nameCasteTribeCommunity']
        Input Text    //input[@formcontrolname='${socialCatID}nameCasteTribeCommunity']    Hello   
        Wait Until Element Is Visible    //input[@formcontrolname='${socialCatID}centralListSiNo']
        Random Number Generator
        Input Text    //input[@formcontrolname='${socialCatID}centralListSiNo']    2${NumRandom}90

OBC(NCL) Parents Details
    Wait Until Element Is Visible    (//input[@formcontrolname="isFather_pan"])[2]
    Scroll And Click    (//input[@formcontrolname="isFather_pan"])[2]  
    Wait Until Element Is Visible    (//input[@formcontrolname="isFather_aadhaar"])[2]
    Scroll And Click    (//input[@formcontrolname="isFather_aadhaar"])[2]  
    Wait Until Element Is Visible    (//input[@formcontrolname="isMother_pan"])[2]
    Scroll And Click    (//input[@formcontrolname="isMother_pan"])[2] 
    Wait Until Element Is Visible    (//input[@formcontrolname="isMother_aadhaar"])[2]
    Scroll And Click    (//input[@formcontrolname="isMother_aadhaar"])[2]  
