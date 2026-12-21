--[[
       ___      _______  _______  _____
      /  /     / ___  / /  __  / / ___ \
     /  /___  / /__/ / /  __  / / /__/ /
    /______/ /______/ /__/ /_/ /______/ v1.0.0

    Made by Cement with <3
    Github: @itsmecement

    -----------------------------------------------------------------------------------------------

    How to use:
        - require(path.to.Load) and use Load(modules:{ModuleScript}, method:string, verbose:boolean)

    Example Code:
    ```luau
        local Load = require "@game/ReplicatedStorage/Packages/Load"

        local init = Load(
            workspace.Folder:GetChildren()::{ModuleScript},
            "init",
            true
        )
        local start = Load(
            init.loaded,
            "start",
            true
        )
        print("Start Results:", {
            Loaded = #start.loaded,
            Failed = #init.failed+#start.failed
        })
    ```

    Notes:
        - Timed out modules will still continue their threads in the background.
          There is no way to kill a require() thread in Luau. (12-19-2026)
]]

--!strict

--// Consraints
const SETTINGS = {
    timeout = 4,
    ignoredExtensions = {
        ".bak",
        ".config",
    },
}
const echo = function(
    rank: ("print"|"warn")?,
    ...
)
    rank = rank or "print"

    if rank == "print" then
        print(`[${script.Name}]`, ...)
    elseif rank == "warn" then
        warn(`[${script.Name}]`, ...)
    end
end

--// Main
return function(
    modules: { ModuleScript },
    method: string,
    verbose: boolean?
)
    local sessionId = Random.new():NextInteger(100000, 999999)

    if verbose then
        echo("print",
            `Loading modules... [id:${sessionId}]`
        )
    end

    local loaded: { ModuleScript } = {}
    local failed: { ModuleScript } = {}

    for _, module in modules do

        -- filter name extensions
        local isIgnored = false
        for _, extension in SETTINGS.ignoredExtensions do
            if module.Name:sub(-#extension) == extension then
                isIgnored = true
                break
            end
        end
        if isIgnored then continue end

        const start = os.clock()
        local completed = false
        local success = false
        local errorMessage: string?

        task.spawn(function()
            local requireSuccess, required = pcall(require, module)
            if not requireSuccess then
                errorMessage = tostring(required)
                completed = true
                return
            end

            -- return existence check
            if typeof(required) ~= "table" then
                errorMessage = "Module did not return a table"
                completed = true
                return
            end

            local callback = required[method]

            -- method existence check
            if typeof(callback) ~= "function" then
                errorMessage = `Method "${method}" not found`
                completed = true
                return
            end

            -- catch thread err
            local methodSuccess, methodError = pcall(callback, required)
            if not methodSuccess then
                errorMessage = tostring(methodError)
                completed = true
                return
            end

            success, completed = true, true
        end)

        -- time out (total of require and method call)
        while not completed and os.clock() - start < SETTINGS.timeout do
            task.wait()
        end

        -- results
        const formattedTime = string.format("%.3f", os.clock()-start)

        if not completed then
            table.insert(failed, module)

            echo("warn",
                `Timeout "${module:GetFullName()}" (>${SETTINGS.timeout}s)`
            )

            continue
        end
        if not success then
            table.insert(failed, module)

            echo("warn",
                `Failed "${module:GetFullName()}" (${formattedTime}s):\n> ${errorMessage} <`
            )

            continue
        end

        table.insert(loaded, module)
        if verbose then
            echo("print",
                `Loaded "${module:GetFullName()}" in ${formattedTime}s`
            )
        end
    end

    if verbose then
        echo("print",
            `Done! [id:${sessionId}]`
        )
    end

    return {
        loaded = loaded,
        failed = failed,
    }
end
