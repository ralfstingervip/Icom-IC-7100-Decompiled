; ============================================================================
; Function: sub_FFF3AE65
; Address:  0xFFF3AE65 - 0xFFF3AEAF (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3AE04 (sub_FFF3ADF7) [Code_Near_Call]
;   <- 0xFFF3AEC6 (sub_FFF3AEC4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF0E4E0 (sub_FFF0E4E0) [Code_Near_Call]
; ============================================================================

sub_FFF3AE65:
  ; XREF IN: 0xFFF3AE04(Code_Near_Call), 0xFFF3AEC6(Code_Near_Call)
  FFF3AE65  6040              sub     #4, sp
  FFF3AE67  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3AE6D  F457              btst    #7, [r5].b
  FFF3AE6F  2139              bne.b   loc_FFF3AEA8  ; XREF OUT: 0xFFF3AEA8:loc_FFF3AEA8
  FFF3AE71  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3AE77  F447              btst    #7, [r4].b
  FFF3AE79  FCDB52            scgeu.l r5
  FFF3AE7C  EF53              mov.l   r5, r3
  FFF3AE7E  F446              btst    #6, [r4].b
  FFF3AE80  FCDB52            scgeu.l r5
  FFF3AE83  5753              or      r5, r3
  FFF3AE85  200C              beq.b   loc_FFF3AE91  ; XREF OUT: 0xFFF3AE91:loc_FFF3AE91
  FFF3AE87  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3AE8D  E040              mov.l   [r4], 4+var_4[sp]
  FFF3AE8F  2E1C              bra.b   loc_FFF3AEAB  ; XREF OUT: 0xFFF3AEAB:loc_FFF3AEAB
loc_FFF3AE91:
  ; XREF IN: 0xFFF3AE85(Code_Near_Jump)
  FFF3AE91  05CD67FE          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF3AE95  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3AE9B  E040              mov.l   [r4], 4+var_4[sp]
  FFF3AE9D  6101              cmp     #0, r1
  FFF3AE9F  200C              beq.b   loc_FFF3AEAB  ; XREF OUT: 0xFFF3AEAB:loc_FFF3AEAB
  FFF3AEA1  EF01              mov.l   sp, r1
  FFF3AEA3  053D36FD          bsr.a   sub_FFF0E4E0  ; XREF OUT: 0xFFF0E4E0:sub_FFF0E4E0
  FFF3AEA7  0C                bra.s   loc_FFF3AEAB  ; XREF OUT: 0xFFF3AEAB:loc_FFF3AEAB
loc_FFF3AEA8:
  ; XREF IN: 0xFFF3AE6F(Code_Near_Jump)
  FFF3AEA8  F806FF            mov.l   #-1, 4+var_4[sp]
loc_FFF3AEAB:
  ; XREF IN: 0xFFF3AE8F(Code_Near_Jump), 0xFFF3AE9F(Code_Near_Jump), 0xFFF3AEA7(Code_Near_Jump)
  FFF3AEAB  EC01              mov.l   4+var_4[sp], r1
  FFF3AEAD  6701              rtsd    #1
