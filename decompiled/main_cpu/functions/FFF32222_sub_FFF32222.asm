; ============================================================================
; Function: sub_FFF32222
; Address:  0xFFF32222 - 0xFFF322B1 (size=143 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F47C (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF322C0 (sub_FFF322B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF32222:
  ; XREF IN: 0xFFF2F47C(Code_Near_Call), 0xFFF322C0(Code_Near_Call)
  FFF32222  6E69              pushm   r6-r9
  FFF32224  60C0              sub     #0Ch, sp
  FFF32226  EF37              mov.l   r3, r7
  FFF32228  EF18              mov.l   r1, r8
  FFF3222A  5B29              movu.b  r2, r9
  FFF3222C  EF01              mov.l   sp, r1
  FFF3222E  66B3              mov.l   #0Bh, r3
  FFF32230  754220            mov.l   #20h, r2 ; ' '
  FFF32233  7F88              sstr.b
  FFF32235  FB62ABC8F9FF      mov.l   #(asc_FFF9C89B+10h), r6; "----"  ; XREF OUT: 0xFFF9C8AB
  FFF3223B  EC74              mov.l   [r7], r4
  FFF3223D  EF01              mov.l   sp, r1
  FFF3223F  5845              movu.b  [r4], r5
  FFF32241  6355              mul     #5, r5
  FFF32243  FF2265            add     r6, r5, r2
  FFF32246  05C188FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF3224A  3C052D            mov.b   #2Dh, 0Ch+var_7[sp] ; '-'
  FFF3224D  AA75              mov.l   20h[r7], r5
  FFF3224F  710107            add     #0Ch+var_5, sp, r1
  FFF32252  5854              movu.b  [r5], r4
  FFF32254  6354              mul     #5, r4
  FFF32256  FF2264            add     r6, r4, r2
  FFF32259  05AE88FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF3225D  EF93              mov.l   r9, r3
  FFF3225F  EF81              mov.l   r8, r1
  FFF32261  754220            mov.l   #20h, r2 ; ' '
  FFF32264  7F88              sstr.b
  FFF32266  EF02              mov.l   sp, r2
  FFF32268  66B3              mov.l   #0Bh, r3
  FFF3226A  EF81              mov.l   r8, r1
  FFF3226C  7F8F              smovf
  FFF3226E  EF81              mov.l   r8, r1
  FFF32270  EF92              mov.l   r9, r2
  FFF32272  05F890FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32276  EF12              mov.l   r1, r2
  FFF32278  66F4              mov.l   #0Fh, r4
  FFF3227A  754330            mov.l   #30h, r3 ; '0'
  FFF3227D  EF81              mov.l   r8, r1
  FFF3227F  05D45DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32283  EF81              mov.l   r8, r1
  FFF32285  EF92              mov.l   r9, r2
  FFF32287  05E390FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF3228B  EF12              mov.l   r1, r2
  FFF3228D  6644              mov.l   #4, r4
  FFF3228F  754320            mov.l   #20h, r3 ; ' '
  FFF32292  EF81              mov.l   r8, r1
  FFF32294  05BF5DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32298  EF81              mov.l   r8, r1
  FFF3229A  EF92              mov.l   r9, r2
  FFF3229C  05CE90FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF322A0  EF12              mov.l   r1, r2
  FFF322A2  754414            mov.l   #14h, r4
  FFF322A5  75432D            mov.l   #2Dh, r3 ; '-'
  FFF322A8  EF81              mov.l   r8, r1
  FFF322AA  05A95DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF322AE  3F6907            rtsd    #1Ch, r6-r9
