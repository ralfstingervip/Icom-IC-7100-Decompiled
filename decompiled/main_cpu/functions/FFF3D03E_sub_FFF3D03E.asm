; ============================================================================
; Function: sub_FFF3D03E
; Address:  0xFFF3D03E - 0xFFF3D08A (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CFFD (sub_FFF3CFD6) [Code_Near_Call]
; ============================================================================

sub_FFF3D03E:
  ; XREF IN: 0xFFF3CFFD(Code_Near_Call)
  FFF3D03E  FB3223D90000      mov.l   #byte_D923, r3  ; XREF OUT: 0x0000D923:byte_D923
  FFF3D044  FB4225D90000      mov.l   #byte_D925, r4  ; XREF OUT: 0x0000D925:byte_D925
  FFF3D04A  5835              movu.b  [r3], r5
  FFF3D04C  584F              movu.b  [r4], r15
  FFF3D04E  EF12              mov.l   r1, r2
  FFF3D050  6601              mov.l   #0, r1
  FFF3D052  47F5              cmp     r15, r5
  FFF3D054  2835              bge.b   loc_FFF3D089  ; XREF OUT: 0xFFF3D089:loc_FFF3D089
  FFF3D056  6215              add     #1, r5
  FFF3D058  C335              mov.b   r5, [r3]
  FFF3D05A  4B25              add     r2, r5
  FFF3D05C  FB3224D90000      mov.l   #byte_D924, r3  ; XREF OUT: 0x0000D924:byte_D924
  FFF3D062  5B54              movu.b  r5, r4
  FFF3D064  FB5226D90000      mov.l   #byte_D926, r5  ; XREF OUT: 0x0000D926:byte_D926
  FFF3D06A  5831              movu.b  [r3], r1
  FFF3D06C  5852              movu.b  [r5], r2
  FFF3D06E  FF2512            add     r1, r2, r5
  FFF3D071  6015              sub     #1, r5
  FFF3D073  5B55              movu.b  r5, r5
  FFF3D075  4754              cmp     r5, r4
  FFF3D077  2B10              ble.b   loc_FFF3D087  ; XREF OUT: 0xFFF3D087:loc_FFF3D087
  FFF3D079  621F              add     #1, r15
  FFF3D07B  432F              sub     r2, r15
  FFF3D07D  5BF5              movu.b  r15, r5
  FFF3D07F  4751              cmp     r5, r1
  FFF3D081  2806              bge.b   loc_FFF3D087  ; XREF OUT: 0xFFF3D087:loc_FFF3D087
  FFF3D083  6211              add     #1, r1
  FFF3D085  C331              mov.b   r1, [r3]
loc_FFF3D087:
  ; XREF IN: 0xFFF3D077(Code_Near_Jump), 0xFFF3D081(Code_Near_Jump)
  FFF3D087  6611              mov.l   #1, r1
loc_FFF3D089:
  ; XREF IN: 0xFFF3D054(Code_Near_Jump)
  FFF3D089  02                rts
