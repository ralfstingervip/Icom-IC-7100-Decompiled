; ============================================================================
; Function: sub_FFF20E56
; Address:  0xFFF20E56 - 0xFFF20E9A (size=68 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0837A (sub_FFF0832A) [Code_Near_Call]
;   <- 0xFFF20ADF (sub_FFF20ACB) [Code_Near_Call]
;   <- 0xFFF20B5D (sub_FFF20B49) [Code_Near_Call]
;   <- 0xFFF20B65 (sub_FFF20B63) [Code_Near_Call]
;   <- 0xFFF20BAD (sub_FFF20BAB) [Code_Near_Call]
;   <- 0xFFF20BE4 (sub_FFF20BC2) [Code_Near_Call]
; ============================================================================

sub_FFF20E56:
  ; XREF IN: 0xFFF0837A(Code_Near_Call), 0xFFF20ADF(Code_Near_Call), 0xFFF20B5D(Code_Near_Call), 0xFFF20B65(Code_Near_Call), 0xFFF20BAD(Code_Near_Call), 0xFFF20BE4(Code_Near_Call)
  FFF20E56  FB32BED30000      mov.l   #byte_D3BE, r3  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20E5C  593449            movu.b  49h[r3], r4
  FFF20E5F  EF15              mov.l   r1, r5
  FFF20E61  6435              and     #3, r5
  FFF20E63  75243F            and     #3Fh, r4 ; '?'
  FFF20E66  6C65              shll    #6, r5
  FFF20E68  5754              or      r5, r4
  FFF20E6A  C73449            mov.b   r4, 49h[r3]
  FFF20E6D  F53549            btst    #5, 49h[r3].b
  FFF20E70  2110              bne.b   loc_FFF20E80  ; XREF OUT: 0xFFF20E80:loc_FFF20E80
  FFF20E72  593449            movu.b  49h[r3], r4
  FFF20E75  6431              and     #3, r1
  FFF20E77  7624E700          and     #0E7h, r4
  FFF20E7B  FDC315            shll    #3, r1, r5
  FFF20E7E  2E0E              bra.b   loc_FFF20E8C  ; XREF OUT: 0xFFF20E8C:loc_FFF20E8C
loc_FFF20E80:
  ; XREF IN: 0xFFF20E70(Code_Near_Jump)
  FFF20E80  593449            movu.b  49h[r3], r4
  FFF20E83  6431              and     #3, r1
  FFF20E85  7624F900          and     #0F9h, r4
  FFF20E89  FDC115            shll    #1, r1, r5
loc_FFF20E8C:
  ; XREF IN: 0xFFF20E7E(Code_Near_Jump)
  FFF20E8C  5754              or      r5, r4
  FFF20E8E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20E94  C73449            mov.b   r4, 49h[r3]
  FFF20E97  F054              bset    #4, [r5].b
  FFF20E99  02                rts
