; ============================================================================
; Function: sub_FFF582CB
; Address:  0xFFF582CB - 0xFFF58301 (size=108 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF4437E (sub_FFF44368) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF582CB..0xFFF58301 ---
sub_FFF582CB:
  ; XREF IN: 0xFFF4437E(Code_Near_Call)
  FFF582CB  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF582D1  5845              movu.b  [r4], r5
  FFF582D3  6115              cmp     #1, r5
  FFF582D5  202B              beq.b   loc_FFF58300  ; XREF OUT: 0xFFF58300:loc_FFF58300
  FFF582D7  FB3212F70000      mov.l   #byte_F712, r3  ; XREF OUT: 0x0000F712:byte_F712
  FFF582DD  5834              movu.b  [r3], r4
  FFF582DF  6124              cmp     #2, r4
  FFF582E1  2A1F              bgt.b   loc_FFF58300  ; XREF OUT: 0xFFF58300:loc_FFF58300
  FFF582E3  6214              add     #1, r4
  FFF582E5  C334              mov.b   r4, [r3]
  FFF582E7  6601              mov.l   #0, r1
  FFF582E9  3930F9            bsr.w   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF582EC  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF582F2  5853              movu.b  [r5], r3
  FFF582F4  FB42F4E90000      mov.l   #byte_E9F4, r4  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF582FA  6602              mov.l   #0, r2
  FFF582FC  6611              mov.l   #1, r1
  FFF582FE  2EAB              bra.b   loc_FFF582A9  ; XREF OUT: 0xFFF582A9:loc_FFF582A9
loc_FFF58300:
  ; XREF IN: 0xFFF582D5(Code_Near_Jump), 0xFFF582E1(Code_Near_Jump)
  FFF58300  02                rts
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
; --- Chunk 0xFFF582A9..0xFFF582CB ---
loc_FFF582A9:
  ; XREF IN: 0xFFF582FE(Code_Near_Jump)
  FFF582A9  6E69              pushm   r6-r9
  FFF582AB  EF49              mov.l   r4, r9
  FFF582AD  EF17              mov.l   r1, r7
  FFF582AF  EF28              mov.l   r2, r8
  FFF582B1  EF36              mov.l   r3, r6
  FFF582B3  39E6F9            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF582B6  C317              mov.b   r7, [r1]
  FFF582B8  C71804            mov.b   r8, 4[r1]
  FFF582BB  811E              mov.b   r6, 5[r1]
  FFF582BD  6261              add     #6, r1
  FFF582BF  75432E            mov.l   #2Eh, r3 ; '.'
  FFF582C2  EF92              mov.l   r9, r2
  FFF582C4  7F8F              smovf
  FFF582C6  6F69              popm    r6-r9
  FFF582C8  38ECF9            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
