local Logger = {}

-- Print a standard log message
function Logger.log(msg)
    print("[Phonk Chess] "..msg)
end

-- Print an error message
function Logger.error(msg)
    warn("[Phonk Chess] "..msg)
end

return Logger