; ============================================================================
; Function: sub_FFF1A89B
; Address:  0xFFF1A89B - 0xFFF1A8D3 (size=56 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3B02B (sub_FFF3B01E) [Code_Near_Jump]
;   <- 0xFFF3CCB2 (sub_FFF3CCA3) [Code_Near_Call]
;   <- 0xFFF3CCD3 (sub_FFF3CCBF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A6AC (sub_FFF1A6AC) [Code_Near_Call]
; ============================================================================

sub_FFF1A89B:
  ; XREF IN: 0xFFF3B02B(Code_Near_Jump), 0xFFF3CCB2(Code_Near_Call), 0xFFF3CCD3(Code_Near_Call)
  FFF1A89B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1A8A1  F55501            btst    #5, 1[r5].b
  FFF1A8A4  FCDB42            scgeu.l r4
  FFF1A8A7  5B11              movu.b  r1, r1
  FFF1A8A9  4714              cmp     r1, r4
  FFF1A8AB  2027              beq.b   loc_FFF1A8D2  ; XREF OUT: 0xFFF1A8D2:loc_FFF1A8D2
  FFF1A8AD  7C04              btst    #0, r4
  FFF1A8AF  FCF55301          bmltu   #5, 1[r5].b
  FFF1A8B3  6101              cmp     #0, r1
  FFF1A8B5  200C              beq.b   loc_FFF1A8C1  ; XREF OUT: 0xFFF1A8C1:loc_FFF1A8C1
  FFF1A8B7  FB420CC40000      mov.l   #byte_C40C, r4  ; XREF OUT: 0x0000C40C:byte_C40C
  FFF1A8BD  F8490002          mov.w   #200h, [r4]
loc_FFF1A8C1:
  ; XREF IN: 0xFFF1A8B5(Code_Near_Jump)
  FFF1A8C1  39EBFD            bsr.w   sub_FFF1A6AC  ; XREF OUT: 0xFFF1A6AC:sub_FFF1A6AC
  FFF1A8C4  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A8CA  5845              movu.b  [r4], r5
  FFF1A8CC  7635D000          or      #0D0h, r5
  FFF1A8D0  C345              mov.b   r5, [r4]
loc_FFF1A8D2:
  ; XREF IN: 0xFFF1A8AB(Code_Near_Jump)
  FFF1A8D2  02                rts
