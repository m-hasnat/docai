class CommitScorerService
  NOISE_WORDS = %w[wip temp checkpoint minor stuff asdf].freeze
  VERBS = %w[fix add update refactor remove implement resolve correct improve migrate redesign identify].freeze
  MIN_LENGTH = 5
  MEANINGFUL_LENGTH = 10
  THRESHOLD = 1

  def initialize(commit)
    @message = commit[:message].to_s.downcase.strip
  end

  def meaningful?
    score >= THRESHOLD
  end

  def score
    total = 0
    total -= 2 if too_short?
    total -= 2 if noise_word?
    total -= 3 if gibberish?
    total += 2 if contains_verb?
    total += 1 if good_length?
    total += 1 if specific?
    total
  end

  private

  def too_short?
    @message.length < MIN_LENGTH
  end

  def good_length?
    @message.length >= MEANINGFUL_LENGTH
  end

  def noise_word?
    NOISE_WORDS.any? { |w| @message == w }
  end

  def gibberish?
    # no vowels or too many consecutive consonants = gibberish
    @message.gsub(/[^a-z]/, "").match?(/^[^aeiou]{4,}$/)
  end

  def contains_verb?
    VERBS.any? { |v| @message.include?(v) }
  end

  def specific?
   # more than 3 words = probably specific
   @message.split.length > 3
  end
end
