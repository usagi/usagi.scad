module rounded_cube( size, radius = 0, center = false )
{
  let
  ( c =
    [ is_list( center ) ? center[ 0 ] : ( center == true )
    , is_list( center ) ? center[ 1 ] : ( center == true )
    , is_list( center ) ? center[ 2 ] : ( center == true )
    ]
  , r_max = min( size[ 0 ], min( size[ 1 ], size[ 2 ] ) ) * 0.499
  , r = max( 0, min( radius, r_max ) )
  )
  {
    if ( r <= 1.0e-6 )
      translate
      ( [ c[ 0 ] ? -size[ 0 ] / 2 : 0
        , c[ 1 ] ? -size[ 1 ] / 2 : 0
        , c[ 2 ] ? -size[ 2 ] / 2 : 0
        ]
      )
        cube( size );
    else
      translate
      ( [ c[ 0 ] ? -size[ 0 ] / 2 + r : r
        , c[ 1 ] ? -size[ 1 ] / 2 + r : r
        , c[ 2 ] ? -size[ 2 ] / 2 + r : r
        ]
      )
        minkowski()
        {
          cube( size - [ r, r, r ] * 2 );
          sphere( r = r );
        }
  }
}
