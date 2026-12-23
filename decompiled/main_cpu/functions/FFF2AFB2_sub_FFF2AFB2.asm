; ============================================================================
; Function: sub_FFF2AFB2
; Address:  0xFFF2AFB2 - 0xFFF2AFBF (size=67 bytes, chunks=3)
; Callers (2):
;   <- 0xFFF3A71D (sub_FFF3A690) [Code_Near_Call]
;   <- 0xFFF3A768 (sub_FFF3A690) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2AFB2..0xFFF2AFBF ---
sub_FFF2AFB2:
  ; XREF IN: 0xFFF3A71D(Code_Near_Call), 0xFFF3A768(Code_Near_Call)
  FFF2AFB2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AFB8  5B12              movu.b  r1, r2
  FFF2AFBA  59514C            movu.b  4Ch[r5], r1
  FFF2AFBD  2ED5              bra.b   loc_FFF2AF92  ; XREF OUT: 0xFFF2AF92:loc_FFF2AF92
; --- Chunk 0xFFF1B2E5..0xFFF1B2FB ---
loc_FFF1B2E5:
  ; XREF IN: 0xFFF2AFAE(Code_Near_Jump)
  FFF1B2E5  5B22              movu.b  r2, r2
  FFF1B2E7  FDA125            shar    #1, r2, r5
  FFF1B2EA  5B54              movu.b  r5, r4
  FFF1B2EC  4B41              add     r4, r1
  FFF1B2EE  5815              movu.b  [r1], r5
  FFF1B2F0  7C02              btst    #0, r2
  FFF1B2F2  1C                bne.s   loc_FFF1B2F6  ; XREF OUT: 0xFFF1B2F6:loc_FFF1B2F6
  FFF1B2F3  6A45              shar    #4, r5
  FFF1B2F5  0B                bra.s   loc_FFF1B2F8  ; XREF OUT: 0xFFF1B2F8:loc_FFF1B2F8
loc_FFF1B2F6:
  ; XREF IN: 0xFFF1B2F2(Code_Near_Jump)
  FFF1B2F6  64F5              and     #0Fh, r5
loc_FFF1B2F8:
  ; XREF IN: 0xFFF1B2F5(Code_Near_Jump)
  FFF1B2F8  5B51              movu.b  r5, r1
  FFF1B2FA  02                rts
; --- Chunk 0xFFF2AF92..0xFFF2AFB2 ---
loc_FFF2AF92:
  ; XREF IN: 0xFFF2AFBD(Code_Near_Jump)
  FFF2AF92  5B23              movu.b  r2, r3
  FFF2AF94  EF14              mov.l   r1, r4
  FFF2AF96  755364            cmp     #64h, r3 ; 'd'
  FFF2AF99  2904              blt.b   loc_FFF2AF9D  ; XREF OUT: 0xFFF2AF9D:loc_FFF2AF9D
  FFF2AF9B  6604              mov.l   #0, r4
loc_FFF2AF9D:
  ; XREF IN: 0xFFF2AF99(Code_Near_Jump)
  FFF2AF9D  5B45              movu.b  r4, r5
  FFF2AF9F  6013              sub     #1, r3
  FFF2AFA1  751537            mul     #37h, r5 ; '7'
  FFF2AFA4  FB120EBA0000      mov.l   #byte_BA0E, r1  ; XREF OUT: 0x0000BA0E:byte_BA0E
  FFF2AFAA  4B51              add     r5, r1
  FFF2AFAC  5B32              movu.b  r3, r2
  FFF2AFAE  043703FF          bra.a   loc_FFF1B2E5  ; XREF OUT: 0xFFF1B2E5:loc_FFF1B2E5
