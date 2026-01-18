class ActivityAnalyzer
  class << self
    def call(window_description:, screenshot_base64: nil)
      messages = build_messages(window_description, screenshot_base64)
  
        response = client.chat.completions.create(
          messages: messages,
          model: screenshot_base64 ? "gpt-4-vision-preview" : "gpt-4o",
          max_tokens: 50,
          temperature: 0.3
        )
        
        response.choices[0].message.content&.strip

    end

    def client
      @client ||= OpenAI::Client.new(api_key: Rails.application.credentials.openai_api_key)
    end

    def build_messages(window_description, screenshot_base64)
      content = [
        {
          type: "text",
          text: build_prompt(window_description)
        }
      ]

      if screenshot_base64
        content << {
          type: "image_url",
          image_url: {
            url: "data:image/png;base64,#{screenshot_base64}"
          }
        }
      end

      [
        {
          role: "system",
          content: "You are an expert at analyzing computer usage patterns. Generate precise, one-sentence descriptions of user activities based on open windows and applications."
        },
        {
          role: "user",
          content: content
        }
      ]
    end

    def build_prompt(window_description)
      <<~PROMPT
        Analyze the following list of open windows and applications to determine what the user is currently doing.#{' '}

        Windows/Applications:
        #{window_description}

        Generate a precise, one-sentence description of the user's primary activity. Follow these patterns:
        - For social media: "Browsing [platform]", "Scrolling [platform] feed/reels"
        - For games: "Playing [game name]"
        - For coding: "Programming in [language/framework]", "Developing [type of project]"
        - For productivity: "Writing documents", "Managing emails", "Video conferencing"
        - For entertainment: "Watching videos", "Listening to music"
        - For browsing: "Researching [topic]", "Online shopping"

        Focus on the foreground/active application. Be specific but concise. Respond with only the activity description.
      PROMPT
    end
  end
end
