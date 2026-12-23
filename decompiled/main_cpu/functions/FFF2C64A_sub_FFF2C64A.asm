; ============================================================================
; Function: sub_FFF2C64A
; Address:  0xFFF2C64A - 0xFFF2C675 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38E36 (sub_FFF38E36) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2C5E3 (sub_FFF2C5E3) [Code_Near_Call]
;   -> 0xFFF2C498 (sub_FFF2C498) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF2C64A:
  ; XREF IN: 0xFFF38E36(Code_Near_Call)
  FFF2C64A  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C650  5C45              movu.w  [r4], r5
  FFF2C652  6612              mov.l   #1, r2
  FFF2C654  5B51              movu.b  r5, r1
  FFF2C656  398DFF            bsr.w   sub_FFF2C5E3  ; XREF OUT: 0xFFF2C5E3:sub_FFF2C5E3
  FFF2C659  6101              cmp     #0, r1
  FFF2C65B  2019              beq.b   loc_FFF2C674  ; XREF OUT: 0xFFF2C674:loc_FFF2C674
  FFF2C65D  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C663  5C45              movu.w  [r4], r5
  FFF2C665  5B51              movu.b  r5, r1
  FFF2C667  3931FE            bsr.w   sub_FFF2C498  ; XREF OUT: 0xFFF2C498:sub_FFF2C498
  FFF2C66A  6101              cmp     #0, r1
  FFF2C66C  18                bne.s   loc_FFF2C674  ; XREF OUT: 0xFFF2C674:loc_FFF2C674
  FFF2C66D  7541C7            mov.l   #-39h, r1
  FFF2C670  047DFA00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF2C674:
  ; XREF IN: 0xFFF2C65B(Code_Near_Jump), 0xFFF2C66C(Code_Near_Jump)
  FFF2C674  02                rts
