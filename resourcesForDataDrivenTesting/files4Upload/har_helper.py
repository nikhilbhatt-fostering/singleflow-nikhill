######### Hi Anuj!!! thanks again for this :]

######## Not sure if i need to explain these imports to you?
from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
# seleniumwire webdriver = extension of Selenium WebDriver with request/response capturing
from seleniumwire import webdriver
# how to store har data in proper json?????? import json lib!!
import json

# active browser driver, will make use of tis layetr
_driver = None

# understand decorators in python pls
@keyword("Open Browser With Har") # name of the keyword

def open_browser_with_har(url, headless=True, alias="har_chrome"): 
# def open_browser_with_har(url, headless=False, alias="har_chrome"): ######### actually bad idea to hardcode headless, will remove this
    """Open Chrome with HAR capture enabled and fully register with SeleniumLibrary."""
    global _driver 

    # seleniun Wire has to be configured first to HAR capture
    options = {
        'enable_har': True,       # enable HAR recording (your f12 > network tab also have this, check the round top left button there)
        'capture_headers': True,  # self explanatory
        'capture_content': True   # self explanatory
    }

    # like we put in configs for selenium wire which is reppsonible for tracking har recordings
    chrome_options = webdriver.ChromeOptions()
    # Convert `headless` to string and check if it is truthy
    if str(headless).lower() in ["true", "1", "yes"]:
    # if str(headless).lower() in ["false", "1", "yes"]:
        chrome_options.add_argument("--headless=new")  # selfexplantry
        chrome_options.add_argument("--disable-gpu")   # self explantory
        chrome_options.add_argument("--no-sandbox")    # self explantory
        # chrome_options.add_argument("--ignore-certificate-errors")
        # chrome_options.add_argument("--ignore-ssl-errors")

    # starting driver ----------- i will explain further in class
    _driver = webdriver.Chrome(
        options=chrome_options,
        seleniumwire_options=options
    )
    _driver.get(url)

    sl = BuiltIn().get_library_instance("SeleniumLibrary")

    sl._drivers.register(_driver, alias=alias)
    sl._drivers.switch(alias)

    BuiltIn().log(f"[HAR] Registered HAR-enabled Chrome (alias={alias}, session_id={_driver.session_id})", "INFO")


@keyword("Save Har")
def save_har(file_path):
    if _driver is None:
        raise RuntimeError("Browser not open")

    har_data = _driver.har
    if isinstance(har_data, str):
        har_data = json.loads(har_data)

    with open(file_path, "w") as f:
        json.dump(har_data, f, indent=2)

    BuiltIn().log(f"[HAR] Saved HAR file → {file_path}", "INFO")


@keyword("Close Har Browser")
def close_browser():
    global _driver
    if _driver:
        _driver.quit()
        _driver = None