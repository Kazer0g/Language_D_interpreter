// ./main --before-after demos/analyzer/constant-branches.d
var score := 5

// The comparison folds to true. Only the else branch is removed.
if 2 < 3 then
    var score := 9
    print "local score", score
else
    print "unreachable else"
end
print "outer score", score

// A false literal removes the then branch and keeps the else branch.
if false then
    print "unreachable then"
else
    print "fallback"
end

// The same if takes a different branch on each iteration.
for i in 1..2 loop
    if i = 1 then
        print "first", i
    else
        print "next", i
    end
end
