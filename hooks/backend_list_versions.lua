-- hooks/backend_list_versions.lua
-- Hack: skip the Homebrew API fetch and always return "latest".
-- The upstream version downloads /api/formula.json (~29 MB) on every
-- mise hook-env, which adds ~500ms per shell prompt because mise's
-- fetch_remote_versions_cache does not wrap BackendListVersions for
-- custom backend plugins. We don't pin to versioned formulae siblings
-- (python@3.11 etc.), so existence-checking via the bulk API is pure
-- overhead for our use case.

function PLUGIN:BackendListVersions(ctx)
    local tool = ctx.tool

    if not tool or tool == "" then
        error("Tool name cannot be empty")
    end

    return { versions = { "latest" } }
end
