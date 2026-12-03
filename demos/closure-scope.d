var a := 5
var f := func () => a + 5

a := 1000
print f()

var g := func () is
    var i := 7
    var h := func () is
        return i end
    i := 9
    return h end


f := g()
print(f())
print(i)