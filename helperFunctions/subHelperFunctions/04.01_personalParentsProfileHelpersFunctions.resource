*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
Candidate Is Indian
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Citizen of India']]
    Scroll And Click    //div[@role='option' and .//span[text()=' Citizen of India']]
    ####Sleep    2s

    Wait Until Element Is Visible    //div[contains(@class,'row box-unique')]
    Wait Until Element Is Visible    //label[.//span[normalize-space(text())='No']]/input[@formcontrolname='isMinority']
    Scroll And Click    //label[.//span[normalize-space(text())='No']]/input[@formcontrolname='isMinority']
    ####Sleep    1s

    Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Hindi']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Hindi']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Hindi']
    ####Sleep    1s

    Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='maritalStatusId']
    Scroll And Click    //ng-select[@formcontrolname='maritalStatusId']
    Input Text       //ng-select[@formcontrolname='maritalStatusId']//input    Unmarried
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Unmarried']    5s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Unmarried']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Unmarried']

    ####Sleep    1s
    Wait Until Element Is Visible    //label[.//span[normalize-space(text())='India']]
    Scroll And Click    //label[.//span[normalize-space(text())='India']]
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='bState']
    Scroll And Click    //ng-select[@formcontrolname='bState']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    ####Sleep    1s
    Wait Until Element Is Visible    //ng-select[@formcontrolname='DistrictId']
    Scroll And Click    //ng-select[@formcontrolname='DistrictId']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']
    ####Sleep    1s

    Input Text    //input[@formcontrolname='Village']    Karnal
    ####Sleep    1s
    Input Text    //input[@formcontrolname='PostOffice']    Karnal
    ####Sleep    1s

    Scroll And Click    //input[@formcontrolname='pincode']
    Input Text    //input[@formcontrolname='pincode']    132001
    ####Sleep    1s

    Scroll And Click    //button[contains(normalize-space(.), 'Next & Review')]
    ####Sleep    2s

    Scroll And Click    //button[normalize-space(text())='Submit']
    ####Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='Yes']
    ####Sleep    4s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']
    Scroll And Click    //button[normalize-space(text())='OK']
    ####Sleep    3s

Candidate Is Foreign
    [Arguments]    ${typeOfForeignNational}

    IF    $typeOfForeignNational == "Nepal"
        Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Subject of Nepal']]
        Scroll And Click    //div[@role='option' and .//span[text()=' Subject of Nepal']]
        ####Sleep    2s
        Wait until element is visible    //button[text()="I understand and accept"]
        Wait Until Element Is Visible    //button[text()="I understand and accept"]
        Scroll And Click    //button[text()="I understand and accept"]

        Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        ####Sleep    1s
        Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Foreign State']
        Scroll And Click    //div[@role='option']//span[normalize-space(text())='Foreign State']
        ####Sleep    1s

    ELSE IF    $typeOfForeignNational == "Bhutan"
        Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Subject of Bhutan']]
        Scroll And Click    //div[@role='option' and .//span[text()=' Subject of Bhutan']]
        ####Sleep    2s        
        Wait until element is visible    //button[text()="I understand and accept"]
        Wait Until Element Is Visible    //button[text()="I understand and accept"]
        Scroll And Click    //button[text()="I understand and accept"]

        Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        ####Sleep    1s
        Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Foreign State']
        Scroll And Click    //div[@role='option']//span[normalize-space(text())='Foreign State']
        ####Sleep    1s

    ELSE IF    $typeOfForeignNational == "Refugee"
        Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Tibetan refugee who come over to India, before 01.01.1962 with the intention of permanently settling in India.']]
        Scroll And Click    //div[@role='option' and .//span[text()=' Tibetan refugee who come over to India, before 01.01.1962 with the intention of permanently settling in India.']]
        ####Sleep    2s        
        Wait until element is visible    //button[text()="I understand and accept"]
        Wait Until Element Is Visible    //button[text()="I understand and accept"]
        Scroll And Click    //button[text()="I understand and accept"]

        Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        ####Sleep    1s
        Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Foreign State']
        Scroll And Click    //div[@role='option']//span[normalize-space(text())='Foreign State']
        ####Sleep    1s

    ELSE IF    $typeOfForeignNational == "PIO"
        Wait Until Element Is Visible    //div[@role='option' and .//span[text()=' Person of Indian origin who has migrated from Pakistan, Burma (Myanmar), Sri Lanka, East African countries of Kenya, Uganda, the United Republic of Tanzania, Zambia, Malawi, Zaire, Ethiopia and Vietnam with the intention of permanently settling in India. ']]
        Scroll And Click    //div[@role='option' and .//span[text()=' Person of Indian origin who has migrated from Pakistan, Burma (Myanmar), Sri Lanka, East African countries of Kenya, Uganda, the United Republic of Tanzania, Zambia, Malawi, Zaire, Ethiopia and Vietnam with the intention of permanently settling in India. ']]
        ####Sleep    2s        
        Wait until element is visible    //button[text()="I understand and accept"]
        Wait Until Element Is Visible    //button[text()="I understand and accept"]
        Scroll And Click    //button[text()="I understand and accept"]
        
        Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='domicileState']//div[@role='combobox']
        ####Sleep    1s
        Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Foreign State']
        Scroll And Click    //div[@role='option']//span[normalize-space(text())='Foreign State']
        ####Sleep    1s

    END

    Wait Until Element Is Visible    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']
    Scroll And Click    //div[contains(@class, 'tooltip1')]//ng-select[@formcontrolname='motherTongue']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Hindi']
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Hindi']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Hindi']
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='maritalStatusId']
    Scroll And Click    //ng-select[@formcontrolname='maritalStatusId']
    Input Text       //ng-select[@formcontrolname='maritalStatusId']//input    Unmarried
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Unmarried']    5s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Unmarried']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Unmarried']

    ####Sleep    1s
    Wait Until Element Is Visible    //label[.//span[normalize-space(text())='India']]
    Scroll And Click    //label[.//span[normalize-space(text())='India']]
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='bState']
    Scroll And Click    //ng-select[@formcontrolname='bState']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Haryana']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='DistrictId']
    Scroll And Click    //ng-select[@formcontrolname='DistrictId']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']
    ####Sleep    1s

    Input Text    //input[@formcontrolname='Village']    Karnal
    ####Sleep    1s
    Input Text    //input[@formcontrolname='PostOffice']    Karnal
    ####Sleep    1s

    Scroll And Click    //input[@formcontrolname='pincode']
    Input Text    //input[@formcontrolname='pincode']    132001
    ####Sleep    1s

    Scroll And Click    //button[contains(normalize-space(.), 'Next & Review')]
    ####Sleep    2s

    Scroll And Click    //button[normalize-space(text())='Submit']
    ####Sleep    3s

    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='Yes']
    ####Sleep    4s

    Wait Until Element Is Visible    //button[normalize-space(text())='OK']    10s
    Wait Until Element Is Visible    //button[normalize-space(text())='OK']
    Scroll And Click    //button[normalize-space(text())='OK']
    ####Sleep    3s

Parents Profile Helper Function
    Scroll And Click    //ng-select[@formcontrolname='cParFStatus']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Alive']
    Scroll And Click    //ng-select[@formcontrolname='cParFOccupation']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Business']
    Input Text    //input[@formcontrolname='cParFAnnualIncome']    500000
    Scroll And Click    //ng-select[@formcontrolname='cParFNationality']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Citizen of India']
    Scroll And Click    //ng-select[@formcontrolname='cParFBelongingStateUT']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    Scroll And Click    //ng-select[@formcontrolname='cParFBelongingDistrict']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']
    Scroll And Click    //ng-select[@formcontrolname='cParMStatus']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Alive']
    Scroll And Click    //ng-select[@formcontrolname='cParMOccupation']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Homemaker']
    Input Text    xpath=//input[@formcontrolname='cParMAnnualIncome']    0
    Scroll And Click    //ng-select[@formcontrolname='cParMNationality']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Citizen of India']
    Scroll And Click    //ng-select[@formcontrolname='cParMBelongingStateUT']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Haryana']
    Scroll Element Into View    //button[normalize-space(text())='Next & Review']
    Scroll And Click    //ng-select[@formcontrolname='cParMBelongingDistrict']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']    

    Scroll And Click    //button[normalize-space(text())='Next & Review']
    Scroll And Click    //button[normalize-space(text())='Submit']
    Scroll And Click    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='OK']

CAF FILLING: Address Helper Function
    Input Text    //input[@formcontrolname='cAddress']    Karnal
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='cState']
    Scroll And Click    //ng-select[@formcontrolname='cState']
    ####Sleep    1s
    Wait Until Element Is Visible    //span[@class='ng-option-label ng-star-inserted' and normalize-space(text())='Haryana']
    Scroll And Click    //span[@class='ng-option-label ng-star-inserted' and normalize-space(text())='Haryana']
    ####Sleep    1s

    Wait Until Element Is Visible    //ng-select[@formcontrolname='cDistrict']
    Scroll And Click    //ng-select[@formcontrolname='cDistrict']
    ####Sleep    1s
    Wait Until Element Is Visible    //div[@role='option']//span[normalize-space(text())='Karnal']
    Scroll And Click    //div[@role='option']//span[normalize-space(text())='Karnal']
    ####Sleep    1s

    Input Text    //input[@formcontrolname='cVillage']    Karnal
    ####Sleep    1s

    Input Text    //input[@formcontrolname='cPincode']    132001
    ####Sleep    1s

    Input Text    //input[@formcontrolname='cPostOffice']    Karnal
    ####Sleep    1s

    Wait Until Element Is Visible    //input[@type='radio' and @formcontrolname='isSameAsCurrent']
    Scroll And Click    //input[@type='radio' and @formcontrolname='isSameAsCurrent']
    ####Sleep    2s

    Scroll And Click    //button[normalize-space(text())='Next']
    ####Sleep    2s
    
    Wait Until Element Is Visible    //input[@type='radio' and @formcontrolname='isCSameAsCurrent']    10s
    Scroll And Click    //input[@type='radio' and @formcontrolname='isCSameAsCurrent']
    ####Sleep    2s
      
    Wait Until Element Is Visible    (//button[contains(@class, 'submit-button') and normalize-space()='Next'])[2]
    Scroll And Click    (//button[contains(@class, 'submit-button') and normalize-space()='Next'])[2]
    ####Sleep    2s

    Wait Until Element Is Visible    //input[@type='radio' and @formcontrolname='isMothersameasFather']    10s
    Scroll And Click    //input[@type='radio' and @formcontrolname='isMothersameasFather']
    ####Sleep    2s
    
    Scroll And Click    //button[normalize-space(text())='Next & Review']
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
