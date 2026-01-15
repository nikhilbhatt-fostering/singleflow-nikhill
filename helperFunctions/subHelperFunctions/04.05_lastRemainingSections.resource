*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource
Resource    00_allVariables.resource
Resource    02_basicHelperFunctions.resource

*** Keywords ***
Employment Helper Function
    Scroll And Click    //input[@id='debarredNo']
    ####Sleep    2s

    Scroll And Click    //input[@id='debarredYes']

    Scroll And Click    //input[@formcontrolname='empType']
    Press Keys    //input[@formcontrolname='empType']    Vaibhav
    #income 

    Scroll And Click    //input[@formcontrolname='incone_monthly']
    Press Keys    //input[@formcontrolname='incone_monthly']    30000
    #date 

    Scroll And Click    //input[@formcontrolname='periodFrom']
    Press Keys    //input[@formcontrolname='periodFrom']    12122021
    #still working no

    Scroll And Click    (//input[@formcontrolname='self_ser_status'])[2]
    #perid to 

    Scroll And Click    //input[@formcontrolname='periodTo']
    Press Keys    //input[@formcontrolname='periodTo']    12122022
    #organization name
    Scroll And Click    //input[@formcontrolname='Org_name']
    Press Keys    //input[@formcontrolname='Org_name']    Keenable 
    #organization Address.
    Scroll Element Into View   //input[@formcontrolname='Place_emp']
    Mouse Over        //input[@formcontrolname='Place_emp'] 

    Scroll And Click    //input[@formcontrolname='Place_emp']
    Press Keys    //input[@formcontrolname='Place_emp']    F-250 Sector 11 

    Scroll And Click    //button[normalize-space(text())='Add']
    ####Sleep    1s

    Scroll And Click    //td[@class='img-set']/button[3]

    Scroll And Click    (//input[@formcontrolname='self_ser_status'])[1]
    Scroll And Click    //input[@formcontrolname='Org_name']
    Press Keys    //input[@formcontrolname='Org_name']    Keenable
    Scroll Element Into View      //input[@formcontrolname='Place_emp']
    ####Sleep    2s
    Mouse Over    //input[@formcontrolname='Place_emp']

    Scroll And Click    //input[@formcontrolname='Place_emp']
    Press Keys    //input[@formcontrolname='Place_emp']    F-250 Sector 11
    #add button

    Scroll And Click    //button[normalize-space(text())='Add']
    #next button

    Scroll And Click    //button[normalize-space(text())='Next']

#Employe Details
    Mouse Over    (//input[@id='debarredNo'])[2]

    Scroll And Click    (//input[@id='debarredNo'])[2]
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

    Scroll And Click    //input[@formcontrolname='Place_emp2']
    Press Keys    //input[@formcontrolname='Place_emp2']    Sector 11
#select working 

    Scroll And Click    (//input[@aria-autocomplete='list' and @type='text'])[4]
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    Ma
    Press Keys    (//input[@aria-autocomplete='list' and @type='text'])[4]    RETURN
#nature 
    Scroll And Click    //input[@formcontrolname='nature_ofDuty']
    Press Keys    //input[@formcontrolname='nature_ofDuty']    khdedigeu dgjhd

    Scroll And Click     (//button[normalize-space(text())='Add'])[2]
    Scroll And Click    //button[normalize-space()='Preview & Next']
    Scroll And Click    //button[normalize-space(text())='Submit']
    Scroll And Click    //button[normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='OK']
 #Completed ,, 
#for the next section 
#    Scroll And Click    //button[normalize-space(text())='Next']      # this ia a correct path of the next button .. 
    ####Sleep    10s

Achievements Helper Function
    Scroll And Click    //input[@formcontrolname="is_achive"]
    Capture Page Screenshot
    ####Sleep    3s

    Press Keys    None    Tab

    ####Sleep    2s
    Wait Until Element Is Visible    //textarea[@formcontrolname="prizes"]
    Press Keys    //textarea[@formcontrolname="prizes"]    KARATE CHAMPIONSHIP

    ####Sleep    2s
    Wait Until Element Is Visible    //textarea[@formcontrolname="sports"]
    Press Keys    //textarea[@formcontrolname="sports"]    FOOTBALL CHAMPIONSHIP

    ####Sleep    2s
    Wait Until Element Is Visible    //textarea[@formcontrolname="position"]
    Press Keys    //textarea[@formcontrolname="position"]    PREFACT, STUDENT COUNCIL VICE PRESIDENT 

    ####Sleep    2s
    Wait Until Element Is Visible    //textarea[@formcontrolname="ext_corr"]
    Press Keys    //textarea[@formcontrolname="ext_corr"]    DATABASE MANAGEMENT AND OPTIMISATION
    
# Click preview button
    Scroll And Click    //button[text()="Next & Preview"]
# Click submit button
    Scroll And Click    //button[text()="Submit"]
    Scroll And Click    //button[text()="Yes"]
     Scroll And Click   //button[text()="OK"]

Previous UPSC Exams Helper Function
    Scroll And Click    //input[@type='radio' and @id='previousExamNo']
    Scroll And Click    //button[@type='submit' and contains(@class, 'submit-button') and contains(text(), 'Next')]
    Scroll And Click    //input[@type='radio' and @id='debarredNo']
    Scroll And Click    //button[@type='submit' and text()='Next & Preview']
    Scroll And Click    //button[contains(@class, 'submit-button') and text()='Submit']
    Scroll And Click    //button[contains(@class, 'swal2-confirm') and text()='Yes']

    Wait Until Element Is Visible    //div[@id='swal2-html-container' and contains(text(), 'Your Previous UPSC Exam Profile details have been submitted successfully')]
    Scroll And Click    //button[contains(@class, 'swal2-confirm') and text()='OK']

Photo Upload Helper Function
    ####Sleep    2s
#    Wait Until Element Is Visible    //h6[normalize-space(text())='Upload Passport Size Photo']

    Scroll And Click    //button[@type='button' and normalize-space(text())='Choose File']
    Wait Until Element Is Visible    //button[@type='button' and normalize-space(text())='Ok, I understand & accept']
    ####Sleep    2s

# Step 3: Upload the file
    Choose File        //input[@type='file' and @id='upload']    ${photo}
    Scroll And Click    //button[normalize-space(text())='Ok']
    Scroll And Click    //button[@type='button' and contains(normalize-space(text()), 'Upload Photo')]
    Scroll And Click    //button[@type='button' and normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='OK']
    ####Sleep    2s

# Live Photo Upload Helper Function
#      Scroll And Click    //button[normalize-space()='Capture from this device']
#      Sleep    10s  
#      Wait Until Element Is Visible    //button[normalize-space()='Capture Live Photograph']    timeout=20s 
#      Click Button    //button[normalize-space()='Capture Live Photograph']
#      Sleep    2s 
#      Wait Until Element Is Visible    //button[normalize-space()='Upload Cropped Live Photo']    20s
#      Click Button    //button[normalize-space()='Upload Cropped Live Photo']
#      Sleep    2s 
#      Wait Until Element Is Visible    //button[normalize-space()='Yes, Upload it.']    20s 
#      Click Button    //button[normalize-space()='Yes, Upload it.']
#      Sleep    10s 

#      Wait Until Element Is Visible    //button[normalize-space()='OK']    20s
#      Click Button    //button[normalize-space()='OK']
#      Sleep    5s 
Live Photo Upload Helper Function
    WHILE    True
        Scroll And Click    //button[normalize-space()='Capture from this device']

        Wait Until Element Is Visible    //button[normalize-space()='Capture Live Photograph']    20s
        Click Button    //button[normalize-space()='Capture Live Photograph']

        Wait Until Element Is Visible    //button[normalize-space()='Upload Cropped Live Photo']    20s
        Click Button    //button[normalize-space()='Upload Cropped Live Photo']

        Wait Until Element Is Visible    //button[normalize-space()='Yes, Upload it.']    20s
        Click Button    //button[normalize-space()='Yes, Upload it.']

        # Check if face clarity error appears
        ${error_present}=    Run Keyword And Return Status
        ...    Wait Until Element Is Visible    //div[@id='swal2-html-container' and contains(., 'The face is unclear')]    5s

        IF    ${error_present}
            Log    Face not clear, retrying live photo capture...    WARN
            # Close the error popup if needed
            Run Keyword And Ignore Error
            ...    Click Button    //button[normalize-space()='OK']
            Wait Until Element Is Visible    //span[contains(@class,'cross-btn') and normalize-space()='X']     20s 
            Click Element    //span[contains(@class,'cross-btn') and normalize-space()='X']

        ELSE
            # Success flow
            Wait Until Element Is Visible    //button[normalize-space()='OK']    20s
            Click Button    //button[normalize-space()='OK']
            Log    Live photo uploaded successfully
            BREAK
        END
    END



Sign Upload Helper Function
    #Wait Until Element Is Visible    //h6[normalize-space(text())='Update Passport Size Photo']

    #Wait Until Element Is Visible    (//button[normalize-space(text())='Choose File'])[2]
    Scroll And Click    (//button[normalize-space(text())='Choose File'])[2]
    Wait Until Element Is Visible    //button[@type='button' and normalize-space(text())='Ok, I understand & accept']
    ####Sleep    2s

# Step 3: Upload the file
    Choose File        //input[@type='file' and @id='upload']    ${signature}
    Scroll And Click    //button[normalize-space(text())='Ok']
    Scroll And Click    //button[@type='button' and contains(normalize-space(text()), 'Upload Signature')]
    Scroll And Click    //button[@type='button' and normalize-space(text())='Yes']
    Scroll And Click    //button[normalize-space(text())='OK']
    ####Sleep    2s