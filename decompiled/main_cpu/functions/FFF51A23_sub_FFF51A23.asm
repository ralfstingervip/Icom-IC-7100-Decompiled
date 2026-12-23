; ============================================================================
; Function: sub_FFF51A23
; Address:  0xFFF51A23 - 0xFFF51A56 (size=51 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B72E (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7E3 (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF509A8 (sub_FFF50991) [Code_Near_Jump]
;   <- 0xFFF50D92 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50E5D (sub_FFF50E1C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4D0E7 (sub_FFF4D0E7) [Code_Near_Call]
;   -> 0xFFF4D226 (sub_FFF4D226) [Code_Near_Call]
;   -> 0xFFF5192B (sub_FFF5192B) [Code_Near_Call]
; ============================================================================

sub_FFF51A23:
  ; XREF IN: 0xFFF3B72E(Code_Near_Call), 0xFFF3B7E3(Code_Near_Call), 0xFFF509A8(Code_Near_Jump), 0xFFF50D92(Code_Near_Call), 0xFFF50E5D(Code_Near_Call)
  FFF51A23  7EA6              push.l  r6
  FFF51A25  FB62C40C0000      mov.l   #byte_CC4, r6  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51A2B  5965EC            movu.b  0ECh[r6], r5
  FFF51A2E  6115              cmp     #1, r5
  FFF51A30  19                bne.s   loc_FFF51A39  ; XREF OUT: 0xFFF51A39:loc_FFF51A39
  FFF51A31  6601              mov.l   #0, r1
  FFF51A33  05B4B6FF          bsr.a   sub_FFF4D0E7  ; XREF OUT: 0xFFF4D0E7:sub_FFF4D0E7
  FFF51A37  2E0C              bra.b   loc_FFF51A43  ; XREF OUT: 0xFFF51A43:loc_FFF51A43
loc_FFF51A39:
  ; XREF IN: 0xFFF51A30(Code_Near_Jump)
  FFF51A39  6125              cmp     #2, r5
  FFF51A3B  14                beq.s   loc_FFF51A3F  ; XREF OUT: 0xFFF51A3F:loc_FFF51A3F
  FFF51A3C  6135              cmp     #3, r5
  FFF51A3E  18                bne.s   loc_FFF51A46  ; XREF OUT: 0xFFF51A46:loc_FFF51A46
loc_FFF51A3F:
  ; XREF IN: 0xFFF51A3B(Code_Near_Jump)
  FFF51A3F  05E7B7FF          bsr.a   sub_FFF4D226  ; XREF OUT: 0xFFF4D226:sub_FFF4D226
loc_FFF51A43:
  ; XREF IN: 0xFFF51A37(Code_Near_Jump)
  FFF51A43  8361              mov.b   r1, 0Ch[r6]
  FFF51A45  0C                bra.s   loc_FFF51A49  ; XREF OUT: 0xFFF51A49:loc_FFF51A49
loc_FFF51A46:
  ; XREF IN: 0xFFF51A3E(Code_Near_Jump)
  FFF51A46  3C6C19            mov.b   #19h, 0Ch[r6]
loc_FFF51A49:
  ; XREF IN: 0xFFF51A45(Code_Near_Jump)
  FFF51A49  5862              movu.b  [r6], r2
  FFF51A4B  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF51A51  39DAFE            bsr.w   sub_FFF5192B  ; XREF OUT: 0xFFF5192B:sub_FFF5192B
  FFF51A54  7EB6              pop     r6
