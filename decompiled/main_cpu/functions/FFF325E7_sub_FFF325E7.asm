; ============================================================================
; Function: sub_FFF325E7
; Address:  0xFFF325E7 - 0xFFF3269A (size=179 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF326CB (sub_FFF3269A) [Code_Near_Call]
;   <- 0xFFF32729 (sub_FFF326D1) [Code_Near_Call]
;   <- 0xFFF559FC (sub_FFF559E7) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
; ============================================================================

sub_FFF325E7:
  ; XREF IN: 0xFFF326CB(Code_Near_Call), 0xFFF32729(Code_Near_Call), 0xFFF559FC(Code_Near_Call)
  FFF325E7  6E6B              pushm   r6-r11
  FFF325E9  60C0              sub     #0Ch, sp
  FFF325EB  EF39              mov.l   r3, r9
  FFF325ED  EF1A              mov.l   r1, r10
  FFF325EF  EF2B              mov.l   r2, r11
  FFF325F1  FB2221EDF9FF      mov.l   #unk_FFF9ED21, r2  ; XREF OUT: 0xFFF9ED21:unk_FFF9ED21
  FFF325F7  EF01              mov.l   sp, r1
  FFF325F9  66A3              mov.l   #0Ah, r3
  FFF325FB  EF48              mov.l   r4, r8
  FFF325FD  7F8F              smovf
  FFF325FF  5885              movu.b  [r8], r5
  FFF32601  755599            cmp     #-67h, r5
  FFF32604  2120              bne.b   loc_FFF32624  ; XREF OUT: 0xFFF32624:loc_FFF32624
  FFF32606  598501            movu.b  1[r8], r5
  FFF32609  755599            cmp     #-67h, r5
  FFF3260C  2118              bne.b   loc_FFF32624  ; XREF OUT: 0xFFF32624:loc_FFF32624
  FFF3260E  598502            movu.b  2[r8], r5
  FFF32611  755599            cmp     #-67h, r5
  FFF32614  2110              bne.b   loc_FFF32624  ; XREF OUT: 0xFFF32624:loc_FFF32624
  FFF32616  EF01              mov.l   sp, r1
  FFF32618  66A3              mov.l   #0Ah, r3
  FFF3261A  754214            mov.l   #14h, r2
  FFF3261D  7F88              sstr.b
  FFF3261F  F89400            mov.b   #0, [r9]
  FFF32622  2E5E              bra.b   loc_FFF32680  ; XREF OUT: 0xFFF32680:loc_FFF32680
loc_FFF32624:
  ; XREF IN: 0xFFF32604(Code_Near_Jump), 0xFFF3260C(Code_Near_Jump), 0xFFF32614(Code_Near_Jump)
  FFF32624  6040              sub     #4, sp
  FFF32626  F80506            mov.w   #6, 10h+var_10[sp]
  FFF32629  710206            add     #10h+var_A, sp, r2
  FFF3262C  EF81              mov.l   r8, r1
  FFF3262E  6624              mov.l   #2, r4
  FFF32630  6613              mov.l   #1, r3
  FFF32632  054C2AFF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF32636  F80506            mov.w   #6, 10h+var_10[sp]
  FFF32639  710209            add     #10h+var_7, sp, r2
  FFF3263C  718101            add     #1, r8, r1
  FFF3263F  6624              mov.l   #2, r4
  FFF32641  6613              mov.l   #1, r3
  FFF32643  053B2AFF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF32647  F80506            mov.w   #6, 10h+var_10[sp]
  FFF3264A  71020C            add     #10h+var_4, sp, r2
  FFF3264D  718102            add     #2, r8, r1
  FFF32650  6624              mov.l   #2, r4
  FFF32652  6613              mov.l   #1, r3
  FFF32654  052A2AFF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF32658  6240              add     #4, sp
  FFF3265A  5881              movu.b  [r8], r1
  FFF3265C  05FC82FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF32660  EF17              mov.l   r1, r7
  FFF32662  598101            movu.b  1[r8], r1
  FFF32665  05F382FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF32669  EF16              mov.l   r1, r6
  FFF3266B  598102            movu.b  2[r8], r1
  FFF3266E  05EA82FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF32672  EF13              mov.l   r1, r3
  FFF32674  EF62              mov.l   r6, r2
  FFF32676  7271D007          add     #7D0h, r7, r1
  FFF3267A  05698EFE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF3267E  C391              mov.b   r1, [r9]
loc_FFF32680:
  ; XREF IN: 0xFFF32622(Code_Near_Jump)
  FFF32680  3C072F            mov.b   #2Fh, 0Ch+var_5[sp] ; '/'
  FFF32683  3C042F            mov.b   #2Fh, 0Ch+var_8[sp] ; '/'
  FFF32686  5BB3              movu.b  r11, r3
  FFF32688  EFA1              mov.l   r10, r1
  FFF3268A  754220            mov.l   #20h, r2 ; ' '
  FFF3268D  7F88              sstr.b
  FFF3268F  EF02              mov.l   sp, r2
  FFF32691  66A3              mov.l   #0Ah, r3
  FFF32693  EFA1              mov.l   r10, r1
  FFF32695  7F8F              smovf
  FFF32697  3F6B09            rtsd    #24h, r6-r11
