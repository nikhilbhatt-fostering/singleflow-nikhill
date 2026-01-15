*** Settings ***
Library    SeleniumLibrary
Resource    helperFunctions/02_Login_Fill_Urn_Caf.robot
Resource    helperFunctions/04_Apply_Exam.robot

*** Test Cases ***

# Testing Combination 1
#     ${login-email-id}=    Set Variable    nikubhatt111@gmail.com
#     ${login-password}=    Set Variable    Testpass@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Sleep    30s 
#       ${ok_present}=    Run Keyword And Return Status
# ...    Wait Until Element Is Visible    xpath=//button[normalize-space()='OK']    3s

#       IF    ${ok_present}
#          Scroll And Click    xpath=//button[normalize-space()='OK']
#       END
#     # Fill URN Form    M    33
#     # Fill CA Form    Indian    Unreserved    No
#     Apply Exam    Civil Engineering 	 Central Engineering Service    1    Unreserved    Defence Services Personnel (Disabled)
#     Generate Report





Testing Combination 1
    ${login-email-id}=    Set Variable    soaptest1509005829@knatesting.com
    ${login-password}=    Set Variable    Upsc@123

    Login UPSC    ${login-email-id}    ${login-password}
    Sleep    30s 
      ${ok_present}=    Run Keyword And Return Status
...    Wait Until Element Is Visible    xpath=//button[normalize-space()='OK']    3s

      IF    ${ok_present}
         Scroll And Click    xpath=//button[normalize-space()='OK']
      END
    # Fill URN Form    M    33
    # Fill CA Form    Indian    Unreserved    No
    Apply Exam    Civil Engineering 	 Central Engineering Service    1    Unreserved    Defence Services Personnel (Disabled)
    Generate Report

# Testing Combination 2
#     ${login-email-id}=    Set Variable    soaptest1509010107@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    M    35
#     Fill CA Form    Indian    OBC(CL)    No
#     Apply Exam    Mechanical Engineering 	 AEE in GSI Engineering Service Gr ‘A’    1    OBC(CL)    Departmental Candidate
#     Generate Report

# Testing Combination 3
#     ${login-email-id}=    Set Variable    soaptest1509010228@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    M    38
#     Fill CA Form    Indian    OBC(NCL)    No
#     Apply Exam    Electronics And Telecommunication Engineering 	 Indian Naval Armament Service (Electronics and Telecom Engineering Posts)    1    OBC(NCL)    ECO/SSCO
#     Generate Report

# Testing Combination 4
#     ${login-email-id}=    Set Variable    soaptest1509010606@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    M    35
#     Fill CA Form    Indian    EWS    No
#     Apply Exam    Electrical Engineering 	 Indian Defence Service of Engineers    1    EWS    Ex-Servicemen
#     Generate Report

# Testing Combination 5
#     ${login-email-id}=    Set Variable    soaptest1509010917@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    M    38
#     Fill CA Form    Indian    SC    No
#     Apply Exam    Civil Engineering 	 Indian Railway Management Service (Civil)    0    SC    Defence Services Personnel (Disabled)
#     Generate Report

# Testing Combination 6
#     ${login-email-id}=    Set Variable    soaptest1509011052@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    M    35
#     Fill CA Form    Indian    ST    No
#     Apply Exam    Mechanical Engineering 	 Indian Skill Development Service    0    ST    None
#     Generate Report

# Testing Combination 7
#     ${login-email-id}=    Set Variable    soaptest1509011209@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    33
#     Fill CA Form    Indian    Unreserved    No
#     Apply Exam    Civil Engineering 	 Central Engineering Service    0    Unreserved    Defence Services Personnel (Disabled)
#     Generate Report

# Testing Combination 8
#     ${login-email-id}=    Set Variable    soaptest1509011738@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    35
#     Fill CA Form    Indian    OBC(CL)    No
#     Apply Exam    Mechanical Engineering 	 AEE in GSI Engineering Service Gr ‘A’    0    OBC(CL)    Departmental Candidate
#     Generate Report

# Testing Combination 9
#     ${login-email-id}=    Set Variable    soaptest1509013540@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    38
#     Fill CA Form    Indian    OBC(NCL)    No
#     Apply Exam    Electronics And Telecommunication Engineering 	 Indian Naval Armament Service (Electronics and Telecom Engineering Posts)    0    OBC(NCL)    ECO/SSCO
#     Generate Report

# Testing Combination 10
#     ${login-email-id}=    Set Variable    soaptest1509013657@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    38
#     Fill CA Form    Indian    SC    No
#     Apply Exam    Civil Engineering 	 Indian Railway Management Service (Civil)    0    SC    Defence Services Personnel (Disabled)
#     Generate Report

# Testing Combination 11
#     ${login-email-id}=    Set Variable    soaptest1509013813@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    35
#     Fill CA Form    Indian    ST    No
#     Apply Exam    Mechanical Engineering 	 Indian Skill Development Service    0    ST    None
#     Generate Report

# Testing Combination 12
#     ${login-email-id}=    Set Variable    soaptest1509015118@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    F    35
#     Fill CA Form    Indian    EWS    No
#     Apply Exam    Electrical Engineering 	 Indian Defence Service of Engineers    0    EWS    Ex-Servicemen
#     Generate Report

# Testing Combination 13
#     ${login-email-id}=    Set Variable    soaptest1509015438@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    33
#     Fill CA Form    Indian    Unreserved    No
#     Apply Exam    Civil Engineering 	 Central Engineering Service    1    Unreserved    Defence Services Personnel (Disabled)
#     Generate Report

# Testing Combination 14
#     ${login-email-id}=    Set Variable    soaptest1509015701@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    35
#     Fill CA Form    Indian    OBC(CL)    No
#     Apply Exam    Mechanical Engineering 	 AEE in GSI Engineering Service Gr ‘A’    1    OBC(CL)    Departmental Candidate
#     Generate Report

# Testing Combination 15
#     ${login-email-id}=    Set Variable    soaptest1509015941@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    38
#     Fill CA Form    Indian    OBC(NCL)    No
#     Apply Exam    Electronics And Telecommunication Engineering 	 Indian Naval Armament Service (Electronics and Telecom Engineering Posts)    1    OBC(NCL)    ECO/SSCO
#     Generate Report

# Testing Combination 16
#     ${login-email-id}=    Set Variable    soaptest1509020427@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    38
#     Fill CA Form    Indian    SC    No
#     Apply Exam    Civil Engineering 	 Indian Railway Management Service (Civil)    0    SC    Defence Services Personnel (Disabled)
#     Generate Report

# Testing Combination 17
#     ${login-email-id}=    Set Variable    soaptest1509020800@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    35
#     Fill CA Form    Indian    ST    No
#     Apply Exam    Mechanical Engineering 	 Indian Skill Development Service    0    ST    None
#     Generate Report

# Testing Combination 18
#     ${login-email-id}=    Set Variable    soaptest1509020916@knatesting.com
#     ${login-password}=    Set Variable    Upsc@123

#     Login UPSC    ${login-email-id}    ${login-password}
#     Fill URN Form    T    35
#     Fill CA Form    Indian    EWS    No
#     Apply Exam    Electrical Engineering 	 Indian Defence Service of Engineers    1    EWS    Ex-Servicemen
#     Generate Report
