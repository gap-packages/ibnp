#############################################################################
##
#W  walks.gi              GAP4 package IBNP      Gareth Evans & Chris Wensley
##

#############################################################################
##
#M  MatrixOfMonomialOrdering( <ord> )
##
InstallMethod( MatrixOfMonomialOrdering, "method for monomial ordering",
    true, [ IsMonomialOrdering ], 0,
function( ord )
    local  n, name, L, M, ok, i, j;
    n := Length( OccuringVariableIndices( ord ) );
    name := Name( ord );
    Print( "name = ", name, "\n" );
    L := ListWithIdenticalEntries( n, 0 );
    M := ListWithIdenticalEntries( n, 0 );
    for i in [1..n] do
        M[i] := ListWithIdenticalEntries( n, 0 );
        M[i][i] := 1;
    od;
    ok := IsMatrix( M );
    Print( "ok = ", ok, "\n" );
    if ( name = "MonomialLexOrdering()" ) then
        Print( "ordering is Lex\n" );
    elif ( name = "MonomialGrlexOrdering()" ) then
        Print( "ordering is DegLex\n" );
        L := ListWithIdenticalEntries( n, 1 );
        M := Concatenation( [ L ], M );
    else
        Print( "unknown ordering name\n" );
        return fail;
    fi;
    return M;
end );

#############################################################################
##
#M  GroebnerWalk( <args> )
##
BindGlobal( "GroebnerWalk", 
function( arg )
    local nargs, A, polys, ord;
    nargs := Length( arg );
    if not ( nargs = 3 ) then 
        Error( "expecting arguments [ A, polys, ord ]" ); 
    fi;
    A := arg[1];
    polys := arg[2];
    ord := arg[3];
    if not IsNearAdditiveMagma( A ) then 
        Error( "expecting an algebra as first parameter" ); 
    fi;
    if IsCommutative( A ) then 
        return GroebnerWalkCP( A, polys, ord ); 
    else 
        return GroebnerWalkNP( A, polys, ord );
    fi;
end );

#############################################################################
##
#M  GroebnerWalkCP( <alg> <polys> <ord> )
##
InstallMethod( GroebnerWalkCP, "generic method for list of monomials",
    true, [ IsAlgebra, IsList, IsMonomialOrdering ], 0,
function( A, polys, ord )

    ## Overview: 

    return 0;
end );

#############################################################################
##
#M  GroebnerWalkNP( <alg> <polys> <ord> )
##
InstallMethod( GroebnerWalkNP, "generic method for list of monomials",
    true, [ IsAlgebra, IsList, IsNoncommutativeMonomialOrdering ], 0,
function( A, polys, ord )

    ## Overview: 

    return 0;
end );

#############################################################################
##
#M  InvolutiveWalk( <args> )
##
BindGlobal( "InvolutiveWalk", 
function( arg )
    local nargs, A, polys, ord;
    nargs := Length( arg );
    if not ( nargs = 3 ) then 
        Error( "expecting arguments [ A, polys, ord ]" ); 
    fi;
    A := arg[1];
    polys := arg[2];
    ord := arg[3];
    if not IsNearAdditiveMagma( A ) then 
        Error( "expecting an algebra as first parameter" ); 
    fi;
    if IsCommutative( A ) then 
        return InvolutiveWalkCP( A, polys, ord ); 
    else 
        return InvolutiveWalkNP( A, polys, ord );
    fi;
end );

#############################################################################
##
#M  InvolutiveWalkCP( <alg> <polys> <ord> )
##
InstallMethod( InvolutiveWalkCP, "generic method for list of monomials",
    true, [ IsAlgebra, IsList, IsMonomialOrdering ], 0,
function( A, polys, ord )

    ## Overview: 

    return 0;
end );

#############################################################################
##
#M  InvolutiveWalkNP( <alg> <polys> <ord> )
##
InstallMethod( InvolutiveWalkNP, "generic method for list of monomials",
    true, [ IsAlgebra, IsList, IsNoncommutativeMonomialOrdering ], 0,
function( A, polys, ord )

    ## Overview: 

    return 0;
end );

#############################################################################
##
#M  InitialAndRemainderCP( <pol> <alg> <ord> )
##
InstallMethod( InitialAndRemainderCP, "generic method for a polymonomial",
    true, [ IsPolynomial, IsAlgebra, IsMonomialOrdering ], 0,
function( p, R, ord )

    local fam, ordfn, vars, nvars, numv, max, pos, i, M, row1, ep, lenp, init,
          L, lenL, lead, j, k, sum, eq, er, q, r;
    fam := FamilyObj( p );
    ordfn := MonomialComparisonFunction( ord );
    Sort( [p], ordfn );
    vars := IndeterminatesOfPolynomialRing( R );
    nvars := Length( vars );
    numv := List( vars, v ->
                  IndeterminateNumberOfUnivariateRationalFunction(v) );
    max := numv[nvars];
    pos := ListWithIdenticalEntries( max, 0 );
    for i in [1..nvars] do
        pos[numv[i]] := i;
    od;
    M := MatrixOfMonomialOrdering( ord );
    row1 := M[1];
    ep := ExtRepNumeratorRatFun( p );
    lenp := Length( ep )/2;
    init := ListWithIdenticalEntries( lenp, false );
    init[lenp] := true;
    L := ep[2*lenp-1];
    lenL := Length( L )/2;
    lead := 0;
    for j in [1..lenL] do
        k := L[2*j-1];
        lead := lead + row1[pos[k]] * L[2*j];
    od;
    for i in [1..lenp-1] do
        L := ep[2*i-1];
        lenL := Length( L )/2;
        sum := 0;
        for j in [1..lenL] do
            k := L[2*j-1];
            sum := sum + row1[pos[k]] * L[2*j];
        od;
        if ( sum = lead ) then
            init[i] := true;
        fi;
    od;
    eq := [ ];
    er := [ ];
    for i in [1..lenp] do
        if init[i] then
            Add( eq, ep[2*i-1] );
            Add( eq, ep[2*i] );
        else 
            Add( er, ep[2*i-1] );
            Add( er, ep[2*i] );
        fi;
    od;
    q := PolynomialByExtRep( fam, eq );
    r := PolynomialByExtRep( fam, er );
    return [ q, r ];
end );

#############################################################################
##
#M  MinimumWalkParameterCP( <polys> <alg> <weight> )
##
InstallMethod( MinimumWalkParameterCP, "generic method for polymonomial list",
    true, [ IsList, IsAlgebra, IsList ], 0,
function( ir, R, w )
    local eir, lenir, i, vars, nvars, numv, max, pos, smin, init, leni, si,
          j, u, degu, k, rem, lenr, sr, root;
    eir := ShallowCopy( ir );
    lenir := Length( ir );
    for i in [1..lenir] do
        eir[i][1] := ExtRepNumeratorRatFun( ir[i][1]);
        eir[i][2] := ExtRepNumeratorRatFun( ir[i][2]);
    od;
Print( "eir = ", eir, "\n" );
    vars := IndeterminatesOfPolynomialRing( R );
    nvars := Length( vars );
    numv := List( vars, v ->
                  IndeterminateNumberOfUnivariateRationalFunction(v) );
    max := numv[nvars];
    pos := ListWithIdenticalEntries( max, 0 );
    for i in [1..nvars] do
        pos[numv[i]] := i;
    od;
Print( "pos = ", pos, "\n" );
    smin := 1;
    for i in [1..lenir] do
        init := eir[i][1];
        leni := Length( init )/2;
        si := ListWithIdenticalEntries( leni, 0 );
        for j in [1..leni] do
            u := init[2*j-1];
            degu := 0;
            for k in [1..Length(u)/2] do
                degu := degu + w[pos[u[2*k-1]]] * u[2*k];
            od;
            si[j] := degu;
        od;
        rem := eir[i][2];
        lenr := Length( rem )/2;
        sr := ListWithIdenticalEntries( lenr, 0 );
        for j in [1..lenr] do
            u := rem[2*j-1];
            degu := 0;
            for k in [1..Length(u)/2] do
                degu := degu + w[pos[u[2*k-1]]] * u[2*k];
            od;
            sr[j] := degu;
        od;
Print( "[si,sr] = ", [si,sr], "\n" );
        for j in [1..leni] do
            for k in [1..lenr] do
                root := RootsOfPolynomial( si[j] - sr[k] );
                if ( Length( root ) > 1 ) then Error("?????"); fi;
                if ( root<>[ ] ) and ( root[1]>0 ) and ( root[1]<smin ) then
                    smin := root[1];
                fi;
            od;
        od;
    od;
    return smin;
end );



#############################################################################
##
#E  walks.gi . . . . . . . . . . . . . . . . . . . . . . . . . . .  ends here
## 