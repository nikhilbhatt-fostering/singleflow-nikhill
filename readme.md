## Directory Structure
```
├── masterGenerator.go          ----> Generates 'Master.robot' using the 'combinations.csv'
├── Master.robot                ----> Calls Keywords containing the If-Else conditions
│
├── resourcesForDataDrivenTesting/
│   ├── combinations.csv
│   ├── dummyNames.csv
│   └── emailPass.csv
│
├── helperFunctions/            ----> Contains If-Else Conditions, is called by 'Master.robot'
│   ├── 01_Bulk_Acc_Registration.robot
│   ├── 02_Login_Fill_Urn_Caf.robot
│   ├── 04_Apply_Exam.robot
│   └── subHelperFunctions/     ----> Internal Code Being Called During If-Else 
│       ├── 00_allVariables.resource
│       ├── 02_basicHelperFunctions.resource
│       ├── 03_urnFilling.resource
│       ├── 04.01_personalParentsProfileHelpersFunctions.resource
│       ├── 04.02_socialCategoryHelpersFunctions.resource
│       ├── 04.03_disabilityHelpersFunctions.resource
│       └── 04_CafBasicFilling.resource
|
└── files4Upload
    ├── age_relaxation_certificate.pdf
    ├── bachelor_certificate.pdf
    ├── bachelor_marksheet.pdf
    ├── board_certificate.pdf
    ├── caste_certificate.pdf
    ├── devtool.py
    ├── disability_certificate.pdf
    ├── form.robot
    ├── id_card.jpg
    ├── photo.jpg
    ├── post_graduate.pdf
    ├── pw_recommendation.pdf
    ├── Registration.resource
    ├── signature.jpg
    └── solve_captcha.py
```