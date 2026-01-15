import pyautogui
import time

def Opendevtools():
    time.sleep(1)
    pyautogui.hotkey('ctrl', 'shift', 'i')
    time.sleep(2)

def Switch_to_network_tab():
     
     for _ in range(18):
        pyautogui.press('tab')
        time.sleep(0.01)

     for _ in range(3):
        pyautogui.hotkey('ctrl', ']')
        time.sleep(0.01)

        pyautogui.press('enter')
        time.sleep(0.5)


     for _ in range(17):
        pyautogui.press('tab')
        time.sleep(0.01)

     for _ in range(2):
        pyautogui.press('down')
        time.sleep(0.05)

     pyautogui.press('enter')
     time.sleep(0.5)

     for _ in range(3):
        pyautogui.press('tab')
        time.sleep(0.01)

     for _ in range(3):
        pyautogui.press('down')
        time.sleep(0.05)

     pyautogui.press('enter')
     time.sleep(0.5)

     for _ in range(4):
        pyautogui.press('down')
        time.sleep(0.05)

     for _ in range(4):
        pyautogui.hotkey('ctrl', 'right')
        time.sleep(0.05)

     pyautogui.hotkey('ctrl', 'shift', 'right')
     time.sleep(0.1)

     pyautogui.hotkey('ctrl', 'c')
     time.sleep(0.5)

def open_new_window_and_search_url():
     time.sleep(1)
     pyautogui.hotkey('ctrl', 't')  # open new browser window
     time.sleep(1)                  # wait for new window to open
     pyautogui.typewrite('https://ngrpstaging.nic.in/ngrp_api/testingteam#', interval=0.01)
     pyautogui.press('enter')       # press Enter to load the URL
     time.sleep(3)                  # wait for page to load

def open():
   
    time.sleep(1)
    pyautogui.hotkey('ctrl', 't')  # open new browser window
    time.sleep(1)                  # wait for new window to open
    pyautogui.typewrite('https://ngrpstaging.nic.in/ngrp_api/testingteam#/Get%20OTP(For%20Testing)/getEmailOTP_ngrp_api_testingteam_mobile__transactionID__get', interval=0.01)
    pyautogui.press('enter')       # press Enter to load the URL
    time.sleep(3)                  # wait for page to load


def paste():

    pyautogui.hotkey('ctrl','v')
    time.sleep(0.1)

    
def mobile():
    
    for _ in range(38):
        pyautogui.press('tab')
        time.sleep(0.1)

    for _ in range(8):
        pyautogui.press('down')
        time.sleep(0.5)

    # for _ in range(3):
    #     pyautogui.press('tab')
    #     time.sleep(0.05)

    for _ in range(1):
        pyautogui.press('enter')
        time.sleep(1)

    for _ in range(2):
        pyautogui.press('down')
        time.sleep(1)

    for _ in range(4):
        pyautogui.hotkey('ctrl', 'right')
        time.sleep(1)

    pyautogui.hotkey('ctrl', 'shift', 'right')
    time.sleep(0.1)

    pyautogui.hotkey('ctrl', 'c')
    time.sleep(0.5)
    

    for _ in range(13):
        pyautogui.press('tab')
        time.sleep(0.01)

    for _ in range(3):
        pyautogui.hotkey('ctrl', ']')
        time.sleep(0.01)

        pyautogui.press('enter')
        time.sleep(0.1)


    for _ in range(17):
        pyautogui.press('tab')
        time.sleep(0.01)

    for _ in range(2):
        pyautogui.press('down')
        time.sleep(0.05)

    pyautogui.press('enter')
    time.sleep(0.1)

    pyautogui.press('enter')
    time.sleep(0.1)

    for _ in range(3):
        pyautogui.press('tab')
        time.sleep(0.01)

    for _ in range(3):
        pyautogui.press('down')
        time.sleep(0.05)

    pyautogui.press('enter')
    time.sleep(0.5)

    for _ in range(5):
        pyautogui.press('down')
        time.sleep(0.05)

    for _ in range(4):
        pyautogui.hotkey('ctrl', 'right')
        time.sleep(0.05)

    pyautogui.hotkey('ctrl', 'shift', 'right')
    time.sleep(0.1)

    pyautogui.hotkey('ctrl', 'c')
    time.sleep(0.1)