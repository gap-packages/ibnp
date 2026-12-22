#############################################################################
##
#W  walks.tst             GAP4 package IBNP      Gareth Evans & Chris Wensley
##

gap> START_TEST( "walks.tst" );
gap> ibnp_infolevel_saved := InfoLevel( InfoIBNP );; 
gap> SetInfoLevel( InfoIBNP, 0 );; 

gap> LoadPackage( "ibnp" );
true
gap> ## Section ???
gap> R4 := PolynomialRing( Rationals, [ "t", "u", "v", "w" ] );;
gap> t := R4.1;; u := R4.2;; v := R4.3;; w := R4.4;;
gap> R3 := PolynomialRing( Rationals, [ "x", "y", "z" ] );;
gap> x := R3.1;; y := R3.2;; z := R3.3;;
gap> R2 := PolynomialRing( Rationals, [ "a", "b" ] );;
gap> a := R2.1;; b := R2.2;;
gap> ord3L := MonomialLexOrdering( [x,y,z] );;
gap> ord3G := MonomialGrlexOrdering( [x,y,z] );;
gap> ord2G := MonomialGrlexOrdering( [a,b] );;
gap> ord4L := MonomialLexOrdering( [t,u,v,w] );;
gap> ord4G := MonomialGrlexOrdering( [t,u,v,w] );;
gap> M4L := MatrixOfMonomialOrdering( ord4L );
name = MonomialLexOrdering()
ok = true
ordering is Lex
[ [ 1, 0, 0, 0 ], [ 0, 1, 0, 0 ], [ 0, 0, 1, 0 ], [ 0, 0, 0, 1 ] ]
gap> M4G := MatrixOfMonomialOrdering( ord4G );
name = MonomialGrlexOrdering()
ok = true
ordering is DegLex
[ [ 1, 1, 1, 1 ], [ 1, 0, 0, 0 ], [ 0, 1, 0, 0 ], [ 0, 0, 1, 0 ], 
  [ 0, 0, 0, 1 ] ]
gap> ## reference manual example in section 66.18
gap> P := [ x^2+y^2+z^2-1, x^2+z^2-y, x-y ];;
gap> gb3L := GroebnerBasis( P, ord3L );;
gap> ## the order of terms is variable so do not print directly
gap> ( gb3L[1] = x^2+y^2+z^2-1 ) and ( gb3L[2] = x^2+z^2-y );
true
gap> gb3L{[3..6]};
[ x-y, -y^2-y+1, -z^2+2*y-1, 1/2*z^4+2*z^2-1/2 ]
gap> gb3L := ReducedGroebnerBasis( P, ord3L );
[ z^4+4*z^2-1, -1/2*z^2+y-1/2, -1/2*z^2+x-1/2 ]
gap> gb3G := GroebnerBasis( P, ord3G );;
gap> ( gb3G[1] = x^2+y^2+z^2-1 ) and ( gb3G[2] = x^2+z^2-y );
true
gap> gb3G{[3..5]};
[ x-y, -y^2-y+1, -z^2+2*y-1 ]
gap> gb3G := ReducedGroebnerBasis( P, ord3G );
[ x-y, z^2-2*y+1, y^2+y-1 ]
gap> ## now find gb3L from gb3G using a Groebner walk
gap> inP := [ x-y, z^2, y^2 ];;
gap> gb3Gin := ReducedGroebnerBasis( inP, ord3G );
[ x-y, z^2, y^2 ]

gap> SetInfoLevel( InfoIBNP, ibnp_infolevel_saved );; 
gap> STOP_TEST( "walks.tst", 10000 );

#############################################################################
##
#E  walks.tst . . . . . . . . . . . . . . . . . . . . . . . . . . . ends here
