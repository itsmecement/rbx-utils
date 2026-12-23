--[[
       ___      _______  _______  _____
      /  /     / ___  / /  __  / / ___ \
     /  /___  / /__/ / /  __  / / /__/ /
    /______/ /______/ /__/ /_/ /______/ v1.2.0

    Made by Cement with <3
    Github: @itsmecement
]]

--!strict

--// Helpers
const echo = function(
	rank: ("print"|"warn"),
	...
)
	const output = `[{script.Name}] {...}`
	if rank == "print" then
		print(output)
	elseif rank == "warn" then
		warn(output)
	end
end

--// Main
return function(
	modules: { ModuleScript },
	method: string,
	timeout: number?,
	verbose: boolean?
)
	-- setup
	timeout = math.clamp(timeout or 5, 0.1, math.huge)
	const sessionId = Random.new():NextInteger(100000, 999999)

	if verbose then
		echo("print",
			`Loading modules... [id:{sessionId}]`
		)
	end

	local loaded: { ModuleScript } = {}
	local failed: { ModuleScript } = {}

	-- start
	for _, module in modules do
		-- filtering
		if module.Name == ".config" then continue end

		if verbose then
			echo("print",
				`Loading "{module.Name}"... ({module:GetFullName()})`
			)
		end

		const start = os.clock()
		local completed = false
		local success = false
		local errorMessage: string?

		task.spawn(function()
			-- catch require error
			const requireSuccess, required = pcall(require, module)
			if not requireSuccess then
				errorMessage = tostring(required)
				completed = true
				return
			end

			-- check return type
			if typeof(required) ~= "table" then
				errorMessage = `Module did not return a table`
				completed = true
				return
			end

			local callback = required[method]

			-- check method existence
			if typeof(callback) ~= "function" then
				errorMessage = `Method "{method}" not found`
				completed = true
				return
			end

			-- catch thread error
			local methodSuccess, methodError = pcall(callback, required)
			if not methodSuccess then
				errorMessage = tostring(methodError)
				completed = true
				return
			end

			success, completed = true, true
		end)

		-- timeout loop (total of require and method call)
		while not completed and os.clock() - start < timeout do
			task.wait()
		end

		const elapsed = string.format("%.3f", os.clock()-start)

		-- fail (timeout)
		if not completed then
			table.insert(failed, module)

			echo("warn",
				`Timed out loading "{module.Name}" after {timeout}s ({module:GetFullName()})`
			)

			continue
		end

		-- fail (error)
		if not success then
			table.insert(failed, module)

			echo("warn",
				`Failed loading "{module.Name}" after {elapsed}s: {errorMessage} ({module:GetFullName()})`
			)

			continue
		end

		-- success
		table.insert(loaded, module)
		if verbose then
			echo("print",
				`Successfully loaded "{module.Name}" in {elapsed}s ({module:GetFullName()})`
			)
		end
	end

	if verbose then
		echo("print",
			`Done! [id:{sessionId}]`
		)
	end

	return {
		loaded = loaded,
		failed = failed,
	}
end
