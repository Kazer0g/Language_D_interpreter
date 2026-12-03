var bonus := 2 + 3 * 4
var title := "Final " + "scores"
var errorMode := 0

// A sparse array and two names for the same object.
var raw := [5, 8]
var pair := {first := raw[1], rest := raw + [15]}
var alias := raw
alias[10] := 12
print "raw:", raw[1], raw[2], raw[3], raw[10]
var scores := raw + [15]
print "joined:", scores

// Keep the bonus in a closure, even after makeAdder returns.
var makeAdder := func(amount) is
    return func(x) => x + amount
    print "unreachable after return"
end
var adjust := makeAdder(bonus)
for i in 1..4 loop
    scores[i] := adjust(scores[i])
end

var total := 0
for score in scores loop
    total := total + score
end
var report := {name := title, points := scores} + {mean := total / 4.0}
print report.name, report.2, report.mean
print "original:", raw[1]

// Count passing scores, then find the first one.
var i := 1, passed := 0
while i <= 4 loop
    if scores[i] >= 24 then passed := passed + 1 end
    i := i + 1
end
i := 1
loop
    if scores[i] >= 24 then exit end
    i := i + 1
end
var status
print "initial:", status is none
if passed > 0 and not (report.mean < 24) then
    status := "pass"
else
    status := "retry"
end
print status, passed, "first:", scores[i]

if false then print "unreachable then" else print "fallback" end

// Select one runtime error per run. Zero is the successful demo.
if errorMode = 1 then print 1 / 0 end
if errorMode = 2 then print scores + title end
// Uncomment ONE line below to stop at an earlier stage.
// print @
// var broken :=
// exit
