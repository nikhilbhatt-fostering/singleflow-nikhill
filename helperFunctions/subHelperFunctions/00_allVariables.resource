*** Settings ***

Library    SeleniumLibrary
Library    Dialogs
Library    OperatingSystem
Resource    ../../resourcesForDataDrivenTesting/files4Upload/Registration.resource

*** Variables ***
${url}           https://ngrpstaging.nic.in
${id}            upscnic2025@upscnic.in    #nicupsc2025@nic.in          
${lopass}          nic_2026_upsc@#$    #9999988888           
${browser}    chrome

${deleteExamAPI}    curl -X 'POST'   'https://ngrpstaging.nic.in/ngrp_api/testingteam/GeoDeleteExamData251865919253'   -H 'accept: application/json'   -d ''
${view}=        (//button[contains(@class, 'btn-view') and contains(text(), 'View') and .//img[contains(@src, 'exam_eye.svg')]])[1]
${FILE_PATH}    ${basePath}/files4Upload/merged_itr.pdf
${ageRelaxationCertificate}    ${basePathforfiles}/age_relaxation_certificate.pdf
${graduationcertificate}    ${basePathforfiles}/degree_certificate.pdf   
${bachelor_certificate}     ${basePathforfiles}/bachelor_certificate.pdf
${castecertificate}     ${basePath}/caste_certificate.pdf
${disabilitycertificate}     ${basePath}/disability_certificate.pdf
${photo}            ${basePathforfiles}/photo.jpg
${signature}           ${basePathforfiles}/signature.jpg
${CAPTCHA_FIELD}          xpath=//input[@type='text' and @maxlength='5'][1]

# ${DOB}                  20/01/1998                  ####yaha DOB change karke check kr sakte hai
# ${GENDER1}               Male                        ###Yaha gender change karke check test kar sakte h
${GENDER_DROPDOWN}          //ng-select[@formcontrolname='gender']
${CONFIRM_GENDER_DROPDOWN}  //ng-select[@formcontrolname='confirmGender']

${select_aadhar_status}            (//input[@type='text'])[1]
${i_do_not}                        //span[text()=' I do not want to proceed with Aadhaar verification ']
${next_button}                    //button[text()='Next ']
${identity_card}                    //ng-select[@formcontrolname='cardTypeId']//input[@aria-autocomplete='list']
${card_no}                            //input[@formcontrolname='CardNo']
${issue_date}                        //input[@formcontrolname='sIssuedOn']

${upload_photo_id}                       //button[@type='button' and contains(text(), 'Upload Photo ID Card')]
${choose_file}                        //button[@type='button' and contains(@class, 'form-control-file') and contains(@class, 'btnCustom')]
${i_understand}                        //button[@type='button' and contains(@class, 'btn-primary') and contains(@class, 'understandbtn') and normalize-space()='Ok, I understand & accept']
${next_review}                        //button[@type='submit' and contains(text(), 'Next & Review')]

${review_button}                        //li[contains(@class, 'active')]//p[text()='Review']
${submit_aadhar}                        //button[text()='Submit']
${final_yes}                            //button[text()='Yes']

#Preview URN
${preview_urn}            //a[.//span[text()='Preview Universal Registration']]
${lock_submit}            //button[normalize-space(text())='Lock & Submit']
${yes_preview_urn}        //button[text()='Yes']
${yes_proceed}            //button[normalize-space(text())='Yes, proceed']
${success}                //h2[@id='swal2-title' and normalize-space(text())='Success']
${reg_successful}        //div[@id='swal2-html-container' and contains(text(), 'Your Universal Registration')]
${ok_preview}                    //button[text()='ok']


${id_path}                    //input[@name='email']
${pass_path}                //input[@name='mobile']
${login_button}            //span[@class="login" and text()="Login"]
${email_pass}                //button[@id="nz-tabs-0-tab-2" and text()="Email & Password"]

${email_input}                //input[@placeholder="Enter Registered Email ID"]
${pass_input}                //input[@placeholder="Enter Password"]
${captcha_warning}            //div[contains(@class, "swal2-popup") and contains(@class, "swal2-show")]
${identity_profile}                //a[.//span[contains(text(), "Identity Profile")]]
${proceed_univ_reg}                //a[./li[normalize-space(text())="Proceed for Universal Registration"]]
${first_name}                        //input[@formcontrolname="first_name" and @placeholder="Enter First Name"]
${middle_name}                        //input[@formcontrolname="middle_name" and @placeholder="Enter Middle Name"]
${last_name}                           //input[@formcontrolname="last_name" and @placeholder="Enter Last Name"]
${confirm_f_name}                        //input[@placeholder="Enter Confirm First Name"]
${confirm_m_name}                        //input[@placeholder="Enter Confirm Middle Name"]
${confirm_l_name}                        //input[@placeholder="Enter Confirm Last Name"]
${yes_radio_button}                        //input[@type="radio" and @formcontrolname="isSameAsCurrent"]
${gender}                              //input[@aria-autocomplete="list"]
${male}                                //span[text()=" Male "]

${confirm_gender}                    //ng-select[@formcontrolname="confirmGender"]
${confirm_male}                       (//div[@role="option" and contains(@class, "ng-option")])[1]

${dob_path}                                //input[@formcontrolname="dateofBirth"]
${confirm_dob}                        //input[@formcontrolname="confirmDateofBirth"]
${father_name}                        //input[@formcontrolname="fatherName" and @placeholder="Father full name"]
${confirm_father_name}                //input[@formcontrolname="confirmFatherName" and @placeholder="Father full name"]
${mother_name}                        //input[@formcontrolname="motherName" and @placeholder="Mother Name"]
${confirm_mother_name}                //input[@formcontrolname="confirmMotherName" and @placeholder="Mother full name"]
${guardian_name}                        //input[@formcontrolname="Guardian_name"]
${confirm_guardian_name}                //input[@formcontrolname="Conf_Guardian_name"]
# ${next_button}                            //button[@type='submit' and contains(text(), 'Next')]

${submit_button}                            //button[text()='Submit']
${pop_up_yes}                                //button[contains(@class, 'swal2-confirm') and text()='Yes']
${pop_up_ok}                                //button[contains(@class, 'swal2-confirm') and text()='OK']


${upload_certificate}                   //button[normalize-space(text())='Upload Certificate']
${certificateFile}                        ${basePathforfiles}/board_certificate.pdf
${idcard}                                ${basePathforfiles}/id_card.jpg

#matriculation
${india_radio_button}                    xpath=//input[@type='radio' and @formcontrolname='country']
@{GRADE}    CGPA/ Scale 10    GPA (Grade Point Average)/ Scale 4    Percentage(%) Marks