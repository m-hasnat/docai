module TokenCostHelper
  INPUT_COST_PER_MILLION = 0.15
  OUTPUT_COST_PER_MILLION = 0.60

  def self.calculate(usage)
    input_cost = (usage[:input_tokens] / 1_000_000.0) * INPUT_COST_PER_MILLION
    output_cost = (usage[:output_tokens] / 1_000_000.0) * OUTPUT_COST_PER_MILLION
    total_cost = input_cost + output_cost
    {
      input_cost: input_cost.round(6),
      output_cost: output_cost.round(6),
      total_cost: total_cost.round(6)
    }
  end
end
