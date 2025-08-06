-- Map F5 to compile & run C/C++/Python
vim.keymap.set("n", "<F5>", function()
    CompileAndRunCorCpporPythonorNodejs()
end, { noremap = true })

-- Map F6 to compile with -DD & run C/C++
vim.keymap.set("n", "<F6>", function()
    CompileAndDebugCorCpp()
end, { noremap = true })

function CompileAndRunCorCpporPythonorNodejs()
    local filename = vim.fn.expand("%")
    if vim.fn.filereadable(filename) == 1 then
        vim.cmd("w")  -- save file
        local cmd = ""
        if filename:match("%.c$") then
            cmd = "gcc -Wall " .. filename .. " -o a.out && ./a.out"
        elseif filename:match("%.cpp$") or filename:match("%.cc$") then
            cmd = "g++ -Wall -std=c++17 " .. filename .. " -o a.out && ./a.out"
        elseif filename:match("%.py$") then
            cmd = "python3 " .. filename
        elseif filename:match("%.js$") then
            cmd = "node " .. filename
        else
            print("Unsupported file type")
            return
        end
        vim.cmd("vs | terminal " .. cmd)
    else
        print("File does not exist")
    end
end

function CompileAndDebugCorCpp()
    local filename = vim.fn.expand("%")
    if vim.fn.filereadable(filename) == 1 then
        vim.cmd("w")  -- save file
        local cmd = ""
        if filename:match("%.c$") then
            cmd = "gcc -Wall -DD " .. filename .. " -o a.out && ./a.out"
        elseif filename:match("%.cpp$") or filename:match("%.cc$") then
            cmd = "g++ -Wall -std=c++17 -DD " .. filename .. " -o a.out && ./a.out"
        else
            print("Unsupported file type")
            return
        end
        vim.cmd("vs | terminal " .. cmd)
    else
        print("File does not exist")
    end
end
