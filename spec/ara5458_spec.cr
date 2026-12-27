require "spec"
require "../src/ara5458"

describe Ara5458 do
  it "identifies itself in three languages" do
    Ara5458.summary("en").should contain("ARA 5458")
    Ara5458.summary("pt").should contain("ARA 5458")
    Ara5458.summary("es").should contain("ARA 5458")
  end

  it "has ideas in EN, PT and ES" do
    Ara5458::IDEAS.size.should eq(4)
    Ara5458::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5458.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5458::Task.new("a", true), Ara5458::Task.new("b")]
    Ara5458.tasks_done(tasks).should eq(1)
    guests = [Ara5458::Guest.new("Ana", 1, true), Ara5458::Guest.new("Bob", 2)]
    Ara5458.confirmed_count(guests).should eq(1)
    Ara5458.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5458.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5458::Moment.new("20:00", "toast"), Ara5458::Moment.new("19:00", "arrival")]
    Ara5458.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5458.search_ideas("", "en").size.should eq(4)
    Ara5458.privacy_note("en").should contain("device")
    Ara5458.privacy_note("pt").should contain("aparelho")
    Ara5458.privacy_note("es").should contain("dispositivo")
  end
end
