# ta (formerly tim-agent): a coding agent for the terminal. The release tarball is installed
# with npm, which comes with Homebrew's node (also the runtime ta needs).
class Ta < Formula
  desc "Coding agent for the terminal: small requests, any provider, extensions"
  homepage "https://github.com/dev0psai/ta"
  url "https://github.com/dev0psai/ta/releases/download/v0.8.84/ta-0.8.84.tgz"
  sha256 "242ba32e0d95ee9f89da90cea3b4e7c51c86757a03746e6fa49246e8025f33cb"
  license "MIT"

  depends_on "node"

  def install
    # npm ships with node; install the tarball into this formula's own prefix. Homebrew unpacks the
    # tarball on its own, so hand npm the unpacked package directory (--install-links: copy it, not
    # symlink the temporary build dir; passing the staged .tgz fails: it is gone by then).
    system "npm", "install", "--prefix=#{libexec}", "--no-fund", "--no-audit", "--ignore-scripts", "--install-links", "#{buildpath}"
    # npm resolves the dependencies' ^ ranges afresh for a package dir; npm ci inside it follows
    # the shipped npm-shrinkwrap.json, so they are exactly the tree the release checked.
    # The npm package is "ta" (it was "tim-agent" before 0.8.81): take whichever npm installed.
    pkg = %w[ta tim-agent].map { |n| libexec/"node_modules"/n }.find { |d| (d/"package.json").exist? }
    odie "npm did not install the package" unless pkg
    cd(pkg) { system "npm", "ci", "--omit=dev", "--ignore-scripts", "--no-fund", "--no-audit" } if (pkg/"npm-shrinkwrap.json").exist?
    # ta 0.8.77-0.8.80 look for their own update at node_modules/tim-agent: point that name at the
    # package too, so /update from a tab on those versions finds the new keg.
    ln_s pkg.basename, libexec/"node_modules/tim-agent" unless (libexec/"node_modules/tim-agent").exist?
    cli = pkg/"dist/cli.js"
    chmod 0755, cli
    # One tiny launcher per command, on Homebrew's node. Same node flag as the CLI's own shebang
    # (a smaller young generation: less memory per tab).
    %w[ta tim-agent].each do |cmd|
      (bin/cmd).write <<~SH
        #!/bin/bash
        exec "#{Formula["node"].opt_bin}/node" --max-semi-space-size=1 "#{cli}" "$@"
      SH
      chmod 0755, bin/cmd
    end
  end

  test do
    # "ta X.Y.Z" since the rename (0.8.75), "tim-agent X.Y.Z" before.
    assert_match(/^(ta|tim-agent) #{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/tim-agent --version").strip)
    assert_match(/^(ta|tim-agent) #{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/ta --version").strip)
    assert_predicate bin/"ta", :executable?
  end
end
