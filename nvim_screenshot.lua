return {
    {
        "lopesivan/nvim-screenshot",
        cmd    = {
            "Screenshot",
            "ScreenshotBuild"
        },

        build  = "make",

        opts   = {
            save_dir     = "/workspace/obs/screenshot",
            window_title = "nvim",
            notify       = true,
            lib_path     = nil, -- nil = busca automática
            delay_ms     = 120,
        },

        config = function(_, opts)
            require("nvim-screenshot").setup(opts)
        end,
    },
}
