# app/services/github/token.rb
require "jwt"
require "openssl"

module Github
  class Token
    class << self
      def jwt
        payload = {
          iat: Time.now.to_i - 60,
          exp: Time.now.to_i + 10 * 60,
          iss: ENV.fetch("GITHUB_APP_ID")
        }
        JWT.encode(payload, private_key, "RS256")
      end

      def installation_access_token_for_org(org)
        app_client  = Octokit::Client.new(bearer_token: jwt)
        installation = app_client.find_organization_installation(org)
        token_resp   = app_client.create_app_installation_access_token(installation.id)
        token_resp[:token] || token_resp["token"]
      end

      private

      def private_key
        raw = ENV.fetch("GITHUB_APP_PRIVATE_KEY")
        # Handle both literal "\n" strings and actual newlines
        formatted = raw.include?("\\n") ? raw.gsub("\\n", "\n") : raw
        OpenSSL::PKey::RSA.new(formatted)
      end
    end
  end
end
