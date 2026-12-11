return {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    main = "ibl",
    ---@module "ibl"
    ---@type ibl.config
    opts = {
        scope = {
            include = {
                node_type = {
                    systemverilog = {
                        "loop_generate_construct",
                        "loop_statement",
                        "conditional_statement",
                        "case_item",
                        "function_declaration",
                        "always_construct",
                        "module_declaration",
                    },
                },
            },
        },
    },
}
