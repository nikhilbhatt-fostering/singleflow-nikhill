package main

import (
	"encoding/csv"
	"fmt"
	"log"
	"os"
	"strings"
)

// var numRows = 21240 // Number of test cases to be generatedd
var numRows = 1000000000 // Number of test cases to be generatedd

func main() {
	emailRows, combRows, out := helperFuncForOpeningFiles()
	defer out.Close()
	staticCodeBlockForTestSUITES(out)
	dynamicCombinationEXTRACTION(emailRows, combRows, out)
}

func helperFuncForOpeningFiles() ([][]string, [][]string, *os.File) {
	emailFile, err := os.Open("resourcesForDataDrivenTesting/emailPass.csv")
	if err != nil {
		log.Fatalf("failed to open emailPass.csv: %v", err)
	}
	defer emailFile.Close()

	combFile, err := os.Open("resourcesForDataDrivenTesting/combinations.csv")
	if err != nil {
		log.Fatalf("failed to open combinations.csv: %v", err)
	}
	defer combFile.Close()

	emailReader := csv.NewReader(emailFile)
	combReader := csv.NewReader(combFile)

	emailRows, err := emailReader.ReadAll()
	if err != nil {
		log.Fatalf("failed to read emailPass.csv: %v", err)
	}

	combRows, err := combReader.ReadAll()
	if err != nil {
		log.Fatalf("failed to read combinations.csv: %v", err)
	}

	out, err := os.Create("Master.robot")
	if err != nil {
		log.Fatalf("failed to create Master.robot: %v", err)
	}

	return emailRows, combRows, out
}

func staticCodeBlockForTestSUITES(out *os.File) {
	fmt.Fprintln(out, "*** Settings ***")
	fmt.Fprintln(out, "Library    SeleniumLibrary")
	fmt.Fprintln(out, "Resource    helperFunctions/02_Login_Fill_Urn_Caf.robot")
	fmt.Fprintln(out, "Resource    helperFunctions/04_Apply_Exam.robot")
	fmt.Fprintln(out, "")
	fmt.Fprintln(out, "*** Test Cases ***")
}

func dynamicCombinationEXTRACTION(emailRows, combRows [][]string, out *os.File) {
	emailDataRows := emailRows[1:]
	combDataRows := combRows[1:]

	limit := numRows
	if len(combDataRows) < numRows {
		limit = len(combDataRows)
	}

	for i := 0; i < limit; i++ {
		comb := combDataRows[i]

		if len(comb) < 9 {
			log.Printf("Skipping row %d in combinations.csv (not enough columns): %#v", i+1, comb)
			continue
		}

		email := emailDataRows[i%len(emailDataRows)]
		if len(email) < 3 {
			log.Printf("Skipping row %d in emailPass.csv (not enough columns): %#v", (i%len(emailDataRows))+1, email)
			continue
		}

		Gender := strings.TrimSpace(comb[1])
		maxRelaxationAge := strings.TrimSpace(comb[2])
		socialCategory := strings.TrimSpace(comb[3])
		relaxationCriteria := strings.TrimSpace(comb[4])
		disabilityStatus := strings.TrimSpace(comb[5])
		Nationality := strings.TrimSpace(comb[6])
		degreeName := strings.TrimSpace(comb[7])
		position := strings.TrimSpace(comb[8])
		fees := strings.TrimSpace(comb[9])

		// if parts := strings.SplitN(comb[3], "+", 2); len(parts) == 2 {
		// 	socialCategory = strings.TrimSpace(parts[0])
		// 	prevEmp = strings.TrimSpace(parts[1])
		// }

		fmt.Fprintf(out, "\nTesting Combination %s\n", comb[0])
		fmt.Fprintf(out, "    ${login-email-id}=    Set Variable    %s\n", email[0])
		fmt.Fprintf(out, "    ${login-password}=    Set Variable    %s\n\n", email[1])

		fmt.Fprintf(out, "    Login UPSC    ${login-email-id}    ${login-password}\n")
		fmt.Fprintf(out, "    Fill URN Form    %s    %s\n",
			Gender, maxRelaxationAge)
		fmt.Fprintf(out, "    Fill CA Form    %s    %s    %s\n",
			Nationality, socialCategory, disabilityStatus)
		fmt.Fprintf(out, "    Apply Exam    %s 	 %s    %s    %s    %s\n",
			degreeName, position, fees, socialCategory, relaxationCriteria)
		fmt.Fprintf(out, "    Generate Report\n")
	}
}
