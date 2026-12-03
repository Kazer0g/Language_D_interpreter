var bonus := 2 + 3 * 4
var title := "Final " + "scores"
var raw := [5, 8, 12]
var scores := raw + [15]

var makeAdder := func(amount) is
    return func(x) => x + amount
end
var adjust := makeAdder(bonus)

var total := 0.0, count := 0
for score in scores loop
    count := count + 1
    scores[count] := adjust(score)
    total := total + scores[count]
end
var report := {points := scores, mean := total / count}

print title, report.points, report.mean
for score in report.points loop
    if score >= 24 then
        print "first pass:", score
        exit
    end
end
