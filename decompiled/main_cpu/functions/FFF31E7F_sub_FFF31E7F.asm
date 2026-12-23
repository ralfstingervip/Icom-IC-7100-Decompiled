; ============================================================================
; Function: sub_FFF31E7F
; Address:  0xFFF31E7F - 0xFFF31EE6 (size=103 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F444 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF31B66 (sub_FFF31B1B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF31E7F:
  ; XREF IN: 0xFFF2F444(Code_Near_Call), 0xFFF31B66(Code_Near_Call)
  FFF31E7F  6E68              pushm   r6-r8
  FFF31E81  6040              sub     #4, sp
  FFF31E83  5B28              movu.b  r2, r8
  FFF31E85  EF36              mov.l   r3, r6
  FFF31E87  EF83              mov.l   r8, r3
  FFF31E89  754220            mov.l   #20h, r2 ; ' '
  FFF31E8C  EF17              mov.l   r1, r7
  FFF31E8E  7F88              sstr.b
  FFF31E90  EC65              mov.l   [r6], r5
  FFF31E92  5851              movu.b  [r5], r1
  FFF31E94  05358BFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF31E98  C301              mov.b   r1, 4+var_4[sp]
  FFF31E9A  6040              sub     #4, sp
  FFF31E9C  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF31EA0  710104            add     #8+var_4, sp, r1
  FFF31EA3  6624              mov.l   #2, r4
  FFF31EA5  6613              mov.l   #1, r3
  FFF31EA7  EF72              mov.l   r7, r2
  FFF31EA9  05D531FF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF31EAD  6240              add     #4, sp
  FFF31EAF  FB121AEBF9FF      mov.l   #unk_FFF9EB1A, r1  ; XREF OUT: 0xFFF9EB1A:unk_FFF9EB1A
  FFF31EB5  6602              mov.l   #0, r2
  FFF31EB7  FB36FF            mov.l   #-1, r3
  FFF31EBA  7F80              suntil.b
  FFF31EBC  717102            add     #2, r7, r1
  FFF31EBF  EF35              mov.l   r3, r5
  FFF31EC1  FB36FE            mov.l   #-2, r3
  FFF31EC4  4353              sub     r5, r3
  FFF31EC6  FB221AEBF9FF      mov.l   #unk_FFF9EB1A, r2  ; XREF OUT: 0xFFF9EB1A:unk_FFF9EB1A
  FFF31ECC  7F8F              smovf
  FFF31ECE  EF71              mov.l   r7, r1
  FFF31ED0  EF82              mov.l   r8, r2
  FFF31ED2  059894FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF31ED6  EF12              mov.l   r1, r2
  FFF31ED8  6644              mov.l   #4, r4
  FFF31EDA  754320            mov.l   #20h, r3 ; ' '
  FFF31EDD  EF71              mov.l   r7, r1
  FFF31EDF  057461FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF31EE3  3F6804            rtsd    #10h, r6-r8
