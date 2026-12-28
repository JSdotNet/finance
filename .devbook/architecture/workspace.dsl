workspace "finance" {

    !identifiers hierarchical

    model {
        user = person "User" "Single user and owner of the finance records"
        dev = person "Developer" "The same person as the user, working on Finance"

        finance = softwareSystem "Finance" "Windows desktop application for personal finance, local-first" {
            app = container "Finance desktop application" "The one executable the user runs" ".NET MAUI Blazor Hybrid" {
                maui = component "Finance.App.Maui" "MAUI shell: opens the window, hosts WebView2, registers every module" ".NET MAUI"
                ui = component "Finance.App.Components" "Razor class library with every page and component, and no file access" "Razor"
                mcp = component "MCP server" "Offers importing and budgeting to an agent on the same PC, as tools" "Model Context Protocol"
                core = component "Finance.Core" "File unit of work that saves every changed file as one, and change notices" ".NET library"
                pipeline = component "JSdotNet.Handlers" "Tracing, validation, and errors around every handler" "NuGet package"
                validation = component "JSdotNet.Validation" "Checks a domain rule on a command or a form" "NuGet package"
                rules = component "JSdotNet.Domain" "Base types of the domain model, and named rules" "NuGet package"
                results = component "JSdotNet.Results" "The Result union every layer returns" "NuGet package"
                kernel = component "Finance.SharedKernel" "Money, the one value object the three modules share" ".NET library"
                personal = component "Finance.Personal" "The finance bounded context: months, subscriptions, loans, savings, investments, pension, and planning" ".NET library" {
                    tags "Core"
                }
                banking = component "Finance.Banking" "The banking bounded context: records bank lines as transactions and categorises them" ".NET library" {
                    tags "Supporting"
                }
                budgeting = component "Finance.Budgeting" "The budgeting bounded context: holds the yearly budget per cost category" ".NET library" {
                    tags "Supporting"
                }
                bunqadapter = component "bunq adapter" "Fetches bunq payments through bunq's API and turns them into bank lines" "Folder of Finance.Banking"
                csvadapter = component "RegioBank CSV adapter" "Reads a RegioBank CSV export and turns its rows into bank lines" "Folder of Finance.Banking"
                priceadapter = component "Crypto price adapter" "Fetches the prices of the crypto assets the user holds" "Folder of Finance.Personal"
                indexadapter = component "Price index adapter" "Fetches the consumer price index" "Folder of Finance.Personal"
                defaults = component "Finance.ServiceDefaults" "Adds OpenTelemetry and HTTP resilience" ".NET library"

                maui -> ui "Hosts and renders"
                maui -> core "Finishes an interrupted save through, then loads the records"
                maui -> defaults "References"
                core -> pipeline "Wraps every handler with"
                pipeline -> validation "Checks a command with"
                pipeline -> results "Returns"
                validation -> rules "Asks a rule of"
                rules -> results "Returns"
                ui -> validation "Shows a rule's error in a form with"
                personal -> rules "Derives its model from"
                banking -> rules "Derives its model from"
                budgeting -> rules "Derives its model from"
                ui -> personal "Sends commands and queries to"
                ui -> banking "Starts an import and files transactions through"
                ui -> budgeting "Sets and adjusts the budget through"
                mcp -> banking "Previews and runs an import through"
                mcp -> budgeting "Reads and adjusts the budget through"
                personal -> core "Runs its handlers and saves through"
                banking -> core "Runs its handlers and saves through"
                budgeting -> core "Runs its handlers and saves through"
                personal -> banking "ACL: reads cost categories, bank accounts, categorised transactions, and Payment Match"
                personal -> budgeting "ACL: reads the budget of a year"
                budgeting -> banking "ACL: reads cost categories"
                personal -> kernel "Shared Kernel: holds amounts as Money"
                banking -> kernel "Shared Kernel: holds amounts as Money"
                budgeting -> kernel "Shared Kernel: holds amounts as Money"
                bunqadapter -> banking "ACL: yields bunq payments as bank lines"
                csvadapter -> banking "ACL: yields CSV rows as bank lines"
                priceadapter -> personal "ACL: yields the price of each asset"
                indexadapter -> personal "ACL: yields index figures"
            }
            data = container "Data folder" "The JSON files that hold the records, in a folder under the user's OneDrive" "JSON files"
        }

        harness = softwareSystem "Development harness" "The projects and tools that exist only to build, run, and test Finance; nothing here ships" {
            apphost = container "Finance.AppHost" "Aspire entry point that starts Finance, its stand-ins, and the dashboard" "Aspire"
            dashboard = container "Aspire dashboard" "Shows Finance's logs and traces during development" "Aspire"
            standins = container "Source stand-ins" "The Finance.Harness projects, which answer like bunq, the crypto price service, and CBS from scripted cases" "ASP.NET Core"
            playwright = container "Finance.E2ETests" "End-to-end tests that drive the Windows application" "Playwright for .NET"
            c4generator = container "JSdotNet.Generators.C4" "Writes the lower levels of the C4 model from the code" ".NET tool"
            pipeline = container "CI/CD pipeline" "Checks every pull request and publishes each signed release" "GitHub Actions"
        }

        onedrive = softwareSystem "OneDrive" "Microsoft's file service and its Windows client, which backs up the data folder" "External"
        bunqapi = softwareSystem "bunq API" "bunq's public REST API, read with the person's own API key" "External"
        regiobank = softwareSystem "RegioBank" "The person's bank whose online banking exports transactions as a CSV file" "External"
        pricesapi = softwareSystem "Crypto price service" "A public price source for crypto assets" "External"
        cbsapi = softwareSystem "CBS open data" "Statistics Netherlands' public data, which publishes the consumer price index" "External"
        agent = softwareSystem "AI agent" "An agent the user runs on the same PC, such as Claude Code" "External"
        insights = softwareSystem "Application Insights" "Microsoft's telemetry service, used only after the user switches it on" "External"

        user -> finance "Keeps and reviews their finance records"
        user -> agent "Asks to import or to change the budget"
        user -> regiobank "Exports a CSV file of transactions"
        onedrive -> finance.data "Backs up" "OneDrive client"

        user -> finance.app.maui "Starts Finance"
        user -> finance.app.ui "Edits records"
        user -> finance.app.csvadapter "Picks a RegioBank CSV file"
        agent -> finance.app.mcp "Calls tools of" "MCP over HTTP on 127.0.0.1"
        finance.app.mcp -> user "Asks to confirm a change"
        finance.app.core -> finance.data "Reads and writes atomically" "Windows file APIs"
        finance.app.bunqadapter -> bunqapi "Fetches accounts and payments on the person's command" "HTTPS"
        finance.app.priceadapter -> pricesapi "Fetches prices of named assets" "HTTPS"
        finance.app.indexadapter -> cbsapi "Fetches index figures" "HTTPS"
        finance.app.defaults -> insights "Sends the fields on the allow-list, when switched on" "HTTPS"

        dev -> harness.apphost "Starts"
        dev -> harness.playwright "Runs"
        harness.apphost -> finance.app "Launches against a test data folder"
        harness.apphost -> harness.standins "Launches"
        harness.pipeline -> harness.playwright "Runs"
        harness.pipeline -> harness.c4generator "Checks the generated levels with"
        harness.c4generator -> harness.apphost "Reads the resources of"
        harness.playwright -> harness.apphost "Starts through Aspire's testing builder"
        finance.app -> harness.standins "Calls in place of the online sources" "HTTP"
        finance.app -> harness.dashboard "Sends logs and traces" "OTLP"
        harness.playwright -> finance.app "Drives the UI through data-testid selectors" "CDP"

        production = deploymentEnvironment "Production" {
            pc = deploymentNode "Windows PC" "The one PC that uses the data folder" "Windows" {
                app = containerInstance finance.app
                data = containerInstance finance.data
                client = infrastructureNode "OneDrive client" "Microsoft's sync client; Finance neither starts nor controls it" "OneDrive"
                installer = infrastructureNode "App Installer" "Windows' installer, which checks for a new version of Finance" "App Installer"
                client -> data "Backs up"
                installer -> app "Installs and updates"
            }
            cloud = deploymentNode "OneDrive" "Microsoft's cloud storage, in the user's own account" "Microsoft OneDrive" {
                store = infrastructureNode "OneDrive storage" "Holds the backup and its version history" "OneDrive"
            }
            github = deploymentNode "GitHub" "The public repository of Finance" "GitHub" {
                releases = infrastructureNode "GitHub Releases" "Holds each signed MSIX package and the App Installer file" "GitHub Releases"
            }
            pc.client -> cloud.store "Uploads"
            pc.installer -> github.releases "Checks and downloads" "HTTPS"
        }

        development = deploymentEnvironment "Development" {
            devpc = deploymentNode "Developer PC" "Runs everything; CI runs the same projects on a Windows runner" "Windows" {
                apphost = containerInstance harness.apphost
                dashboard = containerInstance harness.dashboard
                standins = containerInstance harness.standins
                app = containerInstance finance.app
                data = containerInstance finance.data "" "Test data folder outside OneDrive"
                playwright = containerInstance harness.playwright
            }
        }
    }

    views {
        systemContext finance business-context {
            title "System Context: Finance"
            include user agent onedrive bunqapi regiobank pricesapi cbsapi insights
            autolayout lr
        }

        component finance.app level-1 {
            title "Building Blocks: Finance desktop application"
            include user finance.app.maui finance.app.ui finance.app.mcp finance.app.personal finance.app.banking finance.app.budgeting finance.app.core finance.app.kernel finance.data
            autolayout tb
        }

        component finance.app building-blocks {
            title "Building blocks Finance takes whole"
            include finance.app.ui finance.app.personal finance.app.banking finance.app.budgeting finance.app.core finance.app.pipeline finance.app.validation finance.app.rules finance.app.results
            autolayout tb
        }

        component finance.app adapters {
            title "Adapters for the outside sources"
            include user finance.app.personal finance.app.banking finance.app.bunqadapter finance.app.csvadapter finance.app.priceadapter finance.app.indexadapter bunqapi pricesapi cbsapi
            autolayout lr
        }

        container harness development-harness {
            title "Development Harness"
            include harness.apphost harness.dashboard harness.standins harness.playwright harness.c4generator harness.pipeline finance.app
            autolayout lr
        }

        dynamic finance.app start-and-load "Start and Load" {
            title "Start and Load"
            user -> finance.app.maui "Starts Finance"
            finance.app.maui -> finance.app.ui "Asks the user to choose a folder, when none is configured"
            finance.app.maui -> finance.app.core "Finishes or discards an interrupted save, then loads all records"
            finance.app.core -> finance.data "Reads every JSON file"
            finance.app.maui -> finance.app.ui "Renders the records from memory"
            autolayout lr
        }

        dynamic finance.app save-a-change "Save a Change" {
            title "Save a Change"
            user -> finance.app.ui "Edits a record"
            finance.app.ui -> finance.app.personal "Sends one command once the edit settles"
            finance.app.personal -> finance.app.core "Saves the new state, unless a rule refused the change"
            finance.app.core -> finance.data "Writes temporary files and a commit marker, then replaces the originals"
            onedrive -> finance.data "Notices the changed files and uploads them in the background"
            autolayout lr
        }

        dynamic finance.app change-budget-through-agent "Change the Budget Through an Agent" {
            title "Change the Budget Through an Agent"
            user -> agent "Asks to change one monthly amount"
            agent -> finance.app.mcp "Calls the tool that adjusts an amount"
            finance.app.mcp -> user "Asks to confirm the change"
            finance.app.mcp -> finance.app.budgeting "Sends the command the screen would send"
            finance.app.budgeting -> finance.app.core "Saves the new budget"
            finance.app.core -> finance.data "Writes the budget file of that year"
            autolayout lr
        }

        dynamic finance.app fetch-online-source "Fetch from an Online Source" {
            title "Fetch from an Online Source"
            user -> finance.app.ui "Asks for current crypto prices"
            finance.app.ui -> finance.app.personal "Sends the refresh command"
            finance.app.priceadapter -> pricesapi "Fetches the prices, before any save is open"
            finance.app.priceadapter -> finance.app.personal "Yields the price of each asset"
            finance.app.personal -> finance.app.core "Saves the revalued holdings as one unit"
            finance.app.core -> finance.data "Writes the holdings file"
            autolayout lr
        }

        dynamic harness development-run "Development Run with Playwright" {
            title "Development Run with Playwright"
            dev -> harness.playwright "Runs the end-to-end tests, then reads results and captures"
            harness.playwright -> harness.apphost "Starts the AppHost"
            harness.apphost -> harness.standins "Launches"
            harness.apphost -> finance.app "Launches with a test data folder and a WebView2 debugging port"
            finance.app -> harness.dashboard "Sends logs and traces, when a developer starts the AppHost" "OTLP"
            harness.playwright -> finance.app "Connects to WebView2 and drives the UI by data-testid" "CDP"
            autolayout lr
        }

        deployment * "Production" production {
            title "Production"
            include *
            autolayout lr
        }

        deployment * "Development" development {
            title "Development"
            include *
            autolayout lr
        }
    }
}
