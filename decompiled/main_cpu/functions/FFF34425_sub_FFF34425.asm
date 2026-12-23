; ============================================================================
; Function: sub_FFF34425
; Address:  0xFFF34425 - 0xFFF344AC (size=135 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF53198 (sub_FFF53198) [Code_Near_Call]
;   -> 0xFFF4CF29 (sub_FFF4CF29) [Code_Near_Call]
;   -> 0xFFF4D069 (sub_FFF4D069) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF34425:
  ; XREF IN: 0xFFF7FCA8(Data_Offset)
  FFF34425  6080              sub     #8, sp
  FFF34427  0571ED01          bsr.a   sub_FFF53198  ; XREF OUT: 0xFFF53198:sub_FFF53198
  FFF3442B  6111              cmp     #1, r1
  FFF3442D  200C              beq.b   loc_FFF34439  ; XREF OUT: 0xFFF34439:loc_FFF34439
  FFF3442F  6101              cmp     #0, r1
  FFF34431  2023              beq.b   loc_FFF34454  ; XREF OUT: 0xFFF34454:loc_FFF34454
  FFF34433  6121              cmp     #2, r1
  FFF34435  203C              beq.b   loc_FFF34471  ; XREF OUT: 0xFFF34471:loc_FFF34471
  FFF34437  2E73              bra.b   loc_FFF344AA  ; XREF OUT: 0xFFF344AA:loc_FFF344AA
loc_FFF34439:
  ; XREF IN: 0xFFF3442D(Code_Near_Jump)
  FFF34439  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3443F  5834              movu.b  [r3], r4
  FFF34441  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34447  FED451            movu.w  [r4, r5], r1
  FFF3444A  6602              mov.l   #0, r2
  FFF3444C  5B11              movu.b  r1, r1
  FFF3444E  05DB8A01          bsr.a   sub_FFF4CF29  ; XREF OUT: 0xFFF4CF29:sub_FFF4CF29
  FFF34452  2E19              bra.b   loc_FFF3446B  ; XREF OUT: 0xFFF3446B:loc_FFF3446B
loc_FFF34454:
  ; XREF IN: 0xFFF34431(Code_Near_Jump)
  FFF34454  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3445A  5834              movu.b  [r3], r4
  FFF3445C  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34462  FED451            movu.w  [r4, r5], r1
  FFF34465  5B11              movu.b  r1, r1
  FFF34467  05028C01          bsr.a   sub_FFF4D069  ; XREF OUT: 0xFFF4D069:sub_FFF4D069
loc_FFF3446B:
  ; XREF IN: 0xFFF34452(Code_Near_Jump)
  FFF3446B  056B7E00          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF3446F  6702              rtsd    #2
loc_FFF34471:
  ; XREF IN: 0xFFF34435(Code_Near_Jump)
  FFF34471  05C3A400          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF34475  059DA500          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF34479  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3447F  5834              movu.b  [r3], r4
  FFF34481  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34487  FED452            movu.w  [r4, r5], r2
  FFF3448A  EF01              mov.l   sp, r1
  FFF3448C  5B22              movu.b  r2, r2
  FFF3448E  057A9001          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF34492  EF02              mov.l   sp, r2
  FFF34494  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF3449A  05703602          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF3449E  0561AA00          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF344A2  05CD7A00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF344A6  05C97A00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF344AA:
  ; XREF IN: 0xFFF34437(Code_Near_Jump)
  FFF344AA  6702              rtsd    #2
