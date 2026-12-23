; ============================================================================
; Function: sub_FFF2FCD7
; Address:  0xFFF2FCD7 - 0xFFF2FD51 (size=122 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3066B (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B38 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30DCA (sub_FFF30BDD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF2FCD7:
  ; XREF IN: 0xFFF3066B(Code_Near_Call), 0xFFF30B38(Code_Near_Call), 0xFFF30DCA(Code_Near_Call)
  FFF2FCD7  6E68              pushm   r6-r8
  FFF2FCD9  6080              sub     #8, sp
  FFF2FCDB  5F26              movu.w  r2, r6
  FFF2FCDD  6643              mov.l   #4, r3
  FFF2FCDF  754220            mov.l   #20h, r2 ; ' '
  FFF2FCE2  EF18              mov.l   r1, r8
  FFF2FCE4  6607              mov.l   #0, r7
  FFF2FCE6  7F88              sstr.b
  FFF2FCE8  7706FFFF00        cmp     #0FFFFh, r6
  FFF2FCED  203D              beq.b   loc_FFF2FD2A  ; XREF OUT: 0xFFF2FD2A:loc_FFF2FD2A
  FFF2FCEF  EF01              mov.l   sp, r1
  FFF2FCF1  EF62              mov.l   r6, r2
  FFF2FCF3  05EFACFE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF2FCF7  EF02              mov.l   sp, r2
  FFF2FCF9  710104            add     #8+var_4, sp, r1
  FFF2FCFC  6623              mov.l   #2, r3
  FFF2FCFE  05D4AFFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FD02  6614              mov.l   #1, r4
  FFF2FD04  710304            add     #8+var_4, sp, r3
loc_FFF2FD07:
  ; XREF IN: 0xFFF2FD14(Code_Near_Jump)
  FFF2FD07  FEC435            movu.b  [r4, r3], r5
  FFF2FD0A  755530            cmp     #30h, r5 ; '0'
  FFF2FD0D  19                bne.s   loc_FFF2FD16  ; XREF OUT: 0xFFF2FD16:loc_FFF2FD16
  FFF2FD0E  6214              add     #1, r4
  FFF2FD10  5B44              movu.b  r4, r4
  FFF2FD12  6134              cmp     #3, r4
  FFF2FD14  23F3              bltu.b  loc_FFF2FD07  ; XREF OUT: 0xFFF2FD07:loc_FFF2FD07
loc_FFF2FD16:
  ; XREF IN: 0xFFF2FD0D(Code_Near_Jump), 0xFFF2FD28(Code_Near_Jump)
  FFF2FD16  6144              cmp     #4, r4
  FFF2FD18  221D              bgeu.b  loc_FFF2FD35  ; XREF OUT: 0xFFF2FD35:loc_FFF2FD35
  FFF2FD1A  FEC435            movu.b  [r4, r3], r5
  FFF2FD1D  5B77              movu.b  r7, r7
  FFF2FD1F  6214              add     #1, r4
  FFF2FD21  FE0785            mov.b   r5, [r7, r8]
  FFF2FD24  6217              add     #1, r7
  FFF2FD26  5B44              movu.b  r4, r4
  FFF2FD28  2EEE              bra.b   loc_FFF2FD16  ; XREF OUT: 0xFFF2FD16:loc_FFF2FD16
loc_FFF2FD2A:
  ; XREF IN: 0xFFF2FCED(Code_Near_Jump)
  FFF2FD2A  EF81              mov.l   r8, r1
  FFF2FD2C  6633              mov.l   #3, r3
  FFF2FD2E  754214            mov.l   #14h, r2
  FFF2FD31  7F88              sstr.b
  FFF2FD33  6637              mov.l   #3, r7
loc_FFF2FD35:
  ; XREF IN: 0xFFF2FD18(Code_Near_Jump)
  FFF2FD35  754513            mov.l   #13h, r5
  FFF2FD38  5B77              movu.b  r7, r7
  FFF2FD3A  FE0785            mov.b   r5, [r7, r8]
  FFF2FD3D  66F4              mov.l   #0Fh, r4
  FFF2FD3F  754330            mov.l   #30h, r3 ; '0'
  FFF2FD42  6642              mov.l   #4, r2
  FFF2FD44  EF81              mov.l   r8, r1
  FFF2FD46  050D83FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FD4A  6217              add     #1, r7
  FFF2FD4C  5B71              movu.b  r7, r1
  FFF2FD4E  3F6805            rtsd    #14h, r6-r8
