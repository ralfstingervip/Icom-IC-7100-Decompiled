; ============================================================================
; Function: sub_FFF1F3DE
; Address:  0xFFF1F3DE - 0xFFF1F426 (size=72 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
; ============================================================================

sub_FFF1F3DE:
  ; XREF IN: 0xFFF1F3BC(Data_Offset)
  FFF1F3DE  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F3E4  F457              btst    #7, [r5].b
  FFF1F3E6  213D              bne.b   loc_FFF1F423  ; XREF OUT: 0xFFF1F423:loc_FFF1F423
  FFF1F3E8  054CF501          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF1F3EC  0526F601          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF1F3F0  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF1F3F6  59F505            movu.b  5[r15], r5
  FFF1F3F9  6614              mov.l   #1, r4
  FFF1F3FB  6DB5              shll    #1Bh, r5
  FFF1F3FD  69E5              shlr    #1Eh, r5
  FFF1F3FF  6623              mov.l   #2, r3
  FFF1F401  6602              mov.l   #0, r2
  FFF1F403  5B51              movu.b  r5, r1
  FFF1F405  0559B8FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F409  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF1F40F  59F505            movu.b  5[r15], r5
  FFF1F412  6431              and     #3, r1
  FFF1F414  7625E700          and     #0E7h, r5
  FFF1F418  6C31              shll    #3, r1
  FFF1F41A  5715              or      r1, r5
  FFF1F41C  C7F505            mov.b   r5, 5[r15]
  FFF1F41F  05D9FA01          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
loc_FFF1F423:
  ; XREF IN: 0xFFF1F3E6(Code_Near_Jump)
  FFF1F423  6601              mov.l   #0, r1
  FFF1F425  02                rts
