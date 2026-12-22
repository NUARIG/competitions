# fixes Selenium::WebDriver::Error::InvalidArgumentError: invalid argument: * is not a valid URL
module ChromeResetWithoutWildcard
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
    return unless params[:storageTypes].include?("local_storage")

    super(cmd, { origin: session.server.base_url, storageTypes: "local_storage" })
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetWithoutWildcard)
