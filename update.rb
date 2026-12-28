require "digest"

version = ARGV.fetch(0)
abort "Invalid version" unless version.match?(/\A\d+\.\d+\.\d+\z/)
path = "Formula/geared-cli.rb"
checksums = File.readlines("checksums.txt", chomp: true)
formula = File.read(path).sub(/^  version ".*"$/, %(  version "#{version}"))
archives = []
formula.gsub!(%r{(url "[^"]+/(geared-[\w-]+\.tar\.gz)"\n +sha256 ")[0-9a-f]{64}"}) do
  prefix, name = $1, $2
  hash = Digest::SHA256.file(name).hexdigest
  abort "Unverified archive #{name}" unless checksums.include?("#{hash}  #{name}")
  archives << name
  %(#{prefix}#{hash}")
end
abort "Expected four targets" unless archives.uniq.size == 4
File.write(path, formula)
