m = Healpix.HealpixMap{Int8,Healpix.RingOrder}(1)
for i = 1:length(m)
    m[i] = i
end

for i in m
    @test m[i] == i
end

@test m[1:3] == [1, 2, 3]
@test m[end-2:end] == [10, 11, 12]

@test_throws BoundsError m[0]
@test_throws BoundsError m[length(m) + 1]
@test_throws BoundsError (m[0] = 1)
@test_throws BoundsError (m[length(m) + 1] = 1)

m2 = Healpix.HealpixMap{Int8,Healpix.RingOrder}(1)
m2 .= m
@test m2 == m
