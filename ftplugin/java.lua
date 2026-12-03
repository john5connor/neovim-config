local jdtls = require("jdtls")

-- Outermost Maven/Gradle build (mvnw) wins over a module's own pom.xml, so a multi-module repo
-- is imported once; `.git` (a file in worktrees) is the fallback.
local root = vim.fs.root(0, { { "mvnw", "gradlew" }, ".git" })
if not root then
  return
end

-- Prefers the mise JDK (what mvnw builds with), falling back to the macOS-registered one.
local function jdk_home(version)
  local mise = vim.fn.expand("~/.local/share/mise/installs/java/corretto-" .. version)
  if vim.uv.fs_stat(mise .. "/bin/java") then
    return mise
  end
  local out = vim.fn.system({ "/usr/libexec/java_home", "-v", version })
  return vim.v.shell_error == 0 and vim.trim(out) or nil
end

local jdk25, jdk17 = jdk_home("25"), jdk_home("17")
local mason = vim.fn.stdpath("data") .. "/mason"

-- One index per root path: worktrees never share (and corrupt) each other's workspace.
local workspace = vim.fn.expand("~/.cache/jdtls/workspace/")
  .. vim.fs.basename(root) .. "-" .. vim.fn.sha256(root):sub(1, 8)

local runtimes = {}
if jdk17 then table.insert(runtimes, { name = "JavaSE-17", path = jdk17 }) end
if jdk25 then table.insert(runtimes, { name = "JavaSE-25", path = jdk25, default = true }) end

local settings = {
  java = {
    configuration = { runtimes = runtimes, updateBuildConfiguration = "interactive" },
    -- Keep .project/.classpath/.settings out of the worktree. jdtls's own default is to write them.
    import = { generatesMetadataFilesAtProjectRoot = false },
    -- JDK and library indexes are reused across worktrees (~/.cache/.jdt/index).
    sharedIndexes = { enabled = "on" },
    eclipse = { downloadSources = true },
    maven = { downloadSources = true },
    references = { includeDecompiledSources = true },
    signatureHelp = { enabled = true },
    completion = {
      favoriteStaticMembers = {
        "org.junit.jupiter.api.Assertions.*",
        "org.assertj.core.api.Assertions.*",
        "org.mockito.Mockito.*",
        "org.mockito.ArgumentMatchers.*",
        "org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*",
        "org.springframework.test.web.servlet.result.MockMvcResultMatchers.*",
      },
      filteredTypes = { "com.sun.*", "java.awt.*", "jdk.*", "sun.*" },
      guessMethodArguments = "insertBestGuessedArguments",
    },
  },
}

jdtls.start_or_attach({
  name = "jdtls",
  root_dir = root,
  cmd = {
    mason .. "/bin/jdtls",
    "--java-executable=" .. (jdk25 and (jdk25 .. "/bin/java") or "java"),
    "--jvm-arg=-Xmx2g",
    -- Read at server boot, before client settings arrive; the setting alone is not enough.
    "--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false",
    "--jvm-arg=-javaagent:" .. mason .. "/share/jdtls/lombok.jar",
    "-data", workspace,
  },
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
  -- Settings must also go in init_options: the Maven import starts before didChangeConfiguration arrives.
  init_options = {
    extendedClientCapabilities = jdtls.extendedClientCapabilities,
    settings = settings,
  },
  settings = settings,
})
