
+ /Users/dan/src/M2/1.4/BUILD/dan/builds.tmp/mac64.production/StagingArea/x86_64-MacOS-10.6/bin/M2 --no-readline --print-width 156
/bin/sh: /Users/dan/src/M2/1.4/BUILD/dan/builds.tmp/mac64.production/StagingArea/x86_64-MacOS-10.6/bin/M2: No such file or directory

Process M2 exited abnormally with code 127
≈menu
+ M2 --no-readline --print-width 82
Macaulay2, version 1.4
with packages: ConwayPolynomials, Elimination, IntegralClosure, LLLBases,
               PrimaryDecomposition, ReesAlgebra, TangentCone

i1 : x

o1 = x

o1 : Symbol

i2 : dictionary x

o2 = User#"private dictionary"

o2 : GlobalDictionary

i3 : newPackage "Foo"

o3 = Foo

o3 : Package

i4 : dictionary x

o4 = Foo#"private dictionary"

i6 : dictionaryPath 

o6 = {SimpleDoc.Dictionary, Foo#"private dictionary", Elimination.Dictionary,
     -----------------------------------------------------------------------------
     LLLBases.Dictionary, IntegralClosure.Dictionary,
     -----------------------------------------------------------------------------
     PrimaryDecomposition.Dictionary, Classic.Dictionary, TangentCone.Dictionary,
     -----------------------------------------------------------------------------
     ReesAlgebra.Dictionary, ConwayPolynomials.Dictionary, Core.Dictionary,
     -----------------------------------------------------------------------------
     OutputDictionary, PackageDictionary}

o6 : List

i7 : getSymbol "x"

o7 = x

o7 : Symbol

i8 : dictionary oo

i9 : x := getSymbol "x"

o9 = x

o9 : Symbol

i10 : R := QQ[x_1, x_10]

o10 = QQ[x , x  ]
          1   10

o10 : PolynomialRing

i11 : R := QQ[x_1.. x_10]  {* not recommended, because it sets x *}

o11 = QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

o11 : PolynomialRing

i12 : x

o12 = x

o12 : Symbol

i13 : x_3

o13 = x
       3

o13 : IndexedVariable

i14 : value x_3

o14 = x
       3

o14 : QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

i15 : x_3

o15 = x
       3

o15 : IndexedVariable

i16 : R_(x_3)       {* use this; it doesn't depend on x having a value *}

o16 = x
       3

o16 : QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

i17 : x

o17 = x

o17 : Symbol

i18 : x = 2

o18 = 2

i19 : x_3
stdio:19:2:(2): error: no method for binary operator _ applied to objects:
--            2 (of class ZZ)
--      _     3 (of class ZZ)

i20 : (getSymbol "x")_2

o20 = x
       2

o20 : IndexedVariable

i21 : R_((getSymbol "x")_2)

o21 = x
       2

o21 : QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

i22 : t := getSymbol "x"

o22 = x

o22 : Symbol

i23 : R_(t_2)

o23 = x
       2

o23 : QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

i24 : dictionaryPath 

o24 = {SimpleDoc.Dictionary, Foo#"private dictionary", Elimination.Dictionary,
      ----------------------------------------------------------------------------
      LLLBases.Dictionary, IntegralClosure.Dictionary,
      ----------------------------------------------------------------------------
      PrimaryDecomposition.Dictionary, Classic.Dictionary, TangentCone.Dictionary,
      ----------------------------------------------------------------------------
      ReesAlgebra.Dictionary, ConwayPolynomials.Dictionary, Core.Dictionary,
      ----------------------------------------------------------------------------
      OutputDictionary, PackageDictionary}

o24 : List

i25 : t

o25 = x

o25 : Symbol

i26 : value t

o26 = x

o26 : IndexedVariableTable

i27 : value t_2

o27 = x
       2

o27 : QQ[x , x , x , x , x , x , x , x , x , x  ]
          1   2   3   4   5   6   7   8   9   10

i28 : restart
Macaulay2, version 1.4
with packages: ConwayPolynomials, Elimination, IntegralClosure, LLLBases,
               PrimaryDecomposition, ReesAlgebra, TangentCone

i1 : x

o1 = x

o1 : Symbol

i2 : newPackage "Foo"

o2 = Foo

o2 : Package

i3 : t := getSymbol "x"

o3 = x

o3 : Symbol

i4 : value t

o4 = x

o4 : Symbol

i5 : R = QQ( monoid [t_1.. t_10])

o5 = R

o5 : PolynomialRing

i6 : value t

o6 = x

o6 : IndexedVariableTable

i7 : value t_2

o7 = x
      2

o7 : R

i8 : t_2

o8 = x
      2

o8 : IndexedVariable

i9 : R = QQ( monoid [getSymbol "r",getSymbol "s",t_1.. t_10])

o9 = R

o9 : PolynomialRing

i10 : getSymbol "r"

o10 = r

o10 : Symbol

i11 : value oo

o11 = r

o11 : R

i12 : S := QQ( monoid [getSymbol "p"])

o12 = QQ[p]

o12 : PolynomialRing

i13 : getSymbol "p"

o13 = p

o13 : Symbol

i14 : value oo

o14 = p

o14 : Symbol

i15 : T = S

o15 = T

o15 : PolynomialRing

i16 : value getSymbol "p"

o16 = p

o16 : T

i17 : gens S

o17 = {p}

o17 : List

i18 : gens R

o18 = {r, s, x , x , x , x , x , x , x , x , x , x  }
              1   2   3   4   5   6   7   8   9   10

o18 : List

i19 : R_1

o19 = s

o19 : R

i20 : R_2

o20 = x
       1

o20 : R

i21 : options GF

o21 = OptionTable{PrimitiveElement => FindOne}
                  SizeLimit => 10000
                  Variable => null

o21 : OptionTable

i22 : GF 9

o22 = GF 9

o22 : GaloisField

i23 : oo_0

o23 = a

o23 : GF 9

i24 : GF (9, Variable => b)

o24 = GF 9

o24 : GaloisField

i25 : oo_0

o25 = b

o25 : GF 9

i26 : restart
Macaulay2, version 1.4
with packages: ConwayPolynomials, Elimination, IntegralClosure, LLLBases,
               PrimaryDecomposition, ReesAlgebra, TangentCone

i1 : R = QQ[a..d]

o1 = R

o1 : PolynomialRing

i3 : (ZZ/101) ( monoid R )

      ZZ
o3 = ---[a, b, c, d]
     101

o3 : PolynomialRing

i4 : a

o4 = a

o4 : R

i5 : use o3

      ZZ
o5 = ---[a, b, c, d]
     101

o5 : PolynomialRing

i6 : a

o6 = a

      ZZ
o6 : ---[a, b, c, d]
     101

i7 : S = R[x]

o7 = S

o7 : PolynomialRing

i8 : describe S

o8 = R[x, Degrees => {1}, Heft => {1}, MonomialOrder => {MonomialSize => 32},
                                                        {GRevLex => {1}    }
                                                        {Position => Up    }
     -----------------------------------------------------------------------------
     DegreeRank => 1]

i9 : describe R

o9 = QQ[a..d, Degrees => {4:1}, Heft => {1}, MonomialOrder =>
                                                             
                                                             
     -----------------------------------------------------------------------------
     {MonomialSize => 32}, DegreeRank => 1]
     {GRevLex => {4:1}  }
     {Position => Up    }

i10 : QQ[a][b][c]

o10 = QQ[a][b][c]

o10 : PolynomialRing

i11 : change = (R,k) -> (
         if isField R then k else (change ( coefficientRing R, k)) (monoid R))

o11 = change

o11 : FunctionClosure

i12 : change (o10, ZZ/101)

       ZZ
o12 = ---[a][b][c]
      101

o12 : PolynomialRing

i13 : R = QQ[a,b,c]

o13 = R

o13 : PolynomialRing

i14 : gens R

o14 = {a, b, c}

o14 : List

i15 : class \ oo

o15 = {R, R, R}

o15 : List

i16 : baseName \ o14

o16 = {a, b, c}

o16 : List

i17 : class \ oo

o17 = {Symbol, Symbol, Symbol}

o17 : List

i18 : peek R

o18 = PolynomialRing of RingElement{(?, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:118:21-118:36]*}                                                                                                          }
                                    (_, R, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/orderedmonoidrings.m2:240:27-240:78]*}
                                                                                                        {GRevLex => {3:1}  }
                                                                                                        {Position => Up    }
                                    (lift, List, R, QQ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:139:44-139:65]*}
                                    (lift, List, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:111:29-111:43]*}
                                    (lift, List, R, ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:156:50-156:80]*}
                                    (lift, Matrix, R, QQ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:137:46-137:87]*}
                                    (lift, Matrix, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:112:31-112:45]*}
                                    (lift, Matrix, R, ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:154:49-154:96]*}
                                    (lift, R, QQ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:135:39-135:75]*}
                                    (lift, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:107:24-107:36]*}
                                    (lift, R, ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:152:39-152:79]*}
                                    (promote, List, QQ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:138:50-138:62]*}
                                    (promote, List, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:109:35-109:38]*}
                                    (promote, List, ZZ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:155:50-155:83]*}
                                    (promote, Matrix, QQ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:136:52-136:78]*}
                                    (promote, Matrix, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:110:37-110:40]*}
                                    (promote, Matrix, ZZ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:153:52-153:84]*}
                                    (promote, QQ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:133:37-133:71]*}
                                    (promote, R, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:108:28-108:31]*}
                                    (promote, ZZ, R) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:150:37-150:71]*}
                                    0 => 0
                                    1 => 1
                                    basering => QQ
                                    baseRings => {ZZ, QQ}
                                    char => 0
                                    degreesMonoid => monoid[T, Degrees => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1, Inverses => true, Global => false]
                                                                                                {Weights => {-1}   }
                                                                                                {GroupLex => 1     }
                                                                                                {Position => Up    }
                                    degreesRing => ZZ[T]
                                    Engine => true
                                    expression => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/orderedmonoidrings.m2:246:35-253:43]*}
                                    factor => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/orderedmonoidrings.m2:267:29-284:76]*}
                                    FlatMonoid => monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]
                                                                                                               {GRevLex => {3:1}  }
                                                                                                               {Position => Up    }
                                    generatorExpressions => {a, b, c}
                                    generators => {a, b, c}
                                    generatorSymbols => {a, b, c}
                                    indexStrings => HashTable{a => a}
                                                              b => b
                                                              c => c
                                    indexSymbols => HashTable{a => a}
                                                              b => b
                                                              c => c
                                    isCommutative => true
                                    isPrime => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/orderedmonoidrings.m2:285:27-289:80]*}
                                    liftDegree => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:58:20-60:38]*}
                                    monoid => monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]
                                                                                                           {GRevLex => {3:1}  }
                                                                                                           {Position => Up    }
                                    numallvars => 3
                                    promoteDegree => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/enginering.m2:58:20-60:38]*}
                                    raw creation log => {*a bagged function application expression*}
                                    RawRing => QQ[a,b,c,
                                                 DegreeLength => 1,
                                                 Degrees => {1, 1, 1},
                                                 Heft => {1},
                                                 MonomialOrder => {
                                                   GRevLex => {1,1,1},
                                                   Position => Up
                                                   }
                                                 ]

i19 : debug generatorSymbols
stdio:20:1:(3): error: no method found for applying debug to:
     argument   :  generatorSymbols (of class Symbol)

i20 : debug Core
--warning: symbol "generatorSymbols" in User#"private dictionary" is shadowed by a symbol in Core#"private dictionary"
--  use the synonym generatorSymbols$0

i21 : R.generatorSymbols

o21 = {a, b, c}

o21 : List

i22 : class \ oo

o22 = {Symbol, Symbol, Symbol}

o22 : List

i23 : monoid R

o23 = monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]
                                                                   {GRevLex => {3:1}  }
                                                                   {Position => Up    }

o23 : GeneralOrderedMonoid

i24 : peek oo

o24 = GeneralOrderedMonoid of MonoidElement{(*, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:312:21-312:53]*}}
                                                                                                             {GRevLex => {3:1}  }                                                                                 {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }                                                                                 {Position => Up    }
                                            (*, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:302:22-305:16]*}
                                                                                                             {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }
                                            (*, ZZ, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:307:22-310:16]*}
                                                                                                                 {GRevLex => {3:1}  }
                                                                                                                 {Position => Up    }
                                            (/, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:319:21-319:35]*}
                                                                                                             {GRevLex => {3:1}  }                                                                                 {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }                                                                                 {Position => Up    }
                                            (:, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:320:21-320:53]*}
                                                                                                             {GRevLex => {3:1}  }                                                                                 {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }                                                                                 {Position => Up    }
                                            (==, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:296:23-299:16]*}
                                                                                                              {GRevLex => {3:1}  }
                                                                                                              {Position => Up    }
                                            (==, ZZ, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:301:23-301:31]*}
                                                                                                                  {GRevLex => {3:1}  }
                                                                                                                  {Position => Up    }
                                            (?, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:288:21-288:61]*}
                                                                                                             {GRevLex => {3:1}  }                                                                                 {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }                                                                                 {Position => Up    }
                                            (^, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], ZZ) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:321:22-321:52]*}
                                                                                                             {GRevLex => {3:1}  }
                                                                                                             {Position => Up    }
                                            (SPACE, monoid[a..c, Degrees => {3:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1], Array) => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:289:23-294:62]*}
                                                                                                                 {GRevLex => {3:1}  }
                                                                                                                 {Position => Up    }
                                            1 => 1
                                            baseName => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:315:22-317:74]*}
                                            degree => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:314:20-314:23]*}
                                            degreeLength => 1
                                            degrees => {{1}, {1}, {1}}
                                            degreesMonoid => monoid[T, Degrees => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1, Inverses => true, Global => false]
                                                                                                        {Weights => {-1}   }
                                                                                                        {GroupLex => 1     }
                                                                                                        {Position => Up    }
                                            degreesRing => ZZ[T]
                                            Engine => true
                                            expression => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:237:24-238:51]*}
                                            generatorExpressions => {a, b, c}
                                            generators => {a, b, c}
                                            generatorSymbols => {a, b, c}
                                            index => MutableHashTable{...3...}
                                            indexSymbols => HashTable{a => a}
                                                                      b => b
                                                                      c => c
                                            net => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:287:17-287:35]*}
                                            options => {GRevLex => {1, 1, 1}, Position => Up}
                                            Options => OptionTable{Constants => false                     }
                                                                   DegreeLift => null
                                                                   DegreeMap => null
                                                                   DegreeRank => 1
                                                                   Degrees => {{1}, {1}, {1}}
                                                                   Global => true
                                                                   Heft => {1}
                                                                   Inverses => false
                                                                   Join => null
                                                                   Local => false
                                                                   MonomialOrder => {MonomialSize => 32  }
                                                                                    {GRevLex => {1, 1, 1}}
                                                                                    {Position => Up      }
                                                                   SkewCommutative => {}
                                                                   Variables => {a, b, c}
                                                                   WeylAlgebra => {}
                                            original options => OptionTable{Constants => false                        }
                                                                            DegreeLift => null
                                                                            DegreeMap => null
                                                                            DegreeRank => 1
                                                                            Degrees => {{1}, {1}, {1}}
                                                                            Global => true
                                                                            Heft => {1}
                                                                            Inverses => false
                                                                            Join => null
                                                                            Local => false
                                                                            MonomialOrder => {GRevLex, Position => Up}
                                                                            MonomialSize => 32
                                                                            SkewCommutative => {}
                                                                            VariableBaseName => p
                                                                            Variables => {a, b, c}
                                                                            Weights => {}
                                                                            WeylAlgebra => {}
                                            raw => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:286:17-286:22]*}
                                            raw creation log => {*a bagged function application expression*}
                                            RawMonoid => [a,b,c,
                                                           DegreeLength => 1,
                                                           Degrees => {1, 1, 1},
                                                           Heft => {1},
                                                           MonomialOrder => {
                                                             GRevLex => {1,1,1},
                                                             Position => Up
                                                             }
                                                           ]
                                            RawMonomialOrdering => MonomialOrder => {
                                                                       GRevLex => {1,1,1},
                                                                       Position => Up
                                                                       }
                                            standardForm => somethingElse
                                            toExternalString => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:267:44-267:67]*}
                                            toString => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:267:44-267:67]*}
                                            use => {*Function[/Applications/Macaulay2-1.4/share/Macaulay2/Core/ofcm.m2:322:16-322:70]*}
                                            vars => {a, b, c}

i25 : R.index
stdio:26:2:(3): error: key not found in hash table

i26 : (monoid R).index

o26 = MutableHashTable{...3...}

o26 : MutableHashTable

i27 : peek (monoid R).index

o27 = MutableHashTable{a => 0}
                       b => 1
                       c => 2

i28 : keys (monoid R).index

o28 = {a, b, c}

o28 : List

i29 : class \ oo

o29 = {Symbol, Symbol, Symbol}

o29 : List

i30 : R =QQ[a,b,c]/(a,b,c)

o30 = R

o30 : QuotientRing

i31 : keys (monoid R).index

o31 = {a, b, c}

o31 : List

i32 : S = QQ[gens R, t]
stdio:33:5:(3): error: encountered object not usable as variable at position 0 in list:
        0 (of class R)

i33 : S = QQ[keys (monoid R).index, t]

o33 = S

o33 : PolynomialRing

i34 : restart
Macaulay2, version 1.4
with packages: ConwayPolynomials, Elimination, IntegralClosure, LLLBases,
               PrimaryDecomposition, ReesAlgebra, TangentCone

i1 : R =QQ[a,b,c]/(a,b,c)

o1 = R

o1 : QuotientRing

i2 : S = QQ[keys (monoid R).index, t]

o2 = S

o2 : PolynomialRing

i3 : vars S

o3 = | a b c t |

             1       4
o3 : Matrix S  <--- S

i4 : R ** QQ[t]

     QQ[a, b, c, t]
o4 = --------------
        (a, b, c)

o4 : QuotientRing

i5 : tensor (R , QQ[t], Join => false )

     QQ[a, b, c, t]
o5 = --------------
        (a, b, c)

o5 : QuotientRing

i6 : degreeLength o4, degreeLength o5

o6 = (2, 1)

o6 : Sequence

i7 : monoid o4

o7 = monoid[a..c, t, Degrees => {3:{1}, {0}}, Heft => {2:1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 2]
                                   {0}  {1}                                   {GRevLex => {3:1}  }
                                                                              {Position => Up    }
                                                                              {GRevLex => {1}    }

o7 : GeneralOrderedMonoid

i8 : viewHelp newRing 

i9 : QQ[a,b] ** QQ[c,d]

o9 = QQ[a, b, c, d]

o9 : PolynomialRing

i10 : describe oo

o10 = QQ[a..d, Degrees => {2:{1}, 2:{0}}, Heft => {2:1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 2]
                             {0}    {1}                                   {GRevLex => {2:1}  }
                                                                          {Position => Up    }
                                                                          {GRevLex => {2:1}  }

i11 : tensor (QQ[a,b], QQ[c,d], Join => false )

o11 = QQ[a, b, c, d]

o11 : PolynomialRing

i12 : describe oo

o12 = QQ[a..d, Degrees => {4:1}, Heft => {1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 1]
                                                               {GRevLex => {2:1}  }
                                                               {Position => Up    }
                                                               {GRevLex => {2:1}  }

i13 : tensor (QQ[a,b], QQ[c,d], MonomialOrder => Eliminate 2)

o13 = QQ[a, b, c, d]

o13 : PolynomialRing

i14 : describe oo

o14 = QQ[a..d, Degrees => {2:{1}, 2:{0}}, Heft => {2:1}, MonomialOrder => {MonomialSize => 32}, DegreeRank => 2]
                             {0}    {1}                                   {Weights => {2:1}  }
                                                                          {GRevLex => {4:1}  }
                                                                          {Position => Up    }

i15 : ZZ[a]

o15 = ZZ[a]

o15 : PolynomialRing

i16 : oo ** (ZZ/101)
stdio:16:4:(3): error: no coefficient ring present

i17 : restart
Macaulay2, version 1.4
with packages: ConwayPolynomials, Elimination, IntegralClosure, LLLBases,
               PrimaryDecomposition, ReesAlgebra, TangentCone

i1 : M = ZZ^3

       3
o1 = ZZ

o1 : ZZ-module, free

i2 : N = ZZ^5

       5
o2 = ZZ

o2 : ZZ-module, free

i4 : M ** N

       15
o4 = ZZ

o4 : ZZ-module, free

i5 : M_0

o5 = | 1 |
     | 0 |
     | 0 |

       3
o5 : ZZ

i6 : M_{0}

o6 = | 1 |
     | 0 |
     | 0 |

              3        1
o6 : Matrix ZZ  <--- ZZ

i7 : M_{0} ** N_{1}

o7 = | 0 |
     | 1 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |
     | 0 |

              15        1
o7 : Matrix ZZ   <--- ZZ

i8 : M_0

o8 = | 1 |
     | 0 |
     | 0 |

       3
o8 : ZZ

i11 : first M_0

o11 = | 1 |
      | 0 |
      | 0 |

               3        1
o11 : Matrix ZZ  <--- ZZ

i12 : ZZ/101

       ZZ
o12 = ---
      101

o12 : QuotientRing

i13 : GF(101,2)

o13 = GF 10201

o13 : GaloisField

i14 : GF 101

       ZZ
o14 = ---
      101

o14 : QuotientRing

i15 : GF(101,2)

o15 = GF 10201

o15 : GaloisField

i16 : ambient oo

          ZZ
         ---[a]
         101
o16 = -----------
       2
      a  - 4a + 2

o16 : QuotientRing

i17 : ZZ/10
stdio:17:3:(3): error: ZZ/n not implemented yet for composite n

i18 : GF 10
stdio:18:1:(3): error: expected a power of a prime

i19 : ZZ[]/10

      ZZ[]
o19 = ----
       10

o19 : QuotientRing

i20 : GF 11

      ZZ
o20 = --
      11

o20 : QuotientRing

i21 : 