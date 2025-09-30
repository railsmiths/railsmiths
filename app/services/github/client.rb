# app/services/github/client.rb
module Github
  class Client
    def self.for_org(org = ENV.fetch("GITHUB_ORG"))
      Octokit::Client.new(access_token: Github::Token.installation_access_token_for_org(org))
    end
  end
end
