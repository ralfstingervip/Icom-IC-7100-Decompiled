; ============================================================================
; Function: sub_FFF55051
; Address:  0xFFF55051 - 0xFFF55069 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3C091 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF5571E (sub_FFF55713) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF55051:
  ; XREF IN: 0xFFF3C091(Code_Near_Call), 0xFFF5571E(Code_Near_Call)
  FFF55051  394A08            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55054  6101              cmp     #0, r1
  FFF55056  2012              beq.b   loc_FFF55068  ; XREF OUT: 0xFFF55068:loc_FFF55068
  FFF55058  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5505E  F15F67            bclr    #7, 67h[r5].b
  FFF55061  F15E67            bclr    #6, 67h[r5].b
  FFF55064  04A48DFF          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF55068:
  ; XREF IN: 0xFFF55056(Code_Near_Jump)
  FFF55068  02                rts
